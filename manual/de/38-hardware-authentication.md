# Hardware-Authentifizierung

Du musst dein Passwort nicht jedes Mal eintippen. Omarchy kann dich mit dem Fingerabdrucksensor deines Laptops oder einem FIDO2-Sicherheitsschlüssel authentifizieren. Beides richtest du über das Omarchy-Menü ein (`Super + Space`).

| | Fingerabdruck | FIDO2-Schlüssel |
| --- | --- | --- |
| Vom Sperrbildschirm entsperren | Ja | Nein |
| `sudo` im Terminal | Ja | Ja |
| System-Autorisierungsabfragen | Ja | Ja |

### Fingerabdruck-Authentifizierung

Öffne im Omarchy-Menü _Setup > Security > Fingerprint_. Daraufhin erscheint ein Fingerabdruck in Vollbild, der sich füllt, während du den Sensor berührst. Im Hintergrund installiert Omarchy das Fingerabdruck-Paket, erfasst deinen Abdruck und verifiziert ihn.

Ab dann kannst du deinen Fingerabdruck verwenden, um vom Sperrbildschirm zu entsperren (den du mit `Super + Ctrl + L` auslösen kannst), sudo auszuführen und Systemabfragen zu autorisieren.

Ein paar Dinge, die du wissen solltest:

- Sobald der Sperrbildschirm das Display ausgeschaltet hat, ruht der Sensor, um Strom zu sparen. Wecke den Bildschirm also mit einer beliebigen Taste oder dem Touchpad auf, bevor du ihn berührst.
- Wenn der Deckel deines Laptops geschlossen ist, wird die Fingerabdruck-Abfrage automatisch übersprungen, sodass du direkt zur Passwortabfrage gelangst, statt auf einen Sensor zu warten, den du nicht erreichen kannst.
- Wenn du stattdessen an einer externen Tastatur ohne Sensor arbeiten musst, drücke `Ctrl + C`, wenn `sudo` nach deinem Fingerabdruck fragt.

Entferne die Fingerabdruck-Authentifizierung mit _Remove > Security > Fingerprint_.

### FIDO2-Authentifizierung

Wenn du ein FIDO2-Gerät verwendest, richte es mit _Setup > Security > Fido2_ ein. Das deckt `sudo` und System-Autorisierungsabfragen ab, aber nicht das Entsperren deines Computers.

Entferne es mit _Remove > Security > Fido2_.
