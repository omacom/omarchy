# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Configs für jede App erzeugt, die es themed. Solange dein Theme in diesem Ordner liegt, ist es im Theme-Auswahlmenü enthalten.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Panels zu sehen, und noch einmal, um nur das Wallpaper zu sehen, ändere beliebige Farben oder Wallpaper selbst und drücke _Theme anwenden_, wenn es dir gefällt. Setze ein Häkchen bei _Ein vollständiges Theme_, um eines mit allem zu erhalten, was ein Theme enthalten kann: hell und dunkel, Fensterecken, Abstände und Ränder, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In diesem Theme_ zeigt, was ein Theme hat, und ergänzt, was ihm fehlt, sodass ein einfaches Theme später wachsen kann.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Basis (schau in `/usr/share/omarchy/themes`), dann passe es nach Herzenslust an.
- **Mit Aether.** Die enthaltene Anwendung Aether lässt dich ein neues Theme mit einer hübschen GUI erstellen, um mit Farben zu spielen und nach Hintergründen zu suchen. Starte sie über das Apps-Raster mit `Super + Alt + Space`.

### Was colors.toml abdeckt

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, das verwendet wird, um Konfigurationen zu erzeugen für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturhintergrundbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch mit dem hellen Modus für alle Apps gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert auch.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, aber ein Theme kann es: Eine `splash/unlock.png` tritt an die Stelle des Logos und eine `splash/shutdown.png` an die Stelle des Icons auf dem Shutdown-Bildschirm. Kleine Bilder bis 320 mal 200 Pixel werden als Pixel-Art behandelt und in ganzen Schritten vergrößert; größere Bilder werden glatt in voller Auflösung gerendert (bis 1920 mal 1200 für Unlock und 960 mal 540 für Shutdown). Damit sich eines bewegt, füge seine nächsten Frames daneben als `unlock-2.png`, `unlock-3.png` und so weiter hinzu (oder `shutdown-2.png`), bis zu 16 in derselben Größe: Das Unlock-Bild spielt, während das Laufwerk entsperrt wird, und das Shutdown-Bild, bis die Maschine aus ist. Eine `unlock.png` oder `preview-unlock.png` neben `colors.toml` wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standard-Look.

### Startklang

Ein Theme kann dich mit einem Klang begrüßen, wenn du dich anmeldest. Füge eine `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden zum Stammverzeichnis deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startklänge sind aus, bis du sie unter _Darstellung > Klänge > Start_ einschaltest, was auch den Klang des aktuellen Themes abspielt, damit du ihn hören kannst. Um ihn noch einmal zu hören, führe `omarchy theme startup sound play` aus.

### Icons, Cursor, ein Bildschirmschoner und Schriften

Ein Theme kann über Farben hinausgehen und von jedem davon seine eigenen mitbringen. Sie erscheinen, solange dein Theme aktiv ist, und was die Leute selbst ausgewählt hatten, kommt mit dem nächsten Theme zurück:

- `icons/` enthält App-Icons, aufgebaut wie [ein Icon-Set](39-themes.md). Um ein Set zu verwenden, das Omarchy bereits hat, benenne es stattdessen in `theme.toml`: `name = "Cutout"` unter `[icons]`. Mit beiden liegen deine Icons über diesem Set.
- `cursors/` enthält Maus-Cursor, aufgebaut wie ein Cursor-Set.
- `screensaver/` enthält eine `screensaver.mp4`, die in einer Schleife läuft, oder einen `screensaver.frag`-Shader, den die Grafikkarte zeichnen soll.
- `fonts/` enthält Schriften für die Leiste, Menüs und Benachrichtigungen. `family`, der Name der Schrift, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` für ein Theme mit einer `colors.toml`, oder unter `[shell.font]` für eines mit einer `theme.toml`, die das ganze Theme enthält und an die Stelle von `colors.toml` tritt. Das Terminal behält die Schrift, die die Leute ausgewählt haben, es sei denn, eine `theme.toml` hat ein `font` unter `[terminal]`.

### Themes für Apps, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, sie mit einer Vorlage zu themen. Lege eine Datei in `~/.config/omarchy/themed/` ab, benannt nach der Config, die sie erzeugt, plus der Erweiterung `.tpl`, und schreibe die Config mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du Themes wechselst, wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, sodass du damit auch überschreiben kannst, wie eine eingebaute App gethemed wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server ab, wie GitHub. Dann können Leute es mit dieser URL über _Darstellung > Theme > Installieren_ im Omarchy-Menü (`Super + Space`) installieren.

Benenne das Repo `omarchy-[themename]-theme`, und das Theme erscheint nach der Installation korrekt als nur `[themename]` im Theme-Auswahlmenü. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, also gelten dafür Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

Also lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Das Installieren des Themes von jemand anderem sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Also behandelt Omarchy die beiden Theme-Arten unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo von jemand anderem installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird, und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, die dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Config benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Sofern das Theme keine `theme.toml` hat, funktioniert alles andere noch genau so, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe, die Vorschauen und alle Icons, Cursor, Bildschirmschoner und Schriften bleiben erhalten. Nur das Entfernte wird auf deiner Maschine aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum. Lege dieselben Looks stattdessen in eine `theme.toml`, und sie funktionieren für jeden, der es installiert.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` beim Klonen zurücklässt.

## Eine Datei für das ganze Theme

Eine `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten, Animationen, Titelleisten und Bilderrahmen, die Leiste, das Menü und die Panels, die Maus-Cursor und das Logo in About. Sie kann auch die Leiste, das Dock und die Icons auf dem Desktop anordnen, und deine sind zurück, wenn du zu einem anderen Theme wechselst. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Sie kann auch eine helle und eine dunkle Version des Themes enthalten:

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

Wechsle zwischen ihnen mit `omarchy theme mode light` und `omarchy theme mode dark`. [Jede Einstellung ist hier aufgelistet](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
