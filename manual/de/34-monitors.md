# Monitore

Fast alles rund um deine Bildschirme stellst du an einem Ort ein: im Display-Panel in der oberen Leiste, das du öffnest, indem du auf das Display-Symbol klickst oder `Super + Ctrl + D` drückst. Dort stellst du für jeden Monitor Skalierung, Helligkeit, Auflösung, Bildwiederholrate, Drehung und Position ein, plus die Textgröße für den gesamten Desktop. Dieses Kapitel behandelt das Panel, die dazugehörigen Hotkeys und die Konfigurationsdatei für die wenigen Dinge, die das Panel nicht abdeckt.

![Das Display-Panel mit einem Textgrößen-Regler, Skalierungs-Schaltflächen von 1x bis 4x und einem Layout aus zwei Monitoren](images/monitors-display-panel.webp)

### Skalierung

Die Skalierung bestimmt, wie groß alles dargestellt wird. Omarchy lässt Hyprland für jeden Monitor eine Skalierung wählen, sodass ein Display mit geringerer Pixeldichte nicht auf 2x gezwungen wird. Wenn dir die Auswahl nicht zusagt, etwa auf einem 27" oder 32" 4K, ändere sie:

- Wähle eine Skalierung im Display-Panel (`Super + Ctrl + D`), oder
- Gehe mit `Super + /` nach oben und mit `Super + Alt + /` nach unten durch die wichtigsten Stufen (1x, 1.25x, 1.6x, 2x, 3x, 4x).

So oder so gilt die Änderung nur für den Monitor, auf dem dein Fokus liegt, sodass ein Laptop-Bildschirm und ein externes Display jeweils ihre eigene Skalierung haben können.

Deine Auswahl im Panel wird pro physischem Monitor in `~/.local/state/omarchy/monitors/settings` gespeichert, also bleibt sie über einen Neustart hinweg erhalten und begleitet den Monitor zu dem Anschluss oder Dock, an den bzw. das er als Nächstes angeschlossen wird.

#### Wenn manche Apps übergroß herauskommen

GTK- und X11-Apps sind die Ausnahme bei der Skalierung pro Monitor. Sie teilen sich eine Skalierung für alle Bildschirme, eingestellt über eine Umgebungsvariable namens `GDK_SCALE`, und sie werden zunächst für ein 2x-Display gezeichnet, bis du im Display-Panel eine Skalierung wählst. Auf einem 1080p- oder 1440p-Display können sie daher übergroß herauskommen.

Die Lösung ist, im Panel 1x für diesen Monitor zu wählen und dann die übergroßen Apps zu beenden und neu zu öffnen, da die Änderung nur Anwendungen erreicht, die danach gestartet werden. (Du kannst alle Fenster auf einmal mit `Ctrl + Alt + Del` schließen!)

Sobald du eine Skalierung gewählt hast, folgt `GDK_SCALE` dem Monitor mit der niedrigsten Skalierung, sodass diese Apps bei zwei unterschiedlichen Bildschirmen auf dem dichteren etwas klein herauskommen statt auf dem anderen übergroß.

### Text größer oder kleiner machen

Die Monitorskalierung ändert die Größe von allem. Wenn du nur größeren oder kleineren _Text_ willst, nutze den Textgrößen-Regler im Display-Panel oder den Befehl dahinter:

```
omarchy display text size 14
```

Der nimmt eine Pixelgröße zwischen 9 und 20 und bewegt die Omarchy-Shell, GTK-Anwendungen und dein Terminal gemeinsam, sodass der gesamte Desktop im richtigen Verhältnis bleibt. Führe ihn ohne Argument aus, um zu sehen, wo du gerade stehst, und `omarchy display text size reset`, um zur Standardeinstellung zurückzukehren. Foot ist der einzige Nachzügler: Es hat keine Möglichkeit, seine Konfiguration neu zu laden, also behalten laufende Terminals ihre alte Größe, bis du ein neues öffnest.

### Helligkeit steuern

Die Monitorhelligkeit steuerst du über die dafür vorgesehenen Funktionstasten für Helligkeit hoch/runter. Halte `Shift`, während du sie drückst, um auf maximale oder minimale Helligkeit zu gehen. Die Tasten steuern das Display, auf dem dein Fokus liegt, also werden externe Monitore genauso eingestellt wie der Laptop-Bildschirm, entweder über eine Kernel-Hintergrundbeleuchtung, die der Monitor bereitstellt, oder über DDC/CI (der Standard, um einen Monitor über sein Kabel zu steuern).

### Laptop-Displays erweitern und spiegeln

Wenn du einen externen Bildschirm an deinen Laptop anschließt, wird das Display automatisch erweitert. Du kannst das stattdessen mit _Extend_ | _Mirror_ im Display-Panel, _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Alt + Delete` auf Spiegeln ändern. Das ist besonders hilfreich, wenn dieser externe Bildschirm ein Beamer ist und du etwas zeigen willst, während du arbeitest.

Wenn du erweiterst, schaltet das Schließen des Deckels am Laptop automatisch den internen Bildschirm aus, und das Öffnen des Deckels schaltet ihn wieder ein. Du kannst das auch manuell über _Trigger > Hardware_ im Omarchy-Menü oder mit `Super + Ctrl + Delete` steuern.

Was das Schließen des Deckels bewirkt, hängt von Stromversorgung und Bildschirmen ab:

| Situation | Den Deckel schließen |
| --- | --- |
| Eingesteckt, externer Bildschirm angeschlossen | Der Laptop bleibt wach, auch wenn der externe Bildschirm kurzzeitig die Verbindung trennt |
| Eingesteckt, kein externer Bildschirm | Der Laptop sperrt sich, schläft aber nicht |
| Im Akkubetrieb | Der Laptop geht wie üblich in den Ruhezustand |

### Mehrere Bildschirme anordnen

Das Display-Panel zeichnet deine Bildschirme dort, wo sie sitzen: Ziehe einen gegen die Seite eines anderen, um ihn dorthin zu verschieben, und die Anordnung wird mit den anderen Einstellungen jedes Monitors gespeichert.

Für alles, was das Panel nicht abdeckt, füge `hl.monitor`-Einträge zu `~/.config/hypr/monitors.lua` hinzu. Die Datei wird mit auskommentierten Beispielen geliefert, um einen Monitor ausgeschaltet zu lassen, für Modi, die das Panel nicht anbietet, für 10-Bit-Farbe und für variable Bildwiederholrate, und [die Hyprland-Monitor-Dokumentation](https://wiki.hypr.land/Configuring/Basics/Monitors/) enthält den Rest. Du kannst dir auch [Hyprmon](https://github.com/erans/hyprmon/) ansehen, wenn du eine TUI möchtest, die dir bei der Positionierung mehrerer Bildschirme hilft.

Omarchy bearbeitet `monitors.lua` nie, und im Panel getroffene Entscheidungen haben Vorrang vor jeder Regel für denselben Monitor in dieser Datei. Wenn du deine Monitore lieber vollständig in dieser Datei einstellst, füge `omarchy_monitor_panel_settings = false` hinzu, und die Änderungen des Panels halten dann nur, bis Hyprland neu lädt.

### Zwischen Bildschirmen wechseln

Die Pfeiltasten funktionieren über Monitore hinweg, die sich in deinem Layout eine Kante teilen. Bildschirme, die sich nur an einer Ecke berühren oder zwischen denen eine Lücke ist, sind keine Nachbarn, also nutze `Ctrl + Alt + Tab`, um zwischen ihnen zu wechseln.

| Hotkey | Über Monitore hinweg |
| --- | --- |
| `Super + Arrow` | Bewegt den Fokus auf den Monitor auf dieser Seite, sobald es in dieser Richtung kein Fenster mehr gibt |
| `Super + Shift + Arrow` | Tauscht mit einem Fenster auf dem Monitor auf dieser Seite |
| `Super + Alt + Arrow` | Bewegt das Fenster in eine Gruppe auf dem Monitor auf dieser Seite |
| `Super + Shift + Ctrl + Arrow` | Bewegt das Fenster auf den Monitor auf dieser Seite, auf den Workspace, den er zeigt |
| `Super + Shift + Alt + Arrow` | Bewegt den Workspace auf den Monitor auf dieser Seite und behält seine Nummer, wenn sie frei ist |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Bewegt den Fokus auf den nächsten oder vorherigen Monitor, egal wie das Layout aussieht |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bleiben auf dem Monitor, auf dem du gerade bist |

### Workspaces auf jedem Monitor

Jeder Monitor hat seine eigenen Workspaces 1 bis 10, also bedeutet `Super + 1` immer den ersten Workspace des Monitors, auf dem du gerade bist.

Den Rest brauchst du nur, wenn du Hyprland-[Workspace-Regeln](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) oder Fensterregeln für einen bestimmten Monitor schreibst. Hinter den Kulissen nummeriert Hyprland die Workspaces weiterhin über alle Monitore hinweg: Dein Laptop-Bildschirm (oder erster Monitor) bekommt 1–10, der nächste Monitor 11–20 und so weiter, und jeder Monitor behält seinen Block bei jedem Anschließen. Verwende diese Nummern in deinen Regeln, also ist Workspace 12 der zweite Workspace deines zweiten Monitors. `~/.local/state/omarchy/monitors/workspaces` listet auf, welchen Block jeder Monitor hat.

### Apple-Displays

Wenn du ein Apple-Display verwendest, funktionieren die normalen Tastatur-Helligkeitstasten auch automatisch, wenn dein Fokus darauf liegt. Das geschieht über die Kernel-Hintergrundbeleuchtung, wenn das Display eine bereitstellt, und sonst über den Befehl `asdcontrol`.

Auf Intel-Rechnern verbindest du dich mit Apple-Displays über ein normales Thunderbolt-Kabel. Auf anderen Rechnern ohne Thunderbolt musst du typischerweise ein [DP + USB-A -> USB-C-Kabel](https://www.amazon.com/dp/B0BNX7MS6N) verwenden, damit es funktioniert. Mit diesem Kabel funktionieren auch die Lautsprecher und die Webcam eines Studio Display zuverlässig.

Wenn du ein Apple 6K XDR-Display verwendest, siehst du möglicherweise einen Phantom-Bildschirm in deiner `hyprctl monitors`-Ausgabe. Du kannst ihn mit etwas wie `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua` abschalten.

### Welchen Monitor du kaufen solltest

Omarchy ist auf einem 2x-fähigen Display der Retina-Klasse am besten. Das brauchst du, um diese schönen, scharfen Programmierer-Schriften zu bekommen, und dafür sind fast alle neuen Premium-Laptops mit hochauflösenden Bildschirmen optimiert. Auf dem Desktop bedeutet das ein 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) oder ein 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
