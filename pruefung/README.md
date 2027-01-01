# Prüfung am PC

`firmware/test.bat` baut denselben Code wie auf dem ESP32 und lässt ihn gegen eine simulierte Platte mit Ball laufen. Gerechnet werden die 16 Lichtsensoren mit Rauschen, die Servos mit ihrer Geschwindigkeit, ein schiefer Tisch und ein Ball, der rollt, hüpft und über den Rand fallen kann.

Geprüft werden:

- Abgleich der Sensoren, Ball finden und waagrecht stellen
- Sprünge, Störstoß und Kreis fahren
- Ball aus 2, 5 und 10 cm fallen lassen, je 24 Mal
- Ball fällt herunter oder wird weggenommen
- schwächere und stärkere Bauteile, zu helles Licht beim Abgleich
- unsinnige Befehle und wild eingestellte Regler

Alles läuft drei Mal: mit Bauteilen wie im Datenblatt und zwei Mal mit Abweichungen. Braucht Windows mit den Visual Studio Build Tools (C++) und dauert etwa 15 Sekunden. Am Ende muss „Alles gut.“ stehen.
