# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Farbdatei, `colors.toml`, die Omarchy in passende Konfigurationen für jede App verwandelt, die es thematisiert. Solange dein Theme in diesem Ordner liegt, ist es im Menü zur Theme-Auswahl enthalten.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus, und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Panels zu sehen, und erneut, um nur das Hintergrundbild zu sehen, ändere selbst beliebige Farben oder das Hintergrundbild und drücke _Apply theme_, wenn es dir gefällt. Setze ein Häkchen bei _A full theme_, um eines mit allem zu bekommen, was ein Theme enthalten kann: Hell und Dunkel, Fensterecken, Abstände und Ränder, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In this theme_ zeigt, was ein Theme hat, und ergänzt, was ihm fehlt, sodass ein einfaches Theme später wachsen kann.
- **Von Hand.** Kopiere eines der bestehenden Themes als Basis (schau in `/usr/share/omarchy/themes`), dann passe es nach Herzenslust an.
- **Mit Aether.** Mit der mitgelieferten Anwendung Aether kannst du ein neues Theme über eine hübsche GUI erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie aus der App-Übersicht mit `Super + Alt + Space`.

### Was colors.toml thematisiert

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, mit dem Konfigurationen generiert werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl zur Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Werkzeuge (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es für alle Apps automatisch mit dem hellen Modus gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert ebenfalls.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start das Laufwerkspasswort abfragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf seinem `background`, mit dem Passwortfeld in seinem `foreground` und `red` für ein falsches Passwort. Dafür muss nichts extra mitgeliefert werden, aber ein Theme kann es: Eine `splash/unlock.png` tritt an die Stelle des Logos, und eine `splash/shutdown.png` an die Stelle des Symbols auf dem Ausschaltbildschirm. Zeichne sie als Pixel-Art mit bis zu 320 mal 200 Pixeln und 16 Farben. Größere werden darauf verkleinert. Eine `unlock.png` oder `preview-unlock.png` neben `colors.toml` wird nicht verwendet. Auf Macs mit Apple Silicon behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standard-Look.

### Startklang

Ein Theme kann dich mit einem Klang begrüßen, wenn du dich anmeldest. Füge eine `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden zum Stammverzeichnis deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startklänge sind ausgeschaltet, bis du sie unter _Appearance > Sounds > Startup_ einschaltest, wo auch der Klang des aktuellen Themes abgespielt wird, damit du ihn hören kannst. Um ihn erneut zu hören, führe `omarchy theme startup sound play` aus.

### Icons, Cursor, ein Bildschirmschoner und Schriftarten

Ein Theme kann über Farben hinausgehen und von jedem davon seine eigenen mitbringen. Sie werden angezeigt, solange dein Theme aktiv ist, und was man selbst ausgewählt hatte, kommt mit dem nächsten Theme zurück:

- `icons/` enthält App-Icons, aufgebaut wie [ein Icon-Set](39-themes.md).
- `cursors/` enthält Maus-Cursor, aufgebaut wie ein Cursor-Set.
- `screensaver/` enthält eine `screensaver.mp4`, die in Schleife läuft, oder einen `screensaver.frag`-Shader, den die Grafikkarte zeichnen soll.
- `fonts/` enthält Schriftarten für die Leiste, Menüs und Benachrichtigungen. `family`, der Name der Schriftart, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` bei einem Theme mit einer `colors.toml`, oder unter `[shell.font]` bei einem mit einer `theme.toml`, die das gesamte Theme enthält und den Platz von `colors.toml` einnimmt. Das Terminal behält die Schriftart, die man ausgewählt hat, es sei denn, eine `theme.toml` hat ein `font` unter `[terminal]`.

### Apps thematisieren, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, sie mit einer Vorlage zu thematisieren. Lege eine Datei in `~/.config/omarchy/themed/` ab, die nach der Konfiguration benannt ist, die sie generiert, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu generiert.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, sodass du damit auch überschreiben kannst, wie eine eingebaute App thematisiert wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einen öffentlichen Git-Server, wie GitHub. Dann können Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, daher gibt es Regeln dafür:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

`omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` lassen sich also alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten darf

Die Installation des Themes von jemand anderem sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Daher behandelt Omarchy die beiden Theme-Arten unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo von jemand anderem installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, die dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Sofern das Theme keine `theme.toml` hat, funktioniert alles andere weiterhin exakt so, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe, die Vorschauen und alle Icons, Cursor, der Bildschirmschoner und Schriftarten bleiben erhalten. Nur das Entfernte wird auf deiner Maschine aus `colors.toml` neu generiert. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum. Lege denselben Look stattdessen in eine `theme.toml`, und sie funktioniert für alle, die es installieren.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` beim Klonen zurücklässt.

## Eine Datei für das gesamte Theme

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
