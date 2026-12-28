# Konfigurationsdateien (Dotfiles)

Fast alles an Omarchy ist in reinen Textdateien festgelegt, und dein Setup zu ändern bedeutet, eine von ihnen zu bearbeiten. Unter Linux werden sie Dotfiles genannt, weil sie in versteckten Ordnern liegen, deren Namen mit einem Punkt beginnen. Es gibt zwei Orte, die du kennen solltest:

- `~/.config` enthält deine Dateien, für deine Änderungen. Updates lassen sie in Ruhe, außer in dem seltenen Fall, dass ein Update eine Konfiguration auf ihr Original zurücksetzen muss, und dann wird deine Version daneben als `.bak.<timestamp>`-Datei aufbewahrt.
- `/usr/share/omarchy` enthält Omarchys eigene Standardeinstellungen. Bearbeite diese nicht: Sie gehören zum Omarchy-Paket, also werden deine Änderungen beim nächsten Update einfach überschrieben. Um einen Standardwert zu ändern, überschreibe stattdessen seinen Wert in `~/.config`.

Der einfachste Einstieg ist das Omarchy-Menü (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ und _Setup > Config > [file]_ öffnen die wichtigsten Konfigurationen in deinem Editor (Plain bei Neuinstallationen, Neovim auf Computern, die vor 4.6 installiert wurden; ändere das unter _Setup > Defaults > Editor_). Wenn du eine Datei auf diese Weise bearbeitest, wird alles, was neu gestartet werden muss, für dich neu gestartet, wenn du den Editor schließt.

### Die wichtigsten Dateien

| Datei                  | Zweck              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Die Hauptkonfiguration von Hyprland. Lädt die Omarchy-Standardeinstellungen plus deine untenstehenden Override-Dateien. [Mehr über Hyprland-Konfigurationen erfahren](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Deine eigenen Tastenkombinationen und Overrides der Standardeinstellungen. |
| `~/.config/hypr/monitors.lua` | Monitor-Einstellungen, die das Monitor-Panel nicht abdeckt, wie Rotation, zusätzliche Modi oder einen Monitor ausgeschaltet lassen. |
| `~/.config/hypr/input.lua` | Steuert dein Tastaturlayout sowie deine Maus- und Trackpad-Einstellungen. |
| `~/.config/hypr/looknfeel.lua` | Steuert Abstände, Rahmen, Animationen und den Rest des Erscheinungsbilds. |
| `~/.config/hypr/autostart.lua` | Steuert zusätzliche Prozesse, die mit der Sitzung gestartet werden. |
| `~/.config/omarchy/shell.json` | Steuert die Omarchy-Shell: Position der Leiste, Layout und Widgets, plus Zeiten für Bildschirmschoner, Sperre und Leerlauf. |
| `~/.config/foot/foot.ini` | Steuert dein Terminal (foot ist der Standard). |
| `~/.XCompose` | Definiert deine Schnellzugriffs-Emojis und die Autovervollständigung für Namen/E-Mails. Führe nach Änderungen unbedingt `omarchy restart xcompose` aus. |

Wenn du am Ende viele Änderungen vornimmst, um dein eigenes Setup zu optimieren, ist es eine gute Idee, all diese Dotfiles zu sichern. [Stow ist eine großartige Möglichkeit dafür](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Auf die Standardeinstellungen zurücksetzen

Wenn du deine Konfiguration vermasselst, gibt es drei Stufen des Rückgängigmachens, von mild bis drastisch:

| Was | Wie | Was es bewirkt |
| --- | --- | --- |
| Eine Konfiguration | _Update > Config_ im Omarchy-Menü | Setzt die Konfiguration, die du auswählst, auf Omarchys Standard zurück |
| Alle Konfigurationen | `omarchy reinstall configs` | Setzt jede Konfiguration auf den Standard zurück |
| Konfigurationen und Pakete | `omarchy reinstall` | Installiert alle standardmäßigen Omarchy-Pakete neu, stellt dich auf den Stable-Kanal ein (Edge auf Apple Silicon), stuft alle Pakete herab, die zu neu sind, und setzt alle Konfigurationsdateien zurück |

Alle drei überschreiben deine eigenen Änderungen an den Konfigurationen, die sie zurücksetzen, also kopiere vorher alles, was du behalten willst.

Wenn das Problem von einem Update kam und nicht von deinen eigenen Änderungen, [kehre stattdessen zu einem Snapshot zurück](48-system-snapshots.md).

### Eine Tastenkombination ändern

Du kannst fast jeden Standardwert von `~/.config` aus ändern, wie die Standard-Tastenkombinationen. Bearbeite `~/.config/hypr/bindings.lua`, um zum Beispiel [Obsidian](https://obsidian.md/) durch [Joplin](https://joplinapp.org/) zu ersetzen (installieren mit `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` entfernt die vorhandene Bindung, bevor es seine Ersatzbindung hinzufügt. Es nimmt dieselben Argumente wie `o.bind`, einschließlich Starthelfern und Bindungsoptionen. Verwende `o.bind`, um eine Bindung hinzuzufügen, oder `hl.unbind`, um eine zu entfernen, ohne sie zu ersetzen.

### Eigene Apps mit der Sitzung starten

Wenn du willst, dass bei jeder Anmeldung etwas läuft, wie ein Sync-Daemon, eine Chat-App oder dein eigenes Skript, trage es in `~/.config/hypr/autostart.lua` ein:

```lua
o.launch_on_start("my-service")
```

Das startet den Befehl als Teil der Sitzung, also wird er ordnungsgemäß aufgeräumt, wenn du dich wieder abmeldest.

### Eigene Shell-Exporte, Funktionen und Aliase hinzufügen

Omarchy wird mit einem Haufen ergonomischer Aliase und hilfreicher Funktionen ausgeliefert, aber es ist sehr üblich, eigene hinzufügen zu wollen. Füge Aliase, Funktionen und Exporte in `~/.bashrc` hinzu. Diese Datei wird bei Updates nicht überschrieben. Wenn du irgendeinen der Omarchy-Standards ändern willst, kannst du das hier ebenfalls sicher tun.

### Umgebungsvariablen für den Desktop festlegen

Variablen, die der gesamte Desktop sehen sollte, einschließlich grafischer Apps, gehören in Dateien unter `~/.config/uwsm/env.d/`. Der Omarchy-Sitzungshelfer liest diese Bash-Dateien, bevor er Hyprland startet. Lass ein funktionierendes Terminal offen, während du sie bearbeitest. Um einen Override zu deaktivieren, verschiebe ihn aus `env.d` heraus. Siehe [Wiederherstellung der Anmeldung](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), wenn eine Änderung die Anmeldung verhindert.

### Eigene Menüeinträge hinzufügen

Das Omarchy-Menü (`Super + Space`) kann mit deinen eigenen Zeilen erweitert werden, indem du `~/.config/omarchy/extensions/omarchy-menu.jsonc` bearbeitest. Einträge werden über eine ID mit Punkten als Schlüssel geführt, und die ID ist das, was sie im Baum platziert, also taucht `personal` im Hauptmenü auf und `personal.notes` darin:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Verwende eine vorhandene ID wieder, und du überschreibst diese Zeile, anstatt eine neue hinzuzufügen. Die Datei wird mit allen verfügbaren Feldern ausgeliefert, die als Kommentare dokumentiert sind.

### Skripte bei Systemereignissen ausführen

Omarchy löst Hooks zu einer Handvoll Zeitpunkten aus, und du kannst deine eigenen Skripte daran hängen. Sie liegen in `~/.config/omarchy/hooks/<event>.d/`, ein Verzeichnis pro Ereignis, und jede Datei darin, die nicht auf `.sample` endet, wird mit bash als dein Benutzer ausgeführt, wenn das Ereignis eintritt:

| Ereignis | Wann es ausgeführt wird |
| ----- | ------------ |
| `post-boot` | Direkt nachdem der Desktop gestartet ist |
| `post-update` | Nahe am Ende von `omarchy update`, nach Paketen, Migrationen und Neustarts von Diensten, bevor mise-Tools aktualisiert werden |
| `pre-refresh-pacman` | Nachdem `omarchy refresh pacman` die Paketkonfiguration neu synchronisiert hat, bevor es Pakete aktualisiert; ein Kanalwechsel führt es während desselben Refresh-Schritts aus |
| `theme-set` | Nach einem Theme-Wechsel (Theme-Name in `$1`) |
| `font-set` | Nach einem Wechsel der Schriftart (Name der Schriftart in `$1`) |
| `battery-low` | Wenn der Akku schwach wird (Prozentsatz in `$1`) |

Jedes dieser Verzeichnisse enthält bereits eine `.sample`-Datei, die die Form eines Hooks zeigt. Entferne `.sample` aus dem Namen, um ihn in Betrieb zu nehmen. Um ein Skript zu installieren, das du anderswo geschrieben hast, verwende `omarchy hook install post-boot ~/my-hook`, was es hineinkopiert und ausführbar macht.

Zwei Hinweise zu den Paket-Hooks:

- `pre-refresh-pacman` ist der Ort, an den benutzerdefinierte Repositories oder `IgnorePkg`-Zeilen gehören, da es vor der Pakettransaktion ausgeführt wird.
- Ein Hook, der `sudo` verwendet, wird nicht erneut nach deinem Passwort fragen: `post-update` läuft, während die sudo-Autorisierung von `omarchy update` noch frisch ist, und `pre-refresh-pacman` läuft direkt, nachdem `omarchy refresh pacman` selbst sudo verwendet hat.

### An Omarchy selbst herumhacken

Sieh mal, das ist dein Computer. Du kannst damit machen, was du willst. Aber wenn du unbedingt die internen Omarchy-Dateien ändern willst, bearbeite nicht `/usr/share/omarchy`. Wechsle stattdessen über _Update > Channel > Dev_ zum Dev-Kanal. Dadurch wird Omarchy mit einem Git-Checkout des Quellcodes in `~/omarchy` verknüpft, den du nach Herzenslust ändern kannst. Hier sagt dir niemand, was du zu tun hast!
