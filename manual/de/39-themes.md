# Designs

Ein Design legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy wird mit dreiundzwanzig wunderschönen Designs ausgeliefert. Du kannst über _Erscheinungsbild > Design_ im Omarchy-Menü (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Designauswahl springen.

Jedes Design gestaltet den Desktop, das Terminal, Neovim, Activity Monitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: obere Leiste, Menü, Benachrichtigungen, Popups für Lautstärke und Helligkeit sowie den Sperrbildschirm. Für Obsidian musst du das Omarchy-Design manuell über _Erscheinungsbild > Designs_ innerhalb der App auswählen.

Designs bringen eine Reihe von Hintergrundbildern mit, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), um deine eigenen hinzuzufügen.

Noch mehr Designs findest du auf [der Seite mit den zusätzlichen Designs](https://omarchy.org/themes/) oder du kannst sogar [dein eigenes Design erstellen](43-making-your-own-theme.md).

### Mauszeiger

Öffne _Erscheinungsbild > Mauszeiger_, um eine Vorschau der Sets in deinen aktuellen Farben zu sehen. **Kite** hat eine gefaltete Spitze und einen sich drehenden Ring. **Arcade** kombiniert abgestufte Kanten und eine Pixel-Sanduhr mit den Arcade-Symbolen. Beide folgen deinen Farben, wenn du das Design wechselst. Wähle **Adwaita**, um zum Standard-Mauszeiger zurückzukehren.

Mauszeiger-Designs, die du selbst installierst, aus einem Paket oder nach `~/.local/share/icons`, erscheinen im selben Auswahlmenü mit ihrer eigenen Vorschau. Sie behalten ihre eigenen Farben.

Du kannst auch `omarchy cursors list`, `omarchy cursors current` und `omarchy cursors set Kite` ausführen. Installiere ein Set aus einem Git-Repository unter _Installieren > Stil > Mauszeiger_ oder mit `omarchy cursors install <git-url>`. Um eines zu entfernen, verwende _Entfernen > Mauszeiger_ oder `omarchy cursors remove <name>`. Wenn du das aktive Set entfernst, kehrt Adwaita zurück.

Der Desktop-Zeiger ändert sich sofort. Wenn ein Fenster noch immer den vorherigen Zeiger zeigt, beende die App und öffne sie erneut über den Launcher. Qt-, Electron-, XWayland- und Flatpak-Apps können den Mauszeiger behalten, den sie beim Start geladen haben. Ein Terminal, das du bereits geöffnet hattest, kann die vorherige Auswahl an seine Kindprozesse weitergeben.

### App-Symbole

Die Symbole im App-Launcher und im Dock werden in den Farben deines Designs gezeichnet, sie ändern sich also zusammen mit ihm. Sie stammen aus einem Symbolsatz, den du getrennt vom Design unter _Erscheinungsbild > Symbole_ auswählst, anhand von Vorschauen jedes Satzes, auf dieselbe Weise, wie du ein Design auswählst:

- _Papercraft_ ist der Standard: alles, was installiert mitgeliefert wird, in einem Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Designs.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixelkunst, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Symbol, das ihr Hersteller ihr gegeben hat.

#### Symbolsätze installieren und erstellen

Du kannst einen Symbolsatz installieren, den jemand anders erstellt hat, über _Installieren > Stil > Symbole_ (oder `omarchy icons install <git url>`), und ihn unter _Entfernen > Symbole_ wieder entfernen. _Aktualisieren > Extra-Symbole_ holt die neueste Version der Sätze, die du installiert hast.

Um deinen eigenen zu erstellen, lege deine Symbole in `~/.config/omarchy/icons/<name>/` ab, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Launcher-Eintrag):

- Eine Datei, die auf `.svg` endet, wird so gezeigt, wie sie ist.
- Eine Datei, die auf `.svg.tpl` endet, wird in den Farben des Designs gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um deinen Satz im Auswahlmenü zu zeigen. Ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Symbolen.

Der Standardsatz in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Symbol des Standardsatzes zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Start und Anmeldung

Der Bildschirm, der dich beim Start des Computers nach deinem Laufwerkspasswort fragt, und der Anmeldebildschirm folgen ebenfalls dem Design. Jedes Mal, wenn du das Design wechselst, übernehmen sie dessen Hintergrund, Text, Akzent und rote Farben, sodass es kein separates Entsperr-Design gibt, das du auswählen müsstest. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Design das Standardaussehen von Omarchy bei.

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
