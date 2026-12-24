# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App macht, die es mit einem Theme versieht. Solange dein Theme in diesem Ordner liegt, taucht es im Menü zur Theme-Auswahl auf.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Make something cool > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Wallpaper ohne Fenster zu sehen, ändere selbst beliebige Farben oder das Wallpaper und drücke auf _Apply theme_, wenn es dir gefällt.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Grundlage (schau in `/usr/share/omarchy/themes`) und passe es dann nach Herzenslust an.
- **Mit Aether.** Mit der mitgelieferten Anwendung Aether kannst du über eine hübsche GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie über das Apps-Raster mit `Super + Alt + Space`.

### Was colors.toml mit einem Theme versieht

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, mit dem Konfigurationen erzeugt werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl für die Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme im hellen Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch für alle Apps mit dem hellen Modus gepaart. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert auch.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, und eine `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Macs mit Apple Silicon behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme den Standard-Look von Omarchy.

### Apps mit einem Theme versehen, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der Liste oben steht, kannst du Omarchy mit einem Template selbst beibringen, sie mit einem Theme zu versehen. Lege eine Datei in `~/.config/omarchy/themed/` ab, benannt nach der Konfiguration, die sie erzeugt, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhaltern. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu erzeugt.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte wollen. Deine Templates haben Vorrang vor denen von Omarchy, also kannst du damit auch überschreiben, wie eine eingebaute App mit einem Theme versehen wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server ab, zum Beispiel GitHub. Dann können andere es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, also gibt es dafür Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, etwa ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

Also lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten darf

Ein Theme von jemand anderem zu installieren sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Also behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes`, darf enthalten, was du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo von jemand anderem installiert wurde** mit `omarchy theme install`, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Die `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine VSCode-Erweiterung, die installiert werden soll |

Alles andere funktioniert weiterhin genau so, wie der Autor des Themes es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe und die Vorschauen bleiben alle erhalten. Nur das, was entfernt wurde, wird auf deiner Maschine aus `colors.toml` neu erzeugt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum auf.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` beim Klonen zurücklässt.
