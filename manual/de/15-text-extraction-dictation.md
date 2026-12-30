# Textextraktion & Diktat

Zwei Wege, an Text zu kommen, ohne ihn zu tippen: Zieh ihn dir aus allem, was auf dem Bildschirm ist, oder sprich ihn einfach.

### Textextraktion

Drück `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Das findest du auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den restlichen [Aufnahme-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen von Bildern oder Telefonnummern herauszuholen, die in Überschriften auf Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass der Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, dann erscheint der diktierte Text im fokussierten Eingabebereich. Oder drück `Alt + Space`, um das Diktat zu starten, und noch einmal, um es zu stoppen.

Vier Diktat-Backends (die Programme, die das Transkribieren übernehmen) werden unterstützt, und dieselben Tastenkürzel funktionieren mit jedem davon. Wähle eines über _Setup > Dictation > Engine_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und zum Standard für das Diktat gemacht.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | In jeder anderen Sprache der Standard bei Neuinstallationen, nutzt Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung wählst. Es wird von `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei Neuinstallationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es erkennt von selbst, welche dieser Sprachen du sprichst. Läuft vollständig auf deiner Maschine, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem „ähm“s und Fehlstarts | Nichts einzurichten. Es tippt alles auf einmal, wenn du aufhörst, oder während du sprichst mit _Setup > Dictation > Live_. Namen im Fenster, in das du diktierst, kommen richtig heraus, weil es das Fenster liest, während du sprichst, ohne etwas zu speichern oder zu senden. Führe andere Namen und Begriffe, die es falsch versteht, unter _Setup > Dictation > Words_ auf, einen pro Zeile. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters entlang |
| [Voxtype](https://voxtype.io/) | Läuft auf deiner Maschine. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model`, und weitere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deiner Maschine. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als `hex.service`-Benutzerdienst | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder indem du `hex` ausführst, um das Modell und weitere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also nutze `Left Alt` für Tastenkürzel, die Alt brauchen.
- Auf Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte es kurz für sich allein gedrückt, um zu diktieren. AltGr zusammen mit einer anderen Taste gedrückt tippt weiterhin sein Zeichen.
- Wenn du Superwhisper auswählst, wird sein eigenes Tastenkürzel zum Gedrückthalten deaktiviert und sein eigenes Tastenkürzel zum Umschalten auf `Ctrl + Alt + Space` gesetzt, damit es von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper braucht mindestens ein eigenes Aufnahme-Tastenkürzel, und sein Tastenkürzel zum Abbrechen bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-talk oder `Super + Ctrl + X`, um das Diktat umzuschalten. Das Agenten-Panel nutzt ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Belegungen unter _Setup > Keyboard > Keybindings_.

Für deine eigenen Tastenkürzel und Skripte nutze `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Weitere Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, mit einem Status ungleich null bei einem Fehler. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet sie. Sie konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge einen Menüeintrag unter `setup.dictation.engine` über eine Omarchy-Menüerweiterung hinzu, um diese Auswahl aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
