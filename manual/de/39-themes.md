# Designs

Ein Design legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy bringt dreiundzwanzig wunderschöne Designs mit. Du kannst im Omarchy-Menü (`Super + Space`) über _Erscheinungsbild > Design_ zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Designauswahl springen.

Jedes Design gestaltet den Desktop, das Terminal, Neovim, den Aktivitätsmonitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: obere Leiste, Menü, Benachrichtigungen, Popups für Lautstärke und Helligkeit sowie den Sperrbildschirm. Für Obsidian musst du das Omarchy-Design in der App manuell über _Erscheinungsbild > Designs_ auswählen.

Zu den Designs gehört eine Auswahl an Hintergrundbildern, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), wenn du eigene hinzufügen willst.

Noch mehr Designs findest du auf der [Seite mit zusätzlichen Designs](https://omarchy.org/themes/) oder du kannst sogar [dein eigenes Design erstellen](43-making-your-own-theme.md).

### Mauszeiger

Öffne _Erscheinungsbild > Mauszeiger_, um dir die Sets in deinen aktuellen Farben anzusehen. **Kite**, der Standard, hat einen gefalteten Zeiger und einen sich drehenden Ring. **Arcade** kombiniert abgestufte Kanten und eine Pixel-Sanduhr mit den Arcade-Icons. Beide passen sich deinen Farben an, wenn du das Design wechselst. Wähle **Adwaita**, um zum Standardzeiger zurückzukehren.

Von dir selbst installierte Mauszeiger-Designs, aus einem Paket oder in `~/.local/share/icons`, erscheinen in derselben Auswahl mit ihrer eigenen Vorschau. Sie behalten ihre eigenen Farben.

Du kannst auch `omarchy cursors list`, `omarchy cursors current` und `omarchy cursors set Kite` ausführen. Installiere ein Set aus einem Git-Repository unter _Installieren > Stil > Mauszeiger_ oder mit `omarchy cursors install <git-url>`. Um eines zu entfernen, nutze _Entfernen > Mauszeiger_ oder `omarchy cursors remove <name>`. Wenn du das aktive Set entfernst, kommt Kite zurück.

Der Desktop-Zeiger ändert sich sofort. Wenn ein Fenster noch den vorherigen Zeiger zeigt, beende die App und öffne sie erneut aus dem Launcher. Qt-, Electron-, XWayland- und Flatpak-Apps können den Mauszeiger behalten, den sie beim Start geladen haben. Ein bereits geöffnetes Terminal kann die vorherige Auswahl an seine Kindprozesse weitergeben.

### App-Icons

Die Icons im App-Launcher und im Dock werden in den Farben deines Designs gezeichnet, sie ändern sich also mit ihm. Sie stammen aus einem Icon-Set, das du getrennt vom Design unter _Erscheinungsbild > Icons_ auswählst, anhand von Vorschauen jedes Sets, genauso wie du ein Design auswählst:

- _Papercraft_ ist der Standard: alles, was installiert mitkommt, in einem Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Designs.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixel-Art, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Icon, das ihr ihr Hersteller gegeben hat.

#### Icon-Sets installieren und erstellen

Du kannst ein Icon-Set, das jemand anderes erstellt hat, mit _Installieren > Stil > Icons_ (oder `omarchy icons install <git url>`) installieren und unter _Entfernen > Icons_ wieder entfernen. _Aktualisieren > Zusätzliche Icons_ holt die neueste Version der Sets, die du installiert hast.

Um dein eigenes zu erstellen, lege deine Icons in `~/.config/omarchy/icons/<name>/`, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Launcher-Eintrag):

- Eine Datei mit der Endung `.svg` wird so gezeigt, wie sie ist.
- Eine Datei mit der Endung `.svg.tpl` wird in den Farben des Designs gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um dein Set in der Auswahl zu zeigen. Ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Icons.

Das Standard-Set in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Icon des Standard-Sets zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/`.

### Start und Anmeldung

Der Bildschirm, der beim Start des Computers nach deinem Laufwerkspasswort fragt, und der Anmeldebildschirm folgen ebenfalls dem Design. Jedes Mal, wenn du das Design wechselst, übernehmen sie dessen Hintergrund-, Text-, Akzent- und Rotfarben, sodass es kein separates Design für die Entsperrung zu wählen gibt. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Design das Omarchy-Standardaussehen.

![Der Bildschirm für das Laufwerkspasswort in drei Designs, jeweils mit dem Omarchy-Logo und dem Passwortfeld in den Farben des jeweiligen Designs](images/themes-login.webp)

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
