# Firmware

Programm für den ESP32-S3, geschrieben für PlatformIO in VS Code.

## Vorher einstellen

In `include/` die Datei `wlan_privat.beispiel.h` kopieren und in `wlan_privat.h` umbenennen. Dort den Namen und das Passwort für das WLAN der Platte eintragen. git lädt diese Datei nicht hoch.

Ohne `wlan_privat.h` läuft die Firmware auch, dann aber mit dem Platzhalter-Passwort. Beim Bauen kommt dazu eine Warnung.

## Aufspielen

1. In VS Code: PlatformIO > Open Project > diesen Ordner `firmware` wählen.
2. Die USB-C-Buchse am Sockel mit dem Computer verbinden. Am DevKit selbst nichts anstecken.
3. In VS Code unten auf den Pfeil (Upload) klicken.
4. Findet der Computer das Board beim ersten Mal nicht: am DevKit BOOT gedrückt halten, kurz RESET drücken, BOOT loslassen und noch einmal hochladen. Danach einmal RESET drücken. Deshalb das erste Aufspielen vor dem Zuschrauben machen.

### Ohne Platte ausprobieren

Auf einem normalen ESP32-S3-Board ohne Bauteile läuft die Umgebung `testboard`: In VS Code unten von `env:kugelplatte` auf `env:testboard` umstellen, Board am Anschluss „UART“ anstecken, Upload. Ball, Lichtsensoren und Servos sind dann simuliert, die bunte Lampe am Board bleibt aus. Auf der Seite steht hinter dem Namen „(Simulation)“, und es gibt zusätzlich den Knopf „Ball fallen lassen“. Die Kurven sind nur gerechnet.

Den Abgleich unter „Einrichten“ muss man auch hier einmal machen, sonst geht START nicht. Das weiße Blatt ist dabei auch simuliert.

## Verbinden

- Mit dem WLAN der Platte verbinden. Es heißt wie in `wlan_privat.h` eingetragen, dahinter stehen 4 Zeichen der Chip-Nummer.
- Am Laptop oder iPad im Browser `http://192.168.4.1` öffnen.
- Meldet das Gerät „kein Internet“: trotzdem verbunden bleiben.

## Bedienen

- Zuerst einmal [einrichten](../doku/Einrichten.md).
- **START** schaltet die Servos ein. Die Platte stellt sich waagrecht und wartet, bis ein Ball da ist.
- In das Bild der Platte tippen: Der Ball rollt dorthin. „Kreis fahren“ lässt ihn im Kreis rollen, „Mitte“ holt ihn zurück.
- „Sprung auf 30 mm“ und „Störstoß“ zeigen, wie gut die Regler eingestellt sind: [Regler einstellen](../doku/Regler_einstellen.md).
- Alle Reglerwerte gelten sofort. „Speichern“ behält sie nach dem Ausschalten.
- „Anhalten“ friert die Kurven ein, „CSV speichern“ speichert die Messung für Excel oder Mathcad.
- **STOPP** schaltet die Servos ab.
- Oben rechts lässt sich die Seite auf „Dunkel“ stellen. Der Browser merkt sich das.

## Meldungen

Über „Serial Monitor“ kommt alle 2 Sekunden eine Zeile mit der Lage vom Ball, dem Regeltakt und was zum Starten noch fehlt.

## Dateien

- `include/konfig.h`: Pins, Maße, Startwerte
- `include/wlan.h`: Platzhalter für das WLAN, eigene Daten in `include/wlan_privat.h`
- `include/regler.h`: PID-Regler und Umrechnung auf den Servohebel
- `include/platte.h`: Ablauf, Befehle, Abgleich
- `include/ortung.h`: rechnet aus den 16 Lichtsensoren, wo der Ball ist
- `include/sensor.h`: liest die Lichtsensoren aus
- `include/simulation.h`: gerechnete Platte mit Ball für das Testboard
- `include/status.h`: was die Platte an den Laptop meldet
- `src/main.cpp`: WLAN, Webserver, Servos, Speichern
- `seiten/laptop.html`: die Bedienseite
