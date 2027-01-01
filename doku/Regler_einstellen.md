# Regler einstellen

## Zwei gleiche Regler

Die Platte kippt in zwei Richtungen, deshalb gibt es zwei PID-Regler: einen für links/rechts (X) und einen für vorne/hinten (Y). Beide arbeiten gleich und haben dieselben Werte. Jeder vergleicht, wo der Ball ist und wo er sein soll, und sagt daraus, wie weit die Platte kippt.

- **P** kippt umso mehr, je weiter der Ball weg ist.
- **I** gleicht aus, was dauerhaft stört, zum Beispiel einen schiefen Tisch.
- **D** bremst: Je schneller der Ball rollt, desto stärker kippt die Platte dagegen.

Nur mit P geht es nicht. Der Ball rollt ungebremst hin und her, immer weiter. Das kann man am Laptop ausprobieren, indem man D auf 0 stellt.

## Startwerte aus der Simulation

| P | I | D |
|---|---|---|
| 1,1 °/cm | 0,3 °/(cm·s) | 0,38 °/(cm/s) |

Der Knopf „Startwerte“ holt sie jederzeit zurück. So verhält sich die Platte damit im Firmware-Test (`pruefung/firmware`, mit simuliertem Ball):

| | |
|---|---|
| Sprung um 30 mm: Überschwingen | etwa 5 bis 10 %, bei ungenauen Bauteilen bis etwa 30 % |
| Ausgeregelt nach | etwa 0,6 s, selten bis 2 s |
| Danach vom Ziel weg | 1 bis 5 mm |
| Störstoß lenkt aus | etwa 3 cm |
| Aus 2 oder 5 cm fallen gelassen | 24 von 24 Mal gefangen |
| Aus 10 cm fallen gelassen | meistens gefangen, nach höchstens etwa 4 s ruhig |

An der echten Platte muss man sicher nachstellen.

## Was macht welcher Wert?

| Wert | zu klein | zu groß |
|---|---|---|
| P | Ball kriecht langsam zum Ziel | Ball schießt über das Ziel hinaus und pendelt |
| I | Ball bleibt neben dem Ziel liegen | langsames Kreisen um das Ziel |
| D | Ball pendelt, im schlimmsten Fall bis er herunterrollt | Platte zittert |

## So geht man vor

1. „Alles auf 0“, START und den Ball auflegen. Er rollt davon, die Platte tut nichts.
2. **P** langsam erhöhen, bis der Ball zurückkommt. Er pendelt jetzt.
3. **D** erhöhen, bis er nach ein- oder zweimal Pendeln liegen bleibt.
4. **I** wenig dazugeben, bis er genau in der Mitte liegt.
5. Mit „Sprung auf 30 mm“ und „Störstoß“ die Kurve ansehen. Überschwingen und Ausregelzeit stehen daneben.
6. Immer nur **einen** Wert ändern, in kleinen Schritten. Passt es, „Speichern“ drücken. Mit „CSV speichern“ bekommt man die Messung für die Auswertung.

Neben jedem Wert gibt es einen Schalter. Damit kann man P, I oder D einzeln ausschalten und sieht, was fehlt.

## Ball fallen lassen

Ball etwa 5 cm über der Mitte ruhig halten und loslassen. Nicht werfen und nicht anstoßen. In der Luft sehen ihn die Sensoren kaum, die Platte rechnet dann 0,6 s lang aus, wo er wohl ist. Landet er mehr als etwa 2 cm neben der Mitte oder rollt er schon beim Aufkommen schnell, kann er über den Rand gehen.
