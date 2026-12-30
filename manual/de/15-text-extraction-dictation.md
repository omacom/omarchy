# Textextraktion & Diktat

Zwei Wege, an Text zu kommen, ohne ihn zu tippen: Zieh ihn aus allem heraus, was auf dem Bildschirm ist, oder sprich ihn ein.

### Textextraktion

Drück `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Es steht auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den übrigen [Capture-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen von Bildern oder in Überschriften von Websites eingebettete Telefonnummern zu schnappen.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich. Oder drück `Alt + Space`, um das Diktat zu starten, und noch einmal, um es zu stoppen.

Es werden vier Diktat-Backends unterstützt (die Programme, die die Transkription übernehmen), und dieselben Hotkeys funktionieren mit jedem davon. Wähle eins über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und zum Standard für das Diktat gemacht.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen in jeder anderen Sprache, mit Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung auswählst. Es wird durch `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei Neuinstallationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es erkennt von selbst, welche dieser Sprachen du sprichst. Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem „Ähm“s und Fehlstarts | Nichts einzurichten. Es tippt, während du sprichst, oder alles auf einmal, wenn du mit `omarchy dictation live off` stoppst. Während es zuhört, pausieren Musik und Videos, ein Mikrofon-Symbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters entlang |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model` und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als der User-Service `hex.service` | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder durch Ausführen von `hex`, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Hotkeys, die Alt brauchen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eins ist, zu dem du wechselst, halte es allein einen Moment lang gedrückt, um zu diktieren. AltGr zusammen mit einer anderen Taste gedrückt gibt weiterhin sein Zeichen ein.
- Wenn du Superwhisper auswählst, wird sein eigener Halte-Hotkey deaktiviert und sein eigener Umschalt-Hotkey auf `Ctrl + Alt + Space` gesetzt, sodass er getrennt von Omarchys Aufnahmetasten bleibt. Superwhisper braucht mindestens einen eigenen Aufnahme-Hotkey, und sein Abbruch-Hotkey bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktats. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Bindings unter _Setup > Keyboard > Keybindings_.

Verwende für deine eigenen Hotkeys und Skripte `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Weiteres Backend hinzufügen

Zusätzliche Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` auf `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und unverzüglich zurückkehrt, bei einem Fehler mit einem Status ungleich null. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag im Defaults-Menü hinzu, um diesen Auswahldialog aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
