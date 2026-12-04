# Dein eigenes Theme erstellen

Du kannst deine eigenen Themes zu `~/.config/omarchy/themes` hinzufügen. Kopiere einfach eines der vorhandenen als Grundlage (schau in `/usr/share/omarchy/themes`), dann passe es nach Herzenslust an. Solange dein Theme in diesem Ordner liegt, erscheint es im Menü zur Theme-Auswahl.

Die wichtigste Datei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, aus dem dann Konfigurationen für das Terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome und andere Chromium-Browser, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt-Apps, die Tastaturhintergrundbeleuchtung, die Eingabemethode, die Auswahl für die Bildschirmfreigabe, die App-Symbole, mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr) und die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) generiert werden.

Du kannst auch die mitgelieferte Anwendung Aether nutzen, um mit einer hübschen GUI-Oberfläche ein neues Theme zu erstellen, mit Farben zu spielen und nach Hintergrundbildern zu suchen. Starte sie einfach aus der App-Übersicht mit `Super + Alt + Space`.

### Was ein installiertes Theme enthalten kann

Ein Theme, das du selbst in `~/.config/omarchy/themes` schreibst, kann enthalten, was du willst — es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.

Ein Theme, das du mit `omarchy theme install` aus dem Repo von jemand anderem installierst, behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden: jede `.lua`-Datei, die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) und `vscode.json`. Das `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt, eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet, und `vscode.json` benennt eine zu installierende VSCode-Erweiterung. Das Theme von jemand anderem zu installieren sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt.

Alles andere funktioniert weiterhin genau so, wie der Autor des Themes es geschrieben hat — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe und die Vorschauen bleiben alle erhalten. Nur das, was entfernt wurde, wird auf deiner Maschine aus `colors.toml` neu generiert.

Omarchy unterscheidet die beiden danach, ob ein Theme ein eigenes Git-Repo in sich trägt, was `omarchy theme install` beim Klonen zurücklässt. So bleibt ein Theme, das du geschrieben hast, deines, und eines, das du aus dem Internet geholt hast, bleibt Farben.

### Heller Modus

Wenn du ein Theme im hellen Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch für alle Apps mit dem hellen Modus gekoppelt. (Die alte Methode, eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen, funktioniert auch noch.)

### Start- und Anmeldebildschirme

Der Bildschirm, der beim Start nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf seinem `background`, mit dem Passwortfeld in seinem `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern: Omarchy verwendet das `unlock.png` oder `preview-unlock.png` eines Themes nicht mehr. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme Omarchys Standardaussehen.

### Themes für Apps, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht auf dieser Liste steht, kannst du Omarchy selbst beibringen, sie mit einem Theme zu versehen, und zwar mit einer Vorlage. Lege eine Datei in `~/.config/omarchy/themed/` ab, benannt nach der Konfiguration, die sie generiert, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu generiert.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample`, von der du kopieren kannst — sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimales RGB haben wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, du kannst damit also auch überschreiben, wie eine integrierte App mit einem Theme versehen wird.

### Dein Theme verteilen

Wenn du dein Theme verteilen möchtest, damit andere es nutzen können, musst du es auf einem öffentlichen Git-Server ablegen, zum Beispiel GitHub. Dann können Leute es über _Install > Style > Theme_ im Omarchy-Menü mit dieser URL installieren. Es wird empfohlen, die Namenskonvention `omarchy-[themename]-theme` einzuhalten, da das Theme nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt wird.

Dieses übrig bleibende `[themename]` wird zum Verzeichnisnamen des Themes, es muss also eines sein, mit dem Omarchy sicher umgehen kann: Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen, und der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten. Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt, aber alles andere — ein Leerzeichen, ein Anführungszeichen, ein nicht-englisches Zeichen — wird bei der Installation abgelehnt, statt in einen Verzeichnisnamen verwandelt zu werden. Also lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Vergiss nicht: Sobald es aus einem Repo installiert ist, wird jede mitgelieferte `.lua`-Datei, Terminal-Konfiguration oder `vscode.json` entfernt — baue das Theme also nicht auf diesen auf.

Du kannst dein Theme zur [Seite mit zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repository](https://github.com/omacom-io/omarchy-site) sendest.
