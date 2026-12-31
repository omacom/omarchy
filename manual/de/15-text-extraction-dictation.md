# Textextraktion & Diktat

Zwei Möglichkeiten, Text zu bekommen, ohne ihn zu tippen: ihn aus allem auf dem Bildschirm herausziehen oder ihn sprechen.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Es befindet sich auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den restlichen [Aufnahmewerkzeugen](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Bild-Fußzeilen oder in Website-Überschriften eingebettete Telefonnummern zu greifen.

![Eine Benachrichtigung, die bestätigt, dass Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich. Oder drücke `Alt + Space`, um mit dem Diktieren zu beginnen, und erneut, um es zu beenden.

Es werden drei Diktat-Backends (die Programme, die die Transkription durchführen) unterstützt, und dieselben Tastenkürzel funktionieren mit jedem von ihnen. Wähle eines über _Setup > Dictation > Engine_ im Omarchy-Menü. Die Auswahl eines Backends installiert es bei Bedarf und legt es als Standard für das Diktat fest.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen in jeder anderen Sprache, bei denen das erste Drücken von `Alt + Space` es installiert (ein 65MB-Download). Verwendet Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung wählst. Es wird von `omarchy update` auf dem neuesten Stand gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Der Standard bei Neuinstallationen in Arabisch, Chinesisch, Niederländisch, Englisch, Französisch, Deutsch, Griechisch, Italienisch, Japanisch, Koreanisch, Polnisch, Portugiesisch, Spanisch und Vietnamesisch, und es hört von selbst, welche dieser Sprachen du sprichst. Läuft vollständig auf deiner Maschine, ohne Konto oder Hintergrunddienst. Ein 430MB-Download, plus etwa 440MB auf Intel Panther Lake, wo es auf der NPU läuft. Entfernt außerdem "um"s und falsche Anfänge | Nichts einzurichten. Es tippt alles auf einmal, wenn du aufhörst, oder während du sprichst mit _Setup > Dictation > Live_. Namen im Fenster, in das du diktierst, kommen richtig heraus, da es das Fenster liest, während du sprichst, ohne irgendetwas zu speichern oder zu senden. Trage andere Namen und Begriffe, die es falsch versteht, unter _Setup > Dictation > Words_ ein, einen pro Zeile. Während es zuhört, pausieren Musik und Videos, ein Mikrofonsymbol erscheint in der oberen Leiste und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters entlang |
| [Hex](https://anoma.ly/hex/) | Läuft auf deiner Maschine. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als der `hex.service`-Benutzerdienst | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder durch Ausführen von `hex`, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet ebenfalls das Diktat, wenn es zusammen mit einem anderen Modifier verwendet wird, also verwende `Left Alt` für Tastenkürzel, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte es für einen Moment allein gedrückt, um zu diktieren. AltGr, zusammen mit einer anderen Taste gedrückt, tippt weiterhin sein Zeichen.
- Die Auswahl von Superwhisper deaktiviert sein eigenes Halte-Tastenkürzel und setzt sein eigenes Umschalt-Tastenkürzel auf `Ctrl + Alt + Space`, sodass es von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens ein eigenes Aufnahme-Tastenkürzel, und sein Abbrechen-Tastenkürzel bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktats. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Belegungen unter _Setup > Keyboard > Keybindings_.

Verwende für deine eigenen Tastenkürzel und Skripte `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Zusätzliche Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, bei einem Fehler mit einem Status ungleich null. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet es. Es konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Menüeintrag unter `setup.dictation.engine` hinzu, um diesen Auswähler aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
