// Simulierte Platte mit Ball: ersetzt Lichtsensoren und Servos auf einem nackten ESP32-S3 (Umgebung "testboard" in platformio.ini).
// Der Ball rollt, huepft und kann auch hinunterfallen. Reines C++, laeuft auch am PC im Test.
#pragma once
#include "platte.h"

class Simulation {
 public:
  float hell = 1;                        // 1 = Bauteile wie im Datenblatt, 2 = doppelt so viel Licht
  bool da = false; float x = 30, y = -20, hoch = 0, vx = 0, vy = 0, vz = 0;    // Ball in mm und m/s, hoch = Luft unter dem Ball
  bool liegt = true, unten = false; float tischX = .8f, tischY = -.5f;          // liegt = Ball ist im Spiel, unten = heruntergefallen. Der Tisch steht etwas schief, in Grad

  explicit Simulation(const Ortung& modell) : licht(modell) { for (int k = 0; k < 16; k++) { gut[k] = 1 + rausche(.05f); leer[k] = .36f + rausche(.06f); } }
  bool start() { return da = true; }
  void hoere(const char* befehl) { if (!strcmp(befehl, "leer")) leerTakte = 260; if (!strcmp(befehl, "blatt")) blattTakte = 260; if (!strcmp(befehl, "wurf")) wirf(15, -10, 60, .06f, .04f); }    // beim Abgleich den Ball kurz wegnehmen oder das Blatt auflegen
  void wirf(float px, float py, float ph, float wx, float wy) { x = px; y = py; hoch = ph; vx = wx; vy = wy; vz = sx = sy = 0; liegt = true; unten = false; }

  Messung lies() {
    Messung m; if (!da) return m;
    float s[16] = {}, volt = .8f;                        // hellster Sensor in Volt bei Ball und Blatt, aus den Datenblaettern gerechnet. leer = Spiegelung am Glas
    if (blattTakte) { blattTakte--; volt = 1.15f; for (int k = 0; k < 16; k++) s[k] = licht.blatt[k]; }
    else if (leerTakte) leerTakte--;
    else if (liegt && !unten && hoch < 120) licht.erwarte(x, y, hoch, s);
    for (int k = 0; k < 16; k++) { m.s[k] = fminf(hell * (leer[k] + volt * gut[k] * s[k]), 3.1f) + rausche(.004f); if (m.s[k] > LICHT_VOLL) m.geblendet = true; }
    m.ok = true; return m;
  }

  void schritt(const float kipp[2], bool servos, float dt) {                    // Servo, Spiel, nachgiebige Platte, Ball
    if (unten && servos) { if ((weg += dt) > 2) wirf(25, -15, 0, 0, 0); } else weg = 0;      // heruntergefallenen Ball nach 2 Sekunden wieder auflegen
    for (float t = 0; t < dt - 1e-6f; t += .001f) {
      if (++n % 20 == 0 && servos) for (int a = 0; a < 2; a++) { float w = servoWinkel(kipp[a]); if (fabsf(w - ziel[a]) > .8f) ziel[a] = w; }
      float al[2];
      for (int a = 0; a < 2; a++) {
        servo[a] += begrenze((ziel[a] - servo[a]) / .03f, -600, 600) * .001f; lage[a] = begrenze(lage[a], servo[a] - .75f, servo[a] + .75f);
        float soll = (lage[a] / 3 + (a ? tischY : tischX)) * RAD, wn = 113; al[a] = wn * wn * (soll - platte[a]) - wn * om[a];
        om[a] += al[a] * .001f; platte[a] += om[a] * .001f;
      }
      if (!liegt || unten) continue;
      if (hoch <= 0 && vz == 0) { rolle(x, vx, sx, .6f * (9.81f * sinf(platte[0]) - HOEHE * al[0])); rolle(y, vy, sy, .6f * (9.81f * sinf(platte[1]) - HOEHE * al[1])); }       // unter dem Ball rutscht die Platte beim Kippen etwas weg
      else flieg();
      if (x * x + y * y > PLATTE_RADIUS * PLATTE_RADIUS && hoch <= 0) unten = true;
    }
  }
  float kippX() const { return platte[0] / RAD; }

 private:
  static constexpr float RAD = .01745329f, HOEHE = .0849f, SPRUNG = .85f, REIBUNG = .25f;
  const Ortung& licht; float gut[16], leer[16], servo[2] = {}, ziel[2] = {}, lage[2] = {}, platte[2] = {}, om[2] = {}, sx = 0, sy = 0, weg = 0; int leerTakte = 0, blattTakte = 0; uint32_t n = 0, z = 2463534242u;
  static void rolle(float& lage, float& v, float& dreh, float a) {
    float reib = .6f * 9.81f * .004f; v += a * .001f; v -= begrenze(v, -reib * .001f, reib * .001f); lage += v; dreh = v;       // v in m/s, 1 ms: mm
  }
  void flieg() {                         // Ball in der Luft; beim Aufprall gibt die schiefe Platte ihm einen Schubs
    vz -= 9.81f * .001f; x += vx; y += vy; hoch += vz + (x * om[0] + y * om[1]) * .001f;
    if (hoch > 0) return;
    float auf = vz + (x * om[0] + y * om[1]) * .001f + vx * platte[0] + vy * platte[1]; hoch = 0; if (auf >= 0) return;
    prall(vx, sx, platte[0], auf); prall(vy, sy, platte[1], auf); vz -= (1 + SPRUNG) * auf; if (vz < .06f) vz = 0;
  }
  static void prall(float& v, float& dreh, float neigung, float auf) {
    float rutscht = v - dreh, stoss = begrenze(-rutscht * .4f, REIBUNG * (1 + SPRUNG) * auf, -REIBUNG * (1 + SPRUNG) * auf);      // Reibung bringt den Ball ins Rollen
    v += stoss; dreh -= stoss * 1.5f; v += -(1 + SPRUNG) * auf * neigung;
  }
  float rausche(float breite) { float s = 0; for (int i = 0; i < 4; i++) { z ^= z << 13; z ^= z >> 17; z ^= z << 5; s += (int32_t)z / 2147483648.0f; } return s * .866f * breite; }
};
