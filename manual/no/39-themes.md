# Temaer

Et tema setter fargene og bakgrunnen for hele systemet på én gang. Omarchy leveres med tjuetre vakre temaer. Du kan velge mellom dem via _Appearance > Theme_ i Omarchy-menyen (`Super + Space`) eller hoppe rett til temavelgeren med `Super + Ctrl + T`.

Hvert tema setter stilen for skrivebordet, terminalen, Neovim, Activity Monitor (btop), nettleseren din (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallet: topplinjen, menyen, varslene, popup-vinduene for volum og lysstyrke og låseskjermen. For Obsidian må du velge Omarchy-temaet manuelt via _Appearance > Themes_ inne i appen.

Temaer har et sett med bakgrunnsbilder som du kan velge mellom med `Super + Ctrl + W`. Se [bakgrunner](40-backgrounds.md) for å legge til dine egne.

Du finner enda flere temaer på [siden med ekstra temaer](https://omarchy.org/themes/) eller til og med [lage ditt eget tema](43-making-your-own-theme.md).

### Musepekere

Åpne _Appearance > Cursors_ for å forhåndsvise settene i dine nåværende farger. **Kite** har en brettet peker og en roterende ring. **Arcade** kombinerer trappeformede kanter og et piksel-timeglass med Arcade-ikonene. Begge følger fargene dine når du bytter tema. Velg **Adwaita** for å gå tilbake til standardpekeren.

Markørtemaer du installerer selv, fra en pakke eller til `~/.local/share/icons`, dukker opp i samme velger med sin egen forhåndsvisning. De beholder sine egne farger.

Du kan også kjøre `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Installer et sett fra et Git-repositorium under _Install > Style > Cursors_ eller med `omarchy cursors install <git-url>`. For å fjerne et bruker du _Remove > Cursors_ eller `omarchy cursors remove <name>`. Hvis du fjerner det aktive settet, kommer Adwaita tilbake.

Skrivebordspekeren endres umiddelbart. Hvis et vindu fortsatt viser den forrige pekeren, avslutter du appen og åpner den på nytt fra startprogrammet. Qt-, Electron-, XWayland- og Flatpak-apper kan beholde markøren de lastet inn ved oppstart. En terminal du allerede hadde åpen, kan sende det forrige valget videre til underprosessene sine.

### Appikoner

Ikonene i appstarteren og dokken tegnes i fargene til temaet ditt, så de endres sammen med det. De kommer fra et ikonsett, som du velger separat fra temaet under _Appearance > Icons_, fra forhåndsvisninger av hvert sett, på samme måte som du velger et tema:

- _Papercraft_ er standarden: alt som leveres installert, tegnet i én stil. Apper som er kjent for logoen sin, som Chrome, HEY eller YouTube, beholder formen sin og får fargene til temaet.
- _Arcade_ tegner de samme appene som 8-bit pikselkunst, slik en gammel spillkonsoll ville gjort.
- _Original_ viser hver app med ikonet skaperen ga den.

#### Installere og lage ikonsett

Du kan installere et ikonsett noen andre har laget med _Install > Style > Icons_ (eller `omarchy icons install <git url>`), og fjerne det igjen under _Remove > Icons_. _Update > Extra Icons_ henter den nyeste versjonen av settene du har installert.

For å lage ditt eget legger du ikonene dine i `~/.config/omarchy/icons/<name>/`, én fil per app, oppkalt etter `Icon=`-linjen i appens `.desktop`-fil (oppføringen dens i startprogrammet):

- En fil som slutter på `.svg`, vises som den er.
- En fil som slutter på `.svg.tpl`, tegnes i fargene til temaet: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` der en farge skal være.
- Legg til en `preview.png` for å vise settet ditt i velgeren. Uten en slik tegner Omarchy en forhåndsvisning fra ikonene dine.

Standardsettet i `/usr/share/omarchy/icons/papercraft/` er et godt sted å starte fra. For å endre ett enkelt ikon i standardsettet legger du din versjon i `~/.config/omarchy/icons/papercraft/`.

### Oppstart og innlogging

Skjermen som ber om diskpassordet ditt når datamaskinen starter, og innloggingsskjermen, følger også temaet. Hver gang du bytter tema, får de bakgrunnen, teksten, aksentfargen og de røde fargene fra temaet, så det finnes ikke noe separat opplåsingsdesign å velge. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

![Skjermen for diskpassord i tre temaer, hver med Omarchy-logoen og passordfeltet i fargene til det temaet](images/themes-login.webp)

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
