# Temaer

Et tema angir fargene og bakgrunnen for hele systemet på én gang. Omarchy leveres med tretti vakre temaer. Du kan velge mellom dem via _Utseende > Tema > Velg_ i Omarchy-menyen (`Super + Space`) eller hoppe direkte til temavelgeren med `Super + Ctrl + T`.

Hvert tema setter stil på skrivebordet, terminalen, Neovim, Activity Monitor (btop), nettleseren din (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallet: topplinjen, menyen, varslene, popup-vinduene for volum og lysstyrke og låseskjermen. I Obsidian må du velge Omarchy-temaet manuelt via _Utseende > Temaer_ inne i appen.

Temaer har et sett med bakgrunnsbilder som du kan velge mellom med `Super + Ctrl + W`. Se [bakgrunner](40-backgrounds.md) for hvordan du legger til dine egne.

_Vintage Machines_ er et eget kort nær slutten. Trykk `Enter` for å åpne det og velg mellom _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ og _Omarchy XP_, som forvandler hele skrivebordet til en annen datamaskin, med egne ikoner, pekere, tittellinjer, linje, skjermsparer og låseskjerm. `Escape` går tilbake.

Det siste kortet, _More themes_, åpner temaene laget av fellesskapet på [themes.omarchy.org](https://themes.omarchy.org). Skriv for å søke, og trykk `Enter` for å installere det du har valgt og bytte til det. _Utseende > Tema > Oppdater_ henter de nyeste versjonene deres. Du kan også [lage ditt eget tema](43-making-your-own-theme.md).

### Muspekere

Åpne _Utseende > Musepekere > Velg_ for å forhåndsvise settene i dine nåværende farger. **Kite**, standarden, har en foldet peker og en roterende ring. **Arcade** kombinerer trappeformede kanter og et piksel-timeglass med Arcade-ikonene. **Monolith** er den nøkterne: en haleløs kile, rette kanter og skarpe hjørner hele veien, og en ring av blokker for venting. Alle tre følger fargene dine når du bytter tema. Velg **Adwaita** for å gå tilbake til standardpekeren.

Pekertemaer du installerer selv, fra en pakke eller i `~/.local/share/icons`, dukker opp i samme velger med sin egen forhåndsvisning. De beholder sine egne farger.

Du kan også kjøre `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Installer et sett fra et Git-repositorium under _Utseende > Musepekere > Installer_ eller med `omarchy cursors install <git-url>`. For å fjerne et, bruker du _Utseende > Musepekere > Fjern_ eller `omarchy cursors remove <name>`. Hvis du fjerner det aktive settet, kommer Kite tilbake.

Skrivebordspekeren endres umiddelbart. Hvis et vindu fortsatt viser den forrige pekeren, avslutter du appen og åpner den igjen fra startprogrammet. Qt-, Electron-, XWayland- og Flatpak-apper kan beholde pekeren de lastet ved oppstart. En terminal du allerede hadde åpen, kan sende det forrige valget videre til barneprosessene sine.

### App-ikoner

Ikonene i app-startprogrammet og dokken tegnes i fargene til temaet ditt, så de endres sammen med det. De kommer fra et ikonsett, som du velger uavhengig av temaet under _Utseende > Ikoner > Velg_, fra forhåndsvisninger av hvert sett, på samme måte som du velger et tema:

- _Papercraft_ er standarden: alt som leveres installert, tegnet i én stil. Apper som er kjent for logoen sin, som Chrome, HEY eller YouTube, beholder formen sin og får temaets farger.
- _Arcade_ tegner de samme appene som 8-bit pikselkunst, slik en gammel spillkonsoll ville gjort det.
- _Cutout_ tegner dem som kraftige, håndklippede trykk med papirkant. Det er settet _Bound_ leveres med.
- _Original_ viser hver app med ikonet skaperen ga den.

#### Installere og lage ikonsett

Du kan installere et ikonsett noen andre har laget med _Utseende > Ikoner > Installer_ (eller `omarchy icons install <git url>`), og fjerne det igjen under _Utseende > Ikoner > Fjern_. _Utseende > Ikoner > Oppdater_ henter den nyeste versjonen av settene du har installert.

For å lage ditt eget legger du ikonene dine i `~/.config/omarchy/icons/<name>/`, én fil per app, oppkalt etter `Icon=`-linjen i appens `.desktop`-fil (oppføringen dens i startprogrammet):

- En fil som slutter på `.svg`, vises som den er.
- En fil som slutter på `.svg.tpl`, tegnes i temaets farger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` der en farge skal være.
- Legg til en `preview.png` for å vise settet ditt i velgeren. Uten en slik fil tegner Omarchy en forhåndsvisning fra ikonene dine.

Standardsettet i `/usr/share/omarchy/icons/papercraft/` er et godt sted å starte fra. For å endre ett enkelt ikon i standardsettet legger du din versjon i `~/.config/omarchy/icons/papercraft/`.

### Oppstart og innlogging

Skjermen som ber om diskpassordet ditt når datamaskinen starter, og innloggingsskjermen, følger også temaet. Hver gang du bytter tema, får de bakgrunnen, teksten, aksent- og rødfargene dets, og dets eget bilde i stedet for Omarchy-logoen hvis det har ett, så det finnes ikke noe eget opplåsingsdesign å velge. Et tema kan også ha et bilde for avslutningsskjermen. På Macer med Apple Silicon beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

![Skjermen for diskpassord i tre temaer, hvert med Omarchy-logoen og passordfeltet i det temaets farger](images/themes-login.webp)

### Temaene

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
