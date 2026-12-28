# Textextraktion & Diktat

Zwei Möglichkeiten, Text zu bekommen, ohne ihn zu tippen: ihn aus beliebigen Inhalten auf dem Bildschirm herausziehen oder ihn sprechen.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in der Zwischenablage ab. Dann drückst du einfach `Super + V`, um ihn einzufügen. Sie ist auch unter _Auslöser > Aufnahme_ im Omarchy-Menü zu finden, zusammen mit den übrigen [Aufnahme-Tools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Bild-Fußzeilen oder Telefonnummern zu holen, die in Website-Überschriften eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass der Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich, sobald du loslässt. Oder drücke `Alt + Space`, um das Diktieren zu starten, und erneut, um es zu stoppen.

Es werden vier Diktat-Backends (die Programme, die das Transkribieren übernehmen) unterstützt, und dieselben Tastenkürzel funktionieren mit jedem davon. Wähle eines über _Einrichtung > Standardwerte > Diktat_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und als Standard für das Diktieren festgelegt.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen, nutzt Cloud-Verarbeitung ohne Offline-Modelldownloads | Sein eigenes Einstellungsfenster, in dem du Cloud- oder lokale Verarbeitung wählst. Es wird durch `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 420MB-Download. Entfernt außerdem „um“-Füllwörter und Fehlstarts, nur auf Englisch | Nichts einzurichten. Während es zuhört, wird ein Mikrofonsymbol in der oberen Leiste angezeigt, und ein Leuchten folgt deiner Stimme am unteren Rand des Fensters entlang |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Ändere das Modell mit `voxtype setup model` und andere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als der Benutzerdienst `hex.service` | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder durch Ausführen von `hex`, um das Modell und andere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also nutze `Left Alt` für Tastenkürzel, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte es für einen Moment allein gedrückt, um zu diktieren. AltGr gibt, zusammen mit einer anderen Taste gedrückt, weiterhin sein Zeichen ein.
- Wenn du Superwhisper auswählst, wird sein eigenes Tastenkürzel zum Gedrückthalten deaktiviert und sein eigenes Umschalt-Tastenkürzel auf `Ctrl + Alt + Space` gesetzt, damit es von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens ein eigenes Aufnahme-Tastenkürzel, und sein Abbruch-Tastenkürzel bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktats. Auch das Agentenpanel nutzt `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Tastenzuordnungen unter _Einrichtung > Tastatur > Tastenzuordnungen_.

Für deine eigenen Tastenkürzel und Skripte nutze `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Ein weiteres Backend hinzufügen

Zusätzliche Backends können sich einbinden, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, mit einem Status ungleich null bei einem Fehler. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet sie. Sie konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag im Standardwerte-Menü hinzu, um diese Auswahl aufzurufen.
- Eine optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
