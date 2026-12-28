# Monitore

Fast alles zu deinen Bildschirmen wird an einem Ort eingestellt: im Display-Panel in der oberen Leiste, das du öffnest, indem du auf das Display-Symbol klickst oder `Super + Ctrl + D` drückst. Es stellt für jeden Monitor Skalierung, Helligkeit, Auflösung, Bildwiederholrate, Drehung und Position ein, dazu die Textgröße für den gesamten Desktop. Dieses Kapitel behandelt das Panel, die dazugehörigen Hotkeys und die Konfigurationsdatei für die wenigen Dinge, die das Panel nicht abdeckt.

![Das Display-Panel mit einem Schieberegler für die Textgröße, Schaltflächen für die Skalierung von 1x bis 4x und einem Layout mit zwei Monitoren](images/monitors-display-panel.webp)

### Skalierung

Die Skalierung bestimmt, wie groß alles dargestellt wird. Omarchy lässt Hyprland für jeden Monitor eine Skalierung wählen, sodass ein Display mit geringerer Dichte nicht zu 2x gezwungen wird. Wenn die Auswahl nicht deinem Geschmack entspricht, etwa bei einem 27" oder 32" 4K, ändere sie:

- Wähle eine Skalierung im Display-Panel (`Super + Ctrl + D`), oder
- Gehe mit `Super + /` für höher und `Super + Alt + /` für niedriger schrittweise durch die wichtigsten Werte (1x, 1.25x, 1.5x, 2x, 3x, 4x).

In beiden Fällen gilt die Änderung nur für den Monitor, auf dem gerade der Fokus liegt, sodass ein Laptop-Bildschirm und ein externes Display jeweils ihre eigene Skalierung haben können.

Deine Auswahl im Panel wird pro physischem Monitor in `~/.local/state/omarchy/monitors/settings` gespeichert, sodass sie einen Neustart überdauert und dem Monitor folgt, egal an welchen Anschluss oder welches Dock er als Nächstes angeschlossen wird.

#### Wenn einige Apps übergroß dargestellt werden

GTK- und X11-Apps sind die Ausnahme bei der Skalierung pro Monitor. Sie teilen sich eine Skalierung für alle Bildschirme, eingestellt über eine Umgebungsvariable namens `GDK_SCALE`, und werden zunächst für ein 2x-Display gezeichnet, bis du im Display-Panel eine Skalierung wählst. Auf einem 1080p- oder 1440p-Display können sie daher übergroß herauskommen.

Behebe das, indem du im Panel für diesen Monitor 1x wählst und dann die übergroßen Apps beendest und neu öffnest, da die Änderung nur Anwendungen erreicht, die danach gestartet werden. (Du kannst alle Fenster auf einmal mit `Ctrl + Alt + Del` schließen!)

Sobald du eine Skalierung gewählt hast, folgt `GDK_SCALE` dem Monitor mit der niedrigsten Skalierung, sodass diese Apps bei zwei unterschiedlichen Bildschirmen auf dem dichteren etwas klein herauskommen, statt auf dem anderen übergroß zu sein.

### Text größer oder kleiner machen

Die Monitor-Skalierung ändert die Größe von allem. Wenn du nur größeren oder kleineren _Text_ willst, nutze den Schieberegler für die Textgröße im Display-Panel oder den Befehl dahinter:

```
omarchy display text size 14
```

Das nimmt eine Pixelgröße zwischen 9 und 20 und bewegt die Omarchy-Shell, GTK-Anwendungen und dein Terminal gemeinsam, sodass der gesamte Desktop proportional bleibt. Führe ihn ohne Argument aus, um zu sehen, wo du gerade stehst, und `omarchy display text size reset`, um zum Standard zurückzukehren. Foot ist der einzige Nachzügler: Es hat keine Möglichkeit, seine Konfiguration neu zu laden, sodass geöffnete Terminals ihre alte Größe behalten, bis du ein neues öffnest.

### Helligkeit steuern

Die Monitorhelligkeit wird über die dedizierten Funktionstasten für Helligkeit hoch/runter gesteuert. Halte `Shift` gedrückt, während du sie drückst, um zur maximalen oder minimalen Helligkeit zu gehen. Die Tasten steuern das Display, auf dem gerade der Fokus liegt, sodass externe Monitore genauso angepasst werden wie der Laptop-Bildschirm, entweder über eine Kernel-Hintergrundbeleuchtung, die der Monitor bereitstellt, oder über DDC/CI (den Standard zur Steuerung eines Monitors über sein Kabel).

### Laptop-Displays erweitern und spiegeln

Wenn du einen externen Bildschirm an deinen Laptop anschließt, wird die Anzeige automatisch erweitert. Du kannst stattdessen zum Spiegeln wechseln, mit _Extend_ | _Mirror_ im Display-Panel, _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Alt + Delete`. Das ist besonders hilfreich, wenn dieser externe Bildschirm ein Projektor ist und du etwas zeigen willst, während du arbeitest.

Wenn du erweiterst, schaltet das Schließen des Deckels am Laptop den internen Bildschirm automatisch aus, und das Öffnen des Deckels schaltet ihn wieder ein. Du kannst das auch manuell über _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Delete` steuern.

Was das Schließen des Deckels bewirkt, hängt von Stromversorgung und Bildschirmen ab:

| Situation | Schließen des Deckels |
| --- | --- |
| Eingesteckt, externer Bildschirm angeschlossen | Der Laptop bleibt wach, selbst wenn sich der externe Bildschirm kurzzeitig trennt |
| Eingesteckt, kein externer Bildschirm | Der Laptop sperrt sich, schläft aber nicht ein |
| Im Akkubetrieb | Der Laptop geht wie üblich in den Ruhezustand |

### Mehrere Bildschirme anordnen

Das Display-Panel zeichnet deine Bildschirme dort, wo sie sich befinden: Ziehe einen an die Seite eines anderen, um ihn dorthin zu verschieben, und die Anordnung wird mit den anderen Einstellungen jedes Monitors gespeichert.

Für alles, was das Panel nicht abdeckt, füge `hl.monitor`-Einträge zu `~/.config/hypr/monitors.lua` hinzu. Die Datei enthält kommentierte Beispiele dafür, einen Monitor ausgeschaltet zu lassen, Modi, die das Panel nicht anbietet, 10-Bit-Farbe und variable Bildwiederholrate, und [die Hyprland-Monitor-Dokumentation](https://wiki.hypr.land/Configuring/Basics/Monitors/) enthält den Rest. Du kannst dir auch [Hyprmon](https://github.com/erans/hyprmon/) ansehen, wenn du eine TUI zur Hilfe bei der Positionierung mehrerer Bildschirme möchtest.

Omarchy bearbeitet `monitors.lua` nie, und im Panel getroffene Entscheidungen haben Vorrang vor jeder Regel für denselben Monitor darin. Wenn du deine Monitore lieber vollständig in dieser Datei einstellen willst, füge `omarchy_monitor_panel_settings = false` darin hinzu, und die Änderungen des Panels halten nur, bis Hyprland neu lädt.

### Zwischen Bildschirmen wechseln

Die Pfeiltasten funktionieren über Monitore hinweg, die sich in deinem Layout eine Kante teilen. Bildschirme, die sich nur an einer Ecke berühren oder zwischen denen eine Lücke besteht, sind keine Nachbarn, also nutze `Ctrl + Alt + Tab`, um zwischen ihnen zu wechseln.

| Hotkey | Über Monitore hinweg |
| --- | --- |
| `Super + Arrow` | Verschiebt den Fokus auf den Monitor auf dieser Seite, sobald in dieser Richtung kein Fenster mehr übrig ist |
| `Super + Shift + Arrow` | Tauscht mit einem Fenster auf dem Monitor auf dieser Seite |
| `Super + Alt + Arrow` | Verschiebt das Fenster in eine Gruppe auf dem Monitor auf dieser Seite |
| `Super + Shift + Ctrl + Arrow` | Verschiebt das Fenster auf den Monitor auf dieser Seite, auf den Arbeitsbereich, den er anzeigt |
| `Super + Shift + Alt + Arrow` | Verschiebt den Arbeitsbereich auf den Monitor auf dieser Seite und behält seine Nummer, wenn sie frei ist |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Verschiebt den Fokus auf den nächsten oder vorherigen Monitor, unabhängig vom Layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bleiben auf dem Monitor, auf dem du dich befindest |

### Arbeitsbereiche auf jedem Monitor

Jeder Monitor hat seine eigenen Arbeitsbereiche 1 bis 10, sodass `Super + 1` immer den ersten Arbeitsbereich des Monitors bedeutet, auf dem du dich befindest.

Den Rest davon brauchst du nur, wenn du Hyprland-[Workspace-Regeln](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) oder Fensterregeln für einen bestimmten Monitor schreibst. Hinter den Kulissen nummeriert Hyprland die Arbeitsbereiche weiterhin über alle Monitore hinweg: Dein Laptop-Bildschirm (oder erster Monitor) erhält 1–10, der nächste Monitor 11–20 und so weiter, und jeder Monitor behält seinen Block jedes Mal, wenn du ihn anschließt. Verwende diese Nummern in deinen Regeln, sodass Arbeitsbereich 12 der zweite Arbeitsbereich deines zweiten Monitors ist. `~/.local/state/omarchy/monitors/workspaces` listet auf, welchen Block jeder Monitor hat.

### Apple Displays

Wenn du ein Apple Display verwendest, funktionieren die regulären Tastaturtasten für die Helligkeit auch automatisch, wenn der Fokus darauf liegt. Das geschieht über die Kernel-Hintergrundbeleuchtung, wenn das Display eine bereitstellt, und sonst über den Befehl `asdcontrol`.

Verbinde dich auf Intel-Rechnern über ein reguläres Thunderbolt-Kabel mit Apple Displays. Auf anderen Rechnern ohne Thunderbolt musst du typischerweise ein [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) verwenden, damit es funktioniert. Dieses Kabel sorgt auch dafür, dass die Lautsprecher und die Webcam eines Studio Display zuverlässig funktionieren.

Wenn du ein Apple 6K XDR Display verwendest, siehst du möglicherweise einen Phantom-Bildschirm in deiner `hyprctl monitors`-Auflistung. Du kannst das mit etwas wie `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua` ausschalten.

### Welchen Monitor du kaufen solltest

Omarchy ist auf einem 2x-fähigen Display der Retina-Klasse am besten. Das brauchst du, um diese schönen, gestochen scharfen Programmier-Schriften zu bekommen, und dafür sind fast alle neuen Premium-Laptops mit hochauflösenden Bildschirmen optimiert. Auf dem Desktop bedeutet das ein 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) oder ein 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
