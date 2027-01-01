# Temaer

Et tema indstiller farver og baggrund for hele systemet på én gang. Omarchy leveres med tredive smukke temaer. Du kan vælge mellem dem via _Appearance > Theme > Choose_ i Omarchy-menuen (`Super + Space`) eller hoppe direkte til temavælgeren med `Super + Ctrl + T`.

Hvert tema stiler skrivebordet, terminalen, Neovim, Activity Monitor (btop), din browser (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallen: øverste bjælke, menu, notifikationer, pop op-vinduer for lydstyrke og lysstyrke samt låseskærmen. I Obsidian skal du manuelt vælge Omarchy-temaet via _Appearance > Themes_ inde i appen.

Temaer har et sæt baggrundsbilleder, som du kan vælge imellem med `Super + Ctrl + W`. Se [baggrunde](40-backgrounds.md) for at tilføje dine egne.

_Vintage Machines_ er et kort for sig selv nær slutningen. Tryk på `Enter` for at åbne det og vælg mellem _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ og _Omac OS X_, som forvandler hele skrivebordet til en anden computer med egne ikoner, markører, titellinjer, bjælke, pauseskærm og låseskærm. `Escape` går tilbage.

Det sidste kort, _More themes_, åbner de temaer, som fællesskabet har lavet på [themes.omarchy.org](https://themes.omarchy.org). Skriv for at søge, og tryk på `Enter` for at installere det, du har valgt, og skifte til det. _Appearance > Theme > Update_ henter deres nyeste versioner. Du kan også [lave dit eget tema](43-making-your-own-theme.md).

### Musemarkører

Åbn _Appearance > Cursors > Choose_ for at forhåndsvise sættene i dine nuværende farver. **Kite**, standarden, har en foldet markør og en roterende ring. **Arcade** kombinerer trindelte kanter og et timeglas i pixels med Arcade-ikonerne. **Monolith** er den nøgterne: en kile uden hale, lige kanter og hårde hjørner hele vejen igennem og en ring af blokke til ventetid. Alle tre følger dine farver, når du skifter tema. Vælg **Adwaita** for at vende tilbage til standardmarkøren.

Markørtemaer, du selv installerer, fra en pakke eller til `~/.local/share/icons`, vises i samme vælger med deres egen forhåndsvisning. De beholder deres egne farver.

Du kan også køre `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Installer et sæt fra et Git-repository under _Appearance > Cursors > Install_ eller med `omarchy cursors install <git-url>`. For at fjerne et skal du bruge _Appearance > Cursors > Remove_ eller `omarchy cursors remove <name>`. Hvis du fjerner det aktive sæt, kommer Kite tilbage.

Skrivebordsmarkøren skifter med det samme. Hvis et vindue stadig viser den forrige markør, skal du afslutte og genåbne appen fra launcheren. Qt-, Electron-, XWayland- og Flatpak-apps kan beholde den markør, de indlæste ved opstart. En terminal, du allerede havde åben, kan give det forrige valg videre til sine underprocesser.

### Appikoner

Ikonerne i app-launcheren og docken tegnes i dit temas farver, så de skifter sammen med det. De kommer fra et ikonsæt, som du vælger adskilt fra temaet under _Appearance > Icons > Choose_, ud fra forhåndsvisninger af hvert sæt, på samme måde som du vælger et tema:

- _Papercraft_ er standarden: alt, hvad der er installeret, tegnet i én stil. Apps, der kendes på deres logo, som Chrome, HEY eller YouTube, beholder dets form og får temaets farver.
- _Arcade_ tegner de samme apps som 8-bit pixel art, som en gammel spillekonsol ville gøre det.
- _Cutout_ tegner dem som kraftige, håndklippede tryk med en papirkant. Det er det sæt, _Bound_ leveres med.
- _Original_ viser hver app med det ikon, dens skaber gav den.

#### Installation og oprettelse af ikonsæt

Du kan installere et ikonsæt, som en anden har lavet, med _Appearance > Icons > Install_ (eller `omarchy icons install <git url>`) og fjerne det igen under _Appearance > Icons > Remove_. _Appearance > Icons > Update_ henter den nyeste version af de sæt, du har installeret.

For at lave dit eget skal du lægge dine ikoner i `~/.config/omarchy/icons/<name>/`, én fil pr. app, opkaldt efter `Icon=`-linjen i appens `.desktop`-fil (dens launcher-post):

- En fil, der ender på `.svg`, vises, som den er.
- En fil, der ender på `.svg.tpl`, tegnes i temaets farver: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}`, hvor en farve skal være.
- Tilføj en `preview.png` for at vise dit sæt i vælgeren. Uden en sådan tegner Omarchy en forhåndsvisning ud fra dine ikoner.

Standardsættet i `/usr/share/omarchy/icons/papercraft/` er et godt sted at starte. For at ændre et enkelt ikon i standardsættet skal du lægge din version i `~/.config/omarchy/icons/papercraft/`.

### Opstart og login

Skærmen, der beder om din adgangskode til drevet, når computeren starter, og loginskærmen følger også temaet. Hver gang du skifter tema, får de dets baggrunds-, tekst-, accent- og røde farver og dets eget billede i stedet for Omarchy-logoet, hvis det har et, så der ikke er et separat oplåsningsdesign at vælge. Et tema kan også have et billede til nedlukningsskærmen. På Apple Silicon Macs beholder skærmen til adgangskode til drevet Omarchys standardudseende, uanset temaet.

![Skærmen til adgangskode til drevet i tre temaer, hver med Omarchy-logoet og adgangskodefeltet i det pågældende temas farver](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
