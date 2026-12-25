# Tastenkombinationen

Dies ist die Referenz für jede Tastenkombination, die Omarchy einrichtet. Du musst sie nicht auswendig lernen: `Super + K` zeigt alle wichtigen Tastenkombinationen auf dem Bildschirm an (`Super + Alt + K` für die Tmux-Tastenkombinationen und `Super + Ctrl + K` für die Herdr-Tastenkombinationen). Wenn du gerade erst anfängst, lies zuerst [Fenster und Arbeitsbereiche](08-navigation.md).

Super ist die Windows-Taste auf einer PC-Tastatur und Command auf einer Mac-Tastatur.

## Wie Tastenkombinationen aufgebaut sind

Jede Tastenkombination liegt auf einer Ebene, die durch ihre Modifikatortasten festgelegt wird, und jede Ebene hat eine Aufgabe. Dadurch verschwimmen die Tastenkombinationen nicht miteinander, und du kannst meist erraten, wo etwas zu finden ist.

| Ebene | Was dort zu finden ist | Beispiele |
| --- | --- | --- |
| `Super + key` | Das System: Fenster, Arbeitsbereiche, Layouts und Kernmenüs | `Super + Space` Omarchy-Menü, `Super + W` Fenster schließen, `Super + F` Vollbild |
| `Super + Shift + key` | Apps | `Super + Shift + B` Browser, `Super + Shift + E` E-Mail, `Super + Shift + N` Editor |
| `Super + Ctrl + key` | Panels und Systemmenüs | `Super + Ctrl + A` Audio, `Super + Ctrl + N` Netzwerk, `Super + Ctrl + C` Aufnahme-Menü |
| `Super + Ctrl + Alt + key` | Schnellaktionen und Hinweise | `Super + Ctrl + Alt + T` Uhrzeit anzeigen, `Super + Ctrl + Alt + B` Akku, `Super + Ctrl + Alt + C` Screenshot |

Wenn du `Alt` zu einer Tastenkombination hinzufügst, erhältst du eine Variante derselben Sache, niemals etwas Unzusammenhängendes:

- `Super + Shift + B` öffnet den Browser; `Super + Shift + Alt + B` öffnet ein privates Fenster
- `Super + Shift + E` öffnet die E-Mail; `Super + Shift + Alt + E` beginnt eine neue
- `Super + F` wechselt ins Vollbild; `Super + Alt + F` wechselt in die volle Breite
- `Super + Ctrl + C` öffnet das Aufnahme-Menü; `Super + Ctrl + Alt + C` überspringt das Menü und macht einen Screenshot

Wenn du eine Tastenkombination hinzufügst:

1. Wähle die Ebene danach, was sie tut, und dann die Taste.
2. Verschiebe keine vorhandene Tastenkombination, um Platz zu schaffen. Finde eine freie Taste auf der richtigen Ebene.
3. Verwende `Alt` nur für eine Variante der Tastenkombination ohne `Alt`.

Einige wenige Tastenkombinationen brechen diese Regeln, weil sie praktisch sind. `Shift` mit einer Pfeiltaste oder `Tab` bewegt oder kehrt um, statt eine App zu öffnen, und `Print`, die Medientasten, `Alt + Tab` und `Ctrl + Alt + Del` funktionieren so wie überall sonst auch. Das sind Ausnahmen, keine Muster zum Nachmachen.

Wenn dir eine Voreinstellung nicht zusagt (etwa wenn du `Super + Shift + S` für Screenshots wie unter Windows willst), binde sie unter _Setup > Keyboard > Keybindings_ im Omarchy-Menü neu.

## Navigation

Siehe [Fenster und Arbeitsbereiche](08-navigation.md) für einen Rundgang durch diese Funktionen.

### Menüs und Hilfe

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-Menü (Apps und alles andere) |
| `Super + Alt + Space` | Apps-Übersicht |
| `Super + D` | Gespräch mit Omavoice starten oder beenden (sage "stop", um zu beenden) |
| `Super + Escape` | Systemmenü (Energie sparen, Neustart usw.) |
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
| `Super + O` | Umschalten, ob ein Fenster als sticky'n'floating herausgehoben wird |
| `Super + F` | Vollbild aktivieren |
| `Super + Alt + F` | Volle Breite aktivieren |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters aktivieren |
| `Super + Arrow` | Fokus auf das Fenster in Pfeilrichtung bewegen und an der Bildschirmkante auf den Monitor auf dieser Seite wechseln |
| `Super + Shift + Arrow` | Fenster mit einem anderen in Pfeilrichtung tauschen, auch mit einem auf dem Monitor auf dieser Seite |
| `Super + Left Mouse` | Fenster herumziehen |
| `Super + Right Mouse` | Fenstergröße ändern |
| `Alt + Tab` | Vorwärts durch die Fenster auf dem aktiven Arbeitsbereich wechseln |
| `Alt + Shift + Tab` | Rückwärts durch die Fenster auf dem aktiven Arbeitsbereich wechseln |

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
| `Super + Scroll Wheel` | Durch die Arbeitsbereiche auf dem fokussierten Monitor scrollen |
| `Super + S` | Komplettes Scratchpad umschalten |
| `Super + Alt + S` | Fenster ins komplette Scratchpad verschieben |
| `Super + U` | Den Agenten-Arbeitsbereich ein- oder ausblenden, in dem Agenten dir nicht im Weg arbeiten |
| `Super + the key above Tab` (Gravis auf US-Layouts) | Quake-Konsole ein-/ausblenden |
| `Super + Shift + the key above Tab` (Gravis auf US-Layouts) | Fenster in die Quake-Konsole verschieben |

Auf einem Touchpad wechseln Drei- und Vier-Finger-Wischgesten Arbeitsbereiche, verschieben Fenster und öffnen das Menü und die Quake-Konsole; siehe [Tastatur, Maus und Trackpad](35-keyboard-mouse-trackpad.md) für die Gesten.

### Monitore und Zoom

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Fenster auf den Monitor in dieser Richtung verschieben |
| `Super + Shift + Alt + Arrows` | Arbeitsbereich auf den Monitor in dieser Richtung verschieben |
| `Ctrl + Alt + Tab`| Fokus vorwärts durch die Monitore wechseln |
| `Ctrl + Alt + Shift + Tab`| Fokus rückwärts durch die Monitore wechseln |
| `Super + /` | Vorwärts durch die Optionen zur Monitor-Skalierung gehen |
| `Super + Alt + /` | Rückwärts durch die Optionen zur Monitor-Skalierung gehen |
| `Super + Ctrl + Z` | Bildschirm heranzoomen (wiederholen für mehr Zoom) |
| `Super + Ctrl + Alt + Z` | Bildschirm vollständig herauszoomen |

### Fenstergröße ändern

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Minus` | Fenster nach links erweitern |
| `Super + Equal` | Fenster von links verkleinern |
| `Super + Shift + Minus` | Fenster nach oben verkleinern |
| `Super + Shift + Equal` | Fenster nach unten erweitern |
| `Super + Alt + Minus/Equal` | Gleiche Größenänderung in kleineren Schritten |
| `Super + Ctrl + Minus/Equal` | Gleiche Größenänderung in größeren Schritten |
| `Super + Alt + Home` | Fensterbreite speichern |
| `Super + Home` | Gespeicherte Fensterbreite wiederherstellen |

Für die Größenänderung werden die beiden Tasten rechts von der 0 verwendet, egal was deine Tastatur auf sie druckt: `-` und `=` auf US-Tastaturen, `+` und `´` auf Dänisch und Schwedisch, `+` und `\` auf Norwegisch, `ß` und `´` auf Deutsch, `'` und `¡` auf Spanisch und `-` und `^` auf Japanisch (JIS). `Super + K` listet sie so auf, wie deine Tastatur sie bedruckt. Auf JIS ist `Super + ^` gleich `Super + Equal`, während `Super + Shift + -` (was `=` eingibt) gleich `Super + Shift + Minus` ist. Die Monitor-Skalierung und der Passwortmanager verwenden `/`; auf Layouts, die `/` nur mit Shift eingeben, wie die meisten europäischen, verwenden sie stattdessen die Taste links vom rechten Shift (`-` auf Dänisch und Deutsch).

### Fenstergruppen

| Tastenkombination | Funktion |
| --- | --- |
| `Super + G` | Fenstergruppierung ein-/ausschalten |
| `Super + Alt + G` | Fenster aus der Gruppierung herausbewegen |
| `Super + Alt + Tab` | Zwischen den Fenstern in der Gruppierung wechseln |
| `Super + Alt + Shift + Tab` | Rückwärts zwischen den Fenstern in der Gruppierung wechseln |
| `Super + Alt + Scroll Wheel` | Zwischen den Fenstern in der Gruppierung wechseln |
| `Super + Alt + 1/2/3/4/5` | Zu einem bestimmten Fenster in der Gruppierung springen |
| `Super + Alt + Arrow` | Fenster in Pfeilrichtung in die Gruppierung bewegen, auch eines auf dem Monitor auf dieser Seite |
| `Super + Ctrl + Left/Right` | Zwischen den Fenstern innerhalb einer Tiling-Gruppe wechseln |

## Systemsteuerung

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Ctrl + A` | Audio-Panel |
| `Super + Ctrl + B` | Bluetooth-Panel |
| `Super + Ctrl + N` | Wifi/Netzwerk-Panel |
| `Super + Ctrl + D` | Display-Panel |
| `Super + Ctrl + P` | Power-Panel |
| `Super + Ctrl + X` | Agenten-Panel |
| `Super + Ctrl + Alt + D` | Kalender-Panel |
| `Super + Ctrl + Alt + E` | Weltuhr-Panel |
| `Super + Ctrl + 1-9` | Leisten-Panel nach Position umschalten |
| `Super + Ctrl + S` | Teilen-Menü (über LocalSend) |
| `Super + Ctrl + C` | Aufnahme-Menü (Screenshot, Aufnahme, Farbwähler) |
| `Super + Ctrl + O` | Umschaltmenü |
| `Super + Ctrl + H` | Hardware-Menü |
| `Super + Ctrl + E` | Emoji-Auswahl |
| `Super + Ctrl + .` | Medien transkodieren |
| `Super + Shift + Ctrl + A` | Deinen Standard-Agenten starten |
| `Power` key | Systemmenü |
| `Super + Shift + Copilot` key | Omarchy-Menü |

## Anpassungen

| Tastenkombination | Funktion |
| --- | --- |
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

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmux-Terminal |
| `Super + Ctrl + Return` | Herdr (Agenten-Manager) |
| `Super + Shift + Return` or `Super + Shift + B` | Browser |
| `Super + Shift + Alt + B` | Browser (privat/Inkognito) |
| `Super + Shift + F` | Dateimanager |
| `Super + Shift + Alt + F` | Dateimanager im cwd des Terminals |
| `Super + Shift + M` | Musik (Spotify) |
| `Super + Shift + Alt + M` | Musik (cliamp) |
| `Super + Shift + /` | Passwortmanager (1password) |
| `Super + Shift + Q` or `Calculator` key | Taschenrechner (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, sobald installiert) |
| `Super + Shift + T` | Aktivität (btop) |
| `Super + Shift + N` | Editor (Plain oder dein gewählter Standard) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-Mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Neue E-Mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | KI (ChatGPT) |
| `Super + Shift + Alt + A` | KI (Grok) |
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

Ändere oder füge Tastenkombinationen unter _Setup > Keyboard > Keybindings_ hinzu.

In der China-Edition führen die Tastenkombinationen für Dienste, die in Festlandchina nicht funktionieren, zu ihren lokalen Entsprechungen: `Super + Shift + A` öffnet DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap und `Super + Shift + X` Weibo. Die Tastenkombinationen für Spotify, Signal, HEY, WhatsApp, Google Messages und Google Photos bleiben dort unbelegt.

## Universelle Zwischenablage

| Tastenkombination | Funktion |
| --- | --- |
| `Super + A` | In Apps, die `Ctrl + A` unterstützen, alles auswählen |
| `Super + C` | Kopieren |
| `Super + X` | Ausschneiden (nicht im Terminal) |
| `Super + V` | Einfügen |
| `Super + Ctrl + V` | Zwischenablage-Manager |

Diese funktionieren überall, auch im Terminal. Siehe [Zwischenablage](11-unified-clipboard-history.md).

## Aufnahme

| Tastenkombination | Funktion |
| --- | --- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot (derselbe Schnappschuss, für Tastaturen ohne Print Screen-Taste) |
| `Super + Ctrl + C` | Aufnahme-Menü |
| `Alt + Print Screen` | Bildschirmaufnahme |
| `Super + Shift + Ctrl + Alt + C` | Bildschirmaufnahme ohne Audio, ohne das Menü (erneut drücken zum Beenden) |
| `Super + Print Screen` | Farbwähler |
| `Super + Ctrl + Print Screen` | Text in die Zwischenablage extrahieren |
| `Super + Alt + [` | Webcam-Overlay während der Aufnahme verkleinern |
| `Super + Alt + ]` | Webcam-Overlay während der Aufnahme vergrößern |
| `Alt + Shift + L` | Aktuelle URL aus Webapp oder Browser kopieren |
| `Alt + Shift + D` | Das Video auf der aktuellen Seite nach `~/Videos` herunterladen |
| `Alt + Space` | Diktieren starten/beenden (erfordert _Setup > Defaults > Dictation_) |
| `Right Alt` | Gedrückt halten zum Diktieren (erfordert _Setup > Defaults > Dictation_) |

Bei Bildschirmaufnahmen fragt die Tastenkombination zuerst, welches Audio du willst, und startet dann die Aufnahme. Drücke sie erneut, um zu beenden. Siehe [Screenshots und Aufnahme](14-screenshots-recording.md) für die Details.

Alle Aufnahmeoptionen sind auch unter _Trigger > Capture_ im Omarchy-Menü (`Super + Space`) verfügbar.

## Benachrichtigungen

| Tastenkombination | Funktion |
| --- | --- |
| `Super + ,` | Auf die neueste Benachrichtigung reagieren: sie öffnen oder ihre einzige Schaltfläche drücken, aus ihren Optionen wählen oder sie verwerfen, wenn sie keine hat |
| `Super + Shift + ,` | Alle Benachrichtigungen verwerfen |
| `Super + Ctrl + ,` | Benachrichtigungen mit der Tastatur steuern |
| `Super + Alt + ,` | Neueste Benachrichtigung verwerfen |
| `Super + Shift + Alt + ,` | Verlauf der Benachrichtigungen öffnen |
| `Super + Ctrl + Alt + ,` | Stummschalten von Benachrichtigungen ein-/ausschalten |

## Stil

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Ctrl + T` | Ein neues Theme auswählen (auch `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Hintergrund des Themes auswählen (auch `Super + Ctrl + Space`) |
| `Super + Backspace` | Transparenz eines Fensters umschalten |
| `Super + Ctrl + Backspace` | Quadratisches Seitenverhältnis für ein einzelnes Fenster umschalten |

Füge eigene Hintergrundbilder mit _Appearance > Background > Install_ im Omarchy-Menü hinzu.

Alle Stiloptionen sind auch unter _Appearance_ im Omarchy-Menü (`Super + Space`) verfügbar.

## Umschalter

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Ctrl + I` | Sperren bei Leerlauf umschalten |
| `Super + Ctrl + Delete` | Laptop-Display ein-/ausschalten |
| `Super + Ctrl + Alt + Delete` | Spiegeln des Laptop-Displays umschalten |
| `Super + Shift + Space` | Die obere Leiste ein-/ausblenden |
| `Shift + Play` | Zur nächsten Medienquelle wechseln |
| `Super + Shift + Backspace` | Fensterabstände ein-/ausschalten |
| `Super + Ctrl + Alt + F` | Vollbild-Desktop umschalten (obere Leiste + Fensterabstände) |

## Erinnerungen

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Ctrl + R` | Eine Erinnerung setzen |
| `Super + Ctrl + Alt + R` | Alle Erinnerungen ansehen |
| `Super + Ctrl + Shift + R` | Alle Erinnerungen löschen |

## Hinweise

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Ctrl + Alt + T` | Uhrzeit als Benachrichtigung anzeigen |
| `Super + Ctrl + Alt + B` | Akku als Benachrichtigung anzeigen |
| `Super + Ctrl + Alt + W` | Wetter als Benachrichtigung ein-/ausschalten |

## Tmux

Die meisten Tmux-Tastenkombinationen beginnen mit der Prefix-Taste: Drücke sie, lass sie los und drücke dann die nächste Taste. Das Prefix ist `Ctrl + Space` (`Ctrl + B` funktioniert auch). Du kannst diese Tastenkombinationen in `~/.config/tmux/tmux.conf` ändern. Siehe [Terminal](25-terminal.md#tmux), was Tmux ist.

### Panes

| Tastenkombination | Funktion |
| --- | --- |
| `Prefix + v` | Pane daneben teilen (vertikal) |
| `Prefix + h` | Pane darunter teilen (horizontal) |
| `Prefix + x` | Pane beenden |
| `Prefix + z` | Pane-Zoom umschalten (Vollbild) |
| `Alt + Return` | Pane darunter teilen (ohne Prefix) |
| `Alt + Shift + Return` | Pane daneben teilen (ohne Prefix) |
| `Alt + Escape` | Pane beenden (ohne Prefix) |
| `Ctrl + Alt + Arrows` | Zwischen Panes wechseln |
| `Ctrl + Alt + Shift + Arrows` | Größe von Panes ändern |

### Fenster

| Tastenkombination | Funktion |
| --- | --- |
| `Prefix + c` | Neues Fenster |
| `Prefix + k` | Fenster beenden |
| `Prefix + r` | Fenster umbenennen |
| `Alt + 1-9` | Zu einem bestimmten Fenster gehen |
| `Alt + Arrow Left/Right` | Zwischen Fenstern wechseln |
| `Alt + Shift + Arrow Left/Right` | Fenster nach links/rechts verschieben |

### Sitzungen

| Tastenkombination | Funktion |
| --- | --- |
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
| --- | --- |
| `Prefix + [` | Kopiermodus aufrufen |
| `v` | Auswahl beginnen (im Kopiermodus) |
| `y` | Auswahl kopieren (im Kopiermodus) |

### Allgemein

| Tastenkombination | Funktion |
| --- | --- |
| `Prefix + q` | Konfiguration neu laden |
| `Prefix + ?` | Tmux-Tastenkombinationen anzeigen |
| `Prefix + :` | Eingabeaufforderung |

### Tmux-Layout-Funktionen

Diese Funktionen müssen innerhalb einer Tmux-Sitzung ausgeführt werden. Siehe [Tmux-Layout-Funktionen](25-terminal.md#tmux-layout-functions), wie jede einzelne aussieht.

| Befehl | Funktion |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Dev-Layout mit Editor, KI und Terminal erstellen |
| `tdlm <ai> [<second_ai>]` | Dev-Layout pro Unterverzeichnis erstellen |
| `tds` | Dev-Quadrat mit Editor, Diff-Watcher, Terminal und opencode erstellen |
| `tsl <count> <command>` | Multi-Pane-Schwarm-Layout erstellen |

## Ghostty-Terminal

Ghostty ist eines der [Terminals](25-terminal.md), die du über _Install > Terminal_ im Omarchy-Menü installieren kannst.

| Tastenkombination | Funktion |
| --- | --- |
| `Ctrl + Shift + E` | Neue Teilung darunter |
| `Ctrl + Shift + O` | Neue Teilung daneben |
| `Ctrl + Alt + Arrows` | Zwischen Teilungen wechseln |
| `Super + Ctrl + Shift + Arrows` | Größe der Teilung um 10 Zeilen ändern |
| `Super + Ctrl + Shift + Alt + Arrows` | Größe der Teilung um 100 Zeilen ändern |
| `Ctrl + Shift + T` | Neuer Tab |
| `Ctrl + Shift + Arrows` | Zwischen Tabs wechseln |
| `Alt + Numbers` | Zu einem bestimmten Tab gehen |
| `Shift + Pg Up/Down` | Durch den Verlauf scrollen |
| `Ctrl + Left mouse` | Link im Browser öffnen |

## Dateimanager

| Tastenkombination | Funktion |
| --- | --- |
| `Ctrl + L` | Zu einem Pfad gehen |
| `Space` | Dateivorschau (Pfeile navigieren) |
| `Alt + Up` | Zum übergeordneten Ordner hochgehen |

## Neovim (mit lazyvim)

### Navigation

| Tastenkombination | Funktion |
| --- | --- |
| `Space` | Befehlsoptionen anzeigen |
| `Space Space` | Datei über Fuzzy-Suche öffnen |
| `Space E` | Seitenleiste ein-/ausblenden |
| `Space G G` | Git-Steuerung anzeigen |
| `Space S G` | Dateiinhalt durchsuchen |
| `Ctrl + W W` | Zwischen Seitenleiste und Editor springen |
| `Ctrl + Left/right arrow` | Größe der Seitenleiste ändern |
| `Shift + H` | Zum linken Datei-Tab gehen |
| `Shift + L` | Zum rechten Datei-Tab gehen |
| `Space B D` | Datei-Tab schließen |

### In der Seitenleiste

| Tastenkombination | Funktion |
| --- | --- |
| `A` | Neue Datei im übergeordneten Verzeichnis hinzufügen |
| `Shift + A` | Neues Unterverzeichnis im übergeordneten Verzeichnis hinzufügen |
| `D` | Markierte Datei/Ordner löschen |
| `M` | Markierte Datei/Ordner verschieben |
| `R` | Markierte Datei/Ordner umbenennen |
| `?` | Hilfe für alle Befehle anzeigen |

[Siehe alle von LazyVim konfigurierten Neovim-Tastenkombinationen](https://www.lazyvim.org/keymaps).

## Schnelle Emojis

Du kannst `Super + Ctrl + E` verwenden, um eine vollständige Emoji-Auswahl anzuzeigen, die deine Auswahl direkt in die App eingibt, in der du dich befindest, oder du kannst diese Schnellzugriffsoptionen verwenden. Drücke `Shift + CapsLock`, lass los und tippe dann die beiden folgenden Tasten.

| Tastenkombination | EM | Hinweis |
| --- | -- | --- |
| `Shift + CapsLock M S` | 😄 | smile |
| `Shift + CapsLock M C` | 😂 | cry |
| `Shift + CapsLock M L` | 😍 | love |
| `Shift + CapsLock M V` | ✌️ | victory |
| `Shift + CapsLock M H` | ❤️ | heart |
| `Shift + CapsLock M Y` | 👍 | yes |
| `Shift + CapsLock M N` | 👎 | no |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | wish |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | kiss |
| `Shift + CapsLock M E` | 🙄 | eyeroll |
| `Shift + CapsLock M I` | 😉 | wink |
| `Shift + CapsLock M P` | 🙏 | pray |
| `Shift + CapsLock M D` | 🤤 | drool |
| `Shift + CapsLock M M` | 💰 | money |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | toast |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | greeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Schnelle Vervollständigungen

| Tastenkombination | Vervollständigung |
| --- | --- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Dein Name (wie bei der Einrichtung eingegeben) |
| `Shift + CapsLock Space E` | Deine E-Mail (wie bei der Einrichtung eingegeben) |

Du kannst eigene hinzufügen, indem du `~/.XCompose` bearbeitest und dann `omarchy restart xcompose` im Terminal ausführst, damit die Änderungen übernommen werden.
