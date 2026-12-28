# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Farbdatei, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erstellt, die es thematisiert. Solange sich dein Theme in diesem Ordner befindet, ist es im Menü zur Theme-Auswahl enthalten.

Es gibt drei Möglichkeiten, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe ein Aussehen, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Panels zu sehen, und erneut, um nur die Hintergrundgrafik zu sehen, ändere selbst beliebige Farben oder die Hintergrundgrafik und drücke _Apply theme_, wenn es dir gefällt. Aktiviere _A full theme_, um eines zu erhalten, das alles enthält, was ein Theme enthalten kann: hell und dunkel, Fensterecken, Abstände und Rahmen, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In this theme_ zeigt, was ein Theme hat, und ergänzt, was ihm fehlt, sodass ein einfaches Theme später wachsen kann.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Grundlage (sieh in `/usr/share/omarchy/themes` nach) und passe es dann nach Herzenslust an.
- **Mit Aether.** Mit der mitgelieferten Anwendung Aether kannst du über eine hübsche GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie über das Apps-Raster mit `Super + Alt + Space`.

### Was `colors.toml` thematisiert

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert den Farbsatz, mit dem Konfigurationen für Folgendes erstellt werden:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere AI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme für den hellen Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es für alle Apps automatisch mit dem hellen Modus gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert ebenfalls.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, wobei das Passwortfeld dessen `foreground` verwendet und `red` für ein falsches Passwort. Dafür muss nichts Zusätzliches mitgeliefert werden, aber ein Theme kann Folgendes tun: Eine `splash/unlock.png` tritt an die Stelle des Logos und eine `splash/shutdown.png` an die Stelle des Symbols auf dem Bildschirm zum Herunterfahren. Zeichne sie als Pixel-Art mit bis zu 320 mal 200 Pixeln und 16 Farben. Größere werden darauf verkleinert. Eine `unlock.png` oder `preview-unlock.png` neben `colors.toml` wird nicht verwendet. Auf Apple-Silicon-Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme das Standardaussehen von Omarchy.

### Startklang

Ein Theme kann dich begrüßen, wenn du dich anmeldest. Füge eine `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden zum Stammverzeichnis deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startklänge sind ausgeschaltet, bis du sie unter _Appearance > Sounds > Startup_ einschaltest, wo auch der Klang des aktuellen Themes abgespielt wird, damit du ihn hören kannst. Um ihn erneut zu hören, führe `omarchy theme startup sound play` aus.

### Icons, Cursor, ein Bildschirmschoner und Schriften

Ein Theme kann über Farben hinausgehen und von jeder dieser Kategorien seine eigenen mitbringen. Sie werden angezeigt, solange dein Theme aktiv ist, und was die Leute selbst ausgewählt hatten, kommt mit dem nächsten zurück:

- `icons/` enthält App-Icons, aufgebaut wie [ein Icon-Set](39-themes.md).
- `cursors/` enthält Maus-Cursor, aufgebaut wie ein Cursor-Set.
- `screensaver/` enthält eine `screensaver.mp4`, die in einer Schleife läuft, oder einen `screensaver.frag`-Shader, den die Grafikkarte zeichnet.
- `fonts/` enthält Schriften für die Leiste, Menüs und Benachrichtigungen. `family`, der Name der Schrift, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` für ein Theme mit einer `colors.toml` oder unter `[shell.font]` für eines mit einer `theme.toml`, die das gesamte Theme enthält und die Stelle von `colors.toml` einnimmt. Das Terminal behält die Schrift, die die Leute ausgewählt haben.

### Apps thematisieren, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, sie zu thematisieren, und zwar mit einer Vorlage. Lege eine Datei in `~/.config/omarchy/themed/` ab, die nach der Konfiguration benannt ist, die sie erstellt, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu erstellt.

In diesem Ordner befindet sich eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, sodass du damit auch überschreiben kannst, wie eine integrierte App thematisiert wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server wie GitHub ab. Dann können Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, daher gibt es Regeln dafür:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

`omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` lassen sich also alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Die Installation des Themes einer anderen Person sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Daher behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes`, kann enthalten, was immer du möchtest. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo einer anderen Person installiert wurde** mit `omarchy theme install`, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine VSCode-Erweiterung, die installiert werden soll |

Sofern das Theme keine `theme.toml` hat, funktioniert alles andere immer noch genau so, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe, die Vorschauen und alle Icons, Cursor, Bildschirmschoner und Schriften bleiben erhalten. Nur das, was entfernt wurde, wird auf deiner Maschine aus `colors.toml` neu erstellt. Wenn du also ein Theme verteilst, baue es nicht auf diesen Dateien auf. Lege dasselbe Aussehen stattdessen in eine `theme.toml`, und sie funktionieren für alle, die es installieren.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich enthält, was `omarchy theme install` beim Klonen zurücklässt.

## Eine Datei für das gesamte Theme

Eine `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten, Animationen, Titelleisten und Bilderrahmen, die Leiste, das Menü und die Panels, die Maus-Cursor und das Logo in About. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Sie kann auch eine helle und eine dunkle Version des Themes enthalten:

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

Wechsle mit `omarchy theme mode light` und `omarchy theme mode dark` zwischen ihnen. [Jede Einstellung ist hier aufgeführt](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
