# Themen

Ein Thema legt die Farben und den Hintergrund des gesamten Systems auf einmal fest. Omarchy wird mit dreiundzwanzig wunderschönen Themen ausgeliefert. Du kannst über _Darstellung > Thema > Auswählen_ im Omarchy-Menü (`Super + Space`) zwischen ihnen wählen oder mit `Super + Ctrl + T` direkt zur Themenauswahl springen.

Jedes Thema gestaltet den Desktop, das Terminal, Neovim, den Activity Monitor (btop), deinen Browser (Chrome, Chromium, Edge oder Brave) und die gesamte Omarchy-Shell: obere Leiste, Menü, Benachrichtigungen, Popups für Lautstärke und Helligkeit sowie den Sperrbildschirm. Für Obsidian musst du das Omarchy-Thema manuell über _Darstellung > Themen_ in der App auswählen.

Themen verfügen über eine Reihe von Hintergrundbildern, zwischen denen du mit `Super + Ctrl + W` wählen kannst. Siehe [Hintergründe](40-backgrounds.md), um deine eigenen hinzuzufügen.

Die letzte Karte, _Weitere Themen_, öffnet die von der Community erstellten Themen auf [themes.omarchy.org](https://themes.omarchy.org). Tippe, um zu suchen, und drücke `Enter`, um das ausgewählte Thema zu installieren und zu ihm zu wechseln. _Darstellung > Thema > Aktualisieren_ holt ihre neuesten Versionen. Du kannst auch [dein eigenes Thema erstellen](43-making-your-own-theme.md).

### Mauszeiger

Öffne _Darstellung > Cursor > Auswählen_, um die Sets in deinen aktuellen Farben in der Vorschau zu sehen. **Kite**, die Standardeinstellung, hat einen gefalteten Zeiger und einen sich drehenden Ring. **Arcade** kombiniert abgestufte Kanten und eine Pixel-Sanduhr mit den Arcade-Symbolen. **Monolith** ist der nüchterne: ein schwanzloser Keil, gerade Kanten und durchgehend harte Ecken sowie ein Ring aus Blöcken zum Warten. Alle drei folgen deinen Farben, wenn du die Themen wechselst. Wähle **Adwaita**, um zum Standard-Cursor zurückzukehren.

Cursor-Themen, die du selbst installierst, aus einem Paket oder nach `~/.local/share/icons`, erscheinen in derselben Auswahl mit ihrer eigenen Vorschau. Sie behalten ihre eigenen Farben.

Du kannst auch `omarchy cursors list`, `omarchy cursors current` und `omarchy cursors set Kite` ausführen. Installiere ein Set aus einem Git-Repository über _Darstellung > Cursor > Installieren_ oder mit `omarchy cursors install <git-url>`. Um eines zu entfernen, nutze _Darstellung > Cursor > Entfernen_ oder `omarchy cursors remove <name>`. Das Entfernen des aktiven Sets bringt Kite zurück.

Der Desktop-Zeiger ändert sich sofort. Wenn ein Fenster noch den vorherigen Zeiger anzeigt, beende die App und öffne sie erneut aus dem Launcher. Qt-, Electron-, XWayland- und Flatpak-Apps können den Cursor behalten, den sie beim Start geladen haben. Ein Terminal, das du bereits geöffnet hattest, kann die vorherige Auswahl an seine Kinder weitergeben.

### App-Symbole

Die Symbole im App-Launcher und Dock werden in den Farben deines Themas gezeichnet, sodass sie sich mit ihm ändern. Sie stammen aus einem Symbol-Set, das du getrennt vom Thema unter _Darstellung > Symbole > Auswählen_ auswählst, anhand von Vorschauen jedes Sets, auf dieselbe Weise, wie du ein Thema auswählst:

- _Papercraft_ ist der Standard: alles, was installiert mitgeliefert wird, in einem Stil gezeichnet. Apps, die man an ihrem Logo erkennt, wie Chrome, HEY oder YouTube, behalten ihre Form und übernehmen die Farben des Themas.
- _Arcade_ zeichnet dieselben Apps als 8-Bit-Pixelkunst, wie es eine alte Spielekonsole tun würde.
- _Original_ zeigt jede App mit dem Symbol, das ihr Hersteller ihr gegeben hat.

#### Symbol-Sets installieren und erstellen

Du kannst ein Symbol-Set, das jemand anderes erstellt hat, mit _Darstellung > Symbole > Installieren_ (oder `omarchy icons install <git url>`) installieren und es unter _Darstellung > Symbole > Entfernen_ wieder entfernen. _Darstellung > Symbole > Aktualisieren_ holt die neueste Version der Sets, die du installiert hast.

Um dein eigenes zu erstellen, lege deine Symbole in `~/.config/omarchy/icons/<name>/` ab, eine Datei pro App, benannt nach der `Icon=`-Zeile der `.desktop`-Datei der App (ihrem Launcher-Eintrag):

- Eine Datei, die auf `.svg` endet, wird so angezeigt, wie sie ist.
- Eine Datei, die auf `.svg.tpl` endet, wird in den Farben des Themas gezeichnet: Schreibe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` oder `{{ icon_orange }}` dorthin, wo eine Farbe hingehört.
- Füge eine `preview.png` hinzu, um dein Set in der Auswahl anzuzeigen. Ohne eine solche Datei zeichnet Omarchy eine Vorschau aus deinen Symbolen.

Das Standard-Set in `/usr/share/omarchy/icons/papercraft/` ist ein guter Ausgangspunkt. Um ein einzelnes Symbol des Standard-Sets zu ändern, lege deine Version in `~/.config/omarchy/icons/papercraft/` ab.

### Boot und Anmeldung

Der Bildschirm, der beim Start des Computers nach deinem Laufwerkspasswort fragt, und der Anmeldebildschirm folgen ebenfalls dem Thema. Jedes Mal, wenn du die Themen wechselst, übernehmen sie dessen Hintergrund, Text-, Akzent- und Rotfarben sowie dessen eigenes Bild anstelle des Omarchy-Logos, falls es eines hat, sodass es kein separates Entsperr-Design zur Auswahl gibt. Ein Thema kann auch ein Bild für den Bildschirm zum Herunterfahren haben. Auf Apple Silicon Macs behält der Bildschirm für das Laufwerkspasswort unabhängig vom Thema Omarchys Standardaussehen bei.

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
