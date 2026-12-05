# Tēmas

Omarchy ir iekļautas divdesmit trīs skaistas tēmas. Tās varat izvēlēties Omarchy Menu, izmantojot _Appearance > Theme_ (`Super + Space`), vai pāriet tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma noformē darbvirsmu, termināli, neovim, aktivitāšu ekrānu (btop), jūsu pārlūkprogrammu (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, OSD un bloķēšanas ekrānu. (Obsidian gadījumā Omarchy tēma jums manuāli jāizvēlas lietotnē, izmantojot _Appearance > Themes_). 

Tēmām ir fona attēlu kopa, no kuras varat izvēlēties ar `Super + Ctrl + W`.

Vēl vairāk tēmu atradīsiet [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidojiet savu tēmu](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### Lietotņu ikonas

Lietotņu palaidējā un dokā ikonas ir uzzīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar to. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas sadaļā _Appearance > Icons_, izmantojot katras kopas priekšskatījumus, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējums: viss, kas ir instalēts, uzzīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai piešķīris tās veidotājs.

Citas personas izveidotu ikonu kopu varat instalēt ar _Install > Style > Icons_ (vai `omarchy icons install <git url>`) un atkal to noņemt sadaļā _Remove > Icons_. _Update > Extra Icons_ izgūst jaunāko jūsu instalēto kopu versiju.

Lai izveidotu savu, ievietojiet savas ikonas mapē `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu atbilstoši lietotnes `.desktop` faila `Icon=` rindai. Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir. Fails, kas beidzas ar `.svg.tpl`, tiek uzzīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`. Labi sākt ir no noklusējuma kopas mapē `/usr/share/omarchy/icons/papercraft/`. Pievienojiet `preview.png`, lai rādītu savu kopu atlasītājā; bez tā Omarchy uzzīmē priekšskatījumu no jūsu ikonām. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora palaišanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdzat tēmas, tie iegūst tās fona, teksta, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.
