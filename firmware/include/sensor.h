// Lichtsensoren: 16 Fototransistoren ueber einen CD74HC4067 am Analogeingang. Gemessen wird mit und ohne IR-LEDs, der Unterschied ist das Licht vom Ball.
#pragma once
#include <Arduino.h>
#include "platte.h"

class Sensor {
 public:
  bool da = false;

  bool start() {
    for (int p : {PIN_WAHL_0, PIN_WAHL_1, PIN_WAHL_2, PIN_WAHL_3, PIN_LICHT}) { pinMode(p, OUTPUT); digitalWrite(p, LOW); }
    analogSetPinAttenuation(PIN_SENSOREN, ADC_11db); analogReadMilliVolts(PIN_SENSOREN);
    delay(20); Messung m = lies(); return da = m.ok;
  }
  Messung lies() {                       // dauert etwa 2 ms
    Messung m; float hell[16], dunkel[16];
    digitalWrite(PIN_LICHT, HIGH); delayMicroseconds(400); alle(hell);
    digitalWrite(PIN_LICHT, LOW);  delayMicroseconds(400); alle(dunkel);
    float unterschied = 0;
    for (int k = 0; k < 16; k++) { m.s[k] = hell[k] - dunkel[k]; unterschied += m.s[k]; if (hell[k] > LICHT_VOLL) voll[k] = 40; else if (voll[k]) voll[k]--; if (voll[k]) m.geblendet = true; }
    stumm = unterschied < .03f ? min(stumm + 1, 1000) : 0;       // auch die leere Platte wirft etwas Licht zurueck. Kommt gar nichts, fehlt die Platine oder die LEDs sind aus
    da = m.ok = stumm < 100; return m;
  }

 private:
  uint8_t voll[16] = {}; int stumm = 0;
  static void alle(float w[16]) {
    for (int k = 0; k < 16; k++) {
      digitalWrite(PIN_WAHL_0, k & 1); digitalWrite(PIN_WAHL_1, k >> 1 & 1); digitalWrite(PIN_WAHL_2, k >> 2 & 1); digitalWrite(PIN_WAHL_3, k >> 3 & 1);
      delayMicroseconds(4); w[k] = analogReadMilliVolts(PIN_SENSOREN) * .001f;
    }
  }
};
