# Textextraktion & Diktat

Zwei Wege, um Text zu bekommen, ohne ihn zu tippen: Hole ihn aus allem, was auf dem Bildschirm ist, oder sprich ihn.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Die Funktion befindet sich auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den übrigen [Aufnahmewerkzeugen](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen von Bildern oder Telefonnummern zu holen, die in Überschriften auf Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich. Oder drücke `Alt + Space`, um das Diktat zu starten, und erneut, um es zu stoppen.

Es werden vier Diktat-Backends (die Programme, die das Transkribieren übernehmen) unterstützt, und dieselben Tastenkürzel funktionieren mit jedem von ihnen. Wähle eines über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und als Standard für das Diktat festgelegt.

| Backend | Funktionsweise | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen in allen anderen Sprachen, mit Cloud-Verarbeitung ohne Offline-Modelldownloads | Das eigene Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung auswählst. Es wird durch `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei Neuinstallationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es erkennt von selbst, welche davon du sprichst. Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem „ähm“s und Fehlstarts | Nichts einzurichten. Es tippt alles auf einmal, wenn du aufhörst, oder während du sprichst mit `omarchy dictation live on`. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein einfaches englisches Modell, das 150MB belegt | Ändere das Modell mit `voxtype setup model` und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als User-Service `hex.service` | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder indem du `hex` ausführst, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet auch das Diktat, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Tastenkürzel, die Alt benötigen.
- Auf Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte es einen Moment lang für sich allein gedrückt, um zu diktieren. AltGr zusammen mit einer anderen Taste gedrückt tippt weiterhin deren Zeichen.
- Wenn du Superwhisper auswählst, wird dessen eigene Halte-Tastenkombination deaktiviert und dessen eigener Umschalter auf `Ctrl + Alt + Space` gesetzt, damit er von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens eine eigene Aufnahme-Tastenkombination, und seine Abbruch-Tastenkombination bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X`, um das Diktat umzuschalten. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Belegungen unter _Setup > Keyboard > Keybindings_.

Für deine eigenen Tastenkürzel und Skripte verwende `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Weiteres Backend hinzufügen

Zusätzliche Backends können sich integrieren, ohne Omarchy zu verändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` in `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und unverzüglich zurückkehrt, bei einem Fehler mit einem Status ungleich null. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag zum Defaults-Menü hinzu, um diese Auswahlfunktion aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
