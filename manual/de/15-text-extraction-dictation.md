# Textextraktion & Diktieren

Zwei Wege, um Text zu erhalten, ohne ihn zu tippen: Hole ihn aus allem auf dem Bildschirm heraus oder sprich ihn.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in der Zwischenablage ab. Dann drückst du einfach `Super + V`, um ihn einzufügen. Es befindet sich auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den übrigen [Capture-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen von Bildern oder Telefonnummern zu holen, die in Überschriften auf Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktieren

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich. Oder drücke `Alt + Space`, um das Diktieren zu starten, und noch einmal, um es zu stoppen.

Es werden vier Diktier-Backends (die Programme, die die Transkription übernehmen) unterstützt, und dieselben Tastenkürzel funktionieren mit jedem von ihnen. Wähle eines über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und als Standard für das Diktieren festgelegt.

| Backend | Funktionsweise | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei frischen Installationen in jeder anderen Sprache, mit Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung wählst. Es wird durch `omarchy update` auf dem neuesten Stand gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei frischen Installationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es erkennt von selbst, welche dieser Sprachen du sprichst. Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem „Ähm“s und Fehlstarts | Nichts einzurichten. Es tippt bei jeder Pause, während du sprichst. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters entlang |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model` und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als der Benutzerdienst `hex.service` | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder durch Ausführen von `hex`, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktieren auch, wenn es zusammen mit einem anderen Modifier verwendet wird, also verwende `Left Alt` für Tastenkürzel, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn du zu einem solchen Layout wechselst, halte es einen Moment lang allein gedrückt, um zu diktieren. AltGr, zusammen mit einer anderen Taste gedrückt, gibt weiterhin sein Zeichen ein.
- Wenn du Superwhisper auswählst, wird sein eigener Hold-Hotkey deaktiviert und sein eigener Umschalter auf `Ctrl + Alt + Space` gesetzt, sodass er von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens einen eigenen Aufnahme-Hotkey, und sein Abbruch-Hotkey bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktieren eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktierens. Das Agents-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktierbelegungen unter _Setup > Keyboard > Keybindings_.

Für deine eigenen Tastenkürzel und Skripte verwende `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Weitere Backends können sich integrieren, ohne Omarchy zu verändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` in `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, bei einem Fehler mit einem Status ungleich null. `stop` muss erfolgreich sein, wenn der Provider idle oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Provider und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag zum Defaults-Menü hinzu, um diesen Selector aufzurufen.
- Die optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
