# Tēmas

Tēma vienlaikus iestata visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit trīs skaistas tēmas. Tās varat izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Izskats > Tēma > Izvēlēties_ vai doties tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Lietotnē Obsidian Omarchy tēma jāatlasa manuāli pašā lietotnē sadaļā _Izskats > Tēmas_.

Tēmām ir fonu attēlu kopa, no kuras varat izvēlēties ar `Super + Ctrl + W`. Lai pievienotu savus fonus, skatiet sadaļu [foni](40-backgrounds.md).

Vēl vairāk tēmu atradīsiet [papildu tēmu lapā](https://omarchy.org/themes/) vai pat varat [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas jūsu pašreizējās krāsās. **Kite**, noklusējuma kopa, ir ar salocītu rādītāju un rotējošu gredzenu. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. Abas kopas seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Pašu instalētās kursoru tēmas, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tām saglabājas savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Izskats > Kursori > Instalēt_ vai ar `omarchy cursors install <git-url>`. Lai noņemtu kopu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Aktīvās kopas noņemšana atgriezīs Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logs joprojām rāda iepriekšējo rādītāju, aizveriet lietotni un atveriet to no jauna no palaišanas programmas. Qt, Electron, XWayland un Flatpak lietotnes var paturēt kursoru, ko tās ielādēja startēšanas laikā. Jau atvērts terminālis var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Lietotņu palaišanas programmā un dokā ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar tēmu. Tās nāk no ikonu kopas, kuru izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas > Izvēlēties_, pēc katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma kopa: viss, kas ir instalēts, zīmēts vienā stilā. Lietotnes, ko pazīst pēc to logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu varat instalēt ar _Izskats > Ikonas > Instalēt_ (vai `omarchy icons install <git url>`) un noņemt sadaļā _Izskats > Ikonas > Noņemt_. Sadaļa _Izskats > Ikonas > Atjaunināt_ iegūst jūsu instalēto kopu jaunāko versiju.

Lai izveidotu savu kopu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/` — vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaišanas ieraksta) rindas `Icon=`:

- Fails ar paplašinājumu `.svg` tiek rādīts tāds, kāds tas ir.
- Fails ar paplašinājumu `.svg.tpl` tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet failu `preview.png`, lai jūsu kopu rādītu atlasītājā. Ja tāda nav, Omarchy izveidos priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, ar ko sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Ikreiz, kad pārslēdzat tēmas, tie iegūst tās fonu, tekstu, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
