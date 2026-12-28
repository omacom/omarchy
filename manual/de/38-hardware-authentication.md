# Hardware-Authentifizierung

Du musst nicht jedes Mal dein Passwort eintippen. Omarchy kann dich mit dem Fingerabdrucksensor deines Laptops oder einem FIDO2-Sicherheitsschlüssel authentifizieren. Beides richtest du über das Omarchy-Menü (`Super + Space`) ein.

| | Fingerabdruck | FIDO2-Schlüssel |
| --- | --- | --- |
| Vom Sperrbildschirm entsperren | Ja | Nein |
| `sudo` im Terminal | Ja | Ja |
| System-Autorisierungsabfragen | Ja | Ja |

### Authentifizierung per Fingerabdruck

Führe im Omarchy-Menü _Einrichtung > Sicherheit > Fingerabdruck_ aus. Das öffnet einen Fingerabdruck in Vollbild, der sich füllt, während du den Sensor berührst. Dahinter installiert Omarchy das Fingerabdruck-Paket, erfasst deinen Abdruck und verifiziert ihn.

Ab dann kannst du deinen Fingerabdruck verwenden, um vom Sperrbildschirm zu entsperren (den du mit `Super + Ctrl + L` auslösen kannst), in den sudo-Modus zu wechseln und Systemabfragen zu autorisieren.

Ein paar Dinge, die du wissen solltest:

- Sobald der Sperrbildschirm das Display ausgeschaltet hat, ruht der Sensor, um Strom zu sparen, also wecke den Bildschirm mit einer beliebigen Taste oder dem Touchpad, bevor du ihn berührst.
- Wenn der Deckel deines Laptops geschlossen ist, wird die Fingerabdruck-Abfrage automatisch übersprungen, sodass du direkt zur Passwortabfrage gelangst, statt auf einen Sensor zu warten, den du nicht erreichen kannst.
- Wenn du sonst an einer externen Tastatur ohne Sensor arbeiten musst, drücke `Ctrl + C`, wenn `sudo` nach deinem Fingerabdruck fragt.

Entferne die Authentifizierung per Fingerabdruck mit _Entfernen > Sicherheit > Fingerabdruck_.

### Authentifizierung per FIDO2

Wenn du ein FIDO2-Gerät verwendest, richte es mit _Einrichtung > Sicherheit > Sicherheitsschlüssel_ ein. Es deckt `sudo` und System-Autorisierungsabfragen ab, aber nicht das Entsperren deines Computers.

Entferne es mit _Entfernen > Sicherheit > Sicherheitsschlüssel_.
