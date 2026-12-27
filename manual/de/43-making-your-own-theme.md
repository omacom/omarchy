# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Configs für jede App erzeugt, die es mit einem Theme versieht. Solange dein Theme in diesem Ordner liegt, ist es im Menü zur Theme-Auswahl enthalten.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Menü und die Panels zu sehen, und noch einmal, um nur das Hintergrundbild zu sehen, ändere selbst beliebige Farben oder das Hintergrundbild und drücke auf _Apply theme_, wenn es dir gefällt. Aktiviere _A full theme_, um eines mit allem zu bekommen, was ein Theme enthalten kann: hell und dunkel, Fensterecken, Abstände und Rahmen, Animationen, durchsichtige Terminals, Menüs, Cursor und Logos. _In this theme_ zeigt, was ein Theme hat, und ergänzt, was ihm fehlt, sodass ein einfaches Theme später wachsen kann.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Ausgangspunkt (schau in `/usr/share/omarchy/themes`) und passe es dann nach Herzenslust an.
- **Mit Aether.** Die mitgelieferte Anwendung Aether lässt dich ein neues Theme mit einer schönen GUI erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie aus dem Apps-Raster mit `Super + Alt + Space`.

### Was colors.toml gestaltet

Die Hauptdatei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, mit dem Konfigurationen erzeugt werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Symbole, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturhintergrundbeleuchtung
- Mehrere AI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme im hellen Modus erstellst, setze `mode = "light"` oben in deine `colors.toml`. Dann wird es automatisch mit dem hellen Modus für alle Apps gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert auch.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start das Laufwerkspasswort abfragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, und ein `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standard-Look.

### Startsound

Ein Theme kann dich beim Anmelden mit einem Sound begrüßen. Füge ein `startup.mp3`, `startup.ogg` oder `startup.wav` von etwa zwei Sekunden im Stammverzeichnis deines Themes hinzu; alles über zweieinhalb Sekunden hinaus wird abgeschnitten. Startsounds sind aus, bis du sie unter _Appearance > Sounds > Startup_ einschaltest, wo auch der Sound des aktuellen Themes abgespielt wird, damit du ihn hören kannst. Um ihn noch einmal zu hören, führe `omarchy theme startup sound play` aus.

### Apps mit Themes versehen, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, sie mit einem Theme zu versehen, und zwar mit einem Template. Lege eine Datei in `~/.config/omarchy/themed/` ab, die nach der Config benannt ist, die sie erzeugt, plus der Erweiterung `.tpl`, und schreibe die Config mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhaltern. Jedes Mal, wenn du Themes wechselst, wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample` zum Kopieren. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifier `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte wollen. Deine Templates haben Vorrang vor Omarchys eigenen, sodass du damit auch überschreiben kannst, wie eine eingebaute App mit einem Theme versehen wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server ab, etwa GitHub. Dann können Leute es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, deshalb gibt es Regeln dafür:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, etwa ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

So lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den Extra-Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Ein fremdes Theme zu installieren sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Deshalb behandelt Omarchy die beiden Theme-Arten unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo eines anderen installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Das `hyprland.lua` eines Themes ist Lua, das dein Compositor beim Anmelden ausführt |
| Die Terminal-Configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Config benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Sofern das Theme kein `theme.toml` hat, funktioniert alles andere genau so weiter, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe und die Vorschauen bleiben alle erhalten. Nur was entfernt wurde, wird auf deiner Maschine aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum. Lege dieselben Looks stattdessen in ein `theme.toml`, und sie funktionieren für jeden, der es installiert.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` beim Klonen zurücklässt.

## Eine Datei für das ganze Theme

Ein `theme.toml` kann alles enthalten: die Farben, wie durchsichtig Terminals sind, das Layout der Fenster, Abstände, Ecken, Schatten und Animationen, die Leiste, das Menü und die Panels, die Maus-Cursor und das Logo in About. Dann liegen nur die Bilder daneben, und die älteren Dateien werden ignoriert. Es kann auch eine helle und eine dunkle Version des Themes enthalten:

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
