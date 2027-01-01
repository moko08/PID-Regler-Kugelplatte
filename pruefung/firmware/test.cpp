// Laesst denselben Code wie am ESP32 gegen eine simulierte Platte laufen. Das Licht der Simulation kommt aus einem Modell mit anderen Bauteilwerten als in der Firmware.
#include <math.h>
#include <stdio.h>
#include <string.h>
#include <memory>
#include <string>
#include <vector>
#include "simulation.h"
#include "status.h"

static int gut = 0, schlecht = 0;
static void pruef(bool ok, const std::string& t) { (ok ? gut : schlecht)++; if (!ok) printf("  FEHLER: %s\n", t.c_str()); }

struct Anlage {
  Platte p; Simulation s; uint32_t us = 0; float kipp[2] = {}, groesste = 0; bool an = false; std::vector<float> weg[2];
  explicit Anlage(const Ortung& licht) : s(licht) { p.start(); s.start(); }
  void sag(const char* t) { s.hoere(t); p.befehl(t); }
  void lauf(int ms) { for (int i = 0; i < ms / 5; i++) { us += 5000; an = p.takt(s.lies(), .005f, us / 1000, kipp); s.schritt(kipp, an, .005f); for (float k : kipp) if (fabsf(k) > groesste) groesste = fabsf(k); weg[0].push_back(s.x); weg[1].push_back(s.y); } }
  Bild b() { Bild x; p.bild(x); return x; }
  void abgleich() { lauf(50); sag("leer"); lauf(1400); sag("blatt"); lauf(1400); s.wirf(0, 0, 0, 0, 0); }      // ohne Rand rollt der Ball beim Abgleich herunter, danach wieder auflegen
};
struct Sprung { float ueber, ruhig, ende; };
static Sprung sprung(Anlage& a, int achse, float ziel) {
  char t[32]; float von = achse ? a.s.y : a.s.x; a.weg[achse].clear(); snprintf(t, 32, achse ? "soll 0 %g" : "soll %g 0", ziel); a.sag(t); a.lauf(3000);
  float m = 0; int l = 0; auto& w = a.weg[achse]; for (size_t i = 0; i < w.size(); i++) { m = fmaxf(m, (w[i] - von) / (ziel - von)); if (fabsf(w[i] - w.back()) > 3) l = i; } return {(m - 1) * 100, l * .005f, w.back()};
}
int main() {
  { float u = 0; for (float k = -KIPP_MAX; k <= KIPP_MAX; k += 1) { float w = servoWinkel(k); if (fabsf(w) > u) u = fabsf(w); } printf("Servo: 0 Grad -> %.2f, 8 Grad -> %.1f, -8 Grad -> %.1f\n", servoWinkel(0), servoWinkel(8), servoWinkel(-8)); pruef(fabsf(servoWinkel(0)) < .01f && servoWinkel(8) > 23 && servoWinkel(8) < 26 && servoWinkel(-8) < -23, "Servowinkel"); }
  struct Fall { const char* name; float led, sensor, abstand; } faelle[] = {{"Bauteile wie im Datenblatt", 25, 30, 17.2f}, {"LED enger, Sensor weiter, 0,7 mm hoeher", 21.3f, 34.5f, 17.9f}, {"LED weiter, Sensor enger, 0,7 mm tiefer", 28.7f, 25.5f, 16.5f}};
  for (auto& f : faelle) {
    printf("\n== %s\n", f.name);
    auto licht = std::make_unique<Ortung>(f.led, f.sensor, f.abstand); licht->baue();
    { // Ortung: Ball wird Zeile fuer Zeile ueber die Platte gefuehrt
      auto a = std::make_unique<Anlage>(*licht); a->abgleich(); pruef(a->b().daten.blattDa, "Abgleich fertig"); double sum = 0, mi = 0, ma = 0; int n = 0;
      a->s.x = 0; a->s.y = 0; a->lauf(300);
      for (int j = 0; j <= 18; j++) for (int i = 0; i <= 90; i++) { a->s.x = (j % 2 ? 1 : -1) * (45 - i); a->s.y = -45 + 5 * j; Messung m = a->s.lies(); float k[2]; a->us += 5000; a->p.takt(m, .005f, a->us / 1000, k); if (j == 0 && i < 10) continue; double e = hypot(a->p.ortung.x - a->s.x, a->p.ortung.y - a->s.y); sum += e; n++; if (e > ma) ma = e; if (hypot(a->s.x, a->s.y) < 30 && e > mi) mi = e; }
      printf("Ortung: im Mittel %.1f mm daneben, hoechstens %.1f mm (bis 30 mm von der Mitte), %.1f mm am Rand\n", sum / n, mi, ma); pruef(sum / n < 2 && mi < (f.led == 25 ? 3 : 9) && ma < 12, "Ortung genau genug"); }
    auto a = std::make_unique<Anlage>(*licht);
    a->lauf(50); a->sag("start"); a->lauf(100); pruef(!a->an && a->b().hinweis, "START ohne Abgleich gesperrt"); a->abgleich(); pruef(!a->b().hinweis, "bereit"); a->sag("speichern"); pruef(a->b().sichernNr == 1 && a->b().gespeichert, "Speichern");
    a->s.wirf(45, -40, 0, 0, 0); a->sag("start"); a->lauf(4000); pruef(a->b().zustand == REGELT, "regelt"); printf("Nach 4 s: Ball bei %.1f / %.1f mm\n", a->s.x, a->s.y); pruef(hypotf(a->s.x, a->s.y) < 8, "Ball in der Mitte");
    a->lauf(3000); a->sag("waagrecht"); a->lauf(2500); Bild b = a->b(); printf("Waagrecht: Korrektur %.2f / %.2f Grad (Tisch %.1f / %.1f), Meldung: %s\n", b.daten.null[0], b.daten.null[1], a->s.tischX, a->s.tischY, b.meldung); pruef(fabsf(b.daten.null[0] + a->s.tischX) < .7f && fabsf(b.daten.null[1] + a->s.tischY) < .7f, "waagrecht gestellt");
    a->sag("soll 0 0"); a->lauf(2500);
    for (int achse = 0; achse < 2; achse++) for (float z : {30.f, 0.f, -30.f, 0.f}) { Sprung s = sprung(*a, achse, z); printf("  %c auf %3.0f mm: Ueberschwingen %3.0f %%, ruhig nach %.2f s, Ende %.1f mm\n", achse ? 'Y' : 'X', z, s.ueber, s.ruhig, s.ende); pruef(s.ueber < 40 && s.ruhig < 2.2f && fabsf(s.ende - z) < 6, "Sprung"); }
    a->weg[0].clear(); a->sag("stoss X"); a->lauf(3000); float m = 0; for (float w : a->weg[0]) m = fmaxf(m, fabsf(w)); printf("  Stoerstoss lenkt %.0f mm aus, danach %.1f mm\n", m, a->s.x); pruef(m > 5 && m < 45 && fabsf(a->s.x) < 6, "Stoerstoss");
    a->sag("kreis 25"); a->lauf(6000); float r0 = 99, r1 = 0; for (int i = 0; i < 200; i++) { a->lauf(25); float r = hypotf(a->s.x, a->s.y); r0 = fminf(r0, r); r1 = fmaxf(r1, r); } printf("  Kreis mit 25 mm: Ball zwischen %.0f und %.0f mm\n", r0, r1); pruef(r0 > 12 && r1 < 40, "Kreis"); a->sag("kreis 0"); a->lauf(2500);
    a->s.liegt = false; a->lauf(1000); pruef(a->b().zustand == WARTET && hypotf(a->kipp[0] - a->b().daten.null[0], a->kipp[1] - a->b().daten.null[1]) < .01f, "ohne Ball steht die Platte waagrecht"); a->sag("test X"); a->lauf(500); pruef(fabsf(a->kipp[0] - a->b().daten.null[0] - 5) < .1f, "Test kippt nach X"); a->lauf(1500);
    a->s.wirf(-40, 40, 0, 0, 0); a->lauf(5000); pruef(hypotf(a->s.x, a->s.y) < 7, "Ball wieder aufgelegt");
    for (float h : {20.f, 50.f, 100.f}) {                                                              // Ball nahe der Mitte fallen lassen, leicht schraeg
      int drauf = 0; float lang = 0; for (int k = 0; k < 24; k++) { float w = k * .7854f, v = .1f * (k % 3); a->sag("soll 0 0"); a->s.wirf(18 * cosf(w), 18 * sinf(w), h, v * cosf(w * 2.3f), v * sinf(w * 2.3f)); int ms = 0; a->lauf(200); while (ms < 4000 && hypotf(a->s.x, a->s.y) + a->s.hoch + 50 * hypotf(a->s.vx, a->s.vy) > 12) { a->lauf(50); ms += 50; } a->lauf(1500); if (!a->s.unten && hypotf(a->s.x, a->s.y) < 12) { drauf++; lang = fmaxf(lang, (ms + 200) * .001f); } }
      printf("  Aus %.0f cm fallen gelassen: %d von 24 Mal gefangen, laengstens %.1f s\n", h / 10, drauf, lang); pruef(drauf >= (h < 60 ? 24 : 18), "Ball fangen"); }
    a->s.wirf(0, 0, 0, .9f, 0); a->lauf(1500); pruef(a->s.unten && a->b().zustand == WARTET && !a->b().ball, "Ball faellt hinunter, Platte wartet"); pruef(hypotf(a->kipp[0] - a->b().daten.null[0], a->kipp[1] - a->b().daten.null[1]) < .01f, "danach wieder waagrecht");
    a->lauf(4000); pruef(a->b().zustand == REGELT && hypotf(a->s.x, a->s.y) < 7, "Ball nach dem Herunterfallen wieder aufgelegt");
    a->sag("stopp"); a->lauf(1000); pruef(!a->an && a->b().zustand == AUS, "STOPP");
  }
  { // Bauteile streuen stark: halb so viel Licht muss reichen, zu viel Licht darf keinen falschen Abgleich geben
    printf("\n== Helligkeit der Bauteile\n"); auto licht = std::make_unique<Ortung>(); licht->baue();
    for (float h : {.5f, 1.5f}) { auto a = std::make_unique<Anlage>(*licht); a->s.hell = h; a->abgleich(); a->s.wirf(35, -30, 0, 0, 0); a->sag("start"); a->lauf(5000); printf("  %.1f mal so hell: Ball nach 5 s bei %.1f / %.1f mm\n", h, a->s.x, a->s.y); pruef(a->b().zustand == REGELT && hypotf(a->s.x, a->s.y) < 9, "regelt auch mit anderer Helligkeit"); }
    auto a = std::make_unique<Anlage>(*licht); a->s.hell = 2.5f; a->abgleich(); printf("  2.5 mal so hell: %s\n", a->b().meldung); pruef(a->b().daten.leerDa && !a->b().daten.blattDa, "zu helles Blatt wird nicht uebernommen"); a->sag("start"); pruef(a->b().zustand == AUS, "START bleibt gesperrt"); }
  { // Unsinn und Grenzen
    printf("\n== Unsinnige Befehle\n"); auto licht = std::make_unique<Ortung>(); licht->baue(); auto a = std::make_unique<Anlage>(*licht); a->abgleich(); a->sag("start"); a->lauf(3000);
    for (const char* t : {"", "wert", "wert P", "wert P nan", "wert P inf", "wert X 3", "soll", "soll 1", "soll nan 3", "kreis nan", "kreis -5", "anteil", "anteil Q 1", "mitte X nan", "stoss", "test", "stoss ", "wert P 1e30x", "abc"}) a->sag(t);
    a->lauf(1000); Bild b = a->b(); pruef(b.daten.w.P > 1.09f && b.daten.w.P < 1.11f && b.soll[0] == 0 && b.daten.null[0] == 0, "Unsinn aendert nichts");
    a->groesste = 0; a->sag("wert P 20"); a->sag("wert D 0"); a->lauf(5000); printf("Wild eingestellt: groesster Kippwinkel %.1f Grad\n", a->groesste); pruef(a->groesste <= KIPP_MAX + 1.01f, "Kippwinkel begrenzt"); a->sag("startwerte"); a->lauf(5000); pruef(hypotf(a->s.x, a->s.y) < 8, "faengt sich mit den Startwerten");
    a->sag("null"); b = a->b(); pruef(b.daten.w.P == 0 && b.daten.w.I == 0 && b.daten.w.D == 0, "Alles auf 0"); char z[640]; int n = statusText(z, sizeof z, b, "Ein-Name-mit-siebenundzwanzig-Z-ABCD (Simulation)"); printf("Statustext: %d Zeichen\n", n); pruef(n > 0 && n < 600, "Statustext passt");
    Daten d; d.w.P = NAN; Platte q; q.laden(d); Bild c; q.bild(c); pruef(c.daten.w.P > 1, "kaputte Daten werden nicht geladen"); }
  { // Passt die Zuordnung zur Platine? Von vorne gesehen ist Sensor 1 hinten rechts, 4 hinten links, 13 vorne rechts, 16 vorne links
    Ortung o; o.baue(); const int ecke[4][3] = {{0, 48, 48}, {3, -48, 48}, {12, 48, -48}, {15, -48, -48}};
    for (const int* e : ecke) { float s[16]; o.erwarte(e[1], e[2], 0, s); int k = 0; for (int i = 1; i < 16; i++) if (s[i] > s[k]) k = i; pruef(k == e[0], "Sensor sitzt an der richtigen Ecke"); } }
  { // Servos in die Mitte zum Aufstecken der Hebel: geht ohne Sensorplatine, hoert nach 1 Minute oder mit STOPP auf
    printf("\n== Servos in die Mitte\n"); auto q = std::make_unique<Platte>(); q->start(); Messung m; m.ok = false; float k[2] = {9, 9}; uint32_t t = 5000;
    pruef(!q->takt(m, .005f, t, k), "vorher sind die Servos aus"); q->befehl("mitte X 1"); q->befehl("servomitte"); k[0] = k[1] = 9;
    pruef(q->takt(m, .005f, t += 5, k) && k[0] == 0 && k[1] == 0, "Servos stehen genau in der Mitte");
    pruef(q->takt(m, .005f, t += 55000, k), "nach 55 s noch an"); pruef(!q->takt(m, .005f, t += 6000, k), "nach 61 s wieder aus");
    q->befehl("servomitte"); pruef(q->takt(m, .005f, t += 5, k), "geht noch einmal"); q->befehl("stopp"); pruef(!q->takt(m, .005f, t += 5, k), "STOPP schaltet sie ab"); }
  printf("\n%d Pruefungen gut, %d schlecht\n%s\n", gut, schlecht, schlecht ? "Es gibt Fehler." : "Alles gut."); return schlecht ? 1 : 0;
}
