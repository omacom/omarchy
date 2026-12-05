# Monitore

Omarchy ist am besten auf einem 2x-fähigen Display der Retina-Klasse. Das brauchst du, um diese schönen, gestochen scharfen Programmierer-Schriften zu bekommen. Es ist das, wofür fast alle neuen Premium-Laptops mit hochauflösenden Bildschirmen optimiert sind. Es ist das, was du an einem 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) oder 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) betreiben wollen würdest.

Omarchy lässt Hyprland für jeden Monitor eine Skalierung auswählen, sodass ein Display mit geringerer Dichte nicht auf 2x gezwungen wird. Wenn dir die Auswahl nicht gefällt, etwa bei einem 27" oder 32" 4K, wähle eine fraktionale Skalierung über das Display-Panel in der oberen Leiste (`Super + Ctrl + D`) oder lege den Standard für jeden Monitor fest, indem du `~/.config/hypr/monitors.lua` öffnest und zur Empfehlung für diese Kombination wechselst:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK- und X11-Apps sind die Ausnahme: Sie werden zunächst für ein 2x-Display gezeichnet, bis du im Display-Panel eine Skalierung wählst. Wenn du ein 1080p- oder 1440p-Display verwendest und sie übergroß herauskommen, wähle im Panel 1x oder stelle es selbst ein:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Änderungen an `GDK_SCALE` gelten für Anwendungen, die nach der Änderung gestartet werden (und GTK berücksichtigt nur ganze Zahlen, also halte es bei der nächsten ganzen Zahl deiner Monitor-Skalierung). Stelle also sicher, dass du die Fenster, die nach der Änderung übergroß sind, beendest (oder schließe alle Fenster mit `Ctrl + Alt + Del`!).

Du kannst auch schnell durch die wichtigsten Verhältnisse für die Monitor-Skalierung (1x, 1.25x, 1.6x, 2x, 3x, 4x) schalten, mit `Super + /` für höher und `Super + Alt + /` für niedriger, oder eines aus dem Display-Panel in der oberen Leiste auswählen. Diese ändern nur den Monitor, auf dem du dich gerade befindest, sodass ein Laptop-Bildschirm und ein externes Display jeweils ihre eigene Skalierung haben können. Das Panel stellt auch die Helligkeit, Auflösung, Bildwiederholrate und Drehung jedes Monitors ein und hat den unten beschriebenen Schieberegler für die Textgröße. Deine Auswahl wird für diesen physischen Monitor in `~/.local/state/omarchy/monitors/settings` gespeichert, bleibt also nach einem Neustart erhalten und folgt dem Monitor zu dem Anschluss oder Dock, an dem er als Nächstes angeschlossen wird. Sie hat Vorrang vor jeder Regel für denselben Monitor in `~/.config/hypr/monitors.lua`, die Omarchy niemals bearbeitet. Wenn du deine Monitore lieber vollständig in dieser Datei einrichtest, füge `omarchy_monitor_panel_settings = false` hinzu, und die Änderungen des Panels gelten nur, bis Hyprland neu lädt. Da `GDK_SCALE` ein Wert für alle Bildschirme ist, setzt ihn eine gewählte Skalierung anhand des Monitors mit der niedrigsten Skalierung, sodass X11-Apps auf dem dichteren Bildschirm etwas klein herauskommen, statt auf dem anderen übergroß zu wirken.

### Text größer oder kleiner machen

Die Monitor-Skalierung ändert die Größe von allem. Wenn du nur größeren oder kleineren _Text_ willst, gibt es dafür einen einzigen Regler:

```
omarchy display text size 14
```

Das nimmt eine Pixelgröße zwischen 9 und 20 und verschiebt die Omarchy-Shell, GTK-Anwendungen und dein Terminal gemeinsam, sodass der gesamte Desktop proportional bleibt. Führe den Befehl ohne Argument aus, um zu sehen, wo du gerade stehst, und `omarchy display text size reset`, um zum Standard zurückzukehren. Foot ist der einzige Nachzügler: Es hat keine Möglichkeit, seine Konfiguration neu zu laden, sodass laufende Terminals ihre alte Größe behalten, bis du ein neues öffnest.

### Laptop-Displays erweitern und spiegeln

Wenn du einen externen Bildschirm an deinen Laptop anschließt, wird das Display automatisch erweitert. Du kannst das aber stattdessen auf Spiegeln ändern, mit _Erweitern_ | _Spiegeln_ im Display-Panel in der oberen Leiste, _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Alt + Delete`. Das ist besonders hilfreich, wenn dieser externe Bildschirm ein Projektor ist und du etwas zeigen willst, während du arbeitest.

Wenn du erweiterst, schaltet das Schließen des Laptop-Deckels den internen Bildschirm automatisch aus. Das Öffnen des Deckels schaltet ihn wieder ein. Du kannst das auch manuell über _Trigger > Hardware_ im Omarchy-Menü oder `Super + Ctrl + Delete` steuern.

Während der Laptop angeschlossen ist, versetzt das Schließen des Deckels ihn niemals in den Schlafmodus, sodass ein angedockter Laptop wach bleibt, selbst wenn der externe Bildschirm kurz die Verbindung verliert. Wenn kein externer Bildschirm angeschlossen ist, wird er beim Schließen des Deckels am Netzteil nur gesperrt. Im Akkubetrieb versetzt das Schließen des Deckels ihn wie üblich in den Ruhezustand.

### Mehrere Bildschirme anordnen

Hyprland funktioniert großartig mit mehreren Bildschirmen. Das Display-Panel in der oberen Leiste zeichnet sie dort, wo sie sitzen: Ziehe einen gegen die Seite eines anderen, um ihn dorthin zu verschieben, und die Anordnung wird mit den anderen Einstellungen jedes Monitors gespeichert. Für alles, was das Panel nicht abdeckt, lies mehr darüber, wie du sie anordnest, in [der Hyprland-Monitor-Dokumentation](https://wiki.hypr.land/Configuring/Basics/Monitors/). In Omarchy stehen diese in `~/.config/hypr/monitors.lua` als `hl.monitor`-Einträge — die Datei wird mit auskommentierten Beispielen ausgeliefert, um einen Monitor ausgeschaltet zu lassen, für Modi, die das Panel nicht anbietet, für 10-Bit-Farbe und für variable Bildwiederholrate.

Jeder Monitor hat seine eigenen Workspaces 1 bis 10, sodass `Super + 1` immer den ersten Workspace des Monitors bedeutet, auf dem du dich befindest. Hinter den Kulissen nummeriert Hyprland die Workspaces weiterhin über alle Monitore hinweg: Dein Laptop-Bildschirm (oder erster Monitor) bekommt 1–10, der nächste Monitor 11–20 und so weiter, und jeder Monitor behält seinen Block jedes Mal, wenn du ihn anschließt. Verwende diese Nummern, wenn du [Workspace-Regeln](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) oder Fensterregeln für einen bestimmten Monitor schreibst, sodass Workspace 12 der zweite Workspace deines zweiten Monitors ist. `~/.local/state/omarchy/monitors/workspaces` listet auf, welchen Block jeder Monitor hat.

Die Pfeiltasten funktionieren über Monitore hinweg, die in deinem Layout eine Kante teilen. Bildschirme, die sich nur an einer Ecke berühren oder zwischen denen eine Lücke ist, sind keine Nachbarn, also verwende `Ctrl + Alt + Tab`, um zwischen ihnen zu wechseln.

| Tastenkürzel | Zwischen Monitoren |
| --- | --- |
| `Super + Arrow` | Verschiebt den Fokus auf den Monitor auf dieser Seite, sobald in dieser Richtung kein Fenster mehr übrig ist |
| `Super + Shift + Arrow` | Tauscht mit einem Fenster auf dem Monitor auf dieser Seite |
| `Super + Alt + Arrow` | Verschiebt das Fenster in eine Gruppe auf dem Monitor auf dieser Seite |
| `Super + Shift + Ctrl + Arrow` | Verschiebt das Fenster auf den Monitor auf dieser Seite, auf den Workspace, den er gerade zeigt |
| `Super + Shift + Alt + Arrow` | Verschiebt den Workspace auf den Monitor auf dieser Seite und behält seine Nummer, wenn sie frei ist |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Verschiebt den Fokus auf den nächsten oder vorherigen Monitor, unabhängig vom Layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Bleiben auf dem Monitor, auf dem du dich befindest |

Sieh dir auch [Hyprmon](https://github.com/erans/hyprmon/) an, wenn du eine TUI möchtest, die dir bei der Positionierung mehrerer Bildschirme hilft.

### Helligkeit steuern

Die Monitorhelligkeit wird mit den dedizierten Funktionstasten für Helligkeit hoch/runter gesteuert. Wenn du Shift gedrückt hältst, während du diese drückst, springst du auf maximale oder minimale Helligkeit. Die Tasten steuern das Display, auf dem du dich gerade befindest, sodass externe Monitore, die DDC/CI sprechen, genauso angepasst werden wie der Laptop-Bildschirm.

### Apple Displays

Wenn du ein Apple Display verwendest, funktionieren die normalen Helligkeitstasten der Tastatur auch automatisch, wenn du dich auf dem Apple Display befindest. Das erfolgt über den Befehl `asdcontrol`.

Beachte, dass du, wenn du ein Apple 6K XDR Display verwendest, in deiner Ausgabe von `hyprctl monitors` möglicherweise einen Phantom-Bildschirm siehst. Du kannst ihn mit etwas wie `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua` ausschalten.

Auf Intel-Rechnern solltest du Apple Displays mit einem normalen Thunderbolt-Kabel anschließen. Auf anderen Rechnern ohne Thunderbolt musst du in der Regel ein [DP + USB-A -> USB-C Kabel](https://www.amazon.com/dp/B0BNX7MS6N) verwenden, damit es funktioniert.
