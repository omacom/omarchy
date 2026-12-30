# Textextraktion & Diktat

Zwei Wege, um an Text zu kommen, ohne ihn zu tippen: Zieh ihn aus allem heraus, was auf dem Bildschirm zu sehen ist, oder sprich ihn einfach.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V` zum Einfügen. Es befindet sich auch unter _Auslöser > Aufnahme_ im Omarchy-Menü, zusammen mit den übrigen [Aufnahmewerkzeugen](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Bildfußzeilen oder Telefonnummern zu holen, die in Überschriften von Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass der Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich. Oder drücke `Alt + Space`, um mit dem Diktieren zu beginnen, und erneut, um zu stoppen.

Vier Diktat-Backends (die Programme, die das Transkribieren übernehmen) werden unterstützt, und dieselben Tastenkürzel funktionieren mit jedem von ihnen. Wähle eines über _Einrichtung > Diktat > Engine_ im Omarchy-Menü aus. Die Auswahl eines Backends installiert es bei Bedarf und legt es als Standard für das Diktieren fest.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen in jeder anderen Sprache, wobei das erste Drücken von `Alt + Space` es installiert (ein 65MB-Download). Nutzt Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung auswählst. Es wird durch `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei Neuinstallationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es hört von selbst, welche davon du sprichst. Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem „äh“-Laute und falsche Ansätze | Nichts einzurichten. Es tippt alles auf einmal, wenn du aufhörst, oder während du sprichst mit _Einrichtung > Diktat > Live_. Namen im Fenster, in das du diktierst, kommen richtig heraus, da es das Fenster liest, während du sprichst, ohne etwas zu speichern oder zu senden. Führe andere Namen und Begriffe, die es falsch versteht, unter _Einrichtung > Diktat > Wörter_ auf, einen pro Zeile. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme entlang der Unterseite des Fensters |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model` und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als der `hex.service`-Benutzerdienst | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder indem du `hex` ausführst, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet ebenfalls das Diktieren, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Tastenkürzel, die Alt benötigen.
- Auf Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte es für einen Moment allein gedrückt, um zu diktieren. AltGr, zusammen mit einer anderen Taste gedrückt, tippt weiterhin sein Zeichen.
- Die Auswahl von Superwhisper deaktiviert dessen eigenes Halte-Tastenkürzel und setzt dessen eigenen Umschalter auf `Ctrl + Alt + Space`, wodurch es getrennt von Omarchys Aufnahmetasten bleibt. Superwhisper erfordert mindestens ein eigenes Aufnahme-Tastenkürzel, und sein Abbruch-Tastenkürzel bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration erforderlich.
- Wenn du das Diktieren eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktierens. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle veralteten Diktat-Tastenbelegungen unter _Einrichtung > Tastatur > Tastaturkürzel_.

Verwende für deine eigenen Tastenkürzel und Skripte `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Zusätzliche Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei mit dem Namen `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, mit einem von null verschiedenen Status bei einem Fehler. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, wodurch das vorherige Backend gestoppt und die Auswahl gespeichert wird.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Menüeintrag unter `setup.dictation.engine` hinzu, um diesen Selektor aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
