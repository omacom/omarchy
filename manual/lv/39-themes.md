# Tēmas

Tēma vienlaikus iestata visas sistēmas krāsas un fonu. Omarchy ir divdesmit trīs skaistas tēmas. Tās var izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Izskats > Tēma_ vai doties tieši uz tēmu izvēlni ar `Super + Ctrl + T`.

Katra tēma veido darbvirsmas, termināļa, Neovim, Activity Monitor (btop), pārlūka (Chrome, Chromium, Edge vai Brave) un visas Omarchy čaulas izskatu: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma lietotnē jāizvēlas manuāli sadaļā _Izskats > Tēmas_.

Tēmām ir fonu attēlu kopa, starp kuriem var izvēlēties ar `Super + Ctrl + W`. Skatiet [fonus](40-backgrounds.md), lai pievienotu savus.

Vēl vairāk tēmu atradīsiet [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidojiet savu tēmu](43-making-your-own-theme.md).

### Lietotņu ikonas

Lietotņu palaišanas programmas un doka ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar tēmu. Tās nāk no ikonu kopas, kuru izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas_, pēc katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējums: viss instalētais, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu var instalēt sadaļā _Instalēt > Stils > Ikonas_ (vai ar `omarchy icons install <git url>`), un noņemt to sadaļā _Noņemt > Ikonas_. _Atjaunināt > Papildu ikonas_ iegūst jaunāko instalēto kopu versiju.

Lai izveidotu savu, ievietojiet ikonas `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaišanas ieraksta) rindas `Icon=`:

- Fails ar paplašinājumu `.svg` tiek rādīts tāds, kāds tas ir.
- Fails ar paplašinājumu `.svg.tpl` tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopa tiktu rādīta izvēlnē. Bez tā Omarchy izveido priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa diska paroli, un pieteikšanās ekrāns arī seko tēmai. Ikreiz, kad pārslēdzat tēmas, tie iegūst tās fonu, teksta, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas dizaina, kas jāizvēlas. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

![Diska paroles ekrāns trīs tēmās, katrā ar Omarchy logotipu un paroles lauku attiecīgās tēmas krāsās](images/themes-login.webp)

### Tēmas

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
