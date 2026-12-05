# Themen

Omarchy wird mit dreiundzwanzig wunderschönen Themen ausgeliefert. Du kannst über _Appearance > Theme_ im Omarchy Menu (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Themenauswahl springen.

Jedes Thema gestaltet den Desktop, das Terminal, neovim, den Aktivitätsbildschirm (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: obere Leiste, Menü, Benachrichtigungen, OSD und den Sperrbildschirm. (Für Obsidian musst du das Omarchy-Thema manuell über _Appearance > Themes_ in der App auswählen).

Zu den Themen gehört eine Reihe von Hintergrundbildern, zwischen denen du mit `Super + Ctrl + W` wählen kannst.

Noch mehr Themen findest du auf [der Seite mit zusätzlichen Themen](https://omarchy.org/themes/) oder du kannst sogar [dein eigenes Thema erstellen](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### App-Icons

Die Icons im App-Launcher und Dock werden in den Farben deines Themas gezeichnet, sie ändern sich also mit ihm. Sie stammen aus einem Icon-Set, das du getrennt vom Thema unter _Appearance > Icons_ auswählst, anhand von Vorschauen jedes Sets, genau wie bei der Auswahl eines Themas:

- _Papercraft_ ist der Standard: alles, was installiert mitkommt, in einem einheitlichen Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Themas.
- _Arcade_ zeichnet dieselben Apps als 8-bit-Pixel-Art, wie eine alte Spielekonsole es tun würde.
- _Original_ zeigt jede App mit dem Icon, das ihr Schöpfer ihr gegeben hat.

Du kannst ein von jemand anderem erstelltes Icon-Set mit _Install > Style > Icons_ (oder `omarchy icons install <git url>`) installieren und es unter _Remove > Icons_ wieder entfernen. _Update > Extra Icons_ lädt die neueste Version der von dir installierten Sets.

Um dein eigenes zu erstellen, lege deine Icons in `~/.config/omarchy/icons/<name>/`, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App. Eine Datei, die auf `.svg` endet, wird so angezeigt, wie sie ist. Eine Datei, die auf `.svg.tpl` endet, wird in den Farben des Themas gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört. Das Standard-Set in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Füge eine `preview.png` hinzu, um dein Set in der Auswahl anzuzeigen; ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Icons. Um ein einzelnes Icon des Standard-Sets zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Start und Anmeldung

Der Bildschirm, der beim Start des Computers nach deinem Laufwerkspasswort fragt, und der Anmeldebildschirm folgen ebenfalls dem Thema. Jedes Mal, wenn du das Thema wechselst, übernehmen sie dessen Hintergrund-, Text-, Akzent- und Rotfarben, sodass es kein separates Entsperr-Design zur Auswahl gibt. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Thema das Standardaussehen von Omarchy.
