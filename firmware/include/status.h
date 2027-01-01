// Zustand der Platte als kurzer JSON-Text fuer die Webseite
#pragma once
#include <stdio.h>
#include "platte.h"

inline int statusText(char* z, size_t platz, const Bild& b, const char* name) {
  const Daten& d = b.daten;
  int n = snprintf(z, platz,
    "{\"name\":\"%s\",\"z\":%d,\"ball\":%d,\"w\":[%.6g,%.6g,%.6g],\"an\":[%d,%d,%d],\"s\":[%.4g,%.4g],\"k\":%.4g,\"n\":[%.3g,%.3g],\"leer\":%d,\"blatt\":%d,\"fest\":%d,\"h\":\"%s\",\"nr\":%u,\"t\":\"%s\",\"l\":[",
    name, b.zustand, b.ball, d.w.P, d.w.I, d.w.D, b.an[0], b.an[1], b.an[2], b.soll[0], b.soll[1], b.kreis, d.null[0], d.null[1], d.leerDa, d.blattDa, b.gespeichert, b.hinweis ? b.hinweis : "", (unsigned)b.meldungNr, b.meldung);
  for (int k = 0; k < 16 && n > 0 && n < (int)platz; k++) n += snprintf(z + n, platz - n, "%s%d", k ? "," : "", (int)lrintf(begrenze(b.sensor[k] / LICHT_VOLL * 100, 0, 150)));
  if (n > 0 && n < (int)platz) n += snprintf(z + n, platz - n, "]}");
  return n;
}
