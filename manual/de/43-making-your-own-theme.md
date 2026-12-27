# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Kern ist eine Farbdatei, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erstellt, für die es ein Theme anwendet. Solange dein Theme in diesem Ordner liegt, taucht es im Menü zur Theme-Auswahl auf.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio aus dem App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Hintergrundbild ohne Fenster zu sehen, ändere selbst beliebige Farben oder das Hintergrundbild und drücke auf _Apply theme_, wenn es dir gefällt.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Grundlage (schau in `/usr/share/omarchy/themes`) und passe es dann nach Herzenslust an.
- **Mit Aether.** Die mitgelieferte Anwendung Aether lässt dich ein neues Theme über eine hübsche GUI erstellen, in der du mit Farben spielen und nach Hintergründen suchen kannst. Starte sie aus dem Apps-Raster mit `Super + Alt + Space`.

### Was `colors.toml` thematisiert

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, mit dem Konfigurationen erzeugt werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Symbole, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme im hellen Modus machst, setze `mode = "light"` oben in deine `colors.toml`. Dann wird es für alle Apps automatisch mit dem hellen Modus gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert auch.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten das Laufwerkspasswort abfragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, und eine `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Macs mit Apple Silicon behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standard-Look.

### Apps mit einem Theme versehen, die Omarchy nicht abdeckt

Wenn du eine App nutzt, die nicht in der Liste oben steht, kannst du Omarchy mit einem Template selbst beibringen, sie zu thematisieren. Lege eine Datei in `~/.config/omarchy/themed/` ab, benannt nach der Konfiguration, die sie erzeugt, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Bei jedem Theme-Wechsel wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB wollen. Deine Templates haben Vorrang vor Omarchys eigenen, du kannst damit also auch überschreiben, wie eine eingebaute App ihr Theme erhält.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einen öffentlichen Git-Server, zum Beispiel GitHub. Dann können Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, dafür gibt es also Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, etwa ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

Also lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) schickst.

### Was ein installiertes Theme enthalten darf

Ein fremdes Theme zu installieren sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Darum behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo eines anderen installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird, und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Eine `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Sofern das Theme keine `theme.toml` hat, funktioniert alles andere weiterhin genau so, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe und die Vorschauen bleiben alle erhalten. Nur das Entfernte wird auf deiner Maschine aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum. Lege denselben Look stattdessen in eine `theme.toml`, und er funktioniert für alle, die es installieren.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` beim Klonen hinterlässt.

## Eine Datei für das ganze Theme

Eine `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten und Animationen, die Leiste, das Menü und die Panels, die Mauszeiger und das Logo in About. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Sie kann auch eine helle und eine dunkle Version des Themes enthalten:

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
