# Temaer

Et tema setter fargene og bakgrunnen for hele systemet på én gang. Omarchy leveres med tretti vakre temaer. Du kan velge mellom dem via _Appearance > Theme > Choose_ i Omarchy-menyen (`Super + Space`) eller gå rett til temavelgeren med `Super + Ctrl + T`.

Hvert tema styler skrivebordet, terminalen, Neovim, Activity Monitor (btop), nettleseren din (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallet: topplinjen, menyen, varsler, popup-vinduer for volum og lysstyrke og låseskjermen. For Obsidian må du velge Omarchy-temaet manuelt via _Appearance > Themes_ inne i appen.

Temaer har et sett med bakgrunnsbilder som du kan velge mellom med `Super + Ctrl + W`. Se [bakgrunner](40-backgrounds.md) for å legge til dine egne.

_Vintage Machines_ er et eget kort nær slutten. Trykk `Enter` for å åpne det og velge mellom _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ og _Omac OS X_, som forvandler hele skrivebordet til en annen datamaskin, med sine egne ikoner, pekere, tittellinjer, linje, skjermsparer og låseskjerm. `Escape` går tilbake.

Det siste kortet, _More themes_, åpner temaene laget av fellesskapet på [themes.omarchy.org](https://themes.omarchy.org). Skriv for å søke, og trykk `Enter` for å installere det du har valgt og bytte til det. _Appearance > Theme > Update_ henter de nyeste versjonene deres. Du kan også [lage ditt eget tema](43-making-your-own-theme.md).

### Musemarkører

Åpne _Appearance > Cursors > Choose_ for å forhåndsvise settene i dine nåværende farger. **Kite**, standarden, har en brettet peker og en roterende ring. **Arcade** kombinerer trappeformede kanter og et timeglass i piksler med Arcade-ikonene. **Monolith** er den nøkterne: en kile uten hale, rette kanter og harde hjørner hele veien, og en ring av blokker for venting. Alle tre følger fargene dine når du bytter tema. Velg **Adwaita** for å gå tilbake til standardmarkøren.

Markørtemaer du installerer selv, fra en pakke eller til `~/.local/share/icons`, dukker opp i samme velger med sin egen forhåndsvisning. De beholder sine egne farger.

Du kan også kjøre `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Installer et sett fra et Git-repositorium under _Appearance > Cursors > Install_ eller med `omarchy cursors install <git-url>`. For å fjerne et, bruker du _Appearance > Cursors > Remove_ eller `omarchy cursors remove <name>`. Når du fjerner det aktive settet, kommer Kite tilbake.

Skrivebordspekeren endres umiddelbart. Hvis et vindu fortsatt viser den forrige pekeren, avslutter du appen og åpner den igjen fra appstarteren. Qt-, Electron-, XWayland- og Flatpak-apper kan beholde markøren de lastet ved oppstart. En terminal du allerede hadde åpen, kan sende det forrige valget videre til underprosessene sine.

### Appikoner

Ikonene i appstarteren og dokken tegnes i fargene til temaet ditt, så de endres sammen med det. De kommer fra et ikonsett, som du velger separat fra temaet under _Appearance > Icons > Choose_, fra forhåndsvisninger av hvert sett, på samme måte som du velger et tema:

- _Papercraft_ er standarden: alt som følger med installert, tegnet i én stil. Apper som er kjent for logoen sin, som Chrome, HEY eller YouTube, beholder formen sin og får temaets farger.
- _Arcade_ tegner de samme appene som 8-bit pikselkunst, slik en gammel spillkonsoll ville gjort det.
- _Cutout_ tegner dem som kraftige, håndklipte trykk med en papirkant. Det er settet _Bound_ leveres med.
- _Original_ viser hver app med ikonet skaperen ga den.

#### Installere og lage ikonsett

Du kan installere et ikonsett noen andre har laget med _Appearance > Icons > Install_ (eller `omarchy icons install <git url>`), og fjerne det igjen under _Appearance > Icons > Remove_. _Appearance > Icons > Update_ henter den nyeste versjonen av settene du har installert.

For å lage ditt eget, legger du ikonene dine i `~/.config/omarchy/icons/<name>/`, én fil per app, oppkalt etter `Icon=`-linjen i appens `.desktop`-fil (startoppføringen dens):

- En fil som slutter på `.svg`, vises som den er.
- En fil som slutter på `.svg.tpl`, tegnes i temaets farger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` der en farge skal være.
- Legg til en `preview.png` for å vise settet ditt i velgeren. Uten en slik fil tegner Omarchy en forhåndsvisning fra ikonene dine.

Standardsettet i `/usr/share/omarchy/icons/papercraft/` er et godt sted å starte fra. For å endre ett enkelt ikon i standardsettet, legger du din versjon i `~/.config/omarchy/icons/papercraft/`.

### Oppstart og innlogging

Skjermen som ber om diskpassordet ditt når datamaskinen starter, og innloggingsskjermen, følger også temaet. Hver gang du bytter tema, får de bakgrunnen, teksten, aksentfargen og de røde fargene dets, og dets eget bilde i stedet for Omarchy-logoen hvis det har et, så det finnes ikke noe separat opplåsingsdesign å velge. Et tema kan også ha et bilde for avslutningsskjermen. På Macer med Apple Silicon beholder diskpassordskjermen Omarchys standardutseende uansett tema.

![Passordskjermen for disken i tre temaer, hvert med Omarchy-logoen og passordfeltet i fargene til det temaet](images/themes-login.webp)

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
