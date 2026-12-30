# Tēmas

Tēma vienlaikus nosaka visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit deviņas skaistas tēmas. Tās varat izvēlēties Omarchy izvēlnē (`Super + Space`), izmantojot _Izskats > Tēma > Izvēlēties_, vai pāriet tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma veido darbvirsmas, termināļa, Neovim, Activity Monitor (btop), jūsu pārlūka (Chrome, Chromium, Edge vai Brave) un visas Omarchy čaulas izskatu: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma ir manuāli jāizvēlas pašā lietotnē sadaļā _Izskats > Tēmas_.

Tēmām ir fonu attēlu kopa, starp kuriem varat izvēlēties ar `Super + Ctrl + W`. Savu attēlu pievienošanu skatiet sadaļā [foni](40-backgrounds.md).

_Vintage Machines_ ir atsevišķa kartīte gandrīz beigās. Nospiediet `Enter`, lai to atvērtu, un izvēlieties _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ vai _Omac OS X_ — tās pārvērš visu darbvirsmu par citu datoru ar savām ikonām, rādītājiem, virsrakstjoslām, joslu, ekrānsaudzētāju un bloķēšanas ekrānu. `Escape` atgriežas atpakaļ.

Pēdējā kartīte _More themes_ atver kopienas veidotās tēmas vietnē [themes.omarchy.org](https://themes.omarchy.org). Ierakstiet tekstu, lai meklētu, un nospiediet `Enter`, lai instalētu izvēlēto tēmu un pārslēgtos uz to. _Izskats > Tēma > Atjaunināt_ iegūst to jaunākās versijas. Varat arī [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas jūsu pašreizējās krāsās. **Kite**, noklusējuma kursors, ir ar salocītu rādītāju un griežošu gredzenu. **Arcade** apvieno pakāpeniskas malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgais variants: ķīlis bez astes, taisnas malas un asi stūri viscaur, kā arī klucīšu gredzens gaidīšanai. Visi trīs seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Kursora tēmas, ko instalējat paši — no pakotnes vai mapē `~/.local/share/icons` — parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Izskats > Kursori > Instalēt_ vai ar `omarchy cursors install <git-url>`. Lai kādu noņemtu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Aktīvās kopas noņemšana atgriež Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logs joprojām rāda iepriekšējo rādītāju, aizveriet lietotni un atveriet to no jauna no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas brīdī. Jau atvērts terminālis var nodot iepriekšējo izvēli tālāk saviem apakšprocesiem.

### Lietotņu ikonas

Lietotņu palaidējā un dokā ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar to. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas > Izvēlēties_, izmantojot katras kopas priekšskatījumus, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma kopa: viss, kas ir instalēts, ir zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un pieņem tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu grafiku, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās izgatavotājs.

#### Ikonu kopu instalēšana un veidošana

Cita cilvēka izveidotu ikonu kopu varat instalēt ar _Izskats > Ikonas > Instalēt_ (vai `omarchy icons install <git url>`) un noņemt to sadaļā _Izskats > Ikonas > Noņemt_. _Izskats > Ikonas > Atjaunināt_ iegūst jūsu instalēto kopu jaunāko versiju.

Lai izveidotu savu kopu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/` — vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopu rādītu atlasītājā. Bez tā Omarchy izveido priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa diska paroli, un pieteikšanās ekrāns arī seko tēmai. Ikreiz, kad pārslēdzat tēmas, tie pārņem tās fona, teksta, akcenta un sarkano krāsu, kā arī tās pašas attēlu Omarchy logotipa vietā, ja tai tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Tēmai var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
