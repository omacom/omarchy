# Themes

Ein Theme legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy bringt dreiundzwanzig wunderschöne Themes mit. Du kannst über _Appearance > Theme_ im Omarchy-Menü (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Theme-Auswahl springen.

Jedes Theme gestaltet den Desktop, das Terminal, Neovim, den Activity Monitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: Top-Bar, Menü, Benachrichtigungen, Popups für Lautstärke und Helligkeit sowie den Sperrbildschirm. Für Obsidian musst du das Omarchy-Theme manuell über _Appearance > Themes_ in der App auswählen.

Themes haben eine Reihe von Hintergrundbildern, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), um deine eigenen hinzuzufügen.

Noch mehr Themes findest du auf [der Seite mit zusätzlichen Themes](https://omarchy.org/themes/) oder du kannst sogar [dein eigenes Theme erstellen](43-making-your-own-theme.md).

### App-Icons

Die Icons im App-Launcher und Dock werden in den Farben deines Themes gezeichnet, also ändern sie sich mit ihm. Sie stammen aus einem Icon-Set, das du getrennt vom Theme unter _Appearance > Icons_ auswählst, anhand von Vorschauen der einzelnen Sets, genau wie bei der Auswahl eines Themes:

- _Papercraft_ ist der Standard: Alles, was installiert mitgeliefert wird, in einem einheitlichen Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Themes.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixel-Art, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Icon, das ihr ihr Hersteller gegeben hat.

#### Icon-Sets installieren und erstellen

Du kannst ein Icon-Set, das jemand anderes erstellt hat, über _Install > Style > Icons_ (oder `omarchy icons install <git url>`) installieren und unter _Remove > Icons_ wieder entfernen. _Update > Extra Icons_ holt die neueste Version der von dir installierten Sets.

Um dein eigenes zu erstellen, lege deine Icons in `~/.config/omarchy/icons/<name>/` ab, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Launcher-Eintrag):

- Eine Datei mit der Endung `.svg` wird so angezeigt, wie sie ist.
- Eine Datei mit der Endung `.svg.tpl` wird in den Farben des Themes gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um dein Set in der Auswahl anzuzeigen. Ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Icons.

Das Standard-Set in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Icon des Standard-Sets zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Start und Anmeldung

Der Bildschirm, der beim Start des Computers dein Laufwerkspasswort abfragt, und der Anmeldebildschirm folgen ebenfalls dem Theme. Jedes Mal, wenn du das Theme wechselst, übernehmen sie dessen Hintergrund-, Text-, Akzent- und Rotfarben, sodass du kein separates Design zum Entsperren auswählen musst. Auf Macs mit Apple Silicon behält der Bildschirm für das Laufwerkspasswort unabhängig vom Theme das Standardaussehen von Omarchy.

![Der Bildschirm für das Laufwerkspasswort in drei Themes, jeweils mit dem Omarchy-Logo und dem Passwortfeld in den Farben des jeweiligen Themes](images/themes-login.webp)

### Die Themes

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
