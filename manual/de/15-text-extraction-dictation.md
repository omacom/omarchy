# Textextraktion & Diktat

Zwei Wege, um an Text zu kommen, ohne ihn zu tippen: Zieh ihn aus allem auf dem Bildschirm heraus, oder sprich ihn.

### Textextraktion

Drücke `Super + Ctrl + Print Screen`, um einen Bereich auf dem Bildschirm für die Textextraktion auszuwählen. Tesseract, eine Open-Source-OCR-Engine (Texterkennung), wandelt diese Auswahl dann schnell in Text um und legt ihn in die Zwischenablage. Dann drückst du einfach `Super + V`, um ihn einzufügen. Das Ganze findest du auch unter _Trigger > Capture_ im Omarchy-Menü, zusammen mit den restlichen [Erfassungstools](14-screenshots-recording.md).

Das ist sehr hilfreich, um Adressen aus Fußzeilen von Bildern herauszuholen oder Telefonnummern, die in Überschriften auf Websites eingebettet sind.

![Eine Benachrichtigung, die bestätigt, dass der Text aus der Auswahl in die Zwischenablage kopiert wurde](images/text-extraction.webp)

### Diktat

Halte `Right Alt` gedrückt und sprich, und der diktierte Text erscheint im fokussierten Eingabebereich, wenn du loslässt. Oder drücke `Alt + Space`, um das Diktat zu starten, und erneut, um es zu stoppen.

Es werden vier Diktat-Backends unterstützt (die Programme, die das Transkribieren übernehmen), und dieselben Hotkeys funktionieren mit jedem von ihnen. Wähle eines über _Setup > Defaults > Dictation_ im Omarchy-Menü aus. Wenn du ein Backend auswählst, wird es bei Bedarf installiert und zum Standard für das Diktat gemacht.

| Backend | So funktioniert es | Einstellungen |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Der Standard bei Neuinstallationen, mit Cloud-Verarbeitung ohne Downloads von Offline-Modellen | Sein eigenes Einstellungsfenster, in dem du zwischen Cloud- und lokaler Verarbeitung wählst. Es wird durch `omarchy update` aktuell gehalten |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Läuft vollständig auf deinem Rechner, ohne Konto oder Hintergrunddienst. Ein 420MB-Download. Entfernt außerdem „um“s und falsche Satzanfänge, nur auf Englisch | Nichts einzurichten. Ein Mikrofonsymbol erscheint in der oberen Leiste, während es zuhört |
| [Voxtype](https://voxtype.io/) | Läuft auf deinem Rechner. Lädt ein englisches Basismodell, das 150MB belegt | Wechsle das Modell mit `voxtype setup model`, und weitere Einstellungen in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Läuft auf deinem Rechner. Lädt sein Sprachmodell während der Einrichtung herunter und läuft als `hex.service`-Benutzerdienst | Öffne sein Fenster über das Tray-Symbol in der oberen Leiste oder durch Ausführen von `hex`, um das Modell und weitere Einstellungen zu ändern |

Führe `omarchy default dictation` aus, um zu sehen, welches ausgewählt ist.

Ein paar Dinge, die du über die Tasten wissen solltest:

- `Right Alt` startet das Diktat auch, wenn es zusammen mit einer anderen Modifikatortaste verwendet wird, also verwende `Left Alt` für Hotkeys, die Alt benötigen.
- Bei Tastaturlayouts, bei denen `Right Alt` AltGr ist, auch wenn ein solches Layout eines ist, zu dem du wechselst, halte sie einen Moment lang allein gedrückt, um zu diktieren. Wenn AltGr zusammen mit einer anderen Taste gedrückt wird, gibt sie weiterhin ihr Zeichen ein.
- Wenn du Superwhisper auswählst, wird sein eigener Halte-Hotkey deaktiviert und sein eigener Umschalter auf `Ctrl + Alt + Space` gesetzt, sodass er von Omarchys Aufnahmetasten getrennt bleibt. Superwhisper benötigt mindestens einen eigenen Aufnahme-Hotkey, und sein Hotkey zum Abbrechen bleibt verfügbar. In `~/.config/hypr/` ist keine Superwhisper-Konfiguration nötig.
- Wenn du das Diktat eingerichtet hast, bevor `Alt + Space` zum Standard wurde, hast du möglicherweise noch `F9` für Push-to-Talk oder `Super + Ctrl + X` zum Umschalten des Diktats. Das Agenten-Panel verwendet ebenfalls `Super + Ctrl + X`. Um diese Tasten für Apps und das Panel freizugeben, entferne alle alten Diktat-Belegungen unter _Setup > Keyboard > Keybindings_.

Für deine eigenen Hotkeys und Skripte verwende `omarchy dictation start`, `omarchy dictation stop` und `omarchy dictation toggle`. Das ausgewählte Backend übernimmt die Aufnahme und Transkription.

### Weiteres Backend hinzufügen

Weitere Backends können sich integrieren, ohne Omarchy zu ändern:

- Stelle eine ausführbare Datei namens `omarchy-dictation-<backend>` im `PATH` bereit, die `start`, `stop` und `toggle` akzeptiert und umgehend zurückkehrt, bei einem Fehler mit einem Status ungleich null. `stop` muss erfolgreich sein, wenn der Anbieter untätig oder nicht verfügbar ist.
- Stelle `omarchy-install-dictation-<backend>` für die Einrichtung bereit; `omarchy default dictation <backend>` startet sie. Sie konfiguriert den Anbieter und ruft nach erfolgreicher Einrichtung `omarchy-dictation-use <backend>` auf, was das vorherige Backend stoppt und die Auswahl speichert.
- Backend-Namen verwenden Kleinbuchstaben, Ziffern und Bindestriche.
- Füge über eine Omarchy-Menüerweiterung einen Eintrag im Defaults-Menü hinzu, um diesen Auswähler aufzurufen.
- Optionale Desktop-Integration kann in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` liegen.
