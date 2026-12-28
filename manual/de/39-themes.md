# Designs

Ein Design legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy bringt dreiundzwanzig wunderschöne Designs mit. Du kannst über _Erscheinungsbild > Design > Auswählen_ im Omarchy-Menü (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Designauswahl springen.

Jedes Design gestaltet den Desktop, das Terminal, Neovim, den Aktivitätsmonitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: obere Leiste, Menü, Benachrichtigungen, Lautstärke- und Helligkeits-Popups sowie den Sperrbildschirm. Für Obsidian musst du das Omarchy-Design manuell über _Erscheinungsbild > Designs_ in der App auswählen.

Designs bringen einen Satz Hintergrundbilder mit, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), um deine eigenen hinzuzufügen.

Noch mehr Designs findest du auf [der Seite mit weiteren Designs](https://omarchy.org/themes/) oder du kannst sogar [dein eigenes Design erstellen](43-making-your-own-theme.md).

### Mauszeiger

Öffne _Erscheinungsbild > Zeiger > Auswählen_, um die Sets in deinen aktuellen Farben in der Vorschau zu sehen. **Kite**, die Voreinstellung, hat einen gefalteten Zeiger und einen sich drehenden Ring. **Arcade** kombiniert gestufte Kanten und eine Pixel-Sanduhr mit den Arcade-Symbolen. **Monolith** ist der nüchterne: ein Keil ohne Schweif, durchgehend gerade Kanten und harte Ecken sowie ein Ring aus Blöcken beim Warten. Alle drei übernehmen deine Farben, wenn du das Design wechselst. Wähle **Adwaita**, um zum Standardzeiger zurückzukehren.

Zeiger-Designs, die du selbst installierst, aus einem Paket oder nach `~/.local/share/icons`, erscheinen in derselben Auswahl mit eigener Vorschau. Sie behalten ihre eigenen Farben.

Du kannst auch `omarchy cursors list`, `omarchy cursors current` und `omarchy cursors set Kite` ausführen. Installiere ein Set aus einem Git-Repository über _Erscheinungsbild > Zeiger > Installieren_ oder mit `omarchy cursors install <git-url>`. Um eines zu entfernen, nutze _Erscheinungsbild > Zeiger > Entfernen_ oder `omarchy cursors remove <name>`. Das Entfernen des aktiven Sets bringt Kite zurück.

Der Desktop-Zeiger ändert sich sofort. Wenn ein Fenster noch den vorherigen Zeiger zeigt, beende die App und öffne sie erneut über den Starter. Qt-, Electron-, XWayland- und Flatpak-Apps können den Zeiger behalten, den sie beim Start geladen haben. Ein Terminal, das du bereits geöffnet hattest, kann die vorherige Auswahl an seine Kindprozesse weitergeben.

### App-Symbole

Die Symbole im App-Starter und Dock werden in den Farben deines Designs gezeichnet, sie ändern sich also mit ihm. Sie stammen aus einem Symbolsatz, den du getrennt vom Design unter _Erscheinungsbild > Symbole > Auswählen_ anhand von Vorschauen jedes Satzes auswählst, genauso wie du ein Design auswählst:

- _Papercraft_ ist die Voreinstellung: alles, was installiert mitkommt, in einem Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Designs.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixelkunst, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Symbol, das ihr Hersteller ihr gegeben hat.

#### Symbolsätze installieren und erstellen

Du kannst einen Symbolsatz, den jemand anderes erstellt hat, mit _Erscheinungsbild > Symbole > Installieren_ (oder `omarchy icons install <git url>`) installieren und ihn unter _Erscheinungsbild > Symbole > Entfernen_ wieder entfernen. _Erscheinungsbild > Symbole > Aktualisieren_ lädt die neueste Version der Sätze, die du installiert hast.

Um deinen eigenen zu erstellen, lege deine Symbole in `~/.config/omarchy/icons/<name>/` ab, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Startereintrag):

- Eine Datei, die auf `.svg` endet, wird so gezeigt, wie sie ist.
- Eine Datei, die auf `.svg.tpl` endet, wird in den Farben des Designs gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um deinen Satz in der Auswahl zu zeigen. Ohne sie zeichnet Omarchy eine Vorschau aus deinen Symbolen.

Der Standardsatz in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Symbol des Standardsatzes zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Start und Anmeldung

Der Bildschirm, der beim Start des Computers dein Laufwerkspasswort abfragt, und der Anmeldebildschirm folgen ebenfalls dem Design. Bei jedem Designwechsel übernehmen sie dessen Hintergrund-, Text-, Akzent- und Rotfarben sowie, falls vorhanden, sein eigenes Bild anstelle des Omarchy-Logos, sodass du kein separates Entsperrdesign auswählen musst. Ein Design kann auch ein Bild für den Ausschaltbildschirm haben. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Design Omarchys Standardaussehen.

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
