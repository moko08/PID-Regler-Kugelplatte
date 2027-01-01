// PID-Regler fuer eine Richtung: aus dem Abstand zum Ziel wird der Kippwinkel der Platte. Es gibt ihn zweimal, fuer X und Y.
#pragma once
#include <math.h>
#include "konfig.h"

struct Werte { float P, I, D; };         // Grad pro cm, Grad pro cm und s, Grad pro cm/s

inline float begrenze(float x, float von, float bis) { return x < von ? von : x > bis ? bis : x; }

// Verfolgt den Ball in einer Richtung: glaettet die Messung und merkt sich, wie schnell er ist. Ist er kurz in der Luft, rechnet die Spur seinen Weg weiter
class Spur {
 public:
  float x = 0, v = 0;                    // mm und mm/s
  void neu() { n = 0; }
  void weiter(float dt) { x += v * dt; if (n > 6) n = 6; }                          // Ball nicht zu sehen
  void messung(float m, float dt) {
    if (n == 0) { x = m; v = 0; n = 1; return; }
    float ende = expf(-dt / GLAETTUNG), a = 2 * (2 * n + 1.f) / ((n + 1) * (n + 2)), b = 6.f / ((n + 1) * (n + 2));       // am Anfang schnell lernen, dann glaetten
    a = fmaxf(a, 1 - ende * ende); b = fmaxf(b, (1 - ende) * (1 - ende)); if (n == 1) { a = 1; b = 1; }
    x += v * dt; float fehler = m - x; x += a * fehler; v += b * fehler / dt; if (n < 1000) n++;
  }

 private:
  int n = 0;
};

class LageRegler {
 public:
  float p = 0, i = 0, d = 0;             // die drei Anteile in Grad, fuer die Anzeige

  void ohneI() { i = 0; }
  void verschiebeI(float grad) { i = begrenze(i + grad, -I_MAX, I_MAX); }

  // Lage in mm, Tempo in mm/s. sicher = der Ball ist gerade zu sehen
  float rechne(float soll, float ist, float tempo, bool sicher, float dt, const Werte& w, const bool an[3]) {
    float fehler = (soll - ist) * .1f;   // cm
    p = an[0] ? w.P * fehler : 0;
    d = an[2] ? -w.D * tempo * .1f : 0;  // bremst den Ball, bevor er am Ziel vorbeirollt
    if (!an[1]) i = 0;
    float u = p + i + d;
    if (an[1] && sicher && (fabsf(u) < KIPP_MAX || u * fehler < 0)) i = begrenze(i + w.I * fehler * dt, -I_MAX, I_MAX);    // am Anschlag nicht weiter aufsummieren
    return begrenze(u, -KIPP_MAX, KIPP_MAX);
  }

 private:
  static constexpr float I_MAX = 4;
};

// Kippwinkel der Platte -> Winkel vom Servohebel. Die Platte haengt ueber eine Stange am Hebel, etwa 3:1 uebersetzt.
inline float servoWinkel(float kipp) {   // Grad; positiv = die Seite mit der Stange geht nach unten
  const float RAD = .01745329f;
  float x = ARM * cosf(kipp * RAD) - (ARM - HEBEL), z = DRAHT - ARM * sinf(kipp * RAD), q = x * x + z * z, l = sqrtf(q);
  return -(atan2f(z, x) - acosf(begrenze((HEBEL * HEBEL + q - DRAHT * DRAHT) / (2 * HEBEL * l), -1, 1))) / RAD;
}
