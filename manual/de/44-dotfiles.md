# Konfigurationsdateien (Dotfiles)

Fast alles an Omarchy wird in reinen Textdateien eingestellt, und deine Einrichtung zu ändern bedeutet, eine von ihnen zu bearbeiten. Unter Linux heißen sie Dotfiles, weil sie in versteckten Ordnern liegen, deren Namen mit einem Punkt beginnen. Es gibt zwei Orte, die du kennen solltest:

- `~/.config` enthält deine Dateien, für deine Änderungen. Updates lassen sie in Ruhe, außer in dem seltenen Fall, dass ein Update eine Konfiguration auf ihr Original zurücksetzen muss, und dann wird deine Version daneben als `.bak.<timestamp>`-Datei aufbewahrt.
- `/usr/share/omarchy` enthält Omarchys eigene Standardeinstellungen. Bearbeite diese nicht: Sie gehören zum Omarchy-Paket, also werden deine Änderungen beim nächsten Update einfach überschrieben. Um einen Standardwert zu ändern, überschreibe stattdessen seinen Wert in `~/.config`.

Der einfachste Einstieg ist das Omarchy-Menü (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ und _Setup > Config > [file]_ öffnen die wichtigsten Konfigurationen in deinem Editor (Plain bei Neuinstallationen, Neovim auf Rechnern, die vor 4.6 installiert wurden; ändere ihn unter _Setup > Defaults > Editor_). Wenn du eine Datei auf diese Weise bearbeitest, wird alles, was neu gestartet werden muss, für dich neu gestartet, wenn du den Editor schließt.

### Die wichtigsten Dateien

| Datei | Zweck |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Die Hauptkonfiguration von Hyprland. Lädt die Omarchy-Standardeinstellungen plus deine unten aufgeführten Override-Dateien. [Erfahre mehr über Hyprland-Konfigurationen](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Deine eigenen Hotkeys und Überschreibungen der Standardeinstellungen. |
| `~/.config/hypr/monitors.lua` | Monitoreinstellungen, die das Monitor-Panel nicht abdeckt, wie Rotation, zusätzliche Modi oder einen Monitor ausgeschaltet zu lassen. |
| `~/.config/hypr/input.lua` | Steuert dein Tastaturlayout sowie deine Maus- und Trackpad-Einstellungen. |
| `~/.config/hypr/looknfeel.lua` | Steuert Abstände, Rahmen, Animationen und den Rest des Erscheinungsbildes. |
| `~/.config/hypr/autostart.lua` | Steuert zusätzliche Prozesse, die mit der Sitzung gestartet werden. |
| `~/.config/omarchy/shell.json` | Steuert die Omarchy-Shell: Position der Leiste, Layout und Widgets sowie Zeiten für Bildschirmschoner, Sperre und Leerlauf. |
| `~/.config/foot/foot.ini` | Steuert dein Terminal (foot ist die Standardeinstellung). |
| `~/.XCompose` | Definiert deine Schnellzugriffs-Emojis und die Autovervollständigung für Namen und E-Mails. Stelle sicher, dass du nach Änderungen `omarchy restart xcompose` ausführst. |

Wenn du am Ende viele Änderungen vornimmst, um deine eigene Einrichtung anzupassen, ist es eine gute Idee, alle diese Dotfiles zu sichern. [Stow ist eine großartige Möglichkeit, das zu tun](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Auf die Standardeinstellungen zurücksetzen

Wenn du deine Konfiguration vermasselst, gibt es drei Stufen des Rückgängigmachens, von mild bis drastisch:

| Was | Wie | Was es bewirkt |
| --- | --- | --- |
| Eine Konfiguration | _Update > Config_ im Omarchy-Menü | Setzt die von dir ausgewählte Konfiguration auf Omarchys Standard zurück |
| Alle Konfigurationen | `omarchy reinstall configs` | Setzt jede Konfiguration auf den Standard zurück |
| Konfigurationen und Pakete | `omarchy reinstall` | Installiert alle standardmäßigen Omarchy-Pakete neu, stellt dich auf den Stable-Channel (Edge auf Apple Silicon), stuft alle Pakete herab, die zu neu sind, und setzt alle Konfigurationsdateien zurück |

Alle drei überschreiben deine eigenen Änderungen an den Konfigurationen, die sie zurücksetzen, also kopiere vorher alles, was du behalten willst.

Wenn das Problem von einem Update kam und nicht von deinen eigenen Bearbeitungen, [mache stattdessen einen Rollback auf einen Snapshot](48-system-snapshots.md).

### Einen Hotkey ändern

Du kannst fast jeden Standardwert aus `~/.config` ändern, wie zum Beispiel die Standard-Hotkeys. Bearbeite `~/.config/hypr/bindings.lua`, um zum Beispiel [Obsidian](https://obsidian.md/) durch [Joplin](https://joplinapp.org/) zu ersetzen (mit `omarchy pkg add joplin-bin` installieren):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` entfernt die bestehende Bindung, bevor es ihren Ersatz hinzufügt. Es nimmt dieselben Argumente wie `o.bind`, einschließlich Start-Helfern und Bindungsoptionen. Verwende `o.bind`, um eine Bindung hinzuzufügen, oder `hl.unbind`, um eine zu entfernen, ohne sie zu ersetzen.

### Deine eigenen Apps mit der Sitzung starten

Wenn du willst, dass bei jeder Anmeldung etwas ausgeführt wird, wie ein Sync-Daemon, eine Chat-App oder dein eigenes Skript, trage es in `~/.config/hypr/autostart.lua` ein:

```lua
o.launch_on_start("my-service")
```

Das startet den Befehl als Teil der Sitzung, also wird er ordnungsgemäß aufgeräumt, wenn du dich wieder abmeldest.

### Deine eigenen Shell-Exporte, Funktionen und Aliase hinzufügen

Omarchy wird mit einem Haufen ergonomischer Aliase und hilfreicher Funktionen ausgeliefert, aber es ist sehr üblich, eigene hinzufügen zu wollen. Füge Aliase, Funktionen und Exporte in `~/.bashrc` hinzu. Diese Datei wird bei Updates nicht überschrieben. Wenn du einen der Omarchy-Standardwerte ändern willst, kannst du das hier ebenfalls sicher tun.

### Umgebungsvariablen für den Desktop setzen

Variablen, die der gesamte Desktop sehen soll, einschließlich grafischer Apps, gehören in Dateien unter `~/.config/uwsm/env.d/`. Der Omarchy-Sitzungshelfer liest diese Bash-Dateien, bevor er Hyprland startet. Lass ein funktionierendes Terminal offen, während du sie bearbeitest. Um eine Überschreibung zu deaktivieren, verschiebe sie aus `env.d` heraus. Siehe [Anmeldung wiederherstellen](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), wenn eine Änderung die Anmeldung verhindert.

### Deine eigenen Menüeinträge hinzufügen

Das Omarchy-Menü (`Super + Space`) kann mit deinen eigenen Zeilen erweitert werden, indem du `~/.config/omarchy/extensions/omarchy-menu.jsonc` bearbeitest. Einträge sind über eine gepunktete ID verschlüsselt, und die ID platziert sie im Baum, sodass `personal` im Hauptmenü erscheint und `personal.notes` darin erscheint:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Verwende eine bestehende ID erneut und du überschreibst diese Zeile, anstatt eine neue hinzuzufügen. Die Datei wird mit allen verfügbaren Feldern ausgeliefert, die als Kommentare dokumentiert sind.

### Skripte bei Systemereignissen ausführen

Omarchy löst an einer Handvoll Momente Hooks aus, und du kannst deine eigenen Skripte daran hängen. Sie liegen in `~/.config/omarchy/hooks/<event>.d/`, ein Verzeichnis pro Ereignis, und jede Datei dort, die nicht auf `.sample` endet, wird mit bash, als dein Benutzer, ausgeführt, wenn das Ereignis eintritt:

| Ereignis | Wann es ausgeführt wird |
| ----- | ------------ |
| `post-boot` | Direkt nachdem der Desktop gestartet ist |
| `post-update` | Gegen Ende von `omarchy update`, nach Paketen, Migrationen und Neustarts von Diensten, bevor die mise-Tools aktualisiert werden |
| `pre-refresh-pacman` | Nachdem `omarchy refresh pacman` die Paketkonfiguration neu synchronisiert hat, bevor es Pakete aktualisiert; ein Channelwechsel führt es während desselben Refresh-Schritts aus |
| `theme-set` | Nach einem Themewechsel (Theme-Name in `$1`) |
| `font-set` | Nach einem Schriftwechsel (Schriftname in `$1`) |
| `battery-low` | Wenn der Akku schwach wird (Prozentsatz in `$1`) |

Jedes dieser Verzeichnisse enthält bereits eine `.sample`-Datei, die die Form eines Hooks zeigt. Entferne die `.sample` aus dem Namen, um ihn in Betrieb zu nehmen. Um ein Skript zu installieren, das du anderswo geschrieben hast, verwende `omarchy hook install post-boot ~/my-hook`, was es hineinkopiert und ausführbar macht.

Zwei Hinweise zu den Paket-Hooks:

- `pre-refresh-pacman` ist der Ort, an den benutzerdefinierte Repositories oder `IgnorePkg`-Zeilen gehören, da er vor der Pakettransaktion ausgeführt wird.
- Ein Hook, der `sudo` verwendet, wird dich nicht erneut nach deinem Passwort fragen: `post-update` läuft, während die sudo-Autorisierung von `omarchy update` noch frisch ist, und `pre-refresh-pacman` läuft direkt, nachdem `omarchy refresh pacman` selbst sudo verwendet hat.

### An Omarchy selbst hacken

Schau, das ist dein Computer. Du kannst damit machen, was du willst. Aber wenn du darauf bestehst, die internen Omarchy-Dateien zu ändern, bearbeite nicht `/usr/share/omarchy`. Wechsle stattdessen über _Update > Channel > Dev_ zum Dev-Channel. Das verknüpft Omarchy mit einem Git-Checkout des Quellcodes in `~/omarchy`, den du nach Herzenslust verändern kannst. Hier ist niemand, der dir sagt, was du zu tun hast!
