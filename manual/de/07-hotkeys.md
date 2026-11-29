# Tastenkombinationen

Du kannst alle wichtigen Tastenkombinationen mit `Super + K` anzeigen (Tmux-Kombinationen mit `Super + Alt + K` und Herdr-Kombinationen mit `Super + Ctrl + K`).

## Wie Tastenkombinationen aufgebaut sind

Jede Tastenkombination liegt auf einer Ebene, festgelegt durch ihre Modifikatortasten, und jede Ebene hat eine Aufgabe. Das verhindert, dass die Tastenkombinationen ineinander verschwimmen, und du kannst meist erraten, wo etwas zu finden ist.

| Ebene | Was dort zu finden ist | Beispiele |
| --- | --- | --- |
| `Super + key` | Das System: Fenster, Arbeitsbereiche, Layouts und Kernmenüs | `Super + Space` Omarchy-Menü, `Super + W` Fenster schließen, `Super + F` Vollbild |
| `Super + Shift + key` | Apps | `Super + Shift + B` Browser, `Super + Shift + E` E-Mail, `Super + Shift + N` Editor |
| `Super + Ctrl + key` | Bedienfelder und Systemmenüs | `Super + Ctrl + A` Audio, `Super + Ctrl + N` Netzwerk, `Super + Ctrl + C` Aufnahmemenü |
| `Super + Ctrl + Alt + key` | Schnellaktionen und Hinweise | `Super + Ctrl + Alt + T` Uhrzeit anzeigen, `Super + Ctrl + Alt + B` Akku, `Super + Ctrl + Alt + C` Screenshot |

`Alt` zu einer Tastenkombination hinzuzufügen ergibt eine Variante derselben Sache, niemals etwas Unzusammenhängendes:

- `Super + Shift + B` öffnet den Browser; `Super + Shift + Alt + B` öffnet ein privates Fenster
- `Super + Shift + E` öffnet E-Mail; `Super + Shift + Alt + E` beginnt eine neue
- `Super + F` wechselt in den Vollbildmodus; `Super + Alt + F` wechselt zur vollen Breite
- `Super + Ctrl + C` öffnet das Aufnahmemenü; `Super + Ctrl + Alt + C` überspringt das Menü und macht einen Screenshot

Wenn du eine Tastenkombination hinzufügst:

1. Wähle die Ebene danach, was sie tut, dann wähle die Taste.
2. Verschiebe keine vorhandene Tastenkombination, um Platz zu schaffen. Finde eine freie Taste auf der richtigen Ebene.
3. Verwende `Alt` nur für eine Variante der Tastenkombination ohne `Alt`.

Ein paar Tastenkombinationen brechen diese Regeln, weil sie praktisch sind. `Shift` mit einer Pfeiltaste oder `Tab` bewegt oder kehrt um, statt eine App zu öffnen, und `Print`, die Medientasten, `Alt + Tab` und `Ctrl + Alt + Del` funktionieren so wie überall sonst auch. Das sind Ausnahmen, keine Muster zum Nachmachen.

Wenn dir eine Voreinstellung nicht passt (sagen wir, du willst `Super + Shift + S` für Screenshots wie unter Windows), belege sie in `~/.config/hypr/bindings.lua` neu.

## Navigation

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy-Menü (Apps und alles andere) |
| `Super + Alt + Space` | App-Raster |
| `Super + Escape` | Systemmenü (Energie sparen, Neustart usw.) |
| `Super + Ctrl + L` | Computer sperren |
| `Super + W` or `Super + Q` | Fenster schließen |
| `Ctrl + Alt + Del` | Alle Fenster schließen |
| `Super + K` | Alle Tastenkombinationen anzeigen |
| `Super + Alt + K` | Tmux-Tastenkombinationen anzeigen |
| `Super + Ctrl + K` | Herdr-Tastenkombinationen anzeigen |
| `Super + M` | Fenster ins Dock minimieren |
| `Super + T` | Fenster zwischen Tiling/Floating umschalten |
| `Super + J` | Fensterposition umschalten (horizontal/vertikal) |
| `Super + O` | Fenster in sticky'n'floating herausspringen ein-/ausschalten |
| `Super + L` | Durch die Layouts Dwindle, Floating und Scrolling durchwechseln |
| `Super + Alt + L` | Durch die Layouts in umgekehrter Reihenfolge durchwechseln |
| `Super + F` | In den Vollbildmodus wechseln |
| `Super + Alt + F` | Auf volle Breite wechseln |
| `Super + Ctrl + F` | In den Vollbildmodus innerhalb des Fensters wechseln |
| `Super + 1…9/0` | Zu einem bestimmten Arbeitsbereich (0 ist 10) auf dem fokussierten Monitor springen |
| `Super + Tab` | Zum nächsten Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + Tab` | Zum vorherigen Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Ctrl + Tab` | Zum früheren Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + 1…9/0` | Fenster zu einem Arbeitsbereich auf dem fokussierten Monitor verschieben |
| `Super + Shift + Alt + 1…9/0` | Fenster zu einem Arbeitsbereich auf dem fokussierten Monitor verschieben, ohne ihm zu folgen |
| `Super + S` | Vollständiges Scratchpad ein-/ausschalten |
| `Super + Alt + S` | Fenster ins vollständige Scratchpad verschieben |
| `Super + the key above Tab` (grave on US layouts) | Quake-Konsole ein-/ausschalten |
| `Super + Shift + the key above Tab` (grave on US layouts) | Fenster in die Quake-Konsole verschieben |
| `Super + Shift + Ctrl + Arrows` | Fenster auf den Monitor in dieser Richtung verschieben |
| `Super + Shift + Alt + Arrows` | Arbeitsbereich auf den Monitor in dieser Richtung verschieben |
| `Super + Arrow` | Fokus auf das Fenster in Pfeilrichtung verschieben, an der Bildschirmkante auf den Monitor auf dieser Seite überwechseln |
| `Super + Shift + Arrow` | Fenster mit einem anderen in Pfeilrichtung tauschen, einschließlich eines auf dem Monitor auf dieser Seite |
| `Super + Minus` | Fenster nach links erweitern |
| `Super + Equal` | Fenster nach links verkleinern |
| `Super + Shift + Minus` | Fenster nach oben verkleinern |
| `Super + Shift + Equal` | Fenster nach unten erweitern |
| `Super + Alt + Minus/Equal` | Gleiche Größenänderung in kleineren Schritten |
| `Super + Ctrl + Minus/Equal` | Gleiche Größenänderung in größeren Schritten |
| `Super + Alt + Home` | Fensterbreite speichern |
| `Super + Home` | Gespeicherte Fensterbreite wiederherstellen |
| `Super + Left Mouse` | Fenster herumziehen |
| `Super + Right Mouse` | Fenstergröße ändern |
| `Super + Scroll Wheel` | Durch Arbeitsbereiche auf dem fokussierten Monitor scrollen |
| `Super + G` | Fenstergruppierung ein-/ausschalten |
| `Super + Alt + G` | Fenster aus der Gruppierung heraus verschieben |
| `Super + Alt + Tab` | Zwischen Fenstern in der Gruppierung durchwechseln |
| `Super + Alt + Shift + Tab` | Rückwärts zwischen Fenstern in der Gruppierung durchwechseln |
| `Super + Alt + Scroll Wheel` | Zwischen Fenstern in der Gruppierung durchwechseln |
| `Super + Alt + 1/2/3/4/5` | Zu einem bestimmten Fenster in der Gruppierung springen |
| `Super + Alt + Arrow` | Fenster in Pfeilrichtung in eine Gruppierung verschieben, einschließlich eines auf dem Monitor auf dieser Seite |
| `Super + Ctrl + Left/Right` | Zwischen Fenstern innerhalb einer Tiling-Gruppe wechseln |
| `Super + Ctrl + Z` | Auf dem Bildschirm hineinzoomen (wiederholen für mehr Zoom) |
| `Super + Ctrl + Alt + Z` | Vollständig vom Bildschirm herauszoomen |
| `Super + /` | Schrittweise vorwärts durch die Optionen für die Monitor-Skalierung gehen |
| `Super + Alt + /` | Schrittweise rückwärts durch die Optionen für die Monitor-Skalierung gehen |
| `Alt + Tab` | Vorwärts durch Fenster auf dem aktiven Arbeitsbereich durchwechseln |
| `Alt + Shift + Tab` | Rückwärts durch Fenster auf dem aktiven Arbeitsbereich durchwechseln |
| `Ctrl + Alt + Tab` | Fokus vorwärts durch Monitore durchwechseln |
| `Ctrl + Alt + Shift + Tab` | Fokus rückwärts durch Monitore durchwechseln |
| `Super + I` | Eingabesprache wechseln (mit mehr als einem Layout oder einer Eingabemethode) |
| `Super + Shift + I` | Eingabesprache zurückwechseln |

Auf einem Touchpad wechseln Drei- und Vier-Finger-Wischgesten Arbeitsbereiche, verschieben Fenster und öffnen das Menü und die Quake-Konsole; siehe [Tastatur, Maus und Trackpad](34-keyboard-mouse-trackpad.md) für die Gesten.

Zur Größenänderung werden die beiden Tasten rechts von 0 verwendet, was auch immer deine Tastatur darauf druckt: `-` und `=` auf US-Tastaturen, `+` und `´` auf dänischen und schwedischen, `+` und `\` auf norwegischen, `ß` und `´` auf deutschen, `'` und `¡` auf spanischen und `-` und `^` auf japanischen (JIS). `Super + K` listet sie so auf, wie deine Tastatur sie bedruckt. Auf JIS ist `Super + ^` gleich `Super + Equal`, während `Super + Shift + -` (was `=` eingibt) gleich `Super + Shift + Minus` ist. Die Monitor-Skalierung und der Passwortmanager verwenden `/`; auf Layouts, die `/` nur mit Shift eingeben, wie die meisten europäischen, verwenden sie stattdessen die Taste links von der rechten Shift-Taste (`-` auf dänischen und deutschen).

## Systemsteuerung

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Audio-Bedienfeld |
| `Super + Ctrl + B` | Bluetooth-Bedienfeld |
| `Super + Ctrl + N` | Wi-Fi/Netzwerk-Bedienfeld |
| `Super + Ctrl + D` | Anzeige-Bedienfeld |
| `Super + Ctrl + P` | Energie-Bedienfeld |
| `Super + Ctrl + X` | Agents-Bedienfeld |
| `Super + Ctrl + Alt + D` | Kalender-Bedienfeld |
| `Super + Ctrl + Alt + E` | Weltuhr-Bedienfeld |
| `Super + Ctrl + 1-9` | Leisten-Bedienfeld nach Position ein-/ausschalten |
| `Super + Ctrl + S` | Teilen-Menü (via LocalSend) |
| `Super + Ctrl + C` | Aufnahme-Steuerung (Screenshot/-Aufnahme/Picker) |
| `Super + Ctrl + O` | Menü ein-/ausschalten |
| `Super + Ctrl + H` | Hardware-Menü |
| `Super + Ctrl + E` | Emoji-Auswahl |
| `Super + Ctrl + .` | Medien transkodieren |
| `Super + Shift + Ctrl + A` | Deinen Standard-Agent starten |
| `Power` key | Systemmenü |
| `Super + Shift + Copilot` key | Omarchy-Menü |

## Anpassungen

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale Bildschirmhelligkeit |
| `Shift + Brightness Down` | Minimale Bildschirmhelligkeit |
| `Alt + Brightness Up/Down` | Präzise Helligkeitsänderungen um 1 % |
| `Alt + Volume Up/Down` | Präzise Lautstärkeänderungen um 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbeleuchtung heller/dunkler |
| `Keyboard Backlight` | Stufen der Tastaturbeleuchtung durchwechseln |
| `Ctrl + Brightness Up/Down` | Tastaturbeleuchtung heller/dunkler, auf Tastaturen ohne eigene Tasten dafür |
| `Mic Mute` | Mikrofon stummschalten |
| `Shift + Mute` | Audioausgabe wechseln |
| `Touchpad Toggle` | Touchpad ein- oder ausschalten |
| `Display` key | Arbeitsbereich-Layout durchwechseln |
| `Alt + Play` | Nächster Titel |
| `Alt + Shift + Play` | Vorheriger Titel |

## Apps starten

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmux-Terminal |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` or `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (privat/Inkognito) |
| `Super + Shift + F` | Dateimanager |
| `Super + Shift + Alt + F` | Dateimanager im cwd des Terminals |
| `Super + Shift + M` | Musik (Spotify) |
| `Super + Shift + Alt + M` | Musik (cliamp) |
| `Super + Shift + /` | Passwortmanager (1password) |
| `Super + Shift + Q` or `Calculator` key | Rechner (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, sobald installiert) |
| `Super + Shift + T` | Aktivität (btop) |
| `Super + Shift + N` | Editor (Plain oder deine gewählte Voreinstellung) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-Mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Neue E-Mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Messenger (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messenger (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messenger (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Schreiben (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (neuer Beitrag) |
| `Super + Shift + Y` | YouTube |

Belegungen in `~/.config/hypr/bindings.lua` ändern/hinzufügen.

## Universelle Zwischenablage

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + A` | Alles auswählen in Apps, die `Ctrl + A` unterstützen |
| `Super + C` | Kopieren |
| `Super + X` | Ausschneiden (nicht im Terminal) |
| `Super + V` | Einfügen |
| `Super + Ctrl + V` | Zwischenablage-Manager |

Normalerweise brauchst du unter Linux `Ctrl + Shift + C/V`, um im Terminal zu kopieren und einzufügen, und `Ctrl + C/V`, um es überall sonst zu tun. Diese vereinheitlichten Omarchy-Tastenkombinationen für die Zwischenablage funktionieren überall.

## Aufnahme

| Tastenkombination | Funktion |
| ------------------- | ------------------------------ |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot (dieselbe Aufnahme, für Tastaturen ohne Print Screen-Taste) |
| `Super + Ctrl + C` | Aufnahmemenü |
| `Alt + Print Screen` | Bildschirmaufnahme |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, unter Überspringen des Menüs (erneut drücken zum Stoppen) |
| `Super + Print Screen` | Farbauswahl |
| `Super + Ctrl + Print Screen` | Textextraktion in die Zwischenablage |
| `Super + Alt + [` | Webcam-Overlay während der Aufnahme kleiner machen |
| `Super + Alt + ]` | Webcam-Overlay während der Aufnahme größer machen |
| `Alt + Shift + L` | Aktuelle URL aus Webapp oder Browser kopieren |
| `Alt + Shift + D` | Das Video auf der aktuellen Seite nach `~/Videos` herunterladen |
| `Alt + Space` | Diktat starten/stoppen (erfordert _Setup > Defaults > Dictation_) |
| `Right Alt` | Gedrückt halten zum Diktieren (erfordert _Setup > Defaults > Dictation_) |

Bei Bildschirmaufnahmen fragt die Tastenkombination zuerst, welchen Ton du willst, und startet dann die Aufnahme. Drücke sie erneut, um zu stoppen. Siehe [Screenshots und Aufnahme](12-screenshots-recording.md) für die Details.

Alle Aufnahmeoptionen sind auch unter _Trigger > Capture_ im Omarchy-Menü (`Super + Space`) zugänglich.

## Benachrichtigungen

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + ,` | Auf die neueste Benachrichtigung reagieren: sie öffnen oder ihre einzige Schaltfläche drücken, aus ihren Auswahlmöglichkeiten wählen oder sie verwerfen, wenn sie keine hat |
| `Super + Shift + ,` | Alle Benachrichtigungen verwerfen |
| `Super + Ctrl + ,` | Benachrichtigungen mit der Tastatur steuern |
| `Super + Alt + ,` | Neueste Benachrichtigung verwerfen |
| `Super + Shift + Alt + ,` | Benachrichtigungsverlauf öffnen |
| `Super + Ctrl + Alt + ,` | Stummschalten von Benachrichtigungen ein-/ausschalten |

## Stil

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Ein neues Theme auswählen (auch `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Theme-Hintergrund auswählen (auch `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparenz bei einem Fenster ein-/ausschalten |
| `Super + Ctrl + Backspace` | Quadratisches Seitenverhältnis für ein einzelnes Fenster ein-/ausschalten |

Zusätzliche Hintergrundbilder liegen in `~/.config/omarchy/backgrounds/<theme name>`. Auch verfügbar über _Install > Style > Background_ im Omarchy-Menü.

Alle Stiloptionen sind auch unter _Appearance_ im Omarchy-Menü (`Super + Space`) zugänglich.

## Umschalter

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Sperren bei Leerlauf ein-/ausschalten |
| `Super + Ctrl + Delete` | Laptop-Anzeige ein-/ausschalten |
| `Super + Ctrl + Alt + Delete` | Spiegeln der Laptop-Anzeige ein-/ausschalten |
| `Super + Shift + Space` | Obere Leiste ein-/ausschalten |
| `Shift + Mute` | Zur nächsten Audioausgabe wechseln |
| `Shift + Play` | Zur nächsten Medienquelle wechseln |
| `Super + Shift + Backspace` | Fensterabstände ein-/ausschalten |
| `Super + Ctrl + Alt + F` | Vollbild-Desktop ein-/ausschalten (obere Leiste + Fensterabstände) |

## Erinnerungen

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Eine Erinnerung setzen |
| `Super + Ctrl + Alt + R` | Alle Erinnerungen ansehen |
| `Super + Ctrl + Shift + R` | Alle Erinnerungen löschen |

## Hinweise

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Uhrzeit als Benachrichtigung anzeigen |
| `Super + Ctrl + Alt + B` | Akku als Benachrichtigung anzeigen |
| `Super + Ctrl + Alt + W` | Wetter als Benachrichtigung ein-/ausschalten |

## Tmux

Die Prefix-Taste ist `Ctrl + Space` (`Ctrl + B` funktioniert auch). Du kannst diese Belegungen in `~/.config/tmux/tmux.conf` ändern.

### Bereiche

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Prefix + v` | Bereich daneben teilen (vertikal) |
| `Prefix + h` | Bereich darunter teilen (horizontal) |
| `Prefix + x` | Bereich beenden |
| `Prefix + z` | Bereich-Zoom ein-/ausschalten (Vollbild) |
| `Alt + Enter` | Bereich darunter teilen (kein Prefix) |
| `Alt + Shift + Enter` | Bereich daneben teilen (kein Prefix) |
| `Alt + Escape` | Bereich beenden (kein Prefix) |
| `Ctrl + Alt + Arrows` | Zwischen Bereichen wechseln |
| `Ctrl + Alt + Shift + Arrows` | Bereichsgrößen ändern |

### Fenster

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Prefix + c` | Neues Fenster |
| `Prefix + k` | Fenster beenden |
| `Prefix + r` | Fenster umbenennen |
| `Alt + 1-9` | Zu einem bestimmten Fenster gehen |
| `Alt + Arrow Left/Right` | Zwischen Fenstern wechseln |
| `Alt + Shift + Arrow Left/Right` | Fenster nach links/rechts verschieben |

### Sitzungen

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Prefix + C` | Neue Sitzung |
| `Prefix + K` | Sitzung beenden |
| `Prefix + R` | Sitzung umbenennen |
| `Prefix + N` | Nächste Sitzung |
| `Prefix + P` | Vorherige Sitzung |
| `Alt + Arrow Up/Down` | Zwischen Sitzungen wechseln |
| `Prefix + s` | Sitzungen auflisten |
| `Prefix + d` | Von Sitzung trennen |

### Kopiermodus (vi-Stil)

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopiermodus betreten |
| `v` | Auswahl beginnen (im Kopiermodus) |
| `y` | Auswahl kopieren (im Kopiermodus) |

### Allgemein

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguration neu laden |
| `Prefix + ?` | Tmux-Tastenkombinationen anzeigen |
| `Prefix + :` | Befehlseingabe |

### Tmux-Layout-Funktionen

Diese Funktionen müssen innerhalb einer Tmux-Sitzung ausgeführt werden.

| Befehl | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-Layout mit Editor, AI und Terminal erstellen |
| `tdlm <ai> [<second_ai>]` | Dev-Layout pro Unterverzeichnis erstellen |
| `tsl <count> <command>` | Schwarm-Layout mit mehreren Bereichen erstellen |

## Ghostty-Terminal

Das Ghostty-Terminal wird über _Install > Terminal_ über das Omarchy-Menü installiert.

| Tastenkombination | Funktion |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Neue Teilung darunter |
| `Ctrl + Shift + O` | Neue Teilung daneben |
| `Ctrl + Alt + Arrows` | Zwischen Teilungen wechseln |
| `Super + Ctrl + Shift + Arrows` | Teilungsgröße um 10 Zeilen ändern |
| `Super + Ctrl + Shift + Alt + Arrows` | Teilungsgröße um 100 Zeilen ändern |
| `Ctrl + Shift + T` | Neuer Tab |
| `Ctrl + Shift + Arrows` | Zwischen Tabs wechseln |
| `Alt + Numbers` | Zu einem bestimmten Tab gehen |
| `Shift + Pg Up/Down` | Durch den Verlauf scrollen |
| `Ctrl + Left mouse` | Link im Browser öffnen |

## Dateimanager

| Tastenkombination | Funktion |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Zu einem Pfad gehen |
| `Space` | Dateivorschau (Pfeile navigieren) |
| `Alt + Up` | Zum übergeordneten Ordner hochgehen |

## Neovim (mit lazyvim)

### Navigation

| Tastenkombination | Funktion |
| ------------------------ | ------------------------------- |
| `Space` | Befehlsoptionen anzeigen |
| `Space Space` | Datei über Fuzzy-Suche öffnen |
| `Space E` | Seitenleiste ein-/ausschalten |
| `Space G G` | Git-Steuerung anzeigen |
| `Space S G` | Dateiinhalt durchsuchen |
| `Ctrl + W W` | Zwischen Seitenleiste und Editor springen |
| `Ctrl + Left/right arrow` | Größe der Seitenleiste ändern |
| `Shift + H` | Zum linken Datei-Tab gehen |
| `Shift + L` | Zum rechten Datei-Tab gehen |
| `Space B D` | Datei-Tab schließen |

### In der Seitenleiste

| Tastenkombination | Funktion |
| ------------------------ | ------------------------------- |
| `A` | Neue Datei im übergeordneten Verzeichnis hinzufügen |
| `Shift + A` | Neues Unterverzeichnis im übergeordneten Verzeichnis hinzufügen |
| `D` | Markierte Datei/markiertes Verzeichnis löschen |
| `M` | Markierte Datei/markiertes Verzeichnis verschieben |
| `R` | Markierte Datei/markiertes Verzeichnis umbenennen |
| `?` | Hilfe für alle Befehle anzeigen |

[Alle von LazyVim konfigurierten Neovim-Tastenkombinationen ansehen](https://www.lazyvim.org/keymaps).

## Schnelle Emojis

Du kannst `Super + Ctrl + E` verwenden, um eine vollständige Emoji-Auswahl anzuzeigen, die die Auswahl in die Zwischenablage legt, oder du kannst diese Schnellzugriffsoptionen verwenden.

| Tastenkombination | EM | Hinweis |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | Lächeln |
| `Shift + CapsLock M C` | 😂 | Weinen |
| `Shift + CapsLock M L` | 😍 | Liebe |
| `Shift + CapsLock M V` | ✌️ | Sieg |
| `Shift + CapsLock M H` | ❤️ | Herz |
| `Shift + CapsLock M Y` | 👍 | Ja |
| `Shift + CapsLock M N` | 👎 | Nein |
| `Shift + CapsLock M F` | 🖕 | Fuck |
| `Shift + CapsLock M W` | 🤞 | Wunsch |
| `Shift + CapsLock M R` | 🤘 | Rock |
| `Shift + CapsLock M K` | 😘 | Kuss |
| `Shift + CapsLock M E` | 🙄 | Augenrollen |
| `Shift + CapsLock M I` | 😉 | Zwinkern |
| `Shift + CapsLock M P` | 🙏 | Beten |
| `Shift + CapsLock M D` | 🤤 | Sabbern |
| `Shift + CapsLock M M` | 💰 | Geld |
| `Shift + CapsLock M X` | 🎉 | Feiern |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | Anstoßen |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | Gruß |
| `Shift + CapsLock M A` |💪 | Arm |
| `Shift + CapsLock M B` |🤯 | Explodieren |

## Schnelle Vervollständigungen

| Tastenkombination | Vervollständigung |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (Gedankenstrich) |
| `Shift + CapsLock Space N` | Dein Name (wie bei der Einrichtung eingegeben) |
| `Shift + CapsLock Space E` | Deine E-Mail (wie bei der Einrichtung eingegeben) |

Du kannst weitere eigene hinzufügen, indem du `~/.XCompose` bearbeitest und dann `omarchy restart xcompose` im Terminal ausführst, damit die Änderungen übernommen werden.
