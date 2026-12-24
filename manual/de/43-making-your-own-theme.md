# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erzeugt, die es thematisiert. Solange dein Theme in diesem Ordner liegt, wird es im Menü zur Theme-Auswahl angezeigt.

Es gibt drei Möglichkeiten, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Make something cool > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Hintergrundbild ohne Fenster zu sehen, ändere selbst beliebige Farben oder das Hintergrundbild und drücke _Apply theme_, wenn es dir gefällt.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Basis (sieh in `/usr/share/omarchy/themes` nach) und passe es dann nach Herzenslust an.
- **Mit Aether.** Die mitgelieferte Anwendung Aether lässt dich ein neues Theme über eine hübsche GUI erstellen, mit der du mit Farben spielen und nach Hintergründen suchen kannst. Starte sie aus dem Apps-Raster mit `Super + Alt + Space`.

### Was colors.toml thematisiert

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert den Farbensatz, der zur Erzeugung von Konfigurationen verwendet wird für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Symbole, die Eingabemethode und die Auswahl zur Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch für alle Apps mit dem hellen Modus gekoppelt. (Es funktioniert auch, eine leere Datei namens `light.mode` in das Stammverzeichnis deines Themes zu legen.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start das Passwort für das Laufwerk abfragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, und eine `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme das Standardaussehen von Omarchy.

### Apps thematisieren, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy mit einem Template selbst beibringen, sie zu thematisieren. Lege eine Datei in `~/.config/omarchy/themed/` ab, die nach der von ihr erzeugten Konfiguration benannt ist, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte haben wollen. Deine Templates haben Vorrang vor denen von Omarchy, sodass du damit auch überschreiben kannst, wie eine mitgelieferte App thematisiert wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server ab, zum Beispiel GitHub. Dann können andere es über _Install > Style > Theme_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation korrekt nur als `[themename]` im Menü zur Theme-Auswahl angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, daher gibt es dafür Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

So lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten darf

Die Installation des Themes einer anderen Person sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Daher behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes`, kann enthalten, was immer du möchtest. Es ist dein Rechner und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo einer anderen Person installiert wurde** mit `omarchy theme install`, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deinem Rechner ausführen würden.

Was aus einem installierten Theme weggelassen wird und warum:

| Datei | Warum sie weggelassen wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Alles andere funktioniert weiterhin genau so, wie es der Autor des Themes geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergrundbilder und die Vorschauen bleiben alle erhalten. Nur das Weggassene wird auf deinem Rechner aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum auf.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich enthält, also das, was `omarchy theme install` beim Klonen zurücklässt.
