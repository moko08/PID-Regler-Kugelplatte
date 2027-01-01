// WLAN der Platte: Sie macht ihr eigenes Netz auf, Laptop, iPad und Handy verbinden sich damit.
// Hier stehen nur Platzhalter. Eigene Daten kommen in die Datei wlan_privat.h, die git nicht hochlaedt:
//   wlan_privat.beispiel.h kopieren, in wlan_privat.h umbenennen, Name und Passwort eintragen.
#pragma once
#if __has_include("wlan_privat.h")
#include "wlan_privat.h"
#else
#define GERAET_NAME   "Kugelplatte"      // Platzhalter
#define WLAN_PASSWORT "bitte-aendern"    // Platzhalter
#ifdef ARDUINO
#warning "Das WLAN hat noch das Platzhalter-Passwort. Eigene Daten in include/wlan_privat.h eintragen."
#endif
#endif
static_assert(sizeof(WLAN_PASSWORT) - 1 >= 8, "WLAN_PASSWORT braucht mindestens 8 Zeichen");
static_assert(sizeof(GERAET_NAME) - 1 <= 27, "GERAET_NAME darf hoechstens 27 Zeichen haben");
