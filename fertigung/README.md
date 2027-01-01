# Fertigung

- [`Stueckliste.csv`](Stueckliste.csv): alle Teile, sortiert nach Platinen und Mechanik
- `3D-Druck/`: alle Druckteile. Die Zahl am Anfang des Dateinamens sagt, wie oft man das Teil braucht
- `gerber/`: je eine ZIP für die zwei Platinen

Anleitung danach: [Zusammenbau](../doku/Zusammenbau.md)

## Drucken

Eingestellt ist alles auf PLA und eine 0,4-mm-Düse. Alle Teile liegen schon richtig herum, **keines braucht Stützen**. Gehäuse und Träger liegen mit der Oberseite auf dem Druckbett, dort werden sie am glattesten.

| Druckplatte | Teile | Farbe | Filament | Zeit am P2S |
|---|---|---|---|---|
| 1 | Gehäuse | Anthrazit | 74 g | 2,7 h |
| 2 | Boden | Anthrazit | 43 g | 1,4 h |
| 3 | Säule, 4 Lagerdeckel, 4 Glashalter | Anthrazit | 38 g | 2,0 h |
| 4 | Träger, Kreuz | Orange | 29 g | 1,6 h |

Für den Bambu Lab P2S liegt mit `Kugelplatte_P2S.3mf` ein fertiges Projekt dabei. Bei einem anderen Drucker die STL-Dateien nehmen: 3 Wände, 15 % Füllung, 0,2 mm Schichten.

## Platinen bestellen

[`gerber/Sensorplatine_Gerber.zip`](gerber/Sensorplatine_Gerber.zip) und [`gerber/Sockelplatine_Gerber.zip`](gerber/Sockelplatine_Gerber.zip) einzeln beim Leiterplattenhersteller der Wahl hochladen. Die ZIPs enthalten Gerber-Daten (RS-274X) und Excellon-Bohrdateien. Bestellt wurde damit noch nicht, also die Vorschau des Herstellers prüfen.

| Einstellung | Sensorplatine | Sockelplatine |
|---|---|---|
| Lagen | 2 | 2 |
| Größe | 150 mm rund | 71 x 59 mm |
| Dicke | 1,6 mm | 1,6 mm |
| Farbe | schwarz mit weißer Schrift | schwarz mit weißer Schrift |
| Oberfläche | beliebig, z. B. HASL | beliebig, z. B. HASL |

Die Sensorplatine sieht man durch das Glas, deshalb unbedingt schwarz nehmen. Manche Hersteller drucken eine eigene Nummer auf die Platine. Wenn man das abwählen kann, abwählen (bei JLCPCB: „Mark on PCB“ auf „Remove Mark“).

Das muss der Hersteller mindestens können:

- Bahnbreite 0,2 mm, Abstand 0,2 mm
- Bohrung 0,3 mm, Via außen 0,7 mm
- Kupfer bis 0,18 mm an die zwei Führungslöcher der USB-C-Buchse

Löten von Hand: [Platinen](../platine/README.md)
