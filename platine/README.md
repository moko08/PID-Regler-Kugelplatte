# Platinen

Zwei schwarze Platinen, je 2 Lagen und 1,6 mm dick. Stand: gezeichnet und am Computer geprüft, noch nicht gebaut.

- **Sensorplatine**, 150 mm rund, direkt unter dem Glas: oben die 16 Lichtsensoren, unten alles andere.
- **Sockelplatine**, 71 x 59 mm, im Sockel: trägt den ESP32-S3, den Spannungsregler, die USB-C-Buchse und die Stecker für die Servos.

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

1. Zuerst die USB-C-Buchse J2. Ihre Beinchen stehen am engsten: Flussmittel nehmen und mit der Lupe auf Brücken prüfen.
2. Das Modul U1 so auflegen, dass seine Antenne über der Aussparung liegt. Eine Ecke anlöten, ausrichten, die gegenüberliegende Ecke anlöten, dann die Reihen. Die Fläche unter dem Modul muss man nicht löten, laut Datenblatt geht es auch ohne.
3. Spannungsregler U2, dann die Widerstände und die kleinen Kondensatoren.
4. Die Taster S1 (RESET) und S2 (BOOT). Sie gehen in jeder Richtung, in der sie in die Löcher passen.
5. J3 und J4 sind **liegende** Stiftleisten, die Stifte zeigen von der Platine weg. Stehende passen nicht, darüber ist zu wenig Platz.
6. Wannenstecker J1, Einkerbung wie im Aufdruck.
7. Zuletzt Elko C1, **Minusstreifen auf die Seite ohne Plus-Zeichen.**

Vor dem ersten Einschalten mit dem Multimeter prüfen, dass 5 V und 3,3 V keinen Kurzschluss nach GND haben.

## Strom

- USB-C-Netzteil mit 5 V und mindestens 2 A an der Buchse hinten am Sockel. Über dieselbe Buchse spielt man auch die Firmware auf.
- Der Spannungsregler U2 macht aus den 5 V die 3,3 V für den ESP32 und die Lichtsensoren.
- Ein Anschluss am Computer reicht zum Aufspielen. Zum Regeln das Netzteil nehmen, die Servos brauchen kurzzeitig mehr Strom.

## Flachbandkabel (J1 auf beiden Platinen)

| Pin | Signal | Pin | Signal |
|---|---|---|---|
| 1 | 5 V | 2 | LED_EIN (GPIO 10) |
| 3 | GND | 4 | SIG, Messwert (GPIO 8) |
| 5 | GND | 6 | 3,3 V |
| 7 | S0 (GPIO 4) | 8 | S1 (GPIO 5) |
| 9 | S2 (GPIO 6) | 10 | S3 (GPIO 7) |

Servo X hängt an GPIO 11, Servo Y an GPIO 12.

## So messen die Sensoren

Immer zwei LEDs hängen hintereinander mit 120 Ω an 5 V, das sind etwa 19 mA. Q17 schaltet alle zusammen ein und aus. Der ESP32 misst jeden Fototransistor einmal mit und einmal ohne LED-Licht und nimmt den Unterschied. So stören Lampen und Tageslicht kaum. Mit Bauteilen wie im Datenblatt kommen bei einem Ball etwa 1,2 V und beim weißen Blatt etwa 1,5 V an, messen kann der ESP32 bis etwa 3 V. Der Umschalter U1 legt die 16 Fototransistoren nacheinander auf einen Messeingang.

## Quellen

Anschlüsse und Werte aus den Datenblättern: [TEFT4300](https://www.vishay.com/docs/81549/teft4300.pdf), [TSAL4400](https://www.vishay.com/docs/81006/tsal4400.pdf), [CD74HC4067](https://www.ti.com/lit/ds/symlink/cd74hc4067.pdf), [SI2302DDS](https://www.vishay.com/docs/63653/si2302dds.pdf), [ESP32-S3-WROOM-1](https://www.espressif.com/sites/default/files/documentation/esp32-s3-wroom-1_wroom-1u_datasheet_en.pdf), [AP2112](https://www.diodes.com/assets/Datasheets/AP2112.pdf). Schaltung, Bibliothek und Platinen sind selbst gezeichnet.
