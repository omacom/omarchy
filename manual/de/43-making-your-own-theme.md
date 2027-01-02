# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Farbdatei, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erstellt, die es thematisiert. Solange dein Theme in diesem Ordner liegt, wird es im Menü zur Theme-Auswahl angezeigt.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio aus dem App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Schalte es zwischen Fenstern, dem Menü und Panels und nur dem Hintergrundbild um, ändere selbst beliebige Farben oder das Hintergrundbild und drücke _Apply theme_, wenn es dir gefällt. Wähle _Full theme_, um eines mit allem zu erhalten, was ein Theme enthalten kann: Hell und Dunkel, Fensterecken, Abstände und Rahmen, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _Add to this theme_ fügt hinzu, was einem Theme fehlt, damit ein einfaches später wachsen kann.
- **Von Hand.** Kopiere eines der bestehenden Themes als Grundlage (schau in `/usr/share/omarchy/themes`) und passe es dann nach Herzenslust an.
- **Mit Aether.** Mit der mitgelieferten Anwendung Aether kannst du über eine hübsche GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie aus dem App-Raster mit `Super + Alt + Space`.

### Was `colors.toml` thematisiert

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert den Farbsatz, mit dem Konfigurationen für Folgendes generiert werden:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl zur Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme im hellen Modus erstellst, setze `mode = "light"` oben in deine `colors.toml`. Dann wird es automatisch für alle Apps mit dem hellen Modus gekoppelt. (Eine leere Datei namens `light.mode` im Stammordner deines Themes abzulegen funktioniert auch.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start das Laufwerkspasswort abfragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, aber ein Theme kann es: Eine `splash/unlock.png` tritt an die Stelle des Logos und eine `splash/shutdown.png` an die Stelle des Symbols auf dem Ausschaltbildschirm. Kleine Bilder bis zu 320 mal 200 Pixeln werden als Pixel-Art behandelt und in ganzen Schritten vergrößert; größere Bilder werden glatt in voller Auflösung gerendert (bis zu 1920 mal 1200 für das Entsperren und 960 mal 540 für das Ausschalten). Damit sich eines bewegt, füge seine nächsten Frames daneben als `unlock-2.png`, `unlock-3.png` und so weiter hinzu (oder `shutdown-2.png`), bis zu 16 in derselben Größe: Das Entsperrbild spielt, während das Laufwerk entsperrt wird, und das Ausschaltbild, bis die Maschine aus ist. Eine `unlock.png` oder `preview-unlock.png` neben `colors.toml` wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standardlook.

### Startsound

Ein Theme kann dich beim Anmelden mit einem Sound begrüßen. Füge eine `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden im Stammordner deines Themes hinzu; alles über zweieinhalb Sekunden wird abgeschnitten. Startsounds sind aus, bis du sie unter _Appearance > Sounds > Startup_ einschaltest, was auch den Sound des aktuellen Themes abspielt, damit du ihn hören kannst. Um ihn erneut zu hören, führe `omarchy theme startup sound play` aus.

### Icons, Cursor, ein Bildschirmschoner und Schriften

Ein Theme kann über Farben hinausgehen und von jedem davon seine eigenen mitbringen. Sie werden angezeigt, solange dein Theme aktiv ist, und was die Leute selbst ausgewählt hatten, kommt mit dem nächsten Theme zurück:

- `icons/` enthält App-Icons, aufgebaut wie [ein Icon-Set](39-themes.md). Um ein Set zu verwenden, das Omarchy bereits hat, nenne es stattdessen in `theme.toml`: `name = "Cutout"` unter `[icons]`. Mit beidem liegen deine Icons über diesem Set.
- `cursors/` enthält Maus-Cursor, aufgebaut wie ein Cursor-Set.
- `screensaver/` enthält eine `screensaver.mp4`, die in einer Schleife läuft, oder einen `screensaver.frag`-Shader, den die Grafikkarte zeichnen soll.
- `fonts/` enthält Schriften für die Leiste, Menüs und Benachrichtigungen. `family`, der Name der Schrift, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` für ein Theme mit einer `colors.toml` oder unter `[shell.font]` für eines mit einer `theme.toml`, die das ganze Theme enthält und an die Stelle von `colors.toml` tritt. Das Terminal behält die Schrift, die die Leute selbst ausgewählt haben, es sei denn, eine `theme.toml` hat eine `font` unter `[terminal]`.

### Apps thematisieren, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, sie zu thematisieren – mit einer Vorlage. Lege in `~/.config/omarchy/themed/` eine Datei ab, die nach der Konfiguration benannt ist, die sie generiert, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu generiert.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, also kannst du damit auch überschreiben, wie eine eingebaute App thematisiert wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einen öffentlichen Git-Server wie GitHub. Dann können die Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, also gibt es Regeln dafür:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

`omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` lassen sich also alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den Extra-Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) schickst.

### Was ein installiertes Theme enthalten kann

Ein fremdes Theme zu installieren sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Also behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes`, kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo von jemand anderem installiert wurde** mit `omarchy theme install`, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme weggelassen wird, und warum:

| Datei | Warum sie weggelassen wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration nennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie nennt eine zu installierende VSCode-Erweiterung |

Es sei denn, das Theme hat eine `theme.toml`, funktioniert alles andere immer noch genauso, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe, die Vorschauen und alle Icons, Cursor, der Bildschirmschoner und die Schriften bleiben erhalten. Nur was weggelassen wurde, wird auf deiner Maschine aus `colors.toml` neu generiert. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum auf. Lege dieselben Looks stattdessen in eine `theme.toml`, und sie funktionieren für jeden, der es installiert.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich hat, was `omarchy theme install` zurücklässt, wenn es klont.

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

Schalte mit `omarchy theme mode light` und `omarchy theme mode dark` zwischen ihnen um. [Jede Einstellung ist hier aufgeführt](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
