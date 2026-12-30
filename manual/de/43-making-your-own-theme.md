# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Farbdatei, `colors.toml`, die Omarchy in passende Konfigurationen für jede App umwandelt, die es gestaltet. Solange dein Theme in diesem Ordner liegt, ist es im Menü zur Theme-Auswahl enthalten.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Panels zu sehen, und noch einmal, um nur das Hintergrundbild zu sehen, ändere selbst beliebige Farben oder Hintergrundbilder und drücke _Apply theme_, wenn es dir gefällt. Aktiviere _A full theme_, um eines mit allem zu erhalten, was ein Theme enthalten kann: hell und dunkel, Fensterecken, Abstände und Rahmen, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In this theme_ zeigt, was ein Theme hat, und ergänzt, was ihm fehlt, sodass ein einfaches später wachsen kann.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Grundlage (sieh in `/usr/share/omarchy/themes` nach) und passe es dann nach Herzenslust an.
- **Mit Aether.** Die mitgelieferte Anwendung Aether lässt dich ein neues Theme mit einer schönen GUI erstellen, um mit Farben zu spielen und nach Hintergrundbildern zu suchen. Starte sie aus dem Apps-Raster mit `Super + Alt + Space`.

### Was `colors.toml` gestaltet

Die Hauptdatei, die du anpassen musst, ist `colors.toml`. Sie definiert den Farbsatz, der verwendet wird, um Konfigurationen zu erzeugen für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Symbole, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme im hellen Modus erstellst, setze `mode = "light"` oben in deine `colors.toml`. Dann wird es automatisch mit dem hellen Modus für alle Apps gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert auch.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start das Laufwerkspasswort abfragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür muss nichts extra mitgeliefert werden, aber ein Theme kann es: Eine `splash/unlock.png` tritt an die Stelle des Logos, und eine `splash/shutdown.png` an die Stelle des Symbols auf dem Bildschirm zum Herunterfahren. Kleine Bilder bis zu 320 mal 200 Pixel werden als Pixel-Art behandelt und in ganzzahligen Schritten vergrößert; größere Bilder werden mit voller Auflösung glatt dargestellt (bis zu 1920 mal 1200 für das Entsperren und 960 mal 540 für das Herunterfahren). Damit sich eines bewegt, füge seine nächsten Frames daneben als `unlock-2.png`, `unlock-3.png` und so weiter hinzu (oder `shutdown-2.png`), bis zu 16 in derselben Größe: Das Entsperrbild spielt, während das Laufwerk entsperrt wird, und das Bild zum Herunterfahren, bis die Maschine aus ist. Eine `unlock.png` oder `preview-unlock.png` neben `colors.toml` wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standard-Look.

### Startsound

Ein Theme kann dich mit einem Sound begrüßen, wenn du dich anmeldest. Füge eine `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden zum Stammverzeichnis deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startsounds sind aus, bis du sie unter _Appearance > Sounds > Startup_ einschaltest, was auch den Sound des aktuellen Themes abspielt, damit du ihn hören kannst. Um ihn erneut zu hören, führe `omarchy theme startup sound play` aus.

### Symbole, Cursor, ein Bildschirmschoner und Schriftarten

Ein Theme kann über Farben hinausgehen und von jedem seine eigenen mitbringen. Sie sind aktiv, solange dein Theme eingeschaltet ist, und was die Leute selbst ausgewählt hatten, kommt mit dem nächsten zurück:

- `icons/` enthält App-Symbole, aufgebaut wie [ein Icon-Set](39-themes.md).
- `cursors/` enthält Maus-Cursor, aufgebaut wie ein Cursor-Set.
- `screensaver/` enthält eine `screensaver.mp4`, die in einer Schleife läuft, oder einen `screensaver.frag`-Shader, den die Grafikkarte zeichnet.
- `fonts/` enthält Schriftarten für die Leiste, die Menüs und die Benachrichtigungen. `family`, der Name der Schriftart, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` für ein Theme mit einer `colors.toml`, oder unter `[shell.font]` für eines mit einer `theme.toml`, die das ganze Theme enthält und an die Stelle von `colors.toml` tritt. Das Terminal behält die Schriftart, die die Leute ausgewählt haben, es sei denn, eine `theme.toml` hat eine `font` unter `[terminal]`.

### Apps gestalten, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy mit einer Vorlage selbst beibringen, sie zu gestalten. Lege eine Datei in `~/.config/omarchy/themed/` ab, benannt nach der Konfiguration, die sie erzeugt, plus einer `.tpl`-Endung, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du Themes wechselst, wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample` zum Kopieren. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, sodass du dies auch verwenden kannst, um zu überschreiben, wie eine eingebaute App gestaltet wird.

### Dein Theme verteilen

Um dein Theme zu teilen, stelle es auf einen öffentlichen Git-Server, wie GitHub. Dann können Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, daher gibt es Regeln dafür:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

So lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Die Installation des Themes von jemand anderem sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Daher behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes`, kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo von jemand anderem installiert wurde** mit `omarchy theme install`, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird, und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Beliebige `.lua`-Datei | Eine `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Es sei denn, das Theme hat eine `theme.toml`, funktioniert alles andere immer noch genau so, wie der Autor des Themes es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergrundbilder, die Vorschauen und alle Symbole, Cursor, Bildschirmschoner und Schriftarten bleiben alle erhalten. Nur das Entfernte wird auf deiner Maschine aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum auf. Lege stattdessen dieselben Looks in eine `theme.toml`, und sie funktionieren für jeden, der es installiert.

Omarchy unterscheidet die beiden Arten danach, ob das Theme ein eigenes Git-Repo in sich hat, was `omarchy theme install` beim Klonen zurücklässt.

## Eine Datei für das gesamte Theme

Eine `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten, Animationen, Titelleisten und Bilderrahmen, die Leiste, das Menü und die Panels, die Maus-Cursor und das Logo in About. Sie kann auch die Leiste, das Dock und die Symbole auf dem Desktop anordnen, und deine sind zurück, wenn du zu einem anderen Theme wechselst. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Sie kann auch eine helle und eine dunkle Version des Themes enthalten:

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
