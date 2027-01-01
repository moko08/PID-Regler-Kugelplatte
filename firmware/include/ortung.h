// Wo liegt der Ball? Die Lichtsensoren sehen, wie viel IR-Licht der weisse Ball zurueckwirft.
// Beim Einschalten rechnet ein einfaches Lichtmodell aus, was die 16 Sensoren an jeder Stelle sehen muessten.
// Danach wird 200 Mal pro Sekunde die Stelle gesucht, die am besten zur Messung passt.
#pragma once
#include <math.h>
#include "konfig.h"

class Ortung {
 public:
  float x = 0, y = 0;                    // Lage vom Ball in mm, Mitte = 0
  bool da = false;                       // Ball erkannt
  float blatt[16];                       // was die Sensoren bei einem weissen Blatt auf der Platte sehen muessten (groesster Wert = 1)

  explicit Ortung(float led = LED_WINKEL, float sensor = SENSOR_WINKEL, float abstand = BALL_ABSTAND) : hoehe(abstand) {
    float nl = logf(.5f) / logf(cosf(led * RAD)), ns = logf(.5f) / logf(cosf(sensor * RAD));
    for (int k = 0; k <= FEIN; k++) { keuleLed[k] = powf((float)k / FEIN, nl); keuleSensor[k] = powf((float)k / FEIN, ns); }
  }

  void baue() {                          // dauert am ESP32-S3 etwa eine Sekunde
    float groesstes = 0;
    for (int j = 0; j < N; j++) for (int i = 0; i < N; i++) { float* t = tafel[j][i]; ball(i * SCHRITT - RAND, j * SCHRITT - RAND, 0, t); for (int k = 0; k < 16; k++) if (t[k] > groesstes) groesstes = t[k]; }
    for (int j = 0; j < N; j++) for (int i = 0; i < N; i++) { float q = 0; for (float& v : tafel[j][i]) { v /= groesstes; q += v * v; } quadrat[j][i] = q; }
    normal = 1 / groesstes; for (float& v : blatt) v = 0;
    for (float py = -69; py < 70; py += 6) for (float px = -69; px < 70; px += 6) if (px * px + py * py < PLATTE_RADIUS * PLATTE_RADIUS) fleck(px, py, hoehe, 0, 0, -1, 1, blatt);
    groesstes = 0; for (float v : blatt) if (v > groesstes) groesstes = v;
    for (float& v : blatt) v /= groesstes;
  }

  void erwarte(float px, float py, float hoch, float s[16]) const { ball(px, py, hoch, s); for (int k = 0; k < 16; k++) s[k] *= normal; }      // Modellwerte fuer einen Ball irgendwo, auch in der Luft

  bool finde(const float s[16]) {        // s: Messwerte in Volt, schon ohne Umgebungslicht
    float groesster = 0; for (int k = 0; k < 16; k++) if (s[k] > groesster) groesster = s[k];
    if (groesster >= LICHT_SCHWELLE && ((da && suche(s, false)) || suche(s, true))) { fehlt = 0; da = true; return true; }
    if (++fehlt > 20) { fehlt = 20; da = false; }          // erst nach 0,1 s gilt der Ball als weg
    return false;
  }

 private:
  static constexpr int N = 31, FEIN = 256; static constexpr float RAND = 60, SCHRITT = 4, RAD = .01745329f, RADIUS = 20;
  float hoehe, normal = 1, staerke = 1, keuleLed[FEIN + 1], keuleSensor[FEIN + 1], tafel[N][N][16], quadrat[N][N]; int fehlt = 0;

  // frei = true: auch die Helligkeit vom Ball ist unbekannt. Sonst gilt die vom letzten Mal, das ist genauer
  bool suche(const float s[16], bool frei) {
    float ss = 0; for (int k = 0; k < 16; k++) ss += s[k] * s[k];
    // 1. grob: alle Stellen der Tafel durchprobieren
    float bester = 1e9f, hell = staerke, px = x, py = y; int bi = 0, bj = 0;
    for (int j = 0; j < N; j++) for (int i = 0; i < N; i++) {
      const float* t = tafel[j][i]; float ts = 0; for (int k = 0; k < 16; k++) ts += t[k] * s[k];
      float dx = i * SCHRITT - RAND - x, dy = j * SCHRITT - RAND - y, fehler = frei ? -ts * ts / quadrat[j][i] : hell * (hell * quadrat[j][i] - 2 * ts) + 1e-7f * ss * (dx * dx + dy * dy);
      if (fehler < bester) { bester = fehler; bi = i; bj = j; }
    }
    float gx = bi * SCHRITT - RAND, gy = bj * SCHRITT - RAND;
    if (frei) { const float* t = tafel[bj][bi]; float ts = 0; for (int k = 0; k < 16; k++) ts += t[k] * s[k]; hell = ts / quadrat[bj][bi]; }
    if (frei || fabsf(gx - px) + fabsf(gy - py) > 7) { px = gx; py = gy; }
    // 2. fein: in drei Schritten dorthin, wo Modell und Messung am besten zusammenpassen
    float a = hell, f[16], fx[16], fy[16];
    for (int n = 0; n < 3; n++) {
      nachschlagen(px, py, f, fx, fy);
      float xx = 0, xy = 0, yy = 0, xa = 0, ya = 0, aa = 1, ex = 0, ey = 0, ea = hell - a;
      for (int k = 0; k < 16; k++) { float e = s[k] - a * f[k], u = a * fx[k], v = a * fy[k]; xx += u * u; xy += u * v; yy += v * v; xa += u * f[k]; ya += v * f[k]; aa += f[k] * f[k]; ex += u * e; ey += v * e; ea += f[k] * e; }
      float klein = 1e-6f * hell * hell; xx += klein; yy += klein;
      float m1 = xx - xa * xa / aa, m2 = xy - xa * ya / aa, m3 = yy - ya * ya / aa, r1 = ex - xa * ea / aa, r2 = ey - ya * ea / aa, det = m1 * m3 - m2 * m2;
      if (det < 1e-18f) break;
      float dx = (r1 * m3 - r2 * m2) / det, dy = (r2 * m1 - r1 * m2) / det, weit = sqrtf(dx * dx + dy * dy), q = weit > 4 ? 4 / weit : 1;
      a += (ea - xa * dx - ya * dy) / aa; px = klemme(px + q * dx); py = klemme(py + q * dy);
    }
    float rest = 0; nachschlagen(px, py, f, fx, fy); for (int k = 0; k < 16; k++) { float e = s[k] - a * f[k]; rest += e * e; }
    if (rest > .1f * ss) return false;                       // sieht nicht nach Ball aus, zum Beispiel eine Hand oder das Blatt
    x = px; y = py; staerke = frei ? a : hell + .05f * (a - hell); return true;
  }

  static float klemme(float v) { return v < -58 ? -58 : v > 58 ? 58 : v; }
  static float aus(const float* t, float c) { if (c <= 0) return 0; float q = c * FEIN; int k = (int)q; return k >= FEIN ? t[FEIN] : t[k] + (q - k) * (t[k + 1] - t[k]); }

  // Ein Stueck weisse Flaeche bei (px, py, pz) mit Richtung (nx, ny, nz): Licht von allen 16 LEDs hin, zu jedem Sensor zurueck
  void fleck(float px, float py, float pz, float nx, float ny, float nz, float flaeche, float s[16]) const {
    float hell = 0;
    for (int k = 0; k < 16; k++) hell += strahl(px - sx(k) - PAAR_ABSTAND / 2, py - sy(k), pz, nx, ny, nz, keuleLed);
    hell *= flaeche;
    for (int k = 0; k < 16; k++) s[k] += hell * strahl(px - sx(k) + PAAR_ABSTAND / 2, py - sy(k), pz, nx, ny, nz, keuleSensor);
  }
  static float strahl(float dx, float dy, float dz, float nx, float ny, float nz, const float* keule) {
    float c = -(dx * nx + dy * ny + dz * nz); if (c <= 0) return 0;
    float r2 = dx * dx + dy * dy + dz * dz, r = 1 / sqrtf(r2); return aus(keule, dz * r) * c * r / r2;
  }
  void ball(float bx, float by, float hoch, float s[16]) const {       // untere Haelfte der Kugel in 7 x 14 Flecken
    for (int k = 0; k < 16; k++) s[k] = 0;
    for (int a = 0; a < 7; a++) for (int b = 0; b < 14; b++) {
      float r = (a + .5f) / 7 * .97f, w = (b + .5f) / 14 * 6.2831853f, ux = r * cosf(w), uy = r * sinf(w), uz = -sqrtf(1 - r * r);
      fleck(bx + RADIUS * ux, by + RADIUS * uy, hoehe + hoch + RADIUS + RADIUS * uz, ux, uy, uz, r / -uz, s);
    }
  }
  // Mitte vom Paar k, von vorne gesehen (die Kabel sind hinten): D1/Q1 sitzt hinten rechts, D16/Q16 vorne links. Die LED ist rechts vom Fototransistor
  static float sx(int k) { return (1.5f - k % 4) * SENSOR_RASTER; }
  static float sy(int k) { return (1.5f - k / 4) * SENSOR_RASTER; }

  // Werte und Steigung zwischen den Tafelpunkten, mit glatten Kurven verbunden
  static void gewicht(float t, float g[4], float h[4]) {
    float t2 = t * t, t3 = t2 * t;
    g[0] = -.5f * t + t2 - .5f * t3; g[1] = 1 - 2.5f * t2 + 1.5f * t3; g[2] = .5f * t + 2 * t2 - 1.5f * t3; g[3] = -.5f * t2 + .5f * t3;
    h[0] = (-.5f + 2 * t - 1.5f * t2) / SCHRITT; h[1] = (-5 * t + 4.5f * t2) / SCHRITT; h[2] = (.5f + 4 * t - 4.5f * t2) / SCHRITT; h[3] = (-t + 1.5f * t2) / SCHRITT;
  }
  void nachschlagen(float px, float py, float f[16], float fx[16], float fy[16]) const {
    float qx = begrenzt((px + RAND) / SCHRITT), qy = begrenzt((py + RAND) / SCHRITT); int i = (int)qx, j = (int)qy; float gx[4], hx[4], gy[4], hy[4];
    gewicht(qx - i, gx, hx); gewicht(qy - j, gy, hy);
    for (int k = 0; k < 16; k++) f[k] = fx[k] = fy[k] = 0;
    for (int b = 0; b < 4; b++) for (int a = 0; a < 4; a++) { const float* t = tafel[j - 1 + b][i - 1 + a]; float w = gx[a] * gy[b], u = hx[a] * gy[b], v = gx[a] * hy[b]; for (int k = 0; k < 16; k++) { f[k] += w * t[k]; fx[k] += u * t[k]; fy[k] += v * t[k]; } }
  }
  static float begrenzt(float q) { return q < 1 ? 1 : q > N - 2.001f ? N - 2.001f : q; }
};
