# Textextraktion & Diktat

Zwei Wege, um an Text zu kommen, ohne ihn zu tippen: Zieh ihn aus irgendetwas auf dem Bildschirm heraus, oder sprich ihn einfach.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in der Zwischenablage ab. Dann drückst du einfach `Super + V`, um ihn einzufügen. Du findest die Funktion auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den restlichen [Capture-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Bildfußzeilen oder Telefonnummern zu holen, die in Website-Überschriften eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich, sobald du loslässt. Oder drücke `Alt + Space`, um das Diktat zu starten, und erneut, um es zu beenden.

Es werden vier Diktat-Backends unterstützt (die Programme, die das Transkribieren übernehmen), und mit jedem funktionieren dieselben Tastenkürzel. Wähle eines über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und als Standard für das Diktat festgelegt.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei frischen Installationen, mit Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung auswählst. Es wird von `omarchy update` auf dem neuesten Stand gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem „Ähms“ und falsche Satzanfänge | Nichts einzurichten. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme am unteren Fensterrand |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model`, und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als User-Service `hex.service` | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder indem du `hex` ausführst, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Tastenkürzel, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte sie einen Moment lang allein gedrückt, um zu diktieren. AltGr, zusammen mit einer anderen Taste gedrückt, gibt weiterhin sein Zeichen ein.
- Wenn du Superwhisper auswählst, wird sein eigenes Tastenkürzel zum Halten deaktiviert und sein eigenes Umschalt-Tastenkürzel auf `Ctrl + Alt + Space` gesetzt, damit es von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens ein eigenes Aufnahme-Tastenkürzel, und sein Abbruch-Tastenkürzel bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-talk oder `Super + Ctrl + X`, um das Diktat umzuschalten. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Belegungen unter _Setup > Keyboard > Keybindings_.

Verwende für deine eigenen Tastenkürzel und Skripte `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Weiteres Backend hinzufügen

Zusätzliche Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, mit einem Status ungleich null bei einem Fehler. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend beendet und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag im Defaults-Menü hinzu, um diesen Selektor aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
