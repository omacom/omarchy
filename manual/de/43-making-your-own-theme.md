# Erstelle dein eigenes Theme

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herz ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Configs für jede App erstellt, die es themed. Solange dein Theme in diesem Ordner liegt, wird es im Menü zur Theme-Auswahl angezeigt.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agent.** Wähle _Vibe Studios > Theme_ im Panel der Agents, öffne Theme Studio über den App Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Panels zu sehen, und erneut, um nur das Hintergrundbild zu sehen, ändere selbst beliebige Farben oder das Hintergrundbild und drücke _Theme anwenden_, wenn es dir gefällt. Aktiviere _Ein vollständiges Theme_, um eines mit allem zu erhalten, was ein Theme enthalten kann: hell und dunkel, Fensterecken, Abstände und Ränder, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In diesem Theme_ zeigt, was ein Theme hat, und ergänzt, was ihm fehlt, sodass ein einfaches Theme später wachsen kann.
- **Von Hand.** Kopiere eines der bestehenden Themes als Basis (sieh in `/usr/share/omarchy/themes` nach) und passe es dann nach Herzenslust an.
- **Mit Aether.** Mit der mitgelieferten Anwendung Aether kannst du über eine hübsche GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie über das App-Raster auf `Super + Alt + Space`.

### Was colors.toml festlegt

Die Hauptdatei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, mit dem Configs generiert werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` oben in deine `colors.toml`. Dann wird es automatisch mit dem hellen Modus für alle Apps gekoppelt. (Eine leere Datei namens `light.mode` im Stammordner deines Themes abzulegen funktioniert ebenfalls.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf seinem `background`, mit dem Passwortfeld in seiner `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, und eine `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standard-Look.

### Startsound

Ein Theme kann dich mit einem Sound begrüßen, wenn du dich anmeldest. Füge ein `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden zum Stammordner deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startsounds sind deaktiviert, bis du sie unter _Erscheinungsbild > Sounds > Startup_ einschaltest, wo auch der Sound des aktuellen Themes abgespielt wird, damit du ihn hören kannst. Um ihn erneut zu hören, führe `omarchy theme startup sound play` aus.

### Icons, Cursor, ein Bildschirmschoner und Schriftarten

Ein Theme kann über Farben hinausgehen und von jedem davon seine eigenen mitbringen. Sie werden angezeigt, solange dein Theme aktiv ist, und was man selbst ausgewählt hatte, kommt mit dem nächsten Theme zurück:

- In `icons/` liegen App-Icons, aufgebaut wie [ein Icon-Set](39-themes.md).
- In `cursors/` liegen Maus-Cursor, aufgebaut wie ein Cursor-Set.
- In `screensaver/` liegt eine `screensaver.mp4`, die in Schleife läuft, oder ein `screensaver.frag`-Shader, den die Grafikkarte zeichnet.
- In `fonts/` liegen Schriftarten für die Leiste, Menüs und Benachrichtigungen. `family`, der Name der Schriftart, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` für ein Theme mit einer `colors.toml`, oder unter `[shell.font]` für eines mit einer `theme.toml`, die das ganze Theme enthält und den Platz der `colors.toml` einnimmt. Das Terminal behält die Schriftart, die man ausgewählt hat.

### Apps themen, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der Liste oben steht, kannst du Omarchy selbst beibringen, sie mit einem Template zu themen. Lege eine Datei in `~/.config/omarchy/themed/` ab, die nach der Config benannt ist, die sie generiert, plus der Erweiterung `.tpl`, und schreibe die Config mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu generiert.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB wollen. Deine Templates haben Vorrang vor Omarchys eigenen, du kannst damit also auch überschreiben, wie eine eingebaute App gethemt wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen git-Server wie GitHub ab. Dann können Leute es über _Erscheinungsbild > Theme > Installieren_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, also gibt es dafür Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, etwa ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

`omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` lassen sich also alle problemlos installieren.

Du kannst dein Theme zur [Seite mit zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten darf

Das Installieren eines fremden Themes sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Deshalb behandelt Omarchy die beiden Theme-Arten unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo eines anderen installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird, und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Config benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Sofern das Theme keine `theme.toml` hat, funktioniert alles andere immer noch genau so, wie der Autor des Themes es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe, die Vorschauen und alle Icons, Cursor, Bildschirmschoner und Schriftarten bleiben erhalten. Nur was entfernt wurde, wird auf deiner Maschine aus `colors.toml` neu generiert. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum. Lege dieselben Looks stattdessen in eine `theme.toml`, und sie funktionieren für jeden, der es installiert.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes git-Repo in sich trägt, was `omarchy theme install` beim Klonen zurücklässt.

## Eine Datei für das ganze Theme

Eine `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten und Animationen, die Leiste, das Menü und die Panels, die Maus-Cursor und das Logo in About. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Sie kann auch eine helle und eine dunkle Version des Themes enthalten:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Wechsle mit `omarchy theme mode light` und `omarchy theme mode dark` zwischen ihnen. [Jede Einstellung ist hier aufgelistet](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
