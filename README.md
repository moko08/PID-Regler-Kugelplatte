# Kugelplatte

Ein Tischtennisball auf einer runden Glasplatte ohne Rand. Die Platte kippt in zwei Richtungen und hält den Ball in der Mitte. Gedacht für den Unterricht in Regelungstechnik: Man stellt am Laptop den PID-Regler ein und sieht sofort am Ball, was passiert.

![Kugelplatte mit Tischtennisball, leicht gekippt](bilder/Titelbild.png)

> **Stand Januar 2027:** Konstruktion, Platinen und Firmware sind fertig und am Computer geprüft. Gebaut ist noch nichts. Alle Messwerte hier sind gerechnet oder simuliert.

## So funktioniert sie

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="bilder/Regelkreis_dunkel.svg">
  <img src="bilder/Regelkreis_hell.svg" alt="Regelkreis: PID-Regler, Regelstrecke und Lichtsensoren">
</picture>

- Auf der schwarzen Platine unter dem Glas sitzen 16 Paare aus IR-LED und Fototransistor. Sie leuchten nach oben und messen, wie viel Licht der Ball zurückwirft. Daraus rechnet der ESP32 200 Mal pro Sekunde, wo der Ball liegt.
- Für links/rechts (X) und vorne/hinten (Y) läuft je ein PID-Regler, beide mit denselben Werten. Er macht aus dem Abstand zum Ziel einen Kippwinkel, zwei kleine Servos stellen ihn ein.
- Ohne Regler rollt der Ball sofort herunter.
- Die Platte macht ihr eigenes WLAN auf und liefert die Bedienseite selbst aus. Internet oder eine App braucht man nicht.
- **Am Laptop oder iPad:** Regler einstellen, Sprung und Störstoß auslösen, Ball im Kreis rollen lassen, Kurven ansehen, als CSV speichern.
- **Fallen lassen:** Aus etwa 5 cm über der Mitte hüpft der Ball ein paar Mal und wird dann eingefangen. In der Simulation klappt das jedes Mal, aus 10 cm meistens. Werfen geht nicht, dafür fehlt der Rand.

![Dashboard am Laptop](bilder/Dashboard_hell.png)

## Aufbau

Die Platte sitzt auf einem Kreuzgelenk aus vier Skate-Lagern, wie beim Gimbal der [PID-Regler-Drohne](https://github.com/moko08/PID-Regler-Drohne). Die Glasscheibe halten vier Magnete, man kann sie zum Putzen einfach abheben.

| Gelenk | Innenleben |
|---|---|
| ![Gelenk von der Seite](bilder/Gelenk.png) | ![Sockel offen, mit Platine und Servos](bilder/Sockel_innen.png) |

## Loslegen

1. Teile besorgen: [Stückliste](fertigung/Stueckliste.csv). [Platinen bestellen](fertigung/README.md#platinen-bestellen) und [löten](platine/README.md).
2. Drucken: [Fertigung](fertigung/README.md), danach [zusammenbauen](doku/Zusammenbau.md).
3. WLAN-Name und Passwort eintragen, Firmware aufspielen: [Firmware](firmware/README.md).
4. Einmal [einrichten](doku/Einrichten.md): Lichtsensoren abgleichen, Servos prüfen, waagrecht stellen.
5. Ball auflegen und [Regler einstellen](doku/Regler_einstellen.md).

## Ordner

| Ordner | Inhalt |
|---|---|
| `doku/` | Zusammenbau, Einrichten, Regler einstellen |
| `firmware/` | Programm für den ESP32-S3 (PlatformIO) mit der Bedienseite |
| `platine/` | Schaltplan, Bestückungsplan, beide Platinen im EAGLE-Format, Lötanleitung |
| `fertigung/` | Stückliste, Gerber, Druckdateien |
| `mechanik/` | STEP-Datei zum Weiterbearbeiten |
| `pruefung/` | Firmware-Test am PC |
| `bilder/` | Bilder |

## Technik

| | |
|---|---|
| Controller | ESP32-S3-WROOM-1 mit eingebauter Antenne, auf die Sockelplatine gelötet |
| Ball | Tischtennisball 40 mm, weiß oder orange, am besten ohne Aufdruck |
| Platte | Klares Acrylglas oder Glas, 150 mm rund, 4 mm dick, ohne Rand |
| Lichtsensoren | 16x TSAL4400 und TEFT4300 im Raster 32 mm |
| Antrieb | 2 Servos MG90S, kippen die Platte höchstens 10° |
| Gelenk | 4 Skate-Lager 608 |
| Strom | USB-C-Netzteil 5 V, 2 A |
| Regeltakt | 200 Mal pro Sekunde |
| Größe | 150 mm breit, 130 mm hoch ohne Ball |

## Haftung

Nachbau und Benutzung auf eigene Gefahr. Es gibt keine Garantie, dass Anleitung, Dateien und Firmware richtig, vollständig oder für einen bestimmten Zweck geeignet sind. Für Schäden an Personen oder Sachen, die durch den Nachbau oder die Benutzung entstehen, wird keine Haftung übernommen, soweit das gesetzlich zulässig ist.

## Lizenz

[MIT](LICENSE): Alles hier darf man benutzen, verändern und weitergeben, solange der Lizenztext dabei bleibt.
