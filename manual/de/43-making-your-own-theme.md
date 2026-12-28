# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erstellt, für die es Themes bereitstellt. Solange dein Theme in diesem Ordner liegt, wird es im Menü zur Theme-Auswahl angezeigt.

Es gibt drei Möglichkeiten, eins zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Bedienfeld, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe ein Aussehen, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Bedienfelder zu sehen, und noch einmal, um nur das Hintergrundbild zu sehen, ändere selbst beliebige Farben oder das Hintergrundbild und drücke _Apply theme_, wenn es dir gefällt. Aktiviere _A full theme_, um eins mit allem zu erhalten, was ein Theme enthalten kann: hell und dunkel, Fensterecken, Abstände und Rahmen, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In this theme_ zeigt, was ein Theme hat, und fügt hinzu, was ihm fehlt, sodass ein einfaches Theme später wachsen kann.
- **Von Hand.** Kopiere eins der vorhandenen Themes als Grundlage (sieh in `/usr/share/omarchy/themes` nach) und passe es dann nach Herzenslust an.
- **Mit Aether.** Mit der enthaltenen Anwendung Aether kannst du über eine hübsche GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie über das Apps-Raster mit `Super + Alt + Space`.

### Was colors.toml thematisiert

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert die Farbpalette, aus der Konfigurationen erzeugt werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Symbole, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch mit dem hellen Modus für alle Apps gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert auch.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf seinem `background`, mit dem Passwortfeld in seinem `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, aber ein Theme kann es: Eine `splash/unlock.png` tritt an die Stelle des Logos und eine `splash/shutdown.png` an die Stelle des Symbols auf dem Bildschirm zum Herunterfahren. Zeichne sie als Pixel-Art mit bis zu 320 mal 200 Pixeln und 16 Farben. Größere werden darauf verkleinert. Eine `unlock.png` oder `preview-unlock.png` neben `colors.toml` wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standardaussehen.

### Startsound

Ein Theme kann dich beim Anmelden mit einem Sound begrüßen. Füge eine `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden im Stammverzeichnis deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startsounds sind ausgeschaltet, bis du sie unter _Appearance > Sounds > Startup_ einschaltest, wo auch der Sound des aktuellen Themes abgespielt wird, damit du ihn hören kannst. Um ihn noch einmal zu hören, führe `omarchy theme startup sound play` aus.

### Symbole, Cursor, ein Bildschirmschoner und Schriftarten

Ein Theme kann über Farben hinausgehen und von jedem davon seine eigenen mitbringen. Sie werden angezeigt, solange dein Theme aktiv ist, und was die Leute selbst ausgewählt hatten, kommt mit dem nächsten Theme zurück:

- `icons/` enthält App-Symbole, aufgebaut wie [ein Icon-Set](39-themes.md).
- `cursors/` enthält Maus-Cursor, aufgebaut wie ein Cursor-Set.
- `screensaver/` enthält eine `screensaver.mp4`, die in Schleife läuft, oder einen `screensaver.frag`-Shader, den die Grafikkarte zeichnet.
- `fonts/` enthält Schriftarten für die Leiste, Menüs und Benachrichtigungen. `family`, der Name der Schriftart, und `file`, ihre Datei im Ordner, wählen eine aus: unter `[font]` in `shell.toml` für ein Theme mit einer `colors.toml` oder unter `[shell.font]` für eins mit einer `theme.toml`, die das gesamte Theme enthält und an die Stelle von `colors.toml` tritt. Das Terminal behält die Schriftart, die die Leute ausgewählt haben, es sei denn, eine `theme.toml` hat eine `font` unter `[terminal]`.

### Themes für Apps, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, wie es für sie ein Theme erstellt: mit einer Vorlage. Lege in `~/.config/omarchy/themed/` eine Datei ab, die nach der Konfiguration benannt ist, die sie erzeugt, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner gibt es eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, sodass du damit auch überschreiben kannst, wie eine eingebaute App ihr Theme erhält.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server ab, wie GitHub. Dann können Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, deshalb gibt es Regeln dafür:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

Also lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Die Installation des Themes von jemand anderem sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Deshalb behandelt Omarchy die beiden Theme-Arten unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo von jemand anderem installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme gestrichen wird und warum:

| Datei | Warum sie gestrichen wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine VSCode-Erweiterung, die installiert werden soll |

Sofern das Theme keine `theme.toml` hat, funktioniert alles andere immer noch genau so, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe, die Vorschauen und alle Symbole, Cursor, Bildschirmschoner und Schriftarten bleiben erhalten. Nur was gestrichen wurde, wird auf deiner Maschine aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum auf. Lege dasselbe Aussehen stattdessen in eine `theme.toml`, und es funktioniert für alle, die es installieren.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich hat, was `omarchy theme install` beim Klonen hinterlässt.

## Eine Datei für das gesamte Theme

Eine `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten, Animationen, Titelleisten und Bildrahmen, die Leiste, das Menü und die Bedienfelder, die Maus-Cursor und das Logo in About. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Sie kann auch eine helle und eine dunkle Version des Themes enthalten:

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
