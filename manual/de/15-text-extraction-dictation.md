# Textextraktion & Diktat

Zwei Möglichkeiten, Text zu bekommen, ohne ihn zu tippen: ihn aus beliebigen Inhalten auf dem Bildschirm ziehen oder ihn sprechen.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Das Ganze gibt es auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den restlichen [Aufnahme-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen von Bildern oder Telefonnummern zu greifen, die in Überschriften auf Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich, wenn du loslässt. Oder drücke `Alt + Space`, um das Diktieren zu starten, und erneut, um es zu stoppen.

Vier Diktat-Backends (die Programme, die die Transkription übernehmen) werden unterstützt, und dieselben Hotkeys funktionieren mit jedem von ihnen. Wähle eines über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Die Auswahl eines Backends installiert es bei Bedarf und macht es zum Standard für das Diktat.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen, mit Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung wählst. Es wird durch `omarchy update` auf dem neuesten Stand gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt auch "um"s und falsche Anfänge | Nichts einzurichten. Während es zuhört, wird ein Mikrofonsymbol in der oberen Leiste angezeigt, und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model` und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als User-Service `hex.service` | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder durch Ausführen von `hex`, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Hotkeys, die Alt benötigen.
- Auf Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte es für einen Moment alleine gedrückt, um zu diktieren. Wird AltGr zusammen mit einer anderen Taste gedrückt, gibt es weiterhin sein Zeichen ein.
- Die Auswahl von Superwhisper deaktiviert seinen eigenen Halte-Hotkey und setzt seinen eigenen Umschalt-Hotkey auf `Ctrl + Alt + Space`, sodass er getrennt von Omarchys Aufnahmetasten bleibt. Superwhisper benötigt mindestens einen eigenen Aufnahme-Hotkey, und sein Abbrechen-Hotkey bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration erforderlich.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktats. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Tastenzuordnungen unter _Setup > Keyboard > Keybindings_.

Verwende für deine eigenen Hotkeys und Skripte `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Zusätzliche Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, bei einem Fehler mit einem Status ungleich null. `stop` muss erfolgreich sein, wenn der Anbieter inaktiv oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag im Defaults-Menü hinzu, um diesen Auswähler aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
