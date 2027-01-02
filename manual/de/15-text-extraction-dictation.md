# Textextraktion & Diktieren

Zwei Möglichkeiten, Text zu bekommen, ohne ihn zu tippen: Zieh ihn aus allem heraus, was auf dem Bildschirm zu sehen ist, oder sprich ihn einfach.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt die Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Danach drückst du einfach `Super + V`, um ihn einzufügen. Das Ganze gibt es auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den übrigen [Capture-Tools](14-screenshots-recording.md).

Das ist sehr praktisch, um Adressen aus Bild-Fußzeilen oder Telefonnummern aus Website-Überschriften zu kopieren.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktieren

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich. Oder drücke `Alt + Space`, um das Diktieren zu starten, und noch einmal, um es zu beenden.

Es werden zwei Diktier-Backends unterstützt (die Programme, die das Transkribieren übernehmen), und dieselben Tastenkürzel funktionieren mit beiden. Wähle eins über _Setup > Dictation > Engine_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und als Standard für das Diktieren festgelegt.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen in jeder anderen Sprache, wobei es beim ersten Drücken von `Alt + Space` installiert wird (ein 65MB-Download). Nutzt Cloud-Verarbeitung, ohne dass Offline-Modelle heruntergeladen werden | Sein eigenes Einstellungsfenster, in dem du zwischen Cloud- und lokaler Verarbeitung wählst. Es wird durch `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei Neuinstallationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es hört von selbst, welche dieser Sprachen du sprichst. Läuft vollständig auf deinem Rechner, ohne Konto und ohne Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt auch „Ähms“ und Fehlstarts | Nichts einzurichten. Es tippt alles auf einmal, wenn du aufhörst, oder während du sprichst, mit _Setup > Dictation > Live_. Namen im Fenster, in das du diktierst, kommen richtig heraus, weil es das Fenster liest, während du sprichst, ohne etwas zu speichern oder zu senden. Andere Namen und Begriffe, die es falsch versteht, trägst du unter _Setup > Dictation > Words_ ein, einen pro Zeile. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol wird in der oberen Leiste angezeigt und ein Leuchten folgt deiner Stimme entlang der Unterkante des Fensters |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge zu den Tasten, die du wissen solltest:

- `Right Alt` startet das Diktieren auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also nutze `Left Alt` für Tastenkürzel, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` als AltGr fungiert, auch wenn du zu einem solchen Layout wechselst, hältst du die Taste kurz allein gedrückt, um zu diktieren. Wird AltGr zusammen mit einer anderen Taste gedrückt, gibt es weiterhin sein Zeichen ein.
- Wenn du Superwhisper auswählst, wird sein eigenes Halte-Tastenkürzel deaktiviert und sein eigenes Umschalt-Tastenkürzel auf `Ctrl + Alt + Space` gesetzt, sodass es von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper braucht mindestens ein eigenes Aufnahme-Tastenkürzel, und sein Abbruch-Tastenkürzel bleibt verfügbar. In `~/.config/hypr/` ist keine Konfiguration für Superwhisper nötig.
- Wenn du das Diktieren eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-talk oder `Super + Ctrl + X` zum Umschalten des Diktierens. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entfernst du alle veralteten Diktier-Zuordnungen unter _Setup > Keyboard > Keybindings_.

Für deine eigenen Tastenkürzel und Skripte verwendest du `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und die Transkription.

### Ein weiteres Backend hinzufügen

Weitere Backends können sich einbinden, ohne Omarchy zu verändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` in `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert, unverzüglich zurückkehrt und bei einem Fehler einen Status ungleich null zurückgibt. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet sie. Sie konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend beendet und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Menüeintrag unter `setup.dictation.engine` hinzu, um diesen Selektor aufzurufen.
- Eine optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
