# Monitore

Fast alles rund um deine Bildschirme wird an einem Ort eingestellt: im Display-Panel in der oberen Leiste, das du öffnest, indem du auf das Display-Symbol klickst oder `Super + Ctrl + D` drückst. Es stellt für jeden Monitor Skalierung, Helligkeit, Auflösung, Bildwiederholrate, Rotation und Position ein, plus die Textgröße für den gesamten Desktop. Dieses Kapitel behandelt das Panel, die dazugehörigen Hotkeys und die Konfigurationsdatei für die wenigen Dinge, die das Panel nicht abdeckt.

![Das Display-Panel mit einem Schieberegler für die Textgröße, Skalierungsbuttons von 1x bis 4x und einem Layout mit zwei Monitoren](images/monitors-display-panel.webp)

### Skalierung

Die Skalierung bestimmt, wie groß alles gezeichnet wird. Omarchy lässt Hyprland für jeden Monitor eine Skalierung auswählen, sodass ein Display mit geringerer Dichte nicht auf 2x gezwungen wird. Wenn dir die Auswahl nicht gefällt, etwa bei einem 27" oder 32" 4K, ändere sie:

- Wähle eine Skalierung im Display-Panel (`Super + Ctrl + D`), oder
- Schalte mit `Super + /` nach oben und mit `Super + Alt + /` nach unten durch die wichtigsten Stufen (1x, 1.25x, 1.5x, 2x, 3x, 4x).

So oder so gilt die Änderung nur für den Monitor, auf dem gerade der Fokus liegt, sodass ein Laptop-Bildschirm und ein externes Display jeweils ihre eigene Skalierung haben können.

Deine Auswahl im Panel wird pro physischem Monitor in `~/.local/state/omarchy/monitors/settings` gespeichert, sodass sie einen Neustart überdauert und mit dem Monitor zu dem Anschluss oder Dock wandert, an dem er als Nächstes angeschlossen wird.

#### Wenn manche Apps überdimensioniert herauskommen

GTK- und X11-Apps teilen sich eine Skalierung für alle Bildschirme. Omarchy setzt `GDK_SCALE` anhand der niedrigsten verbundenen Monitor-Skalierung, gerundet auf eine ganze Zahl, schon bevor du das Display-Panel öffnest. Auf zwei unterschiedlichen Bildschirmen können diese Apps auf dem dichteren etwas klein aussehen.

Wenn die automatische Skalierung für dein Display falsch ist, wähle eine Skalierung im Panel und starte die Apps neu, die falsch aussehen. Wenn Apps, die aus dem Launcher geöffnet wurden, weiterhin die frühere Skalierung verwenden, melde dich ab und wieder an. Du kannst `GDK_SCALE` auch mit einer Zeile wie `hl.env("GDK_SCALE", "1")` in `~/.config/hypr/monitors.lua` setzen. Eine im Panel für einen verbundenen Monitor gespeicherte Skalierung hat Vorrang.

### Text größer oder kleiner machen

Die Monitor-Skalierung ändert die Größe von allem. Wenn du nur größeren oder kleineren _Text_ willst, verwende den Schieberegler für die Textgröße im Display-Panel oder den Befehl dahinter:

```
omarchy display text size 14
```

Das nimmt eine Pixelgröße zwischen 9 und 20 und bewegt die Omarchy-Shell, GTK-Anwendungen und dein Terminal gemeinsam, sodass der gesamte Desktop in Proportion bleibt. Führe ihn ohne Argument aus, um zu sehen, wo du gerade stehst, und `omarchy display text size reset`, um zur Standardeinstellung zurückzukehren. Foot ist der einzige Nachzügler: Es hat keine Möglichkeit, seine Konfiguration neu zu laden, sodass laufende Terminals ihre alte Größe behalten, bis du ein neues öffnest.

### Helligkeit steuern

Die Monitorhelligkeit wird über die dedizierten Funktionstasten für Helligkeit hoch/runter gesteuert. Halte `Shift` gedrückt, während du sie drückst, um zur maximalen oder minimalen Helligkeit zu gehen. Die Tasten steuern das Display, auf dem gerade der Fokus liegt, sodass externe Monitore auf dieselbe Weise angepasst werden wie der Laptop-Bildschirm, entweder über eine Kernel-Hintergrundbeleuchtung, die der Monitor bereitstellt, oder über DDC/CI (den Standard zur Steuerung eines Monitors über sein Kabel).

### Laptop-Displays erweitern und spiegeln

Wenn du einen externen Bildschirm an deinen Laptop anschließt, wird das Display automatisch erweitert. Du kannst das stattdessen mit _Extend_ | _Mirror_ im Display-Panel, _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Alt + Delete` auf Spiegeln ändern. Das ist besonders hilfreich, wenn dieser externe Bildschirm ein Projektor ist und du etwas zeigen willst, während du arbeitest.

Beim Erweitern schaltet das Schließen des Deckels am Laptop automatisch den internen Bildschirm aus, und das Öffnen des Deckels schaltet ihn wieder ein. Du kannst das auch manuell steuern, über _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Delete`.

Was das Schließen des Deckels bewirkt, hängt von Stromversorgung und Bildschirmen ab:

| Situation | Schließen des Deckels |
| --- | --- |
| Am Strom angeschlossen, externer Bildschirm verbunden | Der Laptop bleibt wach, selbst wenn der externe Bildschirm kurz die Verbindung verliert |
| Am Strom angeschlossen, kein externer Bildschirm | Der Laptop sperrt sich, schläft aber nicht |
| Im Akkubetrieb | Der Laptop geht wie üblich in den Ruhezustand |

### Mehrere Bildschirme anordnen

Das Display-Panel zeichnet deine Bildschirme dort, wo sie stehen: Zieh einen gegen die Seite eines anderen, um ihn dorthin zu bewegen, und die Anordnung wird mit den anderen Einstellungen jedes Monitors gespeichert.

Für alles, was das Panel nicht abdeckt, füge `hl.monitor`-Einträge zu `~/.config/hypr/monitors.lua` hinzu. Die Datei wird mit auskommentierten Beispielen ausgeliefert, um einen Monitor ausgeschaltet zu lassen, für Modi, die das Panel nicht anbietet, für 10-Bit-Farbe und für die variable Bildwiederholrate, und [die Hyprland-Monitor-Dokumentation](https://wiki.hypr.land/Configuring/Basics/Monitors/) hat den Rest. Schau dir auch [Hyprmon](https://github.com/erans/hyprmon/) an, wenn du ein TUI möchtest, das dir bei der Positionierung mehrerer Bildschirme hilft.

Omarchy bearbeitet `monitors.lua` nie, und im Panel getroffene Entscheidungen haben Vorrang vor jeder Regel für denselben Monitor darin. Wenn du deine Monitore lieber vollständig in dieser Datei einstellst, füge `omarchy_monitor_panel_settings = false` dazu hinzu, und die Änderungen des Panels halten nur, bis Hyprland neu lädt.

### Zwischen Bildschirmen wechseln

Die Pfeiltasten funktionieren über Monitore hinweg, die sich in deinem Layout eine Kante teilen. Bildschirme, die sich nur an einer Ecke berühren oder zwischen denen eine Lücke ist, sind keine Nachbarn, also verwende `Ctrl + Alt + Tab`, um zwischen ihnen zu wechseln.

| Hotkey | Über Monitore hinweg |
| --- | --- |
| `Super + Arrow` | Bewegt den Fokus zu dem Monitor auf dieser Seite, sobald es in dieser Richtung kein Fenster mehr gibt |
| `Super + Shift + Arrow` | Tauscht mit einem Fenster auf dem Monitor auf dieser Seite |
| `Super + Alt + Arrow` | Bewegt das Fenster in eine Gruppe auf dem Monitor auf dieser Seite |
| `Super + Shift + Ctrl + Arrow` | Bewegt das Fenster zu dem Monitor auf dieser Seite, auf den Workspace, den er gerade zeigt |
| `Super + Shift + Alt + Arrow` | Bewegt den Workspace zu dem Monitor auf dieser Seite und behält seine Nummer, wenn sie frei ist |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Bewegt den Fokus zum nächsten oder vorherigen Monitor, unabhängig vom Layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bleiben auf dem Monitor, auf dem du gerade bist |

### Workspaces auf jedem Monitor

Jeder Monitor hat seine eigenen Workspaces 1 bis 10, sodass `Super + 1` immer den ersten Workspace des Monitors bedeutet, auf dem du gerade bist.

Den Rest hiervon brauchst du nur, wenn du Hyprland-[Workspace-Regeln](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) oder Fensterregeln für einen bestimmten Monitor schreibst. Hinter den Kulissen nummeriert Hyprland Workspaces weiterhin über alle Monitore hinweg: Dein Laptop-Bildschirm (oder erster Monitor) bekommt 1–10, der nächste Monitor 11–20 und so weiter, und jeder Monitor behält seinen Block jedes Mal, wenn du ihn anschließt. Verwende diese Nummern in deinen Regeln, sodass Workspace 12 der zweite Workspace deines zweiten Monitors ist. `~/.local/state/omarchy/monitors/workspaces` listet auf, welchen Block jeder Monitor hat.

### Apple-Displays

Wenn du ein Apple-Display verwendest, funktionieren die regulären Tastatur-Helligkeitstasten auch automatisch, wenn der Fokus darauf liegt. Das geschieht über die Kernel-Hintergrundbeleuchtung, wenn das Display eine bereitstellt, und andernfalls über den Befehl `asdcontrol`.

Verbinde dich auf Intel-Rechnern mit einem regulären Thunderbolt-Kabel mit Apple-Displays. Auf anderen Rechnern ohne Thunderbolt musst du typischerweise ein [DP + USB-A -> USB-C-Kabel](https://www.amazon.com/dp/B0BNX7MS6N) verwenden, damit es funktioniert. Dieses Kabel sorgt auch dafür, dass die Lautsprecher und die Webcam eines Studio Display zuverlässig funktionieren.

Wenn du ein Apple 6K XDR-Display verwendest, siehst du in deiner `hyprctl monitors`-Auflistung möglicherweise einen Phantom-Bildschirm. Du kannst ihn mit etwas wie `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua` ausschalten.

### Welchen Monitor du kaufen solltest

Omarchy ist auf einem 2x-fähigen Display der Retina-Klasse am besten. Das brauchst du, um diese schönen, gestochen scharfen Programmierer-Schriften zu bekommen, und dafür sind fast alle neuen Premium-Laptops mit hochauflösenden Bildschirmen optimiert. Auf dem Desktop bedeutet das ein 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) oder ein 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
