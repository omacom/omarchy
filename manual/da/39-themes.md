# Temaer

Et tema sætter farverne og baggrunden for hele systemet på én gang. Omarchy kommer med 23 smukke temaer. Du kan vælge mellem dem via _Appearance > Theme_ i Omarchy-menuen (`Super + Space`) eller hoppe direkte til temavælgeren med `Super + Ctrl + T`.

Hvert tema styler skrivebordet, terminalen, Neovim, Activity Monitor (btop), din browser (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallen: øverste bjælke, menu, notifikationer, pop op-vinduer for lydstyrke og lysstyrke og låseskærmen. I Obsidian skal du manuelt vælge Omarchy-temaet via _Appearance > Themes_ inde i appen.

Temaer har et sæt baggrundsbilleder, som du kan vælge imellem med `Super + Ctrl + W`. Se [baggrunde](40-backgrounds.md) for at tilføje dine egne.

Du kan finde endnu flere temaer på [siden med ekstra temaer](https://omarchy.org/themes/) eller endda [lave dit eget tema](43-making-your-own-theme.md).

### Musemarkører

Åbn _Appearance > Cursors_ for at forhåndsvise sættene i dine nuværende farver. **Kite**, som er standarden, har en foldet pil og en roterende ring. **Arcade** kombinerer trinvise kanter og et pixel-timeglas med Arcade-ikonerne. Begge følger dine farver, når du skifter tema. Vælg **Adwaita** for at vende tilbage til standardmarkøren.

Markørtemaer, som du selv installerer, fra en pakke eller i `~/.local/share/icons`, vises i samme vælger med deres egen forhåndsvisning. De beholder deres egne farver.

Du kan også køre `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Installer et sæt fra et Git-repository under _Install > Style > Cursors_ eller med `omarchy cursors install <git-url>`. For at fjerne et skal du bruge _Remove > Cursors_ eller `omarchy cursors remove <name>`. Hvis du fjerner det aktive sæt, kommer Kite tilbage.

Skrivebordspilen ændrer sig med det samme. Hvis et vindue stadig viser den forrige pil, skal du lukke og genåbne appen fra launcheren. Qt-, Electron-, XWayland- og Flatpak-apps kan beholde den markør, de indlæste ved opstart. En terminal, du allerede havde åben, kan give det forrige valg videre til sine underprocesser.

### Appikoner

Ikonerne i app-launcheren og docken er tegnet i dit temas farver, så de ændrer sig sammen med det. De kommer fra et ikonsæt, som du vælger adskilt fra temaet under _Appearance > Icons_, ud fra forhåndsvisninger af hvert sæt, på samme måde som du vælger et tema:

- _Papercraft_ er standarden: alt, hvad der er installeret, tegnet i én stil. Apps, der kendes på deres logo, som Chrome, HEY eller YouTube, beholder dets form og får temaets farver.
- _Arcade_ tegner de samme apps som 8-bit pixel art, ligesom en gammel spillekonsol ville gøre.
- _Original_ viser hver app med det ikon, dens skaber gav den.

#### Installation og oprettelse af ikonsæt

Du kan installere et ikonsæt, som en anden har lavet, med _Install > Style > Icons_ (eller `omarchy icons install <git url>`), og fjerne det igen under _Remove > Icons_. _Update > Extra Icons_ henter den nyeste version af de sæt, du har installeret.

Hvis du vil lave dit eget, skal du lægge dine ikoner i `~/.config/omarchy/icons/<name>/`, én fil pr. app, opkaldt efter `Icon=`-linjen i appens `.desktop`-fil (dens launcher-post):

- En fil, der ender på `.svg`, vises, som den er.
- En fil, der ender på `.svg.tpl`, tegnes i temaets farver: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}`, hvor en farve skal være.
- Tilføj en `preview.png` for at vise dit sæt i vælgeren. Uden en sådan tegner Omarchy en forhåndsvisning ud fra dine ikoner.

Standardsættet i `/usr/share/omarchy/icons/papercraft/` er et godt sted at starte. Hvis du vil ændre et enkelt ikon i standardsættet, skal du lægge din version i `~/.config/omarchy/icons/papercraft/`.

### Opstart og login

Skærmen, der beder om adgangskoden til dit drev, når computeren starter, og login-skærmen følger også temaet. Hver gang du skifter tema, får de dets baggrunds-, tekst-, accent- og røde farver, så der ikke er et separat oplåsningsdesign at vælge. På Apple Silicon Macs beholder skærmen til drevadgangskode Omarchys standardudseende, uanset temaet.

![Skærmen til drevadgangskode i tre temaer, hver med Omarchy-logoet og adgangskodefeltet i det pågældende temas farver](images/themes-login.webp)

### Temaerne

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
