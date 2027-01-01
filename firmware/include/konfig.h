// Einstellungen der Kugelplatte: Pins, Mechanik, Lichtsensoren, Startwerte
#pragma once
#include "wlan.h"                        // Name und Passwort vom WLAN der Platte

#define WLAN_KANAL 11                    // 1, 6 oder 11; mehrere Geraete im Raum auf verschiedene Kanaele legen

// Pins am ESP32-S3, wie auf der Sockelplatine verdrahtet
#define PIN_SENSOREN 8                   // SIG vom CD74HC4067
#define PIN_WAHL_0 4                     // S0 bis S3: welcher der 16 Sensoren
#define PIN_WAHL_1 5
#define PIN_WAHL_2 6
#define PIN_WAHL_3 7
#define PIN_LICHT 10                     // Transistor, der alle 16 IR-LEDs schaltet
#define PIN_SERVO_X 11                   // linker Servo, kippt nach links und rechts
#define PIN_SERVO_Y 12                   // vorderer Servo, kippt nach vorne und hinten

// Servos MG90S. Kippt die Platte im Test falsch herum: Richtung auf -1 stellen
#define SERVO_X_RICHTUNG 1
#define SERVO_Y_RICHTUNG 1
#define SERVO_MITTE_US 1500              // Pulslaenge in der Mitte
#define SERVO_US_PRO_GRAD 10.5f

// Mechanik in mm, wie im 3D-Modell
#define ARM 45.0f                        // Drehpunkt bis zur Stange an der Platte
#define HEBEL 15.0f                      // Servowelle bis zur Stange am Servohebel. An den eigenen Hebeln nachmessen
#define DRAHT 58.0f                      // Laenge der Stange, von Gelenk zu Gelenk
#ifndef KIPP_MAX
#define KIPP_MAX 10.0f                   // weiter kippt die Platte nie, in Grad
#endif
#define PLATTE_RADIUS 75.0f              // runde Scheibe
#define FLUG_ZEIT 0.6f                   // so lange rechnet die Platte weiter, wo der Ball ist, wenn er gerade huepft

// Lichtsensoren: 4 x 4 Paare aus IR-LED und Fototransistor
#define SENSOR_RASTER 32.0f              // Abstand der Paare
#define PAAR_ABSTAND 5.0f                // LED bis Fototransistor im Paar
#define BALL_ABSTAND 18.2f               // Kopf der LEDs bis Unterseite vom Ball, mit 4 mm dicker Scheibe. Bei 3 mm: 17.2f
#define LED_WINKEL 25.0f                 // halber Oeffnungswinkel laut Datenblatt (TSAL4400)
#define SENSOR_WINKEL 30.0f              // halber Oeffnungswinkel laut Datenblatt (TEFT4300)
#define LICHT_SCHWELLE 0.04f             // ab so viel Volt liegt ein Ball auf der Platte
#define LICHT_VOLL 2.9f                  // darueber ist ein Sensor geblendet

// Startwerte des Reglers: Grad pro cm, Grad pro cm und Sekunde, Grad pro cm/s (aus der Simulation)
// Was am Laptop gespeichert wird, geht vor
#define START_WERTE {1.1f, 0.3f, 0.38f}
#define GLAETTUNG 0.020f                 // glaettet Lage und Geschwindigkeit vom Ball, in Sekunden
