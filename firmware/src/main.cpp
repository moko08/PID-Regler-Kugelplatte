// Firmware der Kugelplatte: WLAN, Webseite, Lichtsensoren, Servos.
// Regler: include/regler.h | Ballsuche: include/ortung.h | Ablauf und Abgleich: include/platte.h | Pins und Startwerte: include/konfig.h
#include <Arduino.h>
#include <Preferences.h>
#include <WiFi.h>
#include <atomic>
#include <esp_http_server.h>
#include <esp_mac.h>
#include <lwip/sockets.h>
#include "platte.h"
#include "status.h"
#ifdef SIMULATION
#include "simulation.h"
#else
#include "sensor.h"
#endif

extern const char laptopSeite[] asm("_binary_seiten_laptop_html_start"), laptopEnde[] asm("_binary_seiten_laptop_html_end");

struct Befehl { char text[48]; };
static Platte platte;                                    // gehoert nur der Regel-Aufgabe
#ifdef SIMULATION
static Simulation sensor(platte.ortung);                 // Testboard ohne Bauteile
#else
static Sensor sensor;
#endif
static QueueHandle_t schlange;
static portMUX_TYPE sperre = portMUX_INITIALIZER_UNLOCKED;
static Bild bild; static volatile bool bildDa = false;
static Probe ring[64]; static std::atomic<uint32_t> geschrieben{0};
static std::atomic<uint32_t> takte{0}, laengster{0};
static char name[32], titel[48];                         // WLAN-Name; Name auf der Webseite

// ------------------------------------------------------------------ Regeln, 200 Mal pro Sekunde auf Kern 1
static void servoStellen(int a, bool an, float kipp) {   // 50 Pulse pro Sekunde, 14 Bit: ein Schritt sind 1,2 us oder 0,04 Grad an der Platte
#ifndef SIMULATION
  static const int8_t RICHTUNG[2] = {SERVO_X_RICHTUNG, SERVO_Y_RICHTUNG}; static const uint8_t PIN[2] = {PIN_SERVO_X, PIN_SERVO_Y};
  ledcWrite(PIN[a], an ? lrintf((SERVO_MITTE_US + RICHTUNG[a] * servoWinkel(-kipp) * SERVO_US_PRO_GRAD) * 16384 / 20000) : 0);
#endif
}
static void regelAufgabe(void*) {
  uint32_t t0 = millis(); platte.start(); Serial.printf("Lichtmodell gerechnet in %lu ms\n", (unsigned long)(millis() - t0));
  sensor.start();
  TickType_t tick = xTaskGetTickCount(); uint32_t vorher = micros();
  for (uint32_t n = 0;; n++) {
    if (!xTaskDelayUntil(&tick, pdMS_TO_TICKS(5))) { vTaskDelay(1); if (xTaskGetTickCount() - tick > 20) tick = xTaskGetTickCount(); }      // dauert ein Takt zu lang, bleibt trotzdem Zeit fuer Webseite und USB
    uint32_t t = micros(); float dt = constrain((t - vorher) * 1e-6f, .003f, .02f); vorher = t;
    Befehl b; while (xQueueReceive(schlange, &b, 0)) {
#ifdef SIMULATION
      sensor.hoere(b.text);
#endif
      platte.befehl(b.text);
    }
    float kipp[2]; bool an = platte.takt(sensor.lies(), dt, millis(), kipp);
    for (int a = 0; a < 2; a++) servoStellen(a, an, kipp[a]);
#ifdef SIMULATION
    sensor.schritt(kipp, an, dt);
#endif
    if (n % 2 == 0) { uint32_t w = geschrieben; platte.probe(ring[w % 64]); geschrieben = w + 1; }
    if (n % 10 == 0) { Bild neu; platte.bild(neu); portENTER_CRITICAL(&sperre); bild = neu; portEXIT_CRITICAL(&sperre); bildDa = true; }
    uint32_t dauer = micros() - t; if (dauer > laengster) laengster = dauer;
    takte++;
  }
}
static Bild holeBild() { portENTER_CRITICAL(&sperre); Bild b = bild; portEXIT_CRITICAL(&sperre); return b; }

// ------------------------------------------------------------------ Webserver (alles in dieser Gruppe laeuft in seiner Aufgabe)
static httpd_handle_t server;
struct Kunde { int fd = -1; uint32_t gut = 0; };
static Kunde kunden[5]; static std::atomic<int> verbunden{0};

static void einreihen(const char* text) { Befehl b; strlcpy(b.text, text, sizeof b.text); xQueueSend(schlange, &b, 0); }
static void schicke(Kunde& k, httpd_ws_type_t art, const void* p, size_t n) {
  fd_set s; FD_ZERO(&s); FD_SET(k.fd, &s); timeval null = {0, 0};
  if (select(k.fd + 1, nullptr, &s, nullptr, &null) == 1) {                 // nur senden, wenn es sofort geht: niemand darf die anderen aufhalten
    httpd_ws_frame_t f = {}; f.final = true; f.type = art; f.payload = (uint8_t*)p; f.len = n;
    if (httpd_ws_send_frame_async(server, k.fd, &f) == ESP_OK) { k.gut = millis(); return; }
  }
  if (millis() - k.gut > 3000) { k.gut = millis(); httpd_sess_trigger_close(server, k.fd); }
}
static std::atomic<bool> sendetGerade{false};
static void sende(void*) {
  static uint32_t gesendet = 0, statusZeit = 0; static uint16_t alteNr = 0; static uint8_t puffer[4 + 10 * sizeof(Probe)]; static char text[640];
  uint32_t bis = geschrieben; if (bis - gesendet > 40) gesendet = bis - 10;
  while (gesendet != bis) {
    uint32_t n = min<uint32_t>(10, bis - gesendet); memcpy(puffer, &gesendet, 4);
    for (uint32_t i = 0; i < n; i++) memcpy(puffer + 4 + i * sizeof(Probe), &ring[(gesendet + i) % 64], sizeof(Probe));
    for (Kunde& k : kunden) if (k.fd >= 0) schicke(k, HTTPD_WS_TYPE_BINARY, puffer, 4 + n * sizeof(Probe));
    gesendet += n;
  }
  Bild b = holeBild();
  if (bildDa && (millis() - statusZeit >= 200 || b.meldungNr != alteNr)) {
    statusZeit = millis(); alteNr = b.meldungNr; int n = statusText(text, sizeof text, b, titel);
    if (n > 0 && n < (int)sizeof text) for (Kunde& k : kunden) if (k.fd >= 0) schicke(k, HTTPD_WS_TYPE_TEXT, text, n);
  }
  sendetGerade = false;
}
static esp_err_t wsAnfrage(httpd_req_t* r) {
  int fd = httpd_req_to_sockfd(r);
  if (r->method == HTTP_GET) {                                              // neue Verbindung
    for (Kunde& k : kunden) if (k.fd < 0) { k.fd = fd; k.gut = millis(); verbunden++; return ESP_OK; }
    return ESP_FAIL;
  }
  char t[48] = {}; httpd_ws_frame_t f = {}; f.payload = (uint8_t*)t;
  esp_err_t e = httpd_ws_recv_frame(r, &f, sizeof t - 1); if (e != ESP_OK) return e;
  if (f.type == HTTPD_WS_TYPE_TEXT && t[0]) einreihen(t);
  return ESP_OK;
}
static void geschlossen(httpd_handle_t, int fd) { for (Kunde& k : kunden) if (k.fd == fd) { k.fd = -1; verbunden--; } close(fd); }
static esp_err_t geoeffnet(httpd_handle_t, int fd) { int ja = 1; setsockopt(fd, IPPROTO_TCP, TCP_NODELAY, &ja, sizeof ja); return ESP_OK; }
static esp_err_t seite(httpd_req_t* r) {
  httpd_resp_set_type(r, "text/html; charset=utf-8"); httpd_resp_set_hdr(r, "Cache-Control", "no-store");
  return httpd_resp_send(r, laptopSeite, laptopEnde - laptopSeite - 1);
}
static esp_err_t unbekannt(httpd_req_t* r, httpd_err_code_t) {
  httpd_resp_set_status(r, "302 Found"); httpd_resp_set_hdr(r, "Location", "http://192.168.4.1/"); httpd_resp_send(r, nullptr, 0); return ESP_OK;
}
static void starteServer() {
  httpd_config_t c = HTTPD_DEFAULT_CONFIG();
  c.core_id = 0; c.stack_size = 6144; c.max_open_sockets = 10; c.lru_purge_enable = true; c.recv_wait_timeout = 1; c.send_wait_timeout = 1; c.open_fn = geoeffnet; c.close_fn = geschlossen;
  if (httpd_start(&server, &c) != ESP_OK) { Serial.println("Webserver startet nicht"); return; }
  httpd_uri_t u = {}; u.method = HTTP_GET;
  u.uri = "/"; u.handler = seite; httpd_register_uri_handler(server, &u);
  u.uri = "/ws"; u.handler = wsAnfrage; u.is_websocket = true; httpd_register_uri_handler(server, &u);
  httpd_register_err_handler(server, HTTPD_404_NOT_FOUND, unbekannt);
}

// ------------------------------------------------------------------ Speichern, Befehle ueber USB, Start
static void sichern(const Bild& b) {
  static uint16_t alt = 0; if (b.sichernNr == alt) return;
  Preferences p; p.begin("kugel", false); bool ok = p.putBytes("daten", &b.daten, sizeof b.daten) == sizeof b.daten; p.end();
  alt = b.sichernNr; Serial.println(ok ? "gespeichert" : "Speichern fehlgeschlagen");
}
static void lesen() {                                    // alle Befehle der Webseite gehen auch im Serial Monitor, z. B. "soll 20 0"
  static char z[48]; static int n = 0;
  while (Serial.available()) { char c = Serial.read(); if (c != '\r' && c != '\n') { if (n < (int)sizeof z - 1) z[n++] = c; continue; } z[n] = 0; if (n) einreihen(z); n = 0; }
}

void setup() {
#ifdef SIMULATION
  for (int pin : {38, 48}) rgbLedWrite(pin, 0, 0, 0);                              // bunte Lampe am Testboard aus, sie haengt je nach Ausfuehrung an Pin 38 oder 48
#else
  for (int pin : {PIN_SERVO_X, PIN_SERVO_Y}) { ledcAttach(pin, 50, 14); ledcWrite(pin, 0); }
#endif
  Serial.begin(115200);
#if ARDUINO_USB_CDC_ON_BOOT
  Serial.setTxTimeoutMs(0);                                                        // ohne Laptop am USB nicht warten
#endif
  Preferences p; Daten d; if (p.begin("kugel", true)) { if (p.getBytesLength("daten") == sizeof d && p.getBytes("daten", &d, sizeof d) == sizeof d) platte.laden(d); p.end(); }
  schlange = xQueueCreate(64, sizeof(Befehl));
  WiFi.mode(WIFI_AP); uint8_t mac[6] = {}; esp_read_mac(mac, ESP_MAC_WIFI_SOFTAP); snprintf(name, sizeof name, "%s-%02X%02X", GERAET_NAME, mac[4], mac[5]);
#ifdef SIMULATION
  snprintf(titel, sizeof titel, "%s (Simulation)", name);
#else
  strlcpy(titel, name, sizeof titel);
#endif
  bool wlan = WiFi.softAP(name, WLAN_PASSWORT, WLAN_KANAL, 0, 4); WiFi.setSleep(false);
  Serial.printf("\nWLAN %s: %s, Seite: http://%s\n", name, wlan ? "laeuft" : "FEHLER", WiFi.softAPIP().toString().c_str());
  xTaskCreatePinnedToCore(regelAufgabe, "regeln", 8192, nullptr, 20, nullptr, 1);
  starteServer();
}

void loop() {
  static uint32_t text = 0, senden = 0; uint32_t ms = millis();
  lesen(); Bild b = holeBild(); if (bildDa) sichern(b);
  if (server && ms - senden >= 50 && !sendetGerade.exchange(true)) { senden = ms; if (httpd_queue_work(server, sende, nullptr) != ESP_OK) sendetGerade = false; }
  if (ms - text >= 2000 && bildDa) {
    static uint32_t alt = 0; uint32_t n = takte, w = geschrieben; const Probe& p = ring[(w + 63) % 64];
    Serial.printf("Ball %s bei %.1f / %.1f mm | %lu Regeltakte/s, laengster %lu us | %d verbunden | %s\n", b.ball ? "da" : "fehlt", p.w[1] * .01f, p.w[6] * .01f,
      (unsigned long)((n - alt) * 1000 / (ms - text)), (unsigned long)laengster.exchange(0), (int)verbunden, b.hinweis ? b.hinweis : "bereit");
    alt = n; text = ms;
  }
  delay(10);
}
