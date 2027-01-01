# Einrichten

Das macht man einmal nach dem Zusammenbau. Die Platte merkt sich alles, auch ohne Strom.

Mit dem WLAN der Platte verbinden, `http://192.168.4.1` öffnen und „Einrichten“ aufklappen. Hinten ist die Seite mit dem USB-Anschluss, links und rechts gelten von vorne gesehen, so wie man die Schrift auf der Platine liest.

1. **Leere Platte merken:** Ball wegnehmen, nichts über die Platte halten, Knopf drücken.
2. **Weißes Blatt merken:** Ein weißes Blatt Papier flach auf die ganze Platte legen, Knopf drücken. Danach sind alle 16 Sensoren gleich empfindlich. Blatt wieder wegnehmen.
3. **Servos prüfen:** START drücken, ohne Ball. Bei „X kippen“ muss die rechte Seite nach unten gehen, bei „Y kippen“ die hintere. Geht es falsch herum, in [`konfig.h`](../firmware/include/konfig.h) `SERVO_X_RICHTUNG` oder `SERVO_Y_RICHTUNG` auf `-1` stellen und die Firmware noch einmal aufspielen. Meist sind beide gleich falsch.
4. **Mitte der Servos:** Mit − und + nach Augenmaß waagrecht stellen.
5. **Fein waagrecht stellen:** Ball auflegen und warten, bis er in der Mitte ruhig liegt. Dann „Waagrecht stellen“ drücken. Die Platte gleicht so auch einen schiefen Tisch aus.
6. **Speichern** drücken.

Steht die Platte später auf einem anderen Tisch, reicht Schritt 5. Die Schritte 1 und 2 wiederholt man, wenn sich das Licht im Raum stark ändert oder die Scheibe getauscht wurde.

## Wenn etwas nicht geht

| Meldung oder Verhalten | Ursache |
|---|---|
| „Sensorplatine antwortet nicht“ | Flachbandkabel steckt nicht oder ist verdreht |
| „Zu viel Licht auf den Sensoren“ | Sonne oder Halogenlampe scheint auf die Platte |
| „Zu hell für die Sensoren, Abgleich abgebrochen“, auch ohne Sonne | Die LEDs oder Fototransistoren sind ungewöhnlich stark. Die 8 Widerstände R17 bis R24 durch 330 Ω ersetzen, dann leuchten die LEDs schwächer |
| „Blatt nicht erkannt oder ein Sensor ist defekt“ | Blatt liegt nicht auf der ganzen Platte, oder ein Paar ist falsch herum eingelötet |
| Ein Feld bei „Lichtsensoren“ bleibt immer dunkel | LED oder Fototransistor an dieser Stelle prüfen. Die LEDs hängen immer zu zweit zusammen, es fallen also zwei Felder gleichzeitig aus |
| Ball rollt immer in dieselbe Richtung davon | Schritt 3 prüfen, ein Servo läuft verkehrt herum |
| Ball kreist langsam um die Mitte | Regler nachstellen, meist etwas mehr D |
