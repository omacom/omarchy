# Textextraktion & Diktat

Zwei Wege, Text zu erhalten, ohne ihn zu tippen: ihn aus beliebigen Inhalten auf dem Bildschirm herausziehen oder ihn sprechen.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Die Funktion befindet sich auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den übrigen [Capture-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen in Bildern oder Telefonnummern zu erfassen, die in Überschriften auf Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich, sobald du loslässt. Oder drücke `Alt + Space`, um das Diktat zu starten, und erneut, um es zu stoppen.

Drei Diktat-Backends (die Programme, die die Transkription übernehmen) werden unterstützt, und dieselben Tastenkombinationen funktionieren mit jedem von ihnen. Wähle eines über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und als Standard für das Diktat festgelegt.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen, mit Cloud-Verarbeitung ohne Offline-Modelldownloads | Das eigene Einstellungsfenster, in dem du zwischen Cloud- oder lokaler Verarbeitung wählen kannst. Es wird durch `omarchy update` auf dem neuesten Stand gehalten |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model`, und weitere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als `hex.service`-Benutzerdienst | Öffne sein Fenster über das Traysymbol in der oberen Leiste oder indem du `hex` ausführst, um das Modell und weitere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Tastenkombinationen, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte die Taste kurz allein gedrückt, um zu diktieren. AltGr zusammen mit einer anderen Taste gedrückt gibt weiterhin sein Zeichen ein.
- Wenn du Superwhisper auswählst, wird seine eigene Halte-Tastenkombination deaktiviert und sein eigener Umschalter auf `Ctrl + Alt + Space` gesetzt, sodass er von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens eine eigene Aufnahme-Tastenkombination, und seine Abbrechen-Tastenkombination bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktats. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Zuordnungen unter _Setup > Keyboard > Keybindings_.

Für deine eigenen Tastenkombinationen und Skripte verwende `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Weitere Backends können sich integrieren, ohne Omarchy zu verändern:

- Stelle eine ausführbare Datei mit dem Namen `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und unverzüglich zurückkehrt, mit einem Status ungleich null bei einem Fehler. `stop` muss erfolgreich sein, wenn der Anbieter inaktiv oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet sie. Sie konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag im Defaults-Menü hinzu, um diese Auswahl aufzurufen.
- Eine optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
