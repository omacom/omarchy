# Themen

Ein Thema legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy bringt dreißig wunderschöne Themen mit. Du kannst über _Erscheinungsbild > Thema > Auswählen_ im Omarchy-Menü (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Themauswahl springen.

Jedes Thema gestaltet den Desktop, das Terminal, Neovim, den Activity Monitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: die obere Leiste, das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit sowie den Sperrbildschirm. Für Obsidian musst du das Omarchy-Thema manuell über _Erscheinungsbild > Themen_ in der App auswählen.

Themen haben einen Satz Hintergrundbilder, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), um deine eigenen hinzuzufügen.

_Vintage Machines_ ist eine eigene Karte gegen Ende. Drücke `Enter`, um sie zu öffnen und aus _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ und _Omac OS X_ zu wählen, die den gesamten Desktop in einen anderen Computer verwandeln, mit eigenen Symbolen, Zeigern, Titelleisten, Leiste, Bildschirmschoner und Sperrbildschirm. `Escape` geht zurück.

Die letzte Karte, _More themes_, öffnet die von der Community erstellten Themen auf [themes.omarchy.org](https://themes.omarchy.org). Tippe, um zu suchen, und drücke `Enter`, um das von dir ausgewählte zu installieren und zu ihm zu wechseln. _Erscheinungsbild > Thema > Aktualisieren_ holt ihre neuesten Versionen. Du kannst auch [dein eigenes Thema erstellen](43-making-your-own-theme.md).

### Mauszeiger

Öffne _Erscheinungsbild > Zeiger > Auswählen_, um die Sets in deinen aktuellen Farben in der Vorschau zu sehen. **Kite**, der Standard, hat einen gefalteten Zeiger und einen sich drehenden Ring. **Arcade** kombiniert abgestufte Kanten und eine Pixel-Sanduhr mit den Arcade-Symbolen. **Monolith** ist der nüchterne: ein Keil ohne Schweif, durchgehend gerade Kanten und harte Ecken, und ein Ring aus Blöcken für den Wartezustand. Alle drei übernehmen deine Farben, wenn du Themen wechselst. Wähle **Adwaita**, um zum Standardzeiger zurückzukehren.

Zeigerthemen, die du selbst installierst, aus einem Paket oder nach `~/.local/share/icons`, erscheinen in derselben Auswahl mit ihrer eigenen Vorschau. Sie behalten ihre eigenen Farben.

Du kannst auch `omarchy cursors list`, `omarchy cursors current` und `omarchy cursors set Kite` ausführen. Installiere ein Set aus einem Git-Repository unter _Erscheinungsbild > Zeiger > Installieren_ oder mit `omarchy cursors install <git-url>`. Um eines zu entfernen, verwende _Erscheinungsbild > Zeiger > Entfernen_ oder `omarchy cursors remove <name>`. Das Entfernen des aktiven Sets bringt Kite zurück.

Der Desktop-Zeiger ändert sich sofort. Wenn ein Fenster noch den vorherigen Zeiger zeigt, beende die App und öffne sie erneut aus dem Launcher. Qt-, Electron-, XWayland- und Flatpak-Apps können den Zeiger behalten, den sie beim Start geladen haben. Ein Terminal, das du bereits geöffnet hattest, kann die vorherige Auswahl an seine untergeordneten Prozesse weitergeben.

### App-Symbole

Die Symbole im App-Launcher und im Dock werden in den Farben deines Themas gezeichnet, sie wechseln also mit ihm. Sie stammen aus einem Symbolset, das du getrennt vom Thema unter _Erscheinungsbild > Symbole > Auswählen_ aussuchst, anhand von Vorschauen jedes Sets, auf dieselbe Weise, wie du ein Thema auswählst:

- _Papercraft_ ist der Standard: alles, was installiert mitkommt, in einem Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Themas.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixel-Art, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Symbol, das ihr Hersteller ihr gegeben hat.

#### Symbolsets installieren und erstellen

Du kannst ein Symbolset, das jemand anderes erstellt hat, mit _Erscheinungsbild > Symbole > Installieren_ (oder `omarchy icons install <git url>`) installieren und es unter _Erscheinungsbild > Symbole > Entfernen_ wieder entfernen. _Erscheinungsbild > Symbole > Aktualisieren_ holt die neueste Version der von dir installierten Sets.

Um dein eigenes zu erstellen, lege deine Symbole in `~/.config/omarchy/icons/<name>/`, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Launcher-Eintrag):

- Eine Datei, die auf `.svg` endet, wird so gezeigt, wie sie ist.
- Eine Datei, die auf `.svg.tpl` endet, wird in den Farben des Themas gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um dein Set in der Auswahl anzuzeigen. Ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Symbolen.

Das Standardset in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Symbol des Standardsets zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Start und Anmeldung

Der Bildschirm, der beim Start des Computers nach deinem Laufwerkspasswort fragt, und der Anmeldebildschirm folgen ebenfalls dem Thema. Jedes Mal, wenn du das Thema wechselst, übernehmen sie dessen Hintergrund-, Text-, Akzent- und Rotfarben und, falls vorhanden, dessen eigenes Bild anstelle des Omarchy-Logos, sodass du kein separates Entsperr-Design auswählen musst. Ein Thema kann auch ein Bild für den Bildschirm zum Herunterfahren haben. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Thema das Standardaussehen von Omarchy.

![Der Bildschirm für das Laufwerkspasswort in drei Themen, jeweils mit dem Omarchy-Logo und dem Passwortfeld in den Farben dieses Themas](images/themes-login.webp)

### Die Themen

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
