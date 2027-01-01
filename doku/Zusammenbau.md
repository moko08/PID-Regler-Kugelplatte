# Zusammenbau

![Alle Teile auseinandergezogen](../bilder/Zusammenbau.png)

**Vorne und hinten:** Hinten ist die Seite mit der USB-Öffnung und dem Schlitz für das Flachbandkabel. Vorne steht „KUGEL AUF PLATTE“ auf der Platine. Links und rechts gelten von vorne gesehen.

## Teile

| Teil | Anzahl | Datei oder Maß |
|---|---|---|
| Gehäuse | 1 | `1x_Gehaeuse.stl` |
| Boden | 1 | `1x_Boden.stl` |
| Säule | 1 | `1x_Saeule.stl` |
| Kreuz | 1 | `1x_Kreuz.stl` |
| Träger | 1 | `1x_Traeger.stl` |
| Lagerdeckel | 4 | `4x_Lagerdeckel.stl` |
| Glashalter | 4 | `4x_Glashalter.stl` |
| Skate-Lager 608 | 4 | 8 x 22 x 7 mm, das Fett darf drin bleiben |
| Servo MG90S mit einarmigem Hebel | 2 | |
| Kugelgelenk M2 (Pfanne und Kugelbolzen) | 4 | Kugel 4,8 mm, muss sich nach jeder Seite mindestens 15° kippen lassen |
| Gewindestange M2 | 2 | je 42 mm lang |
| *oder gedruckt:* Kugel und Stange | 4 und 2 | [selber drucken](../fertigung/README.md#kugelgelenke-selber-drucken), dazu 4 Schrauben M2 x 4,5 mehr |
| Einschmelzgewinde M2 | 10 | 3,2 x 4 mm |
| Schraube M2 x 4,5 | 8 | 4 bis 5 mm lang, Kopf höchstens 4,3 mm breit |
| Linsenkopfschraube M3 x 12 | 12 | schneidet sich ins Plastik |
| Linsenkopfschraube M3 x 10 mit Scheibe M3 | 4 | Scheibe 7 mm außen |
| Magnet 5 x 2 mm | 8 | |
| Scheibe aus klarem Acrylglas oder Glas | 1 | 150 mm rund, 4 mm dick, Kante glatt. Mit 3 mm geht es auch, dann in [`konfig.h`](../firmware/include/konfig.h) `BALL_ABSTAND` auf 17.2 ändern |
| Gummifuß, selbstklebend | 4 | 10 mm rund, mindestens 3 mm hoch |
| Flachbandkabel 10-polig mit 2 Pfostensteckern 2x5 | 1 | etwa 15 cm, ein Stecker kommt erst beim Zusammenbau drauf |

Die Druckdateien liegen in [`fertigung/3D-Druck`](../fertigung/3D-Druck), das Modell zum Ändern ist [`mechanik/Kugel_auf_Platte.step`](../mechanik/Kugel_auf_Platte.step).

## 1. Vorbereiten

1. **Einschmelzgewinde** mit dem Lötkolben (etwa 220 °C) langsam und gerade einsinken lassen, bis sie bündig sind: 4 in die Zapfen am Kreuz, 4 in die Stehbolzen am Boden, 2 in die Laschen am Träger, und zwar dort, wo später die Kugel sitzt: bei der linken Lasche hinten, bei der vorderen links. Die Löcher haben 3,0 mm. Angesetzt wird auf der Seite mit der kleinen Fase.
2. **Magnete:** Zuerst prüfen, dass sich jedes Paar anzieht, und die Seiten markieren. Je einen Magnet ganz unten in das Loch von jedem Glashalter kleben. Darüber bleiben 2 mm frei, dort kommt später der zweite hinein. Kleber trocknen lassen.
3. **Gummifüße** in die Mulden unter dem Boden kleben.
4. **Kugelgelenke prüfen:** Jede Pfanne auf ihre Kugel drücken und mit der Hand kippen. Nach jeder Seite müssen mindestens 15° leicht gehen, denn kippt die Platte ganz, stehen die oberen Gelenke gut 11° schräg. Klemmt eines vorher, andere Gelenke nehmen.
5. Beide Platinen [löten](../platine/README.md) und die [Firmware](../firmware/README.md) aufspielen.

## 2. Sockel

1. Säule von innen mit 4 Schrauben M3 x 12 auf das Gehäuse schrauben. Die zwei Arme der Säule stehen links und rechts.
2. Flachbandkabel durch den Schlitz fädeln und **erst dann** den zweiten Stecker aufpressen. Mit Stecker passt es nicht durch. Bei einem fertigen Kabel deshalb einen Stecker knapp abschneiden und hier einen neuen aufpressen, am besten im Schraubstock. Die markierte Ader ist an beiden Steckern Pin 1.
3. Gehäuse umdrehen und die Servos mit ihren Laschen in die Schlitze schieben, bis sie anstehen. Beim linken Servo zeigt die Welle nach hinten, beim vorderen nach links. In jeden Block eine Schraube M3 x 10 mit Scheibe drehen: Die Scheibe steht über den Schlitz hinaus und hält die Lasche fest. Die Löcher in den Laschen braucht man nicht.

![Gehäuse von unten: ein Servo eingebaut, einer herausgezogen](../bilder/Servos.png)

## 3. Servohebel

1. Kugelbolzen in das Hebelloch schrauben, das **15 mm** von der Mitte weg ist. Ist es zu klein, auf 1,6 mm aufbohren. Hinten darf nichts überstehen, bis zum Servo sind nur knapp 2 mm Platz.
2. Gibt es kein Loch bei 15 mm, das nächste nehmen, den Abstand nachmessen und als `HEBEL` in [`konfig.h`](../firmware/include/konfig.h) eintragen.
3. Beide Servos und das Flachbandkabel an die Sockelplatine stecken, Strom an. Servo X ist der linke, Servo Y der vordere. Braun gehört auf „−“, Rot auf „+“, Orange auf „S“.
4. Am Laptop unter „Einrichten“ auf **Servos in die Mitte** drücken. Jetzt die Hebel so aufstecken, dass sie waagrecht nach außen zeigen (X nach links, Y nach vorne), und festschrauben. Um einen Zahn schief macht nichts, das gleicht man später aus.
5. Strom wieder ab.

## 4. Gelenk

1. Kreuz von oben in die Säule legen, flache Seite nach unten.
2. Links und rechts je ein Lager von außen auf den Zapfen und in die Säule drücken. Lagerdeckel darauf, mit M2 x 4,5 festschrauben.
3. Sensorplatine auf den Träger legen: Die Laschen für die Stangen zeigen nach links und nach vorne, der Stecker J1 sitzt unten hinten rechts. Die 4 Glashalter von oben daraufstellen und von unten mit M3 x 12 festschrauben.
4. Träger von oben auf die zwei freien Zapfen (vorne und hinten) setzen. Wieder 2 Lager und 2 Deckel.
5. Das Gelenk muss sich jetzt in beide Richtungen ganz leicht bewegen.

## 5. Stangen

1. Auf jede Gewindestange zwei Kugelpfannen drehen, bis der Abstand von Kugelmitte zu Kugelmitte **58 mm** ist. Beide Stangen gleich lang.
2. Kugelbolzen in die zwei Laschen am Träger schrauben. Bei der linken zeigt die Kugel nach hinten, bei der vorderen nach links. So stehen die Stangen genau senkrecht über den Servohebeln.
3. Stangen von oben durch die Langlöcher stecken, unten und oben auf die Kugeln drücken.

![Gelenk mit Stange](../bilder/Antrieb.png)

### Mit gedruckten Kugelgelenken

1. Statt der Kugelbolzen die gedruckten Kugeln nehmen: schmale Seite an den Servohebel oder an die Lasche, Schraube M2 x 4,5 von vorne durch die Kugel. Am Hebel wieder das Loch 15 mm von der Mitte weg verwenden. Dort keine längere Schraube nehmen, sonst streift sie hinten am Servo.
2. Die Stangen sind schon 58 mm lang, einzustellen gibt es nichts.
3. Stange von oben durch das Langloch stecken, dann die Pfannen von vorne auf die Kugeln drücken, bis sie einrasten.

![Antrieb mit gedruckten Kugelgelenken](../bilder/Antrieb_gedruckt.png)

## 6. Zumachen

1. Flachbandkabel oben einstecken. Es soll locker bleiben, wenn die Platte ganz kippt.
2. Sockelplatine mit 4 Schrauben M2 x 4,5 auf den Boden schrauben, die USB-C-Buchse zeigt zur Öffnung.
3. Kabel und Servos anstecken. Darauf achten, dass kein Kabel an die Servohebel kommt.
4. Boden mit 4 Schrauben M3 x 12 festschrauben.
5. Die anderen 4 Magnete auf die Magnete in den Glashaltern setzen, sie schließen oben bündig ab. Von der Unterseite der Scheibe die Schutzfolie abziehen, je einen kleinen Tropfen 2-Komponenten-Kleber auf die Magnete geben und die Scheibe mittig auflegen. Sekundenkleber macht Acrylglas oft trüb. Nach dem Trocknen lässt sie sich abheben.

Weiter geht es mit dem [Einrichten](Einrichten.md).
