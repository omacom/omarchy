# Tastaturkürzel

Dies ist die Referenz für jedes Tastaturkürzel, das Omarchy einrichtet. Du musst sie nicht auswendig lernen: `Super + K` zeigt alle wichtigen Tastaturkürzel auf dem Bildschirm an (`Super + Alt + K` für die Tmux-Tastaturkürzel und `Super + Ctrl + K` für die Herdr-Tastaturkürzel). Wenn du gerade erst anfängst, lies zuerst [Fenster & Arbeitsbereiche](08-navigation.md).

Super ist die Windows-Taste auf einer PC-Tastatur und Command auf einer Mac-Tastatur.

## Wie Tastaturkürzel aufgebaut sind

Jedes Tastaturkürzel liegt auf einer Ebene, die durch seine Modifikatoren festgelegt wird, und jede Ebene hat eine Aufgabe. Das verhindert, dass die Tastaturkürzel miteinander verschwimmen, und es bedeutet, dass du normalerweise erraten kannst, wo etwas liegt.

| Ebene | Was dort liegt | Beispiele |
| --- | --- | --- |
| `Super + key` | Das System: Fenster, Arbeitsbereiche, Layouts und Kernmenüs | `Super + Space` Omarchy-Menü, `Super + W` Fenster schließen, `Super + F` Vollbild |
| `Super + Shift + key` | Apps | `Super + Shift + B` Browser, `Super + Shift + E` E-Mail, `Super + Shift + N` Editor |
| `Super + Ctrl + key` | Panels und Systemmenüs | `Super + Ctrl + A` Audio, `Super + Ctrl + N` Netzwerk, `Super + Ctrl + C` Aufnahme-Menü |
| `Super + Ctrl + Alt + key` | Schnellaktionen und Hinweise | `Super + Ctrl + Alt + T` Zeit anzeigen, `Super + Ctrl + Alt + B` Akku, `Super + Ctrl + Alt + C` Screenshot |

`Alt` zu einem Tastaturkürzel hinzuzufügen gibt dir eine Variante derselben Sache, niemals etwas Unverbundenes:

- `Super + Shift + B` öffnet den Browser; `Super + Shift + Alt + B` öffnet ein privates Fenster
- `Super + Shift + E` öffnet E-Mail; `Super + Shift + Alt + E` beginnt eine neue
- `Super + F` geht in den Vollbildmodus; `Super + Alt + F` geht auf volle Breite
- `Super + Ctrl + C` öffnet das Aufnahme-Menü; `Super + Ctrl + Alt + C` überspringt das Menü und macht einen Screenshot

Beim Hinzufügen eines Tastaturkürzels:

1. Wähle die Ebene nach dem, was es tut, dann wähle die Taste.
2. Verschiebe kein bestehendes Tastaturkürzel, um Platz zu machen. Finde eine freie Taste auf der richtigen Ebene.
3. Verwende `Alt` nur für eine Variante des Tastaturkürzels ohne `Alt`.

Einige wenige Tastaturkürzel brechen diese Regeln, weil sie praktisch sind. `Shift` mit einem Pfeil oder `Tab` bewegt oder kehrt um, statt eine App zu öffnen, und `Print`, die Medientasten, `Alt + Tab` und `Ctrl + Alt + Del` funktionieren so wie überall sonst. Sie sind Ausnahmen, keine Muster zum Kopieren.

Wenn dir eine Standardeinstellung nicht passt (sagen wir, du willst `Super + Shift + S` für Screenshots wie unter Windows), binde sie unter _Setup > Keyboard > Keybindings_ im Omarchy-Menü neu.

## Navigieren

Siehe [Fenster & Arbeitsbereiche](08-navigation.md) für einen Durchlauf durch diese.

### Menüs und Hilfe

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-Menü (Apps und alles andere) |
| `Super + Alt + Space` | Apps-Raster |
| `Super + D` | Agenten-Dialog starten oder stoppen (sage "stop", um zu beenden) |
| `Super + Escape` | Systemmenü (Ruhezustand, Neustart usw.) |
| `Super + Ctrl + L` | Computer sperren |
| `Super + K` | Alle Tastaturkürzel anzeigen |
| `Super + Alt + K` | Tmux-Tastaturkürzel anzeigen |
| `Super + Ctrl + K` | Herdr-Tastaturkürzel anzeigen |
| `Super + I` | Eingabesprache wechseln (mit mehr als einem Layout oder einer Eingabemethode) |
| `Super + Shift + I` | Eingabesprache zurück wechseln |

### Fenster und Fokus

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + W` oder `Super + Q` | Fenster schließen |
| `Ctrl + Alt + Del` | Alle Fenster schließen |
| `Super + M` | Fenster ins Dock minimieren |
| `Super + T` | Fenster zwischen Tiling und Floating umschalten |
| `Super + J` | Fensterposition umschalten (horizontal/vertikal) |
| `Super + O` | Fenster in sticky'n'floating herausheben umschalten |
| `Super + F` | In den Vollbildmodus gehen |
| `Super + Alt + F` | Auf volle Breite gehen |
| `Super + Ctrl + F` | In den Vollbildmodus innerhalb des Fensters gehen |
| `Super + Arrow` | Fokus auf das Fenster in Pfeilrichtung bewegen, am Bildschirmrand auf den Monitor auf dieser Seite überwechseln |
| `Super + Shift + Arrow` | Fenster mit einem anderen in Pfeilrichtung tauschen, einschließlich eines auf dem Monitor auf dieser Seite |
| `Super + Left Mouse` | Fenster herumziehen |
| `Super + Right Mouse` | Fenstergröße ändern |
| `Alt + Tab` | Vorwärts durch die Fenster auf dem aktiven Arbeitsbereich wechseln |
| `Alt + Shift + Tab` | Rückwärts durch die Fenster auf dem aktiven Arbeitsbereich wechseln |

### Layouts

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + L` | Durch die Layouts Dwindle, Floating und Scrolling wechseln |
| `Super + Alt + L` | Rückwärts durch die Layouts wechseln |

### Arbeitsbereiche

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + 1…9/0` | Zu einem bestimmten Arbeitsbereich (0 ist 10) auf dem fokussierten Monitor springen |
| `Super + Tab` | Zum nächsten Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + Tab` | Zum vorherigen Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Ctrl + Tab` | Zum früheren Arbeitsbereich auf dem fokussierten Monitor springen |
| `Super + Shift + 1…9/0` | Fenster zu einem Arbeitsbereich auf dem fokussierten Monitor verschieben |
| `Super + Shift + Alt + 1…9/0` | Fenster zu einem Arbeitsbereich auf dem fokussierten Monitor verschieben, ohne zu folgen |
| `Super + Scroll Wheel` | Durch die Arbeitsbereiche auf dem fokussierten Monitor scrollen |
| `Super + S` | Vollständiges Scratchpad umschalten |
| `Super + Alt + S` | Fenster ins vollständige Scratchpad verschieben |
| `Super + the key above Tab` (Gravis auf US-Layouts) | Quake-Konsole umschalten |
| `Super + Shift + the key above Tab` (Gravis auf US-Layouts) | Fenster in die Quake-Konsole verschieben |

Auf einem Touchpad wechseln Drei- und Vier-Finger-Wischgesten Arbeitsbereiche, verschieben Fenster und öffnen das Menü und die Quake-Konsole; siehe [Tastatur, Maus und Trackpad](35-keyboard-mouse-trackpad.md) für die Gesten.

### Monitore und Zoom

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Fenster auf den Monitor in dieser Richtung verschieben |
| `Super + Shift + Alt + Arrows` | Arbeitsbereich auf den Monitor in dieser Richtung verschieben |
| `Ctrl + Alt + Tab`| Fokus vorwärts durch die Monitore wechseln |
| `Ctrl + Alt + Shift + Tab`| Fokus rückwärts durch die Monitore wechseln |
| `Super + /` | Vorwärts durch die Optionen für die Monitor-Skalierung gehen |
| `Super + Alt + /` | Rückwärts durch die Optionen für die Monitor-Skalierung gehen |
| `Super + Ctrl + Z` | Auf dem Bildschirm hineinzoomen (für mehr Zoom wiederholen) |
| `Super + Ctrl + Alt + Z` | Vollständig vom Bildschirm herauszoomen |

### Fenstergröße ändern

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + Minus` | Fenster nach links erweitern |
| `Super + Equal` | Fenster nach links verkleinern |
| `Super + Shift + Minus` | Fenster nach oben verkleinern |
| `Super + Shift + Equal` | Fenster nach unten erweitern |
| `Super + Alt + Minus/Equal` | Dieselbe Größenänderung in kleineren Schritten |
| `Super + Ctrl + Minus/Equal` | Dieselbe Größenänderung in größeren Schritten |
| `Super + Alt + Home` | Fensterbreite speichern |
| `Super + Home` | Gespeicherte Fensterbreite wiederherstellen |

Die Größenänderung verwendet die zwei Tasten rechts von der 0, was auch immer deine Tastatur darauf druckt: `-` und `=` auf US-Tastaturen, `+` und `´` auf Dänisch und Schwedisch, `+` und `\` auf Norwegisch, `ß` und `´` auf Deutsch, `'` und `¡` auf Spanisch und `-` und `^` auf Japanisch (JIS). `Super + K` listet sie so auf, wie deine Tastatur sie druckt. Auf JIS ist `Super + ^` `Super + Equal`, während `Super + Shift + -` (was `=` tippt) `Super + Shift + Minus` ist. Die Monitor-Skalierung und der Passwortmanager verwenden `/`; auf Layouts, die `/` nur mit Shift tippen, wie die meisten europäischen, verwenden sie stattdessen die Taste links vom rechten Shift (`-` auf Dänisch und Deutsch).

### Fenstergruppen

| Tastaturkürzel | Funktion |
| --- | --- |
| `Super + G` | Fenstergruppierung umschalten |
| `Super + Alt + G` | Fenster aus der Gruppierung herausbewegen |
| `Super + Alt + Tab` | Zwischen Fenstern in der Gruppierung wechseln |
| `Super + Alt + Shift + Tab` | Rückwärts zwischen Fenstern in der Gruppierung wechseln |
| `Super + Alt + Scroll Wheel` | Zwischen Fenstern in der Gruppierung wechseln |
| `Super + Alt + 1/2/3/4/5` | Zu einem bestimmten Fenster in der Gruppierung springen |
| `Super + Alt + Arrow` | Fenster in Pfeilrichtung in die Gruppierung bewegen, einschließlich eines auf dem Monitor auf dieser Seite |
| `Super + Ctrl + Left/Right` | Zwischen Fenstern innerhalb einer Tiling-Gruppe bewegen |

## Systemsteuerung

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audio-Panel    |
| `Super + Ctrl + B`           | Bluetooth-Panel    |
| `Super + Ctrl + N`           | Wi-Fi/Netzwerk-Panel    |
| `Super + Ctrl + D`           | Display-Panel    |
| `Super + Ctrl + P`           | Power-Panel    |
| `Super + Ctrl + X`           | Agents-Panel    |
| `Super + Ctrl + Alt + D`           | Kalender-Panel    |
| `Super + Ctrl + Alt + E`           | Weltuhr-Panel    |
| `Super + Ctrl + 1-9`           | Leisten-Panel nach Position umschalten    |
| `Super + Ctrl + S` | Teilen-Menü (via LocalSend) |
| `Super + Ctrl + C` | Aufnahme-Menü (Screenshot, Aufnahme, Farbwähler) |
| `Super + Ctrl + O` | Toggle-Menü |
| `Super + Ctrl + H` | Hardware-Menü |
| `Super + Ctrl + E` | Emoji-Auswahl |
| `Super + Ctrl + .` | Medien transkodieren |
| `Super + Shift + Ctrl + A` | Deinen Standard-Agenten starten |
| `Power` Taste | Systemmenü |
| `Super + Shift + Copilot` Taste | Omarchy-Menü |

## Anpassungen

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximale Bildschirmhelligkeit |
| `Shift + Brightness Down` | Minimale Bildschirmhelligkeit |
| `Alt + Brightness Up/Down` | Präzise Helligkeitsänderungen um 1% |
| `Alt + Volume Up/Down` | Präzise Lautstärkeänderungen um 1% |
| `Keyboard Brightness Up/Down` | Tastaturhintergrundbeleuchtung heller/dunkler |
| `Keyboard Backlight` | Durch die Stufen der Tastaturhintergrundbeleuchtung wechseln |
| `Ctrl + Brightness Up/Down` | Tastaturhintergrundbeleuchtung heller/dunkler, auf Tastaturen ohne eigene Tasten dafür |
| `Mic Mute` | Das Mikrofon stummschalten |
| `Shift + Mute` | Audioausgabe wechseln |
| `Touchpad Toggle` | Das Touchpad ein- oder ausschalten |
| `Display` Taste | Das Arbeitsbereich-Layout wechseln |
| `Alt + Play` | Nächster Titel |
| `Alt + Shift + Play` | Vorheriger Titel |

## Apps starten

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-Terminal |
| `Super + Ctrl + Return` | Herdr (Agenten-Manager) |
| `Super + Shift + Return` oder `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privat/Inkognito)    |
| `Super + Shift + F`           | Dateimanager    |
| `Super + Shift + Alt + F`           | Dateimanager im cwd des Terminals    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Passwortmanager (1password)    |
| `Super + Shift + Q` oder `Calculator` Taste  | Taschenrechner (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, sobald installiert)    |
| `Super + Shift + T`           | Aktivität (btop)    |
| `Super + Shift + N`           | Editor (Plain oder dein gewählter Standard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-Mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Neue E-Mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Schreiben (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (neuer Post) |
| `Super + Shift + Y`           | YouTube |

Ändere oder füge Tastaturkürzel unter _Setup > Keyboard > Keybindings_ hinzu.

In der China-Edition führen die Tastaturkürzel für Dienste, die auf dem chinesischen Festland nicht funktionieren, zu ihren lokalen Entsprechungen: `Super + Shift + A` öffnet DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap und `Super + Shift + X` Weibo. Die Tastaturkürzel für Spotify, Signal, HEY, WhatsApp, Google Messages und Google Photos bleiben dort ungebunden.

## Universelle Zwischenablage

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Alles auswählen in Apps, die `Ctrl + A` unterstützen    |
| `Super + C`           | Kopieren    |
| `Super + X`           | Ausschneiden (nicht im Terminal)    |
| `Super + V`           | Einfügen    |
| `Super + Ctrl + V`           | Zwischenablage-Manager    |

Diese funktionieren überall, auch im Terminal. Siehe [Zwischenablage](11-unified-clipboard-history.md).

## Aufnahme

| Tastaturkürzel              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (dieselbe Aufnahme, für Tastaturen ohne Print Screen-Taste) |
| `Super + Ctrl + C` | Aufnahme-Menü |
| `Alt + Print Screen`            | Bildschirmaufnahme                     |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, das Menü überspringen (erneut drücken zum Stoppen) |
| `Super + Print Screen` | Farbwähler |
| `Super + Ctrl + Print Screen` | Text in die Zwischenablage extrahieren |
| `Super + Alt + [` | Webcam-Overlay während der Aufnahme kleiner machen |
| `Super + Alt + ]` | Webcam-Overlay während der Aufnahme größer machen |
| `Alt + Shift + L` | Aktuelle URL aus Webapp oder Browser kopieren |
| `Alt + Shift + D` | Das Video auf der aktuellen Seite nach `~/Videos` herunterladen |
| `Alt + Space` | Diktat starten/stoppen (erfordert _Setup > Defaults > Dictation_) |
| `Right Alt` | Halten zum Diktieren (erfordert _Setup > Defaults > Dictation_) |

Bei Bildschirmaufnahmen fragt das Tastaturkürzel zuerst, welches Audio du willst, dann startet es die Aufnahme. Drücke es erneut, um zu stoppen. Siehe [Screenshots und Aufnahme](14-screenshots-recording.md) für die Details.

Alle Aufnahmeoptionen sind auch unter _Trigger > Capture_ im Omarchy-Menü (`Super + Space`) zugänglich.

## Benachrichtigungen

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Auf die neueste Benachrichtigung reagieren: sie öffnen oder ihren einzigen Button drücken, aus ihren Optionen wählen oder sie verwerfen, wenn sie keine hat  |
| `Super + Shift + ,` | Alle Benachrichtigungen verwerfen |
| `Super + Ctrl + ,` | Benachrichtigungen mit der Tastatur steuern  |
| `Super + Alt + ,` | Neueste Benachrichtigung verwerfen  |
| `Super + Shift + Alt + ,` | Benachrichtigungsverlauf öffnen  |
| `Super + Ctrl + Alt + ,` | Stummschalten von Benachrichtigungen umschalten  |

## Stil

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Ein neues Theme wählen (auch `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Theme-Hintergrund wählen (auch `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparenz bei einem Fenster umschalten |
| `Super + Ctrl + Backspace` | Quadratisches Seitenverhältnis für ein einzelnes Fenster umschalten |

Füge deine eigenen Hintergrundbilder mit _Install > Style > Background_ im Omarchy-Menü hinzu.

Alle Stiloptionen sind auch unter _Appearance_ im Omarchy-Menü (`Super + Space`) zugänglich.

## Umschalter

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Sperren bei Inaktivität umschalten |
| `Super + Ctrl + Delete` | Laptop-Display ein/aus umschalten |
| `Super + Ctrl + Alt + Delete` | Spiegeln des Laptop-Displays umschalten |
| `Super + Shift + Space` | Die obere Leiste umschalten  |
| `Shift + Play` | Zur nächsten Medienquelle wechseln |
| `Super + Shift + Backspace` | Fensterlücken umschalten |
| `Super + Ctrl + Alt + F` | Vollbild-Desktop umschalten (obere Leiste + Fensterlücken) |

## Erinnerungen

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Eine Erinnerung setzen  |
| `Super + Ctrl + Alt + R` | Alle Erinnerungen sehen  |
| `Super + Ctrl + Shift + R` | Alle Erinnerungen löschen  |

## Hinweise

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Zeit als Benachrichtigung anzeigen  |
| `Super + Ctrl + Alt + B` | Akku als Benachrichtigung anzeigen  |
| `Super + Ctrl + Alt + W` | Wetter als Benachrichtigung umschalten  |

## Tmux

Die meisten Tmux-Tastaturkürzel beginnen mit der Präfix-Taste: drücke sie, lass los, dann drücke die nächste Taste. Das Präfix ist `Ctrl + Space` (`Ctrl + B` funktioniert auch). Du kannst diese Tastaturkürzel in `~/.config/tmux/tmux.conf` ändern. Siehe [Terminal](25-terminal.md#tmux) dazu, was Tmux ist.

### Panes

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Pane daneben teilen (vertikal) |
| `Prefix + h` | Pane darunter teilen (horizontal) |
| `Prefix + x` | Pane beenden |
| `Prefix + z` | Pane-Zoom umschalten (Vollbild) |
| `Alt + Return` | Pane darunter teilen (kein Präfix) |
| `Alt + Shift + Return` | Pane daneben teilen (kein Präfix) |
| `Alt + Escape` | Pane beenden (kein Präfix) |
| `Ctrl + Alt + Arrows` | Zwischen Panes bewegen |
| `Ctrl + Alt + Shift + Arrows` | Pane-Größen ändern |

### Fenster

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Neues Fenster |
| `Prefix + k` | Fenster beenden |
| `Prefix + r` | Fenster umbenennen |
| `Alt + 1-9` | Zu einem bestimmten Fenster gehen |
| `Alt + Arrow Left/Right` | Zwischen Fenstern bewegen |
| `Alt + Shift + Arrow Left/Right` | Fenster nach links/rechts verschieben |

### Sitzungen

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Neue Sitzung |
| `Prefix + K` | Sitzung beenden |
| `Prefix + R` | Sitzung umbenennen |
| `Prefix + N` | Nächste Sitzung |
| `Prefix + P` | Vorherige Sitzung |
| `Alt + Arrow Up/Down` | Zwischen Sitzungen bewegen |
| `Prefix + s` | Sitzungen auflisten |
| `Prefix + d` | Von Sitzung trennen |

### Kopiermodus (vi-Stil)

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopiermodus betreten |
| `v` | Auswahl beginnen (im Kopiermodus) |
| `y` | Auswahl kopieren (im Kopiermodus) |

### Allgemein

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguration neu laden |
| `Prefix + ?` | Tmux-Tastaturkürzel anzeigen |
| `Prefix + :` | Befehlsprompt |

### Tmux-Layout-Funktionen

Diese Funktionen müssen innerhalb einer Tmux-Sitzung ausgeführt werden. Siehe [Tmux-Layout-Funktionen](25-terminal.md#tmux-layout-functions) dazu, wie jede von ihnen aussieht.

| Befehl | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Dev-Layout mit Editor, AI und Terminal erstellen |
| `tdlm <ai> [<second_ai>]` | Dev-Layout pro Unterverzeichnis erstellen |
| `tds` | Dev-Quadrat mit Editor, Diff-Watcher, Terminal und opencode erstellen |
| `tsl <count> <command>` | Multi-Pane-Schwarm-Layout erstellen |

## Ghostty Terminal

Ghostty ist eines der [Terminals](25-terminal.md), die du mit _Install > Terminal_ im Omarchy-Menü installieren kannst.

| Tastaturkürzel                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Neue Teilung darunter |
| `Ctrl + Shift + O` | Neue Teilung daneben |
| `Ctrl + Alt + Arrows` | Zwischen Teilungen bewegen |
| `Super + Ctrl + Shift + Arrows` | Teilung um 10 Zeilen in der Größe ändern |
| `Super + Ctrl + Shift + Alt + Arrows` | Teilung um 100 Zeilen in der Größe ändern |
| `Ctrl + Shift + T` | Neuer Tab  |
| `Ctrl + Shift + Arrows` | Zwischen Tabs bewegen |
| `Alt + Numbers` | Zu einem bestimmten Tab gehen |
| `Shift + Pg Up/Down` | Durch den Verlauf scrollen |
| `Ctrl + Left mouse` | Link im Browser öffnen |

## Dateimanager

| Tastaturkürzel              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Zum Pfad gehen                     |
| `Space`               | Datei vorschauen (Pfeile navigieren) |
| `Alt + Up`       | Zum übergeordneten Ordner gehen        |

## Neovim (mit lazyvim)

### Navigation

| Tastaturkürzel                   | Funktion                        |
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

| Tastaturkürzel                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Neue Datei im übergeordneten Verzeichnis hinzufügen      |
| `Shift + A`                | Neues Unterverzeichnis im übergeordneten Verzeichnis hinzufügen    |
| `D`                        | Markierte Datei/Verzeichnis löschen     |
| `M`                        | Markierte Datei/Verzeichnis verschieben       |
| `R`                        | Markierte Datei/Verzeichnis umbenennen     |
| `?`                        | Hilfe für alle Befehle anzeigen      |

[Siehe alle von LazyVim konfigurierten Neovim-Tastaturkürzel](https://www.lazyvim.org/keymaps).

## Schnelle Emojis

Du kannst `Super + Ctrl + E` verwenden, um eine vollständige Emoji-Auswahl anzuzeigen, die deine Auswahl direkt in die App tippt, in der du bist, oder du kannst diese Schnellzugriffsoptionen verwenden. Drücke `Shift + CapsLock`, lass los, dann tippe die zwei Tasten, die folgen.

| Tastaturkürzel       | EM | Hinweis       |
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
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | Toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | Begrüßung |
| `Shift + CapsLock M A` |💪 | Arm |
| `Shift + CapsLock M B` |🤯 | Explodieren |

## Schnelle Vervollständigungen

| Tastaturkürzel       | Vervollständigung       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Dein Name (wie bei der Einrichtung eingegeben)  |
| `Shift + CapsLock Space E` | Deine E-Mail (wie bei der Einrichtung eingegeben)  |

Du kannst weitere eigene hinzufügen, indem du `~/.XCompose` bearbeitest, dann `omarchy restart xcompose` im Terminal ausführst, damit die Änderungen übernommen werden.
