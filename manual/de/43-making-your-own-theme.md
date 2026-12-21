# Dein eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erstellt, die es mit einem Theme versieht. Solange sich dein Theme in diesem Ordner befindet, ist es im Menü zur Theme-Auswahl enthalten.

Es gibt zwei Möglichkeiten, eines zu erstellen:

- **Von Hand.** Kopiere eines der vorhandenen Themes als Grundlage (siehe `/usr/share/omarchy/themes`) und passe es dann nach Herzenslust an.
- **Mit Aether.** Mit der enthaltenen Anwendung Aether kannst du über eine schöne GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie über das App-Raster mit `Super + Alt + Space`.

### Was colors.toml mit einem Theme versieht

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert den Farbsatz, mit dem Konfigurationen erstellt werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Icons, die Eingabemethode und die Auswahl zur Bildschirmfreigabe
- Die Tastaturbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch für alle Apps mit dem hellen Modus gekoppelt. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen, funktioniert auch.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts Zusätzliches mitliefern, und ein `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Macs mit Apple Silicon behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme das Standardaussehen von Omarchy.

### Apps mit einem Theme versehen, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy mit einem Template selbst beibringen, sie mit einem Theme zu versehen. Lege eine Datei in `~/.config/omarchy/themed/` ab, die nach der Konfiguration benannt ist, die sie erstellt, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu erstellt.

In diesem Ordner gibt es eine ausführlich kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB wollen. Deine Templates haben Vorrang vor denen von Omarchy selbst, also kannst du damit auch überschreiben, wie eine eingebaute App mit einem Theme versehen wird.

### Dein Theme verteilen

Um dein Theme zu teilen, stelle es auf einen öffentlichen Git-Server, wie GitHub. Dann können andere es über _Install > Style > Theme_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, also gelten dafür Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

Also lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit den zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Die Installation eines fremden Themes sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Also behandelt Omarchy die beiden Arten von Themes unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes`, kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo eines anderen installiert wurde** mit `omarchy theme install`, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Ein `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Alles andere funktioniert weiterhin genau so, wie der Autor des Themes es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe und die Vorschauen bleiben alle erhalten. Nur das Entfernte wird auf deiner Maschine aus `colors.toml` neu erstellt. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum auf.

Omarchy unterscheidet die beiden Arten danach, ob das Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` zurücklässt, wenn es klont.
