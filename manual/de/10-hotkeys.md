# Tastenkürzel

Das ist die Referenz für jedes Tastenkürzel, das Omarchy einrichtet. Du musst sie nicht auswendig lernen: `Super + K` zeigt alle wichtigen Tastenkürzel auf dem Bildschirm an (`Super + Alt + K` für die von Tmux und `Super + Ctrl + K` für die von Herdr). Wenn du gerade erst anfängst, lies zuerst [Fenster & Arbeitsbereiche](08-navigation.md).

Super ist die Windows-Taste auf einer PC-Tastatur und Command auf einer Mac-Tastatur.

## Wie Tastenkürzel aufgebaut sind

Jedes Tastenkürzel liegt auf einer Ebene, die durch seine Modifikatoren festgelegt wird, und jede Ebene hat eine Aufgabe. Dadurch verschwimmen die Tastenkürzel nicht miteinander, und du kannst meist erraten, wo etwas zu finden ist.

| Ebene | Was dort liegt | Beispiele |
| --- | --- | --- |
| `Super + key` | Das System: Fenster, Arbeitsbereiche, Layouts und Kernmenüs | `Super + Space` Omarchy-Menü, `Super + W` Fenster schließen, `Super + F` Vollbild |
| `Super + Shift + key` | Apps | `Super + Shift + B` Browser, `Super + Shift + E` E-Mail, `Super + Shift + N` Editor |
| `Super + Ctrl + key` | Panels und Systemmenüs | `Super + Ctrl + A` Audio, `Super + Ctrl + N` Netzwerk, `Super + Ctrl + C` Aufnahme-Menü |
| `Super + Ctrl + Alt + key` | Schnellaktionen und Hinweise | `Super + Ctrl + Alt + T` Uhrzeit anzeigen, `Super + Ctrl + Alt + B` Akku, `Super + Ctrl + Alt + C` Screenshot |

Wenn du einem Tastenkürzel `Alt` hinzufügst, erhältst du eine Variante derselben Sache, niemals etwas Unzusammenhängendes:

- `Super + Shift + B` öffnet den Browser; `Super + Shift + Alt + B` öffnet ein privates Fenster
- `Super + Shift + E` öffnet E-Mail; `Super + Shift + Alt + E` startet eine neue E-Mail
- `Super + F` wechselt ins Vollbild; `Super + Alt + F` wechselt auf volle Breite
- `Super + Ctrl + C` öffnet das Aufnahme-Menü; `Super + Ctrl + Alt + C` überspringt das Menü und macht einen Screenshot

Wenn du ein Tastenkürzel hinzufügst:

1. Wähle die Ebene danach, was es tut, und wähle dann die Taste.
2. Verschiebe kein bestehendes Tastenkürzel, um Platz zu machen. Finde eine freie Taste auf der richtigen Ebene.
3. Verwende `Alt` nur für eine Variante des Tastenkürzels ohne `Alt`.

Ein paar Tastenkürzel brechen diese Regeln, weil es praktisch ist. `Shift` mit einer Pfeiltaste oder `Tab` bewegt oder kehrt um, statt eine App zu öffnen, und `Print`, die Medientasten, `Alt + Tab` und `Ctrl + Alt + Del` funktionieren so wie überall sonst auch. Das sind Ausnahmen, keine Muster zum Nachmachen.

Wenn dir eine Standardeinstellung nicht passt (etwa wenn du wie unter Windows `Super + Shift + S` für Screenshots willst), binde sie im Omarchy-Menü unter _Setup > Keyboard > Keybindings_ neu.

## Navigieren

Eine Einführung dazu findest du unter [Fenster & Arbeitsbereiche](08-navigation.md).

### Menüs und Hilfe

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-Menü (Apps und alles andere) |
| `Super + Alt + Space` | App-Raster |
| `Super + D` | Gespräch mit Omavoice starten oder beenden (sage „stop“, um zu beenden) |
| `Super + Escape` | Systemmenü (Ruhezustand, Neustart usw.) |
| `Super + Ctrl + L` | Computer sperren |
| `Super + K` | Alle Tastenkürzel anzeigen |
| `Super + Alt + K` | Tmux-Tastenkürzel anzeigen |
| `Super + Ctrl + K` | Herdr-Tastenkürzel anzeigen |
| `Super + I` | Eingabesprache wechseln (bei mehr als einem Layout oder einer Eingabemethode) |
| `Super + Shift + I` | Eingabesprache zurückwechseln |

### Fenster und Fokus

| Tastenkürzel | Funktion |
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
| `Super + Arrow` | Fokus auf das Fenster in Pfeilrichtung bewegen, am Bildschirmrand auf den Monitor auf dieser Seite wechseln |
| `Super + Shift + Arrow` | Fenster mit einem anderen in Pfeilrichtung tauschen, auch mit einem auf dem Monitor auf dieser Seite |
| `Super + Left Mouse` | Fenster ziehen |
| `Super + Right Mouse` | Fenstergröße ändern |
| `Alt + Tab` | Vorwärts durch die Fenster im aktiven Arbeitsbereich blättern |
| `Alt + Shift + Tab` | Rückwärts durch die Fenster im aktiven Arbeitsbereich blättern |

### Layouts

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + L` | Durch die Layouts dwindle, floating und scrolling blättern |
| `Super + Alt + L` | Durch die Layouts in umgekehrter Reihenfolge blättern |

### Arbeitsbereiche

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + 1…9/0` | Zu einem bestimmten Arbeitsbereich (0 ist 10) auf dem fokussierten Monitor springen |
| `Super + Tab` | Zum nächsten Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + Tab` | Zum vorherigen Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Ctrl + Tab` | Zum früheren Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + 1…9/0` | Fenster in einen Arbeitsbereich auf dem fokussierten Monitor verschieben |
| `Super + Shift + Alt + 1…9/0` | Fenster in einen Arbeitsbereich auf dem fokussierten Monitor verschieben, ohne ihm zu folgen |
| `Super + Scroll Wheel` | Durch die Arbeitsbereiche auf dem fokussierten Monitor scrollen |
| `Super + S` | Vollständiges Scratchpad umschalten |
| `Super + Alt + S` | Fenster ins vollständige Scratchpad verschieben |
| `Super + U` | Den Agenten-Arbeitsbereich ein- oder ausblenden, in dem Agenten arbeiten, ohne dir im Weg zu sein |
| `Super + the key above Tab` (grave on US layouts) | Quake-Konsole umschalten |
| `Super + Shift + the key above Tab` (grave on US layouts) | Fenster in die Quake-Konsole verschieben |

Auf einem Touchpad wechseln Wischgesten mit drei und vier Fingern Arbeitsbereiche, verschieben Fenster und öffnen das Menü und die Quake-Konsole; die Gesten findest du unter [Tastatur, Maus und Trackpad](35-keyboard-mouse-trackpad.md).

### Monitore und Zoom

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Fenster auf den Monitor in dieser Richtung verschieben |
| `Super + Shift + Alt + Arrows` | Arbeitsbereich auf den Monitor in dieser Richtung verschieben |
| `Ctrl + Alt + Tab`| Fokus vorwärts durch die Monitore blättern |
| `Ctrl + Alt + Shift + Tab`| Fokus rückwärts durch die Monitore blättern |
| `Super + /` | Schrittweise vorwärts durch die Optionen für die Monitor-Skalierung gehen |
| `Super + Alt + /` | Schrittweise rückwärts durch die Optionen für die Monitor-Skalierung gehen |
| `Super + Ctrl + Z` | Auf dem Bildschirm heranzoomen (für mehr Zoom wiederholen) |
| `Super + Ctrl + Alt + Z` | Vom Bildschirm vollständig herauszoomen |

### Fenstergröße ändern

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + Minus` | Fenster nach links erweitern |
| `Super + Equal` | Fenster von links verkleinern |
| `Super + Shift + Minus` | Fenster nach oben verkleinern |
| `Super + Shift + Equal` | Fenster nach unten erweitern |
| `Super + Alt + Minus/Equal` | Gleiche Größenänderung in kleineren Schritten |
| `Super + Ctrl + Minus/Equal` | Gleiche Größenänderung in größeren Schritten |
| `Super + Alt + Home` | Fensterbreite speichern |
| `Super + Home` | Gespeicherte Fensterbreite wiederherstellen |

Zum Ändern der Größe dienen die beiden Tasten rechts von 0, egal was deine Tastatur darauf druckt: `-` und `=` auf US-Tastaturen, `+` und `´` auf dänischen und schwedischen, `+` und `\` auf norwegischen, `ß` und `´` auf deutschen, `'` und `¡` auf spanischen und `-` und `^` auf japanischen (JIS). `Super + K` listet sie so auf, wie deine Tastatur sie druckt. Auf JIS ist `Super + ^` gleich `Super + Equal`, während `Super + Shift + -` (was `=` eingibt) gleich `Super + Shift + Minus` ist. Die Monitor-Skalierung und der Passwortmanager verwenden `/`; auf Layouts, die `/` nur mit Shift eingeben, wie die meisten europäischen, verwenden sie stattdessen die Taste links von der rechten Shift-Taste (`-` auf dänischen und deutschen).

### Fenstergruppen

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + G` | Fenstergruppierung umschalten |
| `Super + Alt + G` | Fenster aus der Gruppierung herausbewegen |
| `Super + Alt + Tab` | Zwischen Fenstern in der Gruppe blättern |
| `Super + Alt + Shift + Tab` | Rückwärts zwischen Fenstern in der Gruppe blättern |
| `Super + Alt + Scroll Wheel` | Zwischen Fenstern in der Gruppe blättern |
| `Super + Alt + 1/2/3/4/5` | Zu einem bestimmten Fenster in der Gruppe springen |
| `Super + Alt + Arrow` | Fenster in Pfeilrichtung in eine Gruppe bewegen, auch eines auf dem Monitor auf dieser Seite |
| `Super + Ctrl + Left/Right` | Zwischen Fenstern innerhalb einer Tiling-Gruppe wechseln |

## Systemsteuerung

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audio-Panel    |
| `Super + Ctrl + B`           | Bluetooth-Panel    |
| `Super + Ctrl + N`           | Wi-Fi/Netzwerk-Panel    |
| `Super + Ctrl + D`           | Display-Panel    |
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
| `Super + Shift + Copilot` key | Omarchy-Menü |

## Anpassungen

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale Bildschirmhelligkeit |
| `Shift + Brightness Down` | Minimale Bildschirmhelligkeit |
| `Alt + Brightness Up/Down` | Präzise Helligkeitsänderungen um 1% |
| `Alt + Volume Up/Down` | Präzise Lautstärkeänderungen um 1% |
| `Keyboard Brightness Up/Down` | Tastaturbeleuchtung heller/dunkler |
| `Keyboard Backlight` | Die Stufen der Tastaturbeleuchtung durchwechseln |
| `Ctrl + Brightness Up/Down` | Tastaturbeleuchtung heller/dunkler, auf Tastaturen ohne eigene Tasten dafür |
| `Mic Mute` | Das Mikrofon stumm schalten |
| `Shift + Mute` | Audioausgabe wechseln |
| `Touchpad Toggle` | Das Touchpad ein- oder ausschalten |
| `Display` key | Das Arbeitsbereich-Layout durchwechseln |
| `Alt + Play` | Nächster Titel |
| `Alt + Shift + Play` | Vorheriger Titel |

## Apps starten

| Tastenkürzel                  | Funktion              |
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

Ändere oder füge Tastenkürzel unter _Setup > Keyboard > Keybindings_ hinzu.

In der China-Edition führen die Tastenkürzel für Dienste, die in Festlandchina nicht funktionieren, zu ihren lokalen Alternativen: `Super + Shift + A` öffnet DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap und `Super + Shift + X` Weibo. Die Tastenkürzel für Spotify, Signal, HEY, WhatsApp, Google Messages und Google Photos bleiben dort unbelegt.

## Universelle Zwischenablage

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | In Apps, die `Ctrl + A` unterstützen, alles auswählen    |
| `Super + C`           | Kopieren    |
| `Super + X`           | Ausschneiden (nicht im Terminal)    |
| `Super + V`           | Einfügen    |
| `Super + Ctrl + V`           | Zwischenablagen-Manager    |

Diese funktionieren überall, auch im Terminal. Siehe [Zwischenablage](11-unified-clipboard-history.md).

## Aufnahme

| Tastenkürzel              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (dieselbe Aufnahme, für Tastaturen ohne Print Screen-Taste) |
| `Super + Ctrl + C` | Aufnahme-Menü |
| `Alt + Print Screen`            | Bildschirmaufnahme                     |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, ohne das Menü (erneut drücken zum Beenden) |
| `Super + Print Screen` | Farbwähler |
| `Super + Ctrl + Print Screen` | Textextraktion in die Zwischenablage |
| `Super + Alt + [` | Webcam-Overlay während der Aufnahme kleiner machen |
| `Super + Alt + ]` | Webcam-Overlay während der Aufnahme größer machen |
| `Alt + Shift + L` | Aktuelle URL aus Webapp oder Browser kopieren |
| `Alt + Shift + D` | Das Video auf der aktuellen Seite nach `~/Videos` herunterladen |
| `Alt + Space` | Diktieren starten/beenden (erfordert _Setup > Defaults > Dictation_) |
| `Right Alt` | Gedrückt halten zum Diktieren (erfordert _Setup > Defaults > Dictation_) |

Bei Bildschirmaufnahmen fragt das Tastenkürzel zuerst, welches Audio du willst, und startet dann die Aufnahme. Drücke es erneut, um zu beenden. Die Details findest du unter [Screenshots und Aufnahme](14-screenshots-recording.md).

Alle Aufnahmeoptionen sind auch im Omarchy-Menü (`Super + Space`) unter _Trigger > Capture_ zugänglich.

## Benachrichtigungen

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Auf die neueste Benachrichtigung reagieren: sie öffnen oder ihren einzigen Button drücken, aus ihren Optionen wählen oder sie verwerfen, wenn sie keine hat  |
| `Super + Shift + ,` | Alle Benachrichtigungen verwerfen |
| `Super + Ctrl + ,` | Benachrichtigungen mit der Tastatur steuern  |
| `Super + Alt + ,` | Neueste Benachrichtigung verwerfen  |
| `Super + Shift + Alt + ,` | Benachrichtigungsverlauf öffnen  |
| `Super + Ctrl + Alt + ,` | Stummschalten von Benachrichtigungen umschalten  |

## Stil

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Ein neues Theme auswählen (auch `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Theme-Hintergrund auswählen (auch `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparenz bei einem Fenster umschalten |
| `Super + Ctrl + Backspace` | Quadratisches Seitenverhältnis für ein einzelnes Fenster umschalten |

Füge deine eigenen Hintergrundbilder im Omarchy-Menü mit _Install > Style > Background_ hinzu.

Alle Stiloptionen sind auch im Omarchy-Menü (`Super + Space`) unter _Appearance_ zugänglich.

## Umschalter

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Sperren bei Leerlauf umschalten |
| `Super + Ctrl + Delete` | Laptop-Display ein-/ausschalten |
| `Super + Ctrl + Alt + Delete` | Spiegeln des Laptop-Displays umschalten |
| `Super + Shift + Space` | Die obere Leiste umschalten  |
| `Shift + Play` | Zur nächsten Medienquelle wechseln |
| `Super + Shift + Backspace` | Fensterabstände umschalten |
| `Super + Ctrl + Alt + F` | Vollbild-Desktop umschalten (obere Leiste + Fensterabstände) |

## Erinnerungen

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Eine Erinnerung setzen  |
| `Super + Ctrl + Alt + R` | Alle Erinnerungen ansehen  |
| `Super + Ctrl + Shift + R` | Alle Erinnerungen löschen  |

## Hinweise

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zeit als Benachrichtigung anzeigen  |
| `Super + Ctrl + Alt + B` | Akku als Benachrichtigung anzeigen  |
| `Super + Ctrl + Alt + W` | Wetter als Benachrichtigung umschalten  |

## Tmux

Die meisten Tmux-Tastenkürzel beginnen mit der Prefix-Taste: Drücke sie, lass los und drücke dann die nächste Taste. Der Prefix ist `Ctrl + Space` (`Ctrl + B` funktioniert auch). Du kannst diese Tastenkürzel in `~/.config/tmux/tmux.conf` ändern. Was Tmux ist, erfährst du unter [Terminal](25-terminal.md#tmux).

### Teilfenster

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Teilfenster daneben teilen (vertikal) |
| `Prefix + h` | Teilfenster darunter teilen (horizontal) |
| `Prefix + x` | Teilfenster beenden |
| `Prefix + z` | Zoom des Teilfensters umschalten (Vollbild) |
| `Alt + Return` | Teilfenster darunter teilen (ohne Prefix) |
| `Alt + Shift + Return` | Teilfenster daneben teilen (ohne Prefix) |
| `Alt + Escape` | Teilfenster beenden (ohne Prefix) |
| `Ctrl + Alt + Arrows` | Zwischen Teilfenstern wechseln |
| `Ctrl + Alt + Shift + Arrows` | Größe der Teilfenster ändern |

### Fenster

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Neues Fenster |
| `Prefix + k` | Fenster beenden |
| `Prefix + r` | Fenster umbenennen |
| `Alt + 1-9` | Zu einem bestimmten Fenster gehen |
| `Alt + Arrow Left/Right` | Zwischen Fenstern wechseln |
| `Alt + Shift + Arrow Left/Right` | Fenster nach links/rechts verschieben |

### Sitzungen

| Tastenkürzel                  | Funktion              |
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

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopiermodus aufrufen |
| `v` | Auswahl beginnen (im Kopiermodus) |
| `y` | Auswahl kopieren (im Kopiermodus) |

### Allgemein

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguration neu laden |
| `Prefix + ?` | Tmux-Tastenkürzel anzeigen |
| `Prefix + :` | Befehlszeile |

### Tmux-Layout-Funktionen

Diese Funktionen müssen innerhalb einer Tmux-Sitzung ausgeführt werden. Wie jede einzelne aussieht, erfährst du unter [Tmux-Layout-Funktionen](25-terminal.md#tmux-layout-functions).

| Befehl | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-Layout mit Editor, KI und Terminal erstellen |
| `tdlm <ai> [<second_ai>]` | Dev-Layout pro Unterverzeichnis erstellen |
| `tds` | Dev-Square mit Editor, Diff-Watcher, Terminal und opencode erstellen |
| `tsl <count> <command>` | Schwarm-Layout mit mehreren Teilfenstern erstellen |

## Ghostty Terminal

Ghostty ist eines der [Terminals](25-terminal.md), die du im Omarchy-Menü mit _Install > Terminal_ installieren kannst.

| Tastenkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Neuer Split darunter |
| `Ctrl + Shift + O` | Neuer Split daneben |
| `Ctrl + Alt + Arrows` | Zwischen Splits wechseln |
| `Super + Ctrl + Shift + Arrows` | Split um 10 Zeilen in der Größe ändern |
| `Super + Ctrl + Shift + Alt + Arrows` | Split um 100 Zeilen in der Größe ändern |
| `Ctrl + Shift + T` | Neuer Tab  |
| `Ctrl + Shift + Arrows` | Zwischen Tabs wechseln |
| `Alt + Numbers` | Zu einem bestimmten Tab gehen |
| `Shift + Pg Up/Down` | Den Verlauf scrollen |
| `Ctrl + Left mouse` | Link im Browser öffnen |

## Dateimanager

| Tastenkürzel              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Zu einem Pfad gehen                     |
| `Space`               | Dateivorschau (Pfeiltasten navigieren) |
| `Alt + Up`       | Zum übergeordneten Ordner hochgehen        |

## Neovim (w/ lazyvim)

### Navigation

| Tastenkürzel                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Befehlsoptionen anzeigen            |
| `Space Space`              | Datei per Fuzzy-Suche öffnen      |
| `Space E`                  | Seitenleiste umschalten                  |
| `Space G G`                | Git-Steuerung anzeigen               |
| `Space S G`                | Dateiinhalt durchsuchen             |
| `Ctrl + W W`               | Zwischen Seitenleiste und Editor springen |
| `Ctrl + Left/right arrow`  | Größe der Seitenleiste ändern          |
| `Shift + H`                      | Zum linken Datei-Tab gehen             |
| `Shift + L`                      | Zum rechten Datei-Tab gehen            |
| `Space B D`                | Datei-Tab schließen                  |

### In der Seitenleiste

| Tastenkürzel                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Neue Datei im übergeordneten Verzeichnis hinzufügen      |
| `Shift + A`                | Neues Unterverzeichnis im übergeordneten Verzeichnis hinzufügen    |
| `D`                        | Markierte Datei/markiertes Verzeichnis löschen     |
| `M`                        | Markierte Datei/markiertes Verzeichnis verschieben       |
| `R`                        | Markierte Datei/markiertes Verzeichnis umbenennen     |
| `?`                        | Hilfe zu allen Befehlen anzeigen      |

[Alle von LazyVim konfigurierten Neovim-Tastenkürzel ansehen](https://www.lazyvim.org/keymaps).

## Schnelle Emojis

Du kannst mit `Super + Ctrl + E` eine vollständige Emoji-Auswahl anzeigen, die deine Auswahl direkt in die App eingibt, in der du dich befindest, oder du kannst diese Schnellzugriffsoptionen verwenden. Drücke `Shift + CapsLock`, lass los und tippe dann die beiden folgenden Tasten.

| Tastenkürzel       | EM | Clue       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smile      |
| `Shift + CapsLock M C` | 😂 | cry        |
| `Shift + CapsLock M L` | 😍 | love       |
| `Shift + CapsLock M V` | ✌️ | victory    |
| `Shift + CapsLock M H` | ❤️ | heart      |
| `Shift + CapsLock M Y` | 👍 | yes        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | wish       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kiss       |
| `Shift + CapsLock M E` | 🙄 | eyeroll    |
| `Shift + CapsLock M I` | 😉 | wink       |
| `Shift + CapsLock M P` | 🙏 | pray |
| `Shift + CapsLock M D` | 🤤 | drool      |
| `Shift + CapsLock M M` | 💰 | money      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | greeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Schnelle Vervollständigungen

| Tastenkürzel       | Vervollständigung       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Dein Name (wie bei der Einrichtung eingegeben)  |
| `Shift + CapsLock Space E` | Deine E-Mail (wie bei der Einrichtung eingegeben)  |

Du kannst eigene hinzufügen, indem du `~/.XCompose` bearbeitest und dann `omarchy restart xcompose` im Terminal ausführst, damit die Änderungen übernommen werden.
