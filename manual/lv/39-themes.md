# Tēmas

Tēma uzreiz iestata visas sistēmas krāsas un fonu. Omarchy ir trīsdesmit skaistu tēmu. Starp tām varat izvēlēties, izmantojot _Izskats > Tēma > Izvēlēties_ Omarchy izvēlnē (`Super + Space`), vai pāriet tieši uz tēmu izvēli ar `Super + Ctrl + T`.

Katras tēma noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma ir jāizvēlas manuāli, izmantojot lietotnē _Izskats > Tēmas_.

Tēmām ir fonu attēlu kopa, starp kuriem varat izvēlēties ar `Super + Ctrl + W`. Skatiet [fonus](40-backgrounds.md), lai pievienotu savus.

_Vintage Machines_ ir atsevišķa karte gandrīz beigās. Nospiediet `Enter`, lai to atvērtu un izvēlētos no _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ un _Omac OS X_, kas visu darbvirsmu pārvērš par citu datoru ar savām ikonām, rādītājiem, virsrakstjoslām, joslu, ekrānsaudzētāju un bloķēšanas ekrānu. `Escape` atgriežas atpakaļ.

Pēdējā karte _More themes_ atver kopienas izveidotās tēmas vietnē [themes.omarchy.org](https://themes.omarchy.org). Rakstiet, lai meklētu, un nospiediet `Enter`, lai instalētu izvēlēto un pārslēgtos uz to. _Izskats > Tēma > Atjaunināt_ iegūst to jaunākās versijas. Varat arī [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas jūsu pašreizējās krāsās. **Kite**, noklusējuma, ir salocīts rādītājs un griezošs gredzens. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgais: ķīlis bez astes, taisnas malas un asi stūri viscaur, un bloku gredzens gaidīšanai. Visi trīs seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Paša instalētās kursoru tēmas, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā izvēlē ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija, izmantojot _Izskats > Kursori > Instalēt_ vai `omarchy cursors install <git-url>`. Lai noņemtu kādu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Noņemot aktīvo kopu, atgriežas Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logs joprojām rāda iepriekšējo rādītāju, aizveriet lietotni un atveriet to no jauna no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas laikā. Jau atvērts terminālis var nodot iepriekšējo izvēli saviem apakšprocesiem.

### Lietotņu ikonas

Lietotņu palaidējā un dokā ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar to. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas, izmantojot _Izskats > Ikonas > Izvēlēties_, no katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma: viss, kas ir instalēts, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu varat instalēt ar _Izskats > Ikonas > Instalēt_ (vai `omarchy icons install <git url>`) un atkal noņemt, izmantojot _Izskats > Ikonas > Noņemt_. _Izskats > Ikonas > Atjaunināt_ iegūst jūsu instalēto kopu jaunāko versiju.

Lai izveidotu savu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindiņas `Icon=`:

- Fails ar paplašinājumu `.svg` tiek rādīts tāds, kāds tas ir.
- Fails ar paplašinājumu `.svg.tpl` tiek zīmēts tēmas krāsās: rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}` vietā, kur jābūt krāsai.
- Pievienojiet `preview.png`, lai rādītu savu kopu izvēlē. Bez tā Omarchy zīmē priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdzat tēmas, tie iegūst tās fonu, teksta, akcenta un sarkanās krāsas, kā arī tās pašas attēlu Omarchy logotipa vietā, ja tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Tēmai var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
