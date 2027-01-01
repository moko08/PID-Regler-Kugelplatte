# Fertigung

- [`Stueckliste.csv`](Stueckliste.csv): alle Teile, sortiert nach Platinen und Mechanik. Bei der Elektronik steht die Bestellnummer von Mouser dabei, gleichwertige Teile gehen auch
- `3D-Druck/`: alle Druckteile. Die Zahl am Anfang des Dateinamens sagt, wie oft man das Teil braucht
- `gerber/`: je eine ZIP für die zwei Platinen

Anleitung danach: [Zusammenbau](../doku/Zusammenbau.md)

## Drucken

Eingestellt ist alles auf PLA und eine 0,4-mm-Düse. Alle Teile liegen schon richtig herum, **keines braucht Stützen**. Gehäuse und Träger liegen mit der Oberseite auf dem Druckbett, dort werden sie am glattesten.

| Druckplatte | Teile | Farbe | Filament | Zeit am P2S |
|---|---|---|---|---|
| 1 | Gehäuse | Anthrazit | 39 g | 1,9 h |
| 2 | Boden | Anthrazit | 14 g | 0,9 h |
| 3 | Säule, 4 Lagerdeckel, 4 Glashalter | Anthrazit | 24 g | 1,6 h |
| 4 | Träger, Kreuz | Orange | 22 g | 1,4 h |

Zusammen sind das etwa 99 g.

Für den Bambu Lab P2S liegt mit `Kugelplatte_P2S.3mf` ein fertiges Projekt dabei. Bei einem anderen Drucker die STL-Dateien nehmen: 2 Wände, 10 % Füllung, 0,2 mm Schichten. Kreuz und Lagerdeckel mit 0,12 mm Schichten, das Kreuz mit 3 Wänden.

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
- Lötstopplack 0,15 mm breit zwischen den Beinchen von U1 auf der Sensorplatine
- Kupfer bis 0,18 mm an die zwei Führungslöcher der USB-C-Buchse

Löten von Hand: [Platinen](../platine/README.md)
