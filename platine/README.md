# Platinen

Zwei schwarze Platinen, je 2 Lagen und 1,6 mm dick. Stand: gezeichnet und am Computer geprüft, noch nicht gebaut.

- **Sensorplatine**, 150 mm rund, direkt unter dem Glas: oben die 16 Lichtsensoren, unten alles andere.
- **Sockelplatine**, 71 x 59 mm, im Sockel: trägt das ESP32-S3-DevKit, die USB-C-Buchse und die Stecker für die Servos.

![Sensorplatine von oben](../bilder/Platte_von_oben.png)

| Datei | Inhalt |
|---|---|
| [`Schaltplan.pdf`](Schaltplan.pdf) | Schaltplan, 1 Seite je Platine |
| [`Bestueckungsplan.pdf`](Bestueckungsplan.pdf) | Lage aller Teile |
| Interaktive Bestückungsliste: [Sensorplatine](https://moko08.github.io/PID-Regler-Kugelplatte/platine/Bestueckung_interaktiv_Sensorplatine.html), [Sockelplatine](https://moko08.github.io/PID-Regler-Kugelplatte/platine/Bestueckung_interaktiv_Sockelplatine.html) | Bestückungsliste mit Platinenansicht zum Abhaken, öffnet direkt im Browser. Dateien: [`Bestueckung_interaktiv_Sensorplatine.html`](Bestueckung_interaktiv_Sensorplatine.html), [`Bestueckung_interaktiv_Sockelplatine.html`](Bestueckung_interaktiv_Sockelplatine.html) |
| `Sensorplatine.sch`, `.brd`, `.lbr` | Schaltplan, Platine und Bibliothek im EAGLE-Format |
| `Sockelplatine.sch`, `.brd`, `.lbr` | dasselbe für die Sockelplatine |

Bestellen: [Fertigung](../fertigung/README.md#platinen-bestellen)

Beim Löten hilft die interaktive Bestückungsliste ([Sensorplatine](https://moko08.github.io/PID-Regler-Kugelplatte/platine/Bestueckung_interaktiv_Sensorplatine.html), [Sockelplatine](https://moko08.github.io/PID-Regler-Kugelplatte/platine/Bestueckung_interaktiv_Sockelplatine.html)): Zeile antippen, dann ist die Lage auf der Platine markiert und Pin 1 hervorgehoben. Pin 1 ist bei den LEDs und Fototransistoren das lange Bein, bei den Elkos Plus. Die Häkchen bleiben nur im eigenen Browser gespeichert.

## Sensorplatine löten

1. Zuerst auf der Unterseite U1 (Punkt = Pin 1). Seine Beinchen stehen eng: Flussmittel auftragen, zwei gegenüberliegende Ecken anlöten, ausrichten, dann mit wenig Zinn die Reihen entlangfahren. Brücken mit Entlötlitze wegnehmen und alles mit der Lupe prüfen. Danach Q17, die Widerstände und C1.
2. Wannenstecker J1 von unten einsetzen, die Einkerbung wie im Aufdruck. Pin 1 ist das eckige Lötauge.
3. Elko C2 von unten, **Minusstreifen auf die Seite ohne Plus-Zeichen.**
4. Zuletzt oben die LEDs und Fototransistoren. Die hellen sind die LEDs (D), die schwarzen die Fototransistoren (Q). **Bei beiden kommt das lange Bein zum Punkt.**
5. Alle bis zum Bund einstecken und gerade ausrichten, damit die Köpfe gleich hoch stehen. Am besten erst ein Bein löten, ausrichten, dann das zweite.
6. Die Beinchen unten auf höchstens 2 mm kürzen, sonst stehen sie am Träger an.

## Sockelplatine löten

1. Zuerst die USB-C-Buchse J2, dann R1 bis R4 und C2.
2. Zwei Buchsenleisten 1x22 für das DevKit. Auf der Seite der USB-C-Buchse gibt es eine Lochreihe, gegenüber zwei nebeneinander: Die nehmen, in die das eigene DevKit passt (22,9 oder 25,4 mm Abstand). Am einfachsten das DevKit zum Löten in die Leisten stecken.
3. J3 und J4 sind **liegende** Stiftleisten, die Stifte zeigen von der Platine weg. Stehende passen nicht, darüber ist zu wenig Platz.
4. Wannenstecker J1, Einkerbung wie im Aufdruck.
5. Elko C1, **Minusstreifen auf die Seite ohne Plus-Zeichen.**
6. DevKit so aufstecken, dass seine USB-Buchsen auf der Seite mit dem Aufdruck „USB“ sind und die Antenne bei „ANTENNE“.

Vor dem ersten Einschalten mit dem Multimeter prüfen, dass 5 V und 3,3 V keinen Kurzschluss nach GND haben.

## Strom

- USB-C-Netzteil mit 5 V und mindestens 2 A an der Buchse hinten am Sockel. Über dieselbe Buchse spielt man auch die Firmware auf.
- **Nie gleichzeitig ein zweites USB-Kabel am DevKit anstecken.**
- Ein Anschluss am Computer reicht zum Aufspielen. Zum Regeln das Netzteil nehmen, die Servos brauchen kurzzeitig mehr Strom.

## Flachbandkabel (J1 auf beiden Platinen)

| Pin | Signal | Pin | Signal |
|---|---|---|---|
| 1 | 5 V | 2 | LED_EIN (GPIO 10) |
| 3 | GND | 4 | SIG, Messwert (GPIO 1) |
| 5 | GND | 6 | 3,3 V |
| 7 | S0 (GPIO 4) | 8 | S1 (GPIO 5) |
| 9 | S2 (GPIO 6) | 10 | S3 (GPIO 7) |

Servo X hängt an GPIO 11, Servo Y an GPIO 12.

## So messen die Sensoren

Immer zwei LEDs hängen hintereinander mit 120 Ω an 5 V, das sind etwa 19 mA. Q17 schaltet alle zusammen ein und aus. Der ESP32 misst jeden Fototransistor einmal mit und einmal ohne LED-Licht und nimmt den Unterschied. So stören Lampen und Tageslicht kaum. Mit Bauteilen wie im Datenblatt kommen bei einem Ball etwa 1,2 V und beim weißen Blatt etwa 1,5 V an, messen kann der ESP32 bis etwa 3 V. Der Umschalter U1 legt die 16 Fototransistoren nacheinander auf einen Messeingang.

## Quellen

Anschlüsse und Werte aus den Datenblättern: [TEFT4300](https://www.vishay.com/docs/81549/teft4300.pdf), [TSAL4400](https://www.vishay.com/docs/81006/tsal4400.pdf), [CD74HC4067](https://www.ti.com/lit/ds/symlink/cd74hc4067.pdf), [SI2302DDS](https://www.vishay.com/docs/63653/si2302dds.pdf). Schaltung, Bibliothek und Platinen sind selbst gezeichnet.
