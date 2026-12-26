# Eigenes Theme erstellen

Ein Theme ist ein Ordner in `~/.config/omarchy/themes`. Sein Herzstück ist eine Datei mit Farben, `colors.toml`, aus der Omarchy passende Konfigurationen für jede App erstellt, die es thematisiert. Solange dein Theme in diesem Ordner liegt, ist es im Menü zur Theme-Auswahl enthalten.

Es gibt drei Wege, eines zu erstellen:

- **Mit einem Agenten.** Wähle _Vibe Studios > Theme_ im Agenten-Panel, öffne Theme Studio über den App-Launcher oder führe `omarchy studio theme` aus und beschreibe einen Look, eine Stimmung oder einen Ort. Theme Studio zeichnet das Theme als Desktop, während dein Agent daran arbeitet. Klicke auf den Desktop, um das Hintergrundbild ohne Fenster zu sehen, ändere selbst eine beliebige Farbe oder das Hintergrundbild und drücke _Apply theme_, wenn es dir gefällt.
- **Von Hand.** Kopiere eines der vorhandenen Themes als Basis (sieh in `/usr/share/omarchy/themes` nach) und passe es dann nach Herzenslust an.
- **Mit Aether.** Die mitgelieferte Anwendung Aether lässt dich mit einer hübschen GUI ein neues Theme erstellen, mit Farben spielen und nach Hintergründen suchen. Starte sie aus dem App-Raster mit `Super + Alt + Space`.

### Was colors.toml thematisiert

Die Hauptdatei, die du anpassen musst, ist `colors.toml`. Sie definiert das Farbset, mit dem Konfigurationen generiert werden für:

- Die gesamte Omarchy-Shell (obere Leiste, Menü, Benachrichtigungen, OSD und Sperrbildschirm) und Hyprland
- Das Terminal (Foot/Alacritty/Ghostty/Kitty) und btop
- Chrome und andere Chromium-Browser
- Neovim, Helix, VSCode und Obsidian
- Qt-Apps, die App-Symbole, die Eingabemethode und die Auswahl zur Bildschirmfreigabe
- Die Tastaturhintergrundbeleuchtung
- Mehrere KI-Tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Heller Modus

Wenn du ein Theme mit hellem Modus erstellst, setze `mode = "light"` an den Anfang deiner `colors.toml`. Dann wird es automatisch für alle Apps mit dem hellen Modus verknüpft. (Eine leere Datei namens `light.mode` im Stammverzeichnis deines Themes abzulegen funktioniert ebenfalls.)

### Boot- und Anmeldebildschirme

Der Bildschirm, der beim Booten nach dem Laufwerkspasswort fragt, und der Anmeldebildschirm zeichnen das Omarchy-Logo in der `accent`-Farbe deines Themes auf dessen `background`, mit dem Passwortfeld in dessen `foreground` und `red` für ein falsches Passwort. Dafür musst du nichts extra mitliefern, und ein `unlock.png` oder `preview-unlock.png` eines Themes wird nicht verwendet. Auf Apple-Silicon-Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme das Standardaussehen von Omarchy.

### Apps thematisieren, die Omarchy nicht abdeckt

Wenn du eine App verwendest, die nicht in der obigen Liste steht, kannst du Omarchy selbst beibringen, sie zu thematisieren – mit einer Vorlage. Lege eine Datei in `~/.config/omarchy/themed/` ab, benannt nach der Konfiguration, die sie generiert, plus der Erweiterung `.tpl`, und schreibe die Konfiguration mit `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` bis `{{ color15 }}` und dem Rest der Palette als Platzhalter. Jedes Mal, wenn du das Theme wechselst, wird die Datei mit den Farben dieses Themes neu generiert.

In diesem Ordner liegt eine vollständig kommentierte `alacritty.toml.tpl.sample` zum Kopieren. Sie listet jede Variable auf, die du verwenden kannst, plus die Modifikatoren `_strip` und `_rgb` für Apps, die ihre Farben ohne das `#` oder als dezimale RGB-Werte wollen. Deine Vorlagen haben Vorrang vor Omarchys eigenen, du kannst damit also auch überschreiben, wie eine integrierte App thematisiert wird.

### Dein Theme verteilen

Um dein Theme zu teilen, lege es auf einem öffentlichen Git-Server wie GitHub ab. Dann können andere es über _Appearance > Theme > Install_ im Omarchy-Menü (`Super + Space`) mit dieser URL installieren.

Nenne das Repo `omarchy-[themename]-theme`, und das Theme wird nach der Installation im Menü zur Theme-Auswahl korrekt nur als `[themename]` angezeigt. Dieses `[themename]` wird zum Verzeichnisnamen des Themes, dafür gelten also Regeln:

- Es muss mit einem Buchstaben, einer Ziffer oder einem Unterstrich beginnen.
- Der Rest darf Buchstaben, Ziffern, `.`, `_`, `+` und `-` enthalten.
- Großbuchstaben werden für dich in Kleinbuchstaben umgewandelt.
- Alles andere, wie ein Leerzeichen, ein Anführungszeichen oder ein nicht-englisches Zeichen, wird bei der Installation abgelehnt.

So lassen sich `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` und `omarchy-c++-theme` alle problemlos installieren.

Du kannst dein Theme zur [Seite mit zusätzlichen Themes](https://omarchy.org/themes/) hinzufügen lassen, indem du einen Pull Request an [das omarchy-site-Repo](https://github.com/omacom-io/omarchy-site) sendest.

### Was ein installiertes Theme enthalten kann

Die Installation des Themes einer anderen Person sollte ändern, wie dein Desktop aussieht, niemals, was er ausführt. Deshalb behandelt Omarchy die beiden Theme-Arten unterschiedlich:

- **Ein Theme, das du selbst schreibst** in `~/.config/omarchy/themes` kann enthalten, was immer du willst. Es ist deine Maschine und deine Datei, und Omarchy wendet alles davon an.
- **Ein Theme, das aus dem Repo einer anderen Person installiert wurde** mit `omarchy theme install` behält alles, was Farbe ist, und verliert die Handvoll Dateien, die Code auf deiner Maschine ausführen würden.

Was aus einem installierten Theme entfernt wird, und warum:

| Datei | Warum sie entfernt wird |
| --- | --- |
| Jede `.lua`-Datei | Ein `hyprland.lua` eines Themes ist Lua, das dein Compositor bei der Anmeldung ausführt |
| Die Terminal-Konfigurationen (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Eine Terminal-Konfiguration benennt das Programm, das dein Terminal startet |
| `vscode.json` | Sie benennt eine zu installierende VSCode-Erweiterung |

Alles andere funktioniert weiterhin genau so, wie der Theme-Autor es geschrieben hat: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, die Hintergründe und die Vorschauen bleiben alle erhalten. Nur das Entfernte wird auf deiner Maschine aus `colors.toml` neu generiert. Wenn du also ein Theme verteilst, baue es nicht um diese Dateien herum.

Omarchy unterscheidet die beiden Arten daran, ob das Theme ein eigenes Git-Repo in sich enthält – genau das hinterlässt `omarchy theme install`, wenn es klont.
