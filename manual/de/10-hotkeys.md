# Tastenkombinationen

Dies ist die Referenz für jede Tastenkombination, die Omarchy einrichtet. Du musst sie nicht auswendig lernen: `Super + K` zeigt alle wichtigen Tastenkombinationen auf dem Bildschirm an (`Super + Alt + K` für die Tmux-Tastenkombinationen und `Super + Ctrl + K` für die Herdr-Tastenkombinationen). Wenn du gerade erst anfängst, lies zuerst [Fenster & Arbeitsbereiche](08-navigation.md).

Super ist die Windows-Taste auf einer PC-Tastatur und Command auf einer Mac-Tastatur.

## Wie Tastenkombinationen aufgebaut sind

Jede Tastenkombination liegt auf einer Ebene, die durch ihre Modifikatoren festgelegt wird, und jede Ebene hat eine Aufgabe. Dadurch verschwimmen die Tastenkombinationen nicht miteinander, und du kannst meist erraten, wo etwas zu finden ist.

| Ebene | Was dort zu finden ist | Beispiele |
| --- | --- | --- |
| `Super + key` | Das System: Fenster, Arbeitsbereiche, Layouts und Kernmenüs | `Super + Space` Omarchy-Menü, `Super + W` Fenster schließen, `Super + F` Vollbild |
| `Super + Shift + key` | Apps | `Super + Shift + B` Browser, `Super + Shift + E` E-Mail, `Super + Shift + N` Editor |
| `Super + Ctrl + key` | Panels und Systemmenüs | `Super + Ctrl + A` Audio, `Super + Ctrl + N` Netzwerk, `Super + Ctrl + C` Aufnahme-Menü |
| `Super + Ctrl + Alt + key` | Schnellaktionen und Hinweise | `Super + Ctrl + Alt + T` Uhrzeit anzeigen, `Super + Ctrl + Alt + B` Akku, `Super + Ctrl + Alt + C` Screenshot |

Wenn du `Alt` zu einer Tastenkombination hinzufügst, erhältst du eine Variante derselben Sache, niemals etwas Unzusammenhängendes:

- `Super + Shift + B` öffnet den Browser; `Super + Shift + Alt + B` öffnet ein privates Fenster
- `Super + Shift + E` öffnet E-Mail; `Super + Shift + Alt + E` beginnt eine neue
- `Super + F` schaltet auf Vollbild; `Super + Alt + F` schaltet auf volle Breite
- `Super + Ctrl + C` öffnet das Aufnahme-Menü; `Super + Ctrl + Alt + C` überspringt das Menü und macht einen Screenshot

Beim Hinzufügen einer Tastenkombination:

1. Wähle die Ebene danach aus, was sie tut, und dann die Taste.
2. Verschiebe keine bestehende Tastenkombination, um Platz zu schaffen. Finde eine freie Taste auf der richtigen Ebene.
3. Verwende `Alt` nur für eine Variante der Tastenkombination ohne `Alt`.

Einige wenige Tastenkombinationen brechen diese Regeln, weil sie praktisch sind. `Shift` mit einem Pfeil oder `Tab` bewegt oder kehrt um, statt eine App zu öffnen, und `Print`, die Medientasten, `Alt + Tab` und `Ctrl + Alt + Del` funktionieren so wie überall sonst auch. Das sind Ausnahmen, keine Muster zum Nachmachen.

Wenn dir ein Standard nicht zusagt (etwa wenn du `Super + Shift + S` für Screenshots wie unter Windows willst), belege ihn unter _Setup > Keyboard > Keybindings_ im Omarchy-Menü neu.

## Navigation

Eine Einführung dazu findest du unter [Fenster & Arbeitsbereiche](08-navigation.md).

### Menüs und Hilfe

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-Menü (Apps und alles andere) |
| `Super + Alt + Space` | App-Raster |
| `Super + D` | Gespräch mit Omi starten oder beenden (sage „stop“, um zu beenden) |
| `Super + Escape` | Systemmenü (Ruhezustand, Neustart usw.) |
| `Super + Ctrl + L` | Computer sperren |
| `Super + K` | Alle Tastenkombinationen anzeigen |
| `Super + Alt + K` | Tmux-Tastenkombinationen anzeigen |
| `Super + Ctrl + K` | Herdr-Tastenkombinationen anzeigen |
| `Super + I` | Eingabesprache wechseln (bei mehr als einem Layout oder einer Eingabemethode) |
| `Super + Shift + I` | Eingabesprache zurückwechseln |

### Fenster und Fokus

| Tastenkombination | Funktion |
| --- | --- |
| `Super + W` or `Super + Q` | Fenster schließen |
| `Ctrl + Alt + Del` | Alle Fenster schließen |
| `Super + M` | Fenster ins Dock minimieren |
| `Super + T` | Fenster zwischen Tiling/Floating umschalten |
| `Super + J` | Fensterposition umschalten (horizontal/vertikal) |
| `Super + O` | Fenster in sticky'n'floating umschalten |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters |
| `Super + Arrow` | Fokus auf Fenster in Pfeilrichtung bewegen, am Bildschirmrand zum Monitor auf dieser Seite wechseln |
| `Super + Shift + Arrow` | Fenster mit einem anderen in Pfeilrichtung tauschen, einschließlich eines auf dem Monitor auf dieser Seite |
| `Super + Left Mouse` | Fenster herumziehen |
| `Super + Right Mouse` | Fenstergröße ändern |
| `Alt + Tab` | Vorwärts durch Fenster auf dem aktiven Arbeitsbereich wechseln |
| `Alt + Shift + Tab` | Rückwärts durch Fenster auf dem aktiven Arbeitsbereich wechseln |

### Layouts

| Tastenkombination | Funktion |
| --- | --- |
| `Super + L` | Durch die Layouts dwindle, floating und scrolling wechseln |
| `Super + Alt + L` | Durch die Layouts in umgekehrter Reihenfolge wechseln |

### Arbeitsbereiche

| Tastenkombination | Funktion |
| --- | --- |
| `Super + 1…9/0` | Zu einem bestimmten Arbeitsbereich (0 ist 10) auf dem fokussierten Monitor springen |
| `Super + Tab` | Zum nächsten Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + Tab` | Zum vorherigen Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Ctrl + Tab` | Zum früheren Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + 1…9/0` | Fenster auf einen Arbeitsbereich auf dem fokussierten Monitor verschieben |
| `Super + Shift + Alt + 1…9/0` | Fenster auf einen Arbeitsbereich auf dem fokussierten Monitor verschieben, ohne zu folgen |
| `Super + Scroll Wheel` | Durch Arbeitsbereiche auf dem fokussierten Monitor scrollen |
| `Super + S` | Vollständiges Scratchpad umschalten |
| `Super + Alt + S` | Fenster ins vollständige Scratchpad verschieben |
| `Super + U` | Agenten-Arbeitsbereich ein- oder ausblenden, in dem Agenten arbeiten, ohne dir im Weg zu sein |
| `Super + the key above Tab` (Gravis auf US-Layouts) | Quake-Konsole umschalten |
| `Super + Shift + the key above Tab` (Gravis auf US-Layouts) | Fenster in die Quake-Konsole verschieben |

Auf einem Touchpad wechseln Drei- und Vier-Finger-Wischgesten Arbeitsbereiche, verschieben Fenster und öffnen das Menü und die Quake-Konsole; siehe [Tastatur, Maus und Trackpad](35-keyboard-mouse-trackpad.md) für die Gesten.

### Monitore und Zoom

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Fenster auf den Monitor in dieser Richtung verschieben |
| `Super + Shift + Alt + Arrows` | Arbeitsbereich auf den Monitor in dieser Richtung verschieben |
| `Ctrl + Alt + Tab`| Fokus vorwärts durch Monitore wechseln |
| `Ctrl + Alt + Shift + Tab`| Fokus rückwärts durch Monitore wechseln |
| `Super + /` | Vorwärts durch Optionen für die Monitor-Skalierung gehen |
| `Super + Alt + /` | Rückwärts durch Optionen für die Monitor-Skalierung gehen |
| `Super + Ctrl + Z` | Bildschirm heranzoomen (wiederholen für mehr Zoom) |
| `Super + Ctrl + Alt + Z` | Bildschirm vollständig herauszoomen |

### Fenstergröße ändern

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Minus` | Fenster nach links erweitern |
| `Super + Equal` | Fenster nach links verkleinern |
| `Super + Shift + Minus` | Fenster nach oben verkleinern |
| `Super + Shift + Equal` | Fenster nach unten erweitern |
| `Super + Alt + Minus/Equal` | Gleiche Größenänderung in kleineren Schritten |
| `Super + Ctrl + Minus/Equal` | Gleiche Größenänderung in größeren Schritten |
| `Super + Alt + Home` | Fensterbreite speichern |
| `Super + Home` | Gespeicherte Fensterbreite wiederherstellen |

Die Größenänderung nutzt die beiden Tasten rechts von 0, egal was deine Tastatur darauf druckt: `-` und `=` auf US-Tastaturen, `+` und `´` auf dänischen und schwedischen, `+` und `\` auf norwegischen, `ß` und `´` auf deutschen, `'` und `¡` auf spanischen und `-` und `^` auf japanischen (JIS). `Super + K` listet sie so auf, wie deine Tastatur sie druckt. Auf JIS ist `Super + ^` gleich `Super + Equal`, während `Super + Shift + -` (das `=` eingibt) gleich `Super + Shift + Minus` ist. Monitor-Skalierung und der Passwortmanager nutzen `/`; auf Layouts, die `/` nur mit Shift eingeben, wie die meisten europäischen, nutzen sie stattdessen die Taste links von der rechten Shift-Taste (`-` auf dänischen und deutschen).

### Fenstergruppen

| Tastenkombination | Funktion |
| --- | --- |
| `Super + G` | Fenstergruppierung umschalten |
| `Super + Alt + G` | Fenster aus der Gruppierung herausbewegen |
| `Super + Alt + Tab` | Zwischen Fenstern in der Gruppierung wechseln |
| `Super + Alt + Shift + Tab` | Rückwärts zwischen Fenstern in der Gruppierung wechseln |
| `Super + Alt + Scroll Wheel` | Zwischen Fenstern in der Gruppierung wechseln |
| `Super + Alt + 1/2/3/4/5` | Zu einem bestimmten Fenster in der Gruppierung springen |
| `Super + Alt + Arrow` | Fenster in Pfeilrichtung in eine Gruppierung bewegen, einschließlich eines auf dem Monitor auf dieser Seite |
| `Super + Ctrl + Left/Right` | Zwischen Fenstern innerhalb einer Tiling-Gruppe wechseln |

## Systemsteuerung

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audio-Panel    |
| `Super + Ctrl + B`           | Bluetooth-Panel    |
| `Super + Ctrl + N`           | Wifi/Netzwerk-Panel    |
| `Super + Ctrl + D`           | Anzeige-Panel    |
| `Super + Ctrl + P`           | Power-Panel    |
| `Super + Ctrl + X`           | Agenten-Panel    |
| `Super + Ctrl + Alt + D`           | Kalender-Panel    |
| `Super + Ctrl + Alt + E`           | Weltuhr-Panel    |
| `Super + Ctrl + 1-9`           | Leisten-Panel nach Position umschalten    |
| `Super + Ctrl + S` | Teilen-Menü (über LocalSend) |
| `Super + Ctrl + C` | Aufnahme-Menü (Screenshot, Aufnahme, Farbwähler) |
| `Super + Ctrl + O` | Toggle-Menü |
| `Super + Ctrl + H` | Hardware-Menü |
| `Super + Ctrl + E` | Emoji-Auswahl |
| `Super + Ctrl + .` | Medien transkodieren |
| `Super + Shift + Ctrl + A` | Deinen Standard-Agenten starten |
| `Power` key | Systemmenü |
| `Copilot` key | Gespräch mit Omi starten oder beenden |

## Anpassungen

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale Bildschirmhelligkeit |
| `Shift + Brightness Down` | Minimale Bildschirmhelligkeit |
| `Alt + Brightness Up/Down` | Präzise Helligkeitsänderungen um 1 % |
| `Alt + Volume Up/Down` | Präzise Lautstärkeänderungen um 1 % |
| `Keyboard Brightness Up/Down` | Tastaturbeleuchtung heller/dunkler |
| `Keyboard Backlight` | Durch die Stufen der Tastaturbeleuchtung wechseln |
| `Ctrl + Brightness Up/Down` | Tastaturbeleuchtung heller/dunkler, auf Tastaturen ohne eigene Tasten |
| `Mic Mute` | Mikrofon stumm schalten |
| `Shift + Mute` | Audioausgabe wechseln |
| `Touchpad Toggle` | Touchpad ein- oder ausschalten |
| `Display` key | Durch das Arbeitsbereich-Layout wechseln |
| `Alt + Play` | Nächster Titel |
| `Alt + Shift + Play` | Vorheriger Titel |

## Apps starten

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-Terminal |
| `Super + Ctrl + Return` | Herdr (Agenten-Manager) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privat/Inkognito)    |
| `Super + Shift + F`           | Dateimanager    |
| `Super + Shift + Alt + F`           | Dateimanager im cwd des Terminals    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Passwortmanager (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Taschenrechner (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, sobald installiert)    |
| `Super + Shift + T`           | Aktivität (btop)    |
| `Super + Shift + N`           | Editor (Plain oder dein gewählter Standard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-Mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Neue E-Mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | KI (ChatGPT)  |
| `Super + Shift + Alt + A`           | KI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Schreiben (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (neuer Beitrag) |
| `Super + Shift + Y`           | YouTube |

Ändere oder füge Tastenkombinationen unter _Setup > Keyboard > Keybindings_ hinzu.

In der China-Edition führen die Tastenkombinationen für Dienste, die in Festlandchina nicht funktionieren, zu ihren lokalen Pendants: `Super + Shift + A` öffnet DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap und `Super + Shift + X` Weibo. Die Tastenkombinationen für Spotify, Signal, HEY, WhatsApp, Google Messages und Google Photos bleiben dort unbelegt.

## Universelle Zwischenablage

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | In Apps, die `Ctrl + A` unterstützen, alles auswählen    |
| `Super + C`           | Kopieren    |
| `Super + X`           | Ausschneiden (nicht im Terminal)    |
| `Super + V`           | Einfügen    |
| `Super + Ctrl + V`           | Zwischenablage-Manager    |

Diese funktionieren überall, auch im Terminal. Siehe [Zwischenablage](11-unified-clipboard-history.md).

## Aufnahme

| Tastenkombination              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (dieselbe Aufnahme, für Tastaturen ohne Print Screen-Taste) |
| `Super + Ctrl + C` | Aufnahme-Menü |
| `Alt + Print Screen`            | Bildschirmaufnahme                     |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, ohne Menü (erneut drücken zum Beenden) |
| `Super + Print Screen` | Farbwähler |
| `Super + Ctrl + Print Screen` | Textextraktion in die Zwischenablage |
| `Super + Alt + [` | Webcam-Overlay während der Aufnahme kleiner machen |
| `Super + Alt + ]` | Webcam-Overlay während der Aufnahme größer machen |
| `Alt + Shift + L` | Aktuelle URL aus Webapp oder Browser kopieren |
| `Alt + Shift + D` | Video auf der aktuellen Seite nach `~/Videos` herunterladen |
| `Alt + Space` | Diktat starten/beenden (erfordert _Setup > Dictation > Engine_) |
| `Right Alt` | Zum Diktieren gedrückt halten (erfordert _Setup > Dictation > Engine_) |

Bei Bildschirmaufnahmen fragt die Tastenkombination zuerst, welches Audio du willst, und startet dann die Aufnahme. Drücke sie erneut, um zu stoppen. Siehe [Screenshots und Aufnahme](14-screenshots-recording.md) für die Details.

Alle Aufnahmeoptionen sind auch unter _Trigger > Capture_ im Omarchy-Menü (`Super + Space`) verfügbar.

## Benachrichtigungen

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Auf neueste Benachrichtigung reagieren: sie öffnen oder ihren einzigen Button drücken, aus ihren Optionen wählen oder sie verwerfen, wenn sie keine hat  |
| `Super + Shift + ,` | Alle Benachrichtigungen verwerfen |
| `Super + Ctrl + ,` | Benachrichtigungen mit der Tastatur steuern  |
| `Super + Alt + ,` | Neueste Benachrichtigung verwerfen  |
| `Super + Shift + Alt + ,` | Benachrichtigungsverlauf öffnen  |
| `Super + Ctrl + Alt + ,` | Stummschalten von Benachrichtigungen umschalten  |

## Stil

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Neues Theme auswählen (auch `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Theme-Hintergrund auswählen (auch `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparenz eines Fensters umschalten |
| `Super + Ctrl + Backspace` | Quadratisches Seitenverhältnis für ein einzelnes Fenster umschalten |

Füge eigene Hintergrundbilder mit _Appearance > Background > Install_ im Omarchy-Menü hinzu.

Alle Stiloptionen sind auch unter _Appearance_ im Omarchy-Menü (`Super + Space`) verfügbar.

## Umschalten

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Sperren bei Inaktivität umschalten |
| `Super + Ctrl + Delete` | Laptop-Display ein-/ausschalten |
| `Super + Ctrl + Alt + Delete` | Spiegeln des Laptop-Displays umschalten |
| `Super + Shift + Space` | Obere Leiste umschalten  |
| `Shift + Play` | Zur nächsten Medienquelle wechseln |
| `Super + Shift + Backspace` | Fensterabstände umschalten |
| `Super + Ctrl + Alt + F` | Vollbild-Desktop umschalten (obere Leiste + Fensterabstände) |

## Erinnerungen

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Erinnerung erstellen  |
| `Super + Ctrl + Alt + R` | Alle Erinnerungen anzeigen  |
| `Super + Ctrl + Shift + R` | Alle Erinnerungen löschen  |

## Hinweise

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Uhrzeit als Benachrichtigung anzeigen  |
| `Super + Ctrl + Alt + B` | Akku als Benachrichtigung anzeigen  |
| `Super + Ctrl + Alt + W` | Wetter als Benachrichtigung umschalten  |

## Tmux

Die meisten Tmux-Tastenkombinationen beginnen mit der Prefix-Taste: Drücke sie, lasse sie los und drücke dann die nächste Taste. Das Prefix ist `Ctrl + Space` (`Ctrl + B` funktioniert auch). Du kannst diese Tastenkombinationen in `~/.config/tmux/tmux.conf` ändern. Was Tmux ist, erfährst du unter [Terminal](25-terminal.md#tmux).

### Bereiche

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Bereich daneben teilen (vertikal) |
| `Prefix + h` | Bereich darunter teilen (horizontal) |
| `Prefix + x` | Bereich beenden |
| `Prefix + z` | Bereich-Zoom umschalten (Vollbild) |
| `Alt + Return` | Bereich darunter teilen (ohne Prefix) |
| `Alt + Shift + Return` | Bereich daneben teilen (ohne Prefix) |
| `Alt + Escape` | Bereich beenden (ohne Prefix) |
| `Ctrl + Alt + Arrows` | Zwischen Bereichen wechseln |
| `Ctrl + Alt + Shift + Arrows` | Bereichsgröße ändern |

### Fenster

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Neues Fenster |
| `Prefix + k` | Fenster beenden |
| `Prefix + r` | Fenster umbenennen |
| `Alt + 1-9` | Zu einem bestimmten Fenster gehen |
| `Alt + Arrow Left/Right` | Zwischen Fenstern wechseln |
| `Alt + Shift + Arrow Left/Right` | Fenster nach links/rechts verschieben |

### Sitzungen

| Tastenkombination                  | Funktion              |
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

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopiermodus aufrufen |
| `v` | Auswahl beginnen (im Kopiermodus) |
| `y` | Auswahl kopieren (im Kopiermodus) |

### Allgemein

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguration neu laden |
| `Prefix + ?` | Tmux-Tastenkombinationen anzeigen |
| `Prefix + :` | Eingabeaufforderung |

### Tmux-Layout-Funktionen

Diese Funktionen müssen innerhalb einer Tmux-Sitzung ausgeführt werden. Wie jede einzelne aussieht, erfährst du unter [Tmux-Layout-Funktionen](25-terminal.md#tmux-layout-functions).

| Befehl | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-Layout mit Editor, KI und Terminal erstellen |
| `tdlm <ai> [<second_ai>]` | Dev-Layout pro Unterverzeichnis erstellen |
| `tds` | Dev-Quadrat mit Editor, Diff-Watcher, Terminal und opencode erstellen |
| `tsl <count> <command>` | Multi-Pane-Schwarm-Layout erstellen |

## Ghostty-Terminal

Ghostty ist eines der [Terminals](25-terminal.md), die du über _Install > Terminal_ im Omarchy-Menü installieren kannst.

| Tastenkombination                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Neuer Split darunter |
| `Ctrl + Shift + O` | Neuer Split daneben |
| `Ctrl + Alt + Arrows` | Zwischen Splits wechseln |
| `Super + Ctrl + Shift + Arrows` | Split-Größe um 10 Zeilen ändern |
| `Super + Ctrl + Shift + Alt + Arrows` | Split-Größe um 100 Zeilen ändern |
| `Ctrl + Shift + T` | Neuer Tab  |
| `Ctrl + Shift + Arrows` | Zwischen Tabs wechseln |
| `Alt + Numbers` | Zu einem bestimmten Tab gehen |
| `Shift + Pg Up/Down` | Verlauf scrollen |
| `Ctrl + Left mouse` | Link im Browser öffnen |

## Dateimanager

| Tastenkombination              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Zu Pfad gehen                     |
| `Space`               | Datei vorschauen (Pfeile navigieren) |
| `Alt + Up`       | Zum übergeordneten Ordner gehen        |

## Neovim (w/ lazyvim)

### Navigation

| Tastenkombination                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Befehlsoptionen anzeigen            |
| `Space Space`              | Datei per Fuzzy-Suche öffnen      |
| `Space E`                  | Sidebar umschalten                  |
| `Space G G`                | Git-Steuerung anzeigen               |
| `Space S G`                | Dateiinhalt durchsuchen             |
| `Ctrl + W W`               | Zwischen Sidebar und Editor springen |
| `Ctrl + Left/right arrow`  | Größe der Sidebar ändern          |
| `Shift + H`                      | Zum linken Datei-Tab gehen             |
| `Shift + L`                      | Zum rechten Datei-Tab gehen            |
| `Space B D`                | Datei-Tab schließen                  |

### In der Sidebar

| Tastenkombination                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Neue Datei im übergeordneten Verzeichnis hinzufügen      |
| `Shift + A`                | Neues Unterverzeichnis im übergeordneten Verzeichnis hinzufügen    |
| `D`                        | Markierte Datei/markiertes Verzeichnis löschen     |
| `M`                        | Markierte Datei/markiertes Verzeichnis verschieben       |
| `R`                        | Markierte Datei/markiertes Verzeichnis umbenennen     |
| `?`                        | Hilfe für alle Befehle anzeigen      |

[Alle von LazyVim konfigurierten Neovim-Tastenkombinationen ansehen](https://www.lazyvim.org/keymaps).

## Schnelle Emojis

Du kannst `Super + Ctrl + E` verwenden, um eine vollständige Emoji-Auswahl anzuzeigen, die deine Auswahl direkt in die App eingibt, in der du dich befindest, oder du kannst diese Schnellzugriffsoptionen nutzen. Drücke `Shift + CapsLock`, lasse los und tippe dann die beiden folgenden Tasten.

| Tastenkombination       | EM | Hinweis       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | Lächeln      |
| `Shift + CapsLock M C` | 😂 | Weinen        |
| `Shift + CapsLock M L` | 😍 | Liebe       |
| `Shift + CapsLock M V` | ✌️ | Sieg    |
| `Shift + CapsLock M H` | ❤️ | Herz      |
| `Shift + CapsLock M Y` | 👍 | Ja        |
| `Shift + CapsLock M N` | 👎 | Nein         |
| `Shift + CapsLock M F` | 🖕 | Fuck       |
| `Shift + CapsLock M W` | 🤞 | Wunsch       |
| `Shift + CapsLock M R` | 🤘 | Rock       |
| `Shift + CapsLock M K` | 😘 | Kuss       |
| `Shift + CapsLock M E` | 🙄 | Augenrollen    |
| `Shift + CapsLock M I` | 😉 | Zwinkern       |
| `Shift + CapsLock M P` | 🙏 | Beten |
| `Shift + CapsLock M D` | 🤤 | Sabbern      |
| `Shift + CapsLock M M` | 💰 | Geld      |
| `Shift + CapsLock M X` | 🎉 | Feiern |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | Anstoßen      |
| `Shift + CapsLock M O` |👌 | Ok |
| `Shift + CapsLock M G` |👋 | Begrüßung |
| `Shift + CapsLock M A` |💪 | Arm |
| `Shift + CapsLock M B` |🤯 | Umgehauen |

## Schnelle Vervollständigungen

| Tastenkombination       | Vervollständigung       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (Geviertstrich)   |
| `Shift + CapsLock Space N` | Dein Name (wie bei der Einrichtung eingegeben)  |
| `Shift + CapsLock Space E` | Deine E-Mail (wie bei der Einrichtung eingegeben)  |

Du kannst weitere eigene hinzufügen, indem du `~/.XCompose` bearbeitest und dann `omarchy restart xcompose` im Terminal ausführst, damit die Änderungen übernommen werden.
