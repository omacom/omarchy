# Designs

Ein Design legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy wird mit achtundzwanzig wunderschönen Designs ausgeliefert. Du kannst über _Appearance > Theme > Choose_ im Omarchy-Menü (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Designauswahl springen.

Jedes Design gestaltet den Desktop, das Terminal, Neovim, Activity Monitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: obere Leiste, Menü, Benachrichtigungen, Popups für Lautstärke und Helligkeit sowie den Sperrbildschirm. Bei Obsidian musst du das Omarchy-Design manuell über _Appearance > Themes_ in der App auswählen.

Designs verfügen über einen Satz Hintergrundbilder, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), um deine eigenen hinzuzufügen.

_Vintage Machines_ ist eine eigene Karte nahe dem Ende. Drücke `Enter`, um sie zu öffnen, und wähle aus _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ und _Omac OS X_, die den gesamten Desktop in einen anderen Computer verwandeln, mit eigenen Icons, Zeigern, Titelleisten, Leiste, Bildschirmschoner und Sperrbildschirm. `Escape` führt zurück.

Die letzte Karte, _More themes_, öffnet die von der Community erstellten Designs auf [themes.omarchy.org](https://themes.omarchy.org). Tippe, um zu suchen, und drücke `Enter`, um das ausgewählte Design zu installieren und zu ihm zu wechseln. _Appearance > Theme > Update_ lädt ihre neuesten Versionen. Du kannst auch [dein eigenes Design erstellen](43-making-your-own-theme.md).

### Mauszeiger

Öffne _Appearance > Cursors > Choose_, um die Sets in deinen aktuellen Farben in der Vorschau zu sehen. **Kite**, die Standardeinstellung, hat einen gefalteten Zeiger und einen sich drehenden Ring. **Arcade** kombiniert abgestufte Kanten und eine Pixel-Sanduhr mit den Arcade-Icons. **Monolith** ist die nüchterne Variante: ein schwanzloser Keil, gerade Kanten und durchgehend harte Ecken sowie ein Ring aus Blöcken zum Warten. Alle drei folgen deinen Farben, wenn du das Design wechselst. Wähle **Adwaita**, um zum Standard-Cursor zurückzukehren.

Cursor-Designs, die du selbst installierst, aus einem Paket oder nach `~/.local/share/icons`, erscheinen im selben Auswahlmenü mit ihrer eigenen Vorschau. Sie behalten ihre eigenen Farben.

Du kannst auch `omarchy cursors list`, `omarchy cursors current` und `omarchy cursors set Kite` ausführen. Installiere ein Set aus einem Git-Repository über _Appearance > Cursors > Install_ oder mit `omarchy cursors install <git-url>`. Um eines zu entfernen, verwende _Appearance > Cursors > Remove_ oder `omarchy cursors remove <name>`. Das Entfernen des aktiven Sets stellt Kite wieder her.

Der Desktop-Zeiger ändert sich sofort. Wenn ein Fenster noch den vorherigen Zeiger anzeigt, beende die App und öffne sie erneut aus dem Launcher. Qt-, Electron-, XWayland- und Flatpak-Apps können den Cursor behalten, den sie beim Start geladen haben. Ein Terminal, das du bereits geöffnet hattest, kann die vorherige Auswahl an seine Kindprozesse weitergeben.

### App-Icons

Die Icons im App-Launcher und Dock werden in den Farben deines Designs gezeichnet, sodass sie sich mit ihm ändern. Sie stammen aus einem Icon-Set, das du getrennt vom Design unter _Appearance > Icons > Choose_ auswählst, anhand von Vorschauen jedes Sets, auf dieselbe Weise, wie du ein Design auswählst:

- _Papercraft_ ist die Standardeinstellung: alles, was installiert mitgeliefert wird, in einem Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten seine Form und übernehmen die Farben des Designs.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixelkunst, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Icon, das ihr Hersteller ihr gegeben hat.

#### Icon-Sets installieren und erstellen

Du kannst ein Icon-Set, das jemand anderes erstellt hat, mit _Appearance > Icons > Install_ installieren (oder `omarchy icons install <git url>`) und es unter _Appearance > Icons > Remove_ wieder entfernen. _Appearance > Icons > Update_ lädt die neueste Version der Sets, die du installiert hast.

Um dein eigenes zu erstellen, lege deine Icons in `~/.config/omarchy/icons/<name>/` ab, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Launcher-Eintrag):

- Eine Datei, die auf `.svg` endet, wird so angezeigt, wie sie ist.
- Eine Datei, die auf `.svg.tpl` endet, wird in den Farben des Designs gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um dein Set im Auswahlmenü anzuzeigen. Ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Icons.

Das Standard-Set in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Icon des Standard-Sets zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Start und Anmeldung

Der Bildschirm, der beim Start des Computers nach deinem Laufwerkspasswort fragt, und der Anmeldebildschirm folgen ebenfalls dem Design. Jedes Mal, wenn du das Design wechselst, übernehmen sie dessen Hintergrund, Text-, Akzent- und Rotfarben sowie sein eigenes Bild anstelle des Omarchy-Logos, falls es eines hat, sodass es kein separates Entsperr-Design zur Auswahl gibt. Ein Design kann auch ein Bild für den Ausschaltbildschirm haben. Auf Apple-Silicon-Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Design das Standardaussehen von Omarchy.

![Der Bildschirm für das Laufwerkspasswort in drei Designs, jedes mit dem Omarchy-Logo und dem Passwortfeld in den Farben dieses Designs](images/themes-login.webp)

### Die Designs

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
