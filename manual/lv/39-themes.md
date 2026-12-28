# Tēmas

Tēma vienlaikus iestata visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit astoņas skaistas tēmas. Tās varat izvēlēties sadaļā _Izskats > Tēma > Izvēlēties_ Omarchy izvēlnē (`Super + Space`) vai doties tieši uz tēmu izvēli ar `Super + Ctrl + T`.

Katras tēmas noformējums attiecas uz darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumiem, skaļuma un spilgtuma uznirstošajiem logiem un bloķēšanas ekrānu. Obsidian lietotnē Omarchy tēma jāizvēlas manuāli sadaļā _Izskats > Tēmas_ pašā lietotnē.

Tēmām ir fona attēlu kopa, no kuras varat izvēlēties ar `Super + Ctrl + W`. Par savu attēlu pievienošanu skatiet [foni](40-backgrounds.md).

_Vintage Machines_ ir atsevišķa kartīte teju pašā beigās. Nospiediet `Enter`, lai to atvērtu un izvēlētos kādu no _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ un _Omac OS X_, kas visu darbvirsmu pārvērš par citu datoru ar savām ikonām, rādītājiem, virsrakstjoslām, joslu un ekrānsaudzētāju. `Escape` aizved atpakaļ.

Pēdējā kartīte _More themes_ atver kopienas veidotās tēmas vietnē [themes.omarchy.org](https://themes.omarchy.org). Ierakstiet tekstu, lai meklētu, un nospiediet `Enter`, lai instalētu izvēlēto tēmu un pārslēgtos uz to. _Izskats > Tēma > Atjaunināt_ iegūst to jaunākās versijas. Varat arī [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas pašreizējās krāsās. **Kite**, noklusējuma kopa, ir salocīts rādītājs un rotējošs gredzens. **Arcade** pakāpienveida malas un pikseļu smilšu pulksteni apvieno ar Arcade ikonām. **Monolith** ir atturīgā: bezastes ķīlis, taisnas malas un asi stūri viscaur, kā arī bloku gredzens gaidīšanai. Visas trīs pielāgojas jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Kursoru tēmas, ko instalējat paši, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā izvēlnē ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Izskats > Kursori > Instalēt_ vai ar `omarchy cursors install <git-url>`. Lai kādu noņemtu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Aktīvās kopas noņemšana atgriež Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja kādā logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaišanas programmas. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja palaišanas laikā. Terminālis, kas jums jau bija atvērts, var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Ikonas lietotņu palaišanas programmā un dokā ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās kopā ar to. Tās nāk no ikonu kopas, kuru izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas > Izvēlēties_, izmantojot katras kopas priekšskatījumus, tieši tāpat, kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma kopa: viss, kas nāk instalēts, uzzīmēts vienā stilā. Lietotnes, kuras pazīstamas pēc to logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai piešķīris tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu varat instalēt sadaļā _Izskats > Ikonas > Instalēt_ (vai ar `omarchy icons install <git url>`) un noņemt to sadaļā _Izskats > Ikonas > Noņemt_. _Izskats > Ikonas > Atjaunināt_ iegūst jaunāko versiju kopām, kuras esat instalējuši.

Lai izveidotu savu kopu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosaucot to pēc lietotnes `.desktop` faila (tās palaišanas ieraksta) rindas `Icon=`:

- Fails, kura nosaukums beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kura nosaukums beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopa tiktu rādīta izvēlnē. Ja tāda nav, Omarchy izveido priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora palaišanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad maināt tēmu, tie pārņem tās fonu, teksta, akcenta un sarkano krāsu, kā arī tās pašas attēlu Omarchy logotipa vietā, ja tai tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, kas jāizvēlas. Tēmai var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
