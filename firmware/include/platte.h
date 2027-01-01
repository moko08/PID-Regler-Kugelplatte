// Betriebsarten, Befehle und Abgleich der Kugelplatte. Reines C++, laeuft auch am PC im Test.
#pragma once
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include "ortung.h"
#include "regler.h"

enum Zustand : uint8_t { AUS, WARTET, REGELT };          // Servos aus | Platte waagrecht, kein Ball | Ball wird geregelt

struct Messung { float s[16] = {}; bool ok = false, geblendet = false; };                  // Volt, Umgebungslicht schon abgezogen
struct Daten { Werte w = START_WERTE; float null[2] = {0, 0}, leer[16] = {}, gut[16]; bool leerDa = false, blattDa = false; Daten() { for (float& g : gut) g = 1; } };
struct Probe { int16_t w[12]; uint8_t z, licht; };       // je Achse Soll, Ist in 0,01 mm und P, I, D in 0,01 Grad; dann beide Kippwinkel in 0,01 Grad
struct Bild { Daten daten; float soll[2], kreis, sensor[16]; bool an[3], ball, gespeichert, ok, geblendet; Zustand zustand; uint16_t meldungNr, sichernNr; const char *meldung, *hinweis; };

class Platte {
 public:
  Ortung ortung;
  float ballX() const { return spur[0].x; }
  float ballY() const { return spur[1].x; }

  void start() { ortung.baue(); }
  void laden(const Daten& d) {
    bool gut = zahl(d.w.P, 0, 20) && zahl(d.w.I, 0, 20) && zahl(d.w.D, 0, 5) && zahl(d.null[0], -4, 4) && zahl(d.null[1], -4, 4);
    for (int k = 0; k < 16; k++) gut = gut && zahl(d.leer[k], -1, 4) && zahl(d.gut[k], .1f, 10);
    if (gut) daten = d;
  }

  // 200 Mal pro Sekunde: Messung rein, Kippwinkel der Platte in Grad raus. false = Servos aus
  bool takt(const Messung& m, float dt, uint32_t ms, float kipp[2]) {
    jetzt = ms; ok = m.ok; geblendet = m.geblendet; abgleich(m);
    float s[16]; for (int k = 0; k < 16; k++) { s[k] = (m.s[k] - daten.leer[k]) * daten.gut[k]; if (s[k] < 0) s[k] = 0; sensor[k] += .1f * (s[k] - sensor[k]); }
    gesehen = m.ok && ortung.finde(s);
    if (gesehen) { if (!da) for (Spur& r : spur) r.neu(); da = true; blind = 0; spur[0].messung(ortung.x, dt); spur[1].messung(ortung.y, dt); }
    else if (da) { blind += dt; for (Spur& r : spur) r.weiter(dt); if (blind > FLUG_ZEIT || hypotf(spur[0].x, spur[1].x) > PLATTE_RADIUS + 5 || !m.ok) da = false; }
    if (kreis > 0) { winkel += 6.2831853f * dt / KREIS_ZEIT; if (winkel > 6.2831853f) winkel -= 6.2831853f; soll[0] = kreis * cosf(winkel); soll[1] = kreis * sinf(winkel); }
    if (zustand != AUS) zustand = da ? REGELT : WARTET;
    for (int a = 0; a < 2; a++) {
      float u = regler[a].rechne(soll[a], spur[a].x, spur[a].v, gesehen, dt, daten.w, an);
      if (zustand != REGELT) { regler[a].ohneI(); u = 0; }
      else if (ms - stossZeit[a] < 150 && stossZeit[a]) u = begrenze(u + 6, -KIPP_MAX, KIPP_MAX);              // Stoerstoss: kurz zusaetzlich kippen
      mittel[a] += (u - mittel[a]) * dt / .5f;
      if (zustand == AUS) { u = 0; } else if (ms - testZeit[a] < 1000 && testZeit[a]) u = 5;
      stell[a] += begrenze(u - stell[a], -schritt(dt), schritt(dt));
      kipp[a] = begrenze(stell[a] + daten.null[a], -KIPP_MAX - 1, KIPP_MAX + 1);
    }
    if (waagrecht && ms - waagrecht > 2000) stelleWaagrecht();
    if (mitte && ms - mitte > 60000) mitte = 0;
    if (mitte) { kipp[0] = kipp[1] = stell[0] = stell[1] = 0; return true; }                                    // zum Aufstecken der Servohebel
    if (zustand != AUS) letztesAn = ms;
    return zustand != AUS || (letztesAn && ms - letztesAn < 700);                                            // nach STOPP noch kurz in die Mitte fahren
  }

  void befehl(const char* t) {
    float a, b; char k;
    if (!strcmp(t, "servomitte")) { if (zustand != AUS) melde("Zuerst STOPP drücken"); else { mitte = jetzt | 1; melde("Servos stehen 1 Minute lang in der Mitte"); } return; }
    if (!strcmp(t, "start") || !strcmp(t, "stopp")) mitte = 0;
    if (!strcmp(t, "start")) { if (hinweis()) melde(hinweis()); else if (zustand == AUS) { zustand = WARTET; for (LageRegler& r : regler) r.ohneI(); } }
    else if (!strcmp(t, "stopp")) { zustand = AUS; kreis = 0; waagrecht = 0; }
    else if (!strncmp(t, "wert ", 5) && zeichen(t + 5, k, a)) { Werte& w = daten.w; if (k == 'P') w.P = begrenze(a, 0, 20); else if (k == 'I') w.I = begrenze(a, 0, 20); else if (k == 'D') w.D = begrenze(a, 0, 5); else return; gespeichert = false; }
    else if (!strncmp(t, "anteil ", 7) && zeichen(t + 7, k, a)) { int n = k == 'P' ? 0 : k == 'I' ? 1 : k == 'D' ? 2 : -1; if (n >= 0) an[n] = a > .5f; }
    else if (!strcmp(t, "null")) { daten.w = {0, 0, 0}; an[0] = an[1] = an[2] = true; gespeichert = false; }
    else if (!strcmp(t, "startwerte")) { daten.w = START_WERTE; an[0] = an[1] = an[2] = true; gespeichert = false; }
    else if (!strncmp(t, "soll ", 5) && zwei(t + 5, a, b)) { kreis = 0; soll[0] = begrenze(a, -ZIEL_MAX, ZIEL_MAX); soll[1] = begrenze(b, -ZIEL_MAX, ZIEL_MAX); }
    else if (!strncmp(t, "kreis ", 6) && eine(t + 6, a)) { kreis = begrenze(a, 0, ZIEL_MAX); winkel = 0; if (kreis <= 0) soll[0] = soll[1] = 0; }
    else if (!strncmp(t, "stoss ", 6)) stossZeit[t[6] == 'Y'] = jetzt | 1;
    else if (!strncmp(t, "test ", 5)) { if (zustand == WARTET) testZeit[t[5] == 'Y'] = jetzt | 1; else melde("Zum Testen START drücken und den Ball wegnehmen"); }
    else if (!strncmp(t, "mitte ", 6) && zeichen(t + 6, k, a)) { float& n = daten.null[k == 'Y']; n = begrenze(n + begrenze(a, -1, 1), -4, 4); gespeichert = false; }
    else if (!strcmp(t, "waagrecht")) { if (zustand != REGELT || kreis > 0) melde("Zuerst den Ball in der Mitte zur Ruhe kommen lassen"); else { waagrecht = jetzt | 1; melde("Misst 2 Sekunden, nicht berühren"); } }
    else if (!strcmp(t, "leer")) sammle(1);
    else if (!strcmp(t, "blatt")) { if (daten.leerDa) sammle(2); else melde("Zuerst die leere Platte merken"); }
    else if (!strcmp(t, "speichern")) { sichernNr++; gespeichert = true; melde("Gespeichert"); }
  }

  void probe(Probe& p) const {
    for (int a = 0; a < 2; a++) { const LageRegler& r = regler[a]; float w[5] = {soll[a], spur[a].x, r.p, r.i, r.d}; for (int k = 0; k < 5; k++) p.w[5 * a + k] = kurz(w[k]); p.w[10 + a] = kurz(stell[a]); }
    float g = 0; for (float v : sensor) if (v > g) g = v;
    p.z = zustand; p.licht = (uint8_t)begrenze(g / LICHT_VOLL * 100, 0, 255);
  }
  void bild(Bild& b) const {
    b.daten = daten; b.kreis = kreis; b.ball = da; b.gespeichert = gespeichert; b.ok = ok; b.geblendet = geblendet; b.zustand = zustand; b.meldungNr = meldungNr; b.sichernNr = sichernNr; b.meldung = meldung; b.hinweis = hinweis();
    for (int a = 0; a < 2; a++) b.soll[a] = soll[a];
    for (int a = 0; a < 3; a++) b.an[a] = an[a];
    for (int k = 0; k < 16; k++) b.sensor[k] = sensor[k];
  }

 private:
  static constexpr float ZIEL_MAX = 45, KREIS_ZEIT = 5;
  Daten daten; LageRegler regler[2]; Spur spur[2]; Zustand zustand = AUS;
  float soll[2] = {0, 0}, stell[2] = {0, 0}, mittel[2] = {0, 0}, kreis = 0, winkel = 0, sensor[16] = {}, summe[16] = {};
  bool da = false, gesehen = false; float blind = 0;       // Ball erkannt | gerade zu sehen | so lange schon nicht zu sehen
  bool an[3] = {true, true, true}, gespeichert = true, ok = false, geblendet = false;
  uint32_t jetzt = 0, stossZeit[2] = {0, 0}, testZeit[2] = {0, 0}, waagrecht = 0, letztesAn = 0, mitte = 0; int sammelt = 0, anzahl = 0;
  uint16_t meldungNr = 0, sichernNr = 0; const char* meldung = "";

  void melde(const char* t) { meldung = t; meldungNr++; }
  const char* hinweis() const { return !ok ? "Sensorplatine antwortet nicht" : geblendet ? "Zu viel Licht auf den Sensoren" : !daten.leerDa || !daten.blattDa ? "Zuerst die Lichtsensoren abgleichen" : nullptr; }
  float schritt(float dt) const { return zustand == REGELT ? 400 * dt : 25 * dt; }     // ohne Ball faehrt die Platte langsam in die Mitte

  void sammle(int was) { if (zustand != AUS) { melde("Zuerst STOPP drücken"); return; } sammelt = was; anzahl = 0; for (float& v : summe) v = 0; }
  void abgleich(const Messung& m) {
    if (!sammelt) return;
    if (!m.ok) { sammelt = 0; melde("Sensorplatine antwortet nicht"); return; }
    if (m.geblendet) { sammelt = 0; melde("Zu hell für die Sensoren, Abgleich abgebrochen"); return; }     // sonst waeren die Werte abgeschnitten und der Abgleich falsch
    for (int k = 0; k < 16; k++) summe[k] += m.s[k];
    if (++anzahl < 200) return;                          // 1 Sekunde lang mitteln
    if (sammelt == 1) { for (int k = 0; k < 16; k++) { daten.leer[k] = summe[k] / anzahl; daten.gut[k] = 1; } daten.leerDa = true; daten.blattDa = false; gespeichert = false; melde("Leere Platte gemerkt. Jetzt das weiße Blatt auflegen"); }
    else {
      float g[16], mittelwert = 0; bool gut = true;
      for (int k = 0; k < 16; k++) { float v = summe[k] / anzahl - daten.leer[k]; if (v < .05f) { gut = false; v = 1; } g[k] = ortung.blatt[k] / v; mittelwert += g[k] / 16; }
      for (int k = 0; k < 16; k++) { g[k] /= mittelwert; if (g[k] < .3f || g[k] > 3) gut = false; }
      if (gut) { for (int k = 0; k < 16; k++) daten.gut[k] = g[k]; daten.blattDa = true; gespeichert = false; melde("Abgleich fertig. Blatt wegnehmen und speichern"); }
      else melde("Blatt nicht erkannt oder ein Sensor ist defekt");
    }
    sammelt = 0;
  }
  void stelleWaagrecht() {                               // liegt der Ball still, ist der mittlere Kippwinkel genau die Schraeglage vom Tisch
    waagrecht = 0;
    if (zustand != REGELT || fabsf(spur[0].v) > 20 || fabsf(spur[1].v) > 20) { melde("Ball war nicht ruhig, noch einmal versuchen"); return; }
    for (int a = 0; a < 2; a++) { daten.null[a] = begrenze(daten.null[a] + mittel[a], -4, 4); regler[a].verschiebeI(-mittel[a]); mittel[a] = 0; }
    gespeichert = false; melde("Platte ist waagrecht gestellt");
  }
  static bool zahl(float x, float von, float bis) { return x >= von && x <= bis; }       // auch false bei "keine Zahl"
  static bool eine(const char* t, float& a) { char* e; a = strtof(t, &e); return e != t && zahl(a, -1e6f, 1e6f); }
  static bool zwei(const char* t, float& a, float& b) { char* e; a = strtof(t, &e); return e != t && zahl(a, -1e6f, 1e6f) && eine(e, b); }
  static bool zeichen(const char* t, char& k, float& a) { k = t[0]; return k && t[1] == ' ' && eine(t + 2, a); }
  static int16_t kurz(float v) { return (int16_t)lrintf(begrenze(v * 100, -32000, 32000)); }
};
