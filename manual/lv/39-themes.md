# Motīvi

Motīvs vienlaikus iestata visas sistēmas krāsas un fonu. Omarchy ir divdesmit astoņi skaisti motīvi. Tos varat izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Izskats > Motīvs > Izvēlēties_ vai doties tieši uz motīvu izvēli ar `Super + Ctrl + T`.

Katrs motīvs noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy čaulu: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy motīvs jāizvēlas manuāli lietotnē sadaļā _Izskats > Motīvi_.

Motīviem ir fona attēlu kopa, starp kuriem varat izvēlēties ar `Super + Ctrl + W`. Skatiet [foni](40-backgrounds.md), lai pievienotu savus.

_Vintage Machines_ ir atsevišķa kartīte gandrīz beigās. Nospiediet `Enter`, lai to atvērtu un izvēlētos _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ un _Omac OS X_, kas visu darbvirsmu pārvērš citā datorā ar savām ikonām, rādītājiem, virsrakstjoslām, joslu, ekrānsaudzētāju un bloķēšanas ekrānu. `Escape` atgriež atpakaļ.

Pēdējā kartīte, _Vairāk motīvu_, atver kopienas veidotos motīvus vietnē [themes.omarchy.org](https://themes.omarchy.org). Sāciet rakstīt, lai meklētu, un nospiediet `Enter`, lai instalētu izvēlēto motīvu un pārslēgtos uz to. _Izskats > Motīvs > Atjaunināt_ iegūst to jaunākās versijas. Varat arī [izveidot savu motīvu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas jūsu pašreizējās krāsās. **Kite**, noklusējuma kopa, ir ar salocītu rādītāju un griežošu gredzenu. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgā kopa: ķīlis bez astes, taisnas malas un asi stūri viscaur, kā arī klucīšu gredzens gaidīšanai. Visas trīs kopas seko jūsu krāsām, kad maināt motīvus. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Kursoru motīvi, ko instalējat paši, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā izvēlnē ar savu priekšskatījumu. Tie saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Izskats > Kursori > Instalēt_ vai ar `omarchy cursors install <git-url>`. Lai to noņemtu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Noņemot aktīvo kopu, atgriežas Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaišanas programmas. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas brīdī. Terminālis, kas jau bija atvērts, var nodot iepriekšējo izvēli saviem apakšprocesiem.

### Lietotņu ikonas

Ikonas lietotņu palaidējā un dokā ir zīmētas jūsu motīva krāsās, tāpēc tās mainās kopā ar to. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no motīva sadaļā _Izskats > Ikonas > Izvēlēties_, pēc katras kopas priekšskatījumiem, tāpat kā izvēlaties motīvu:

- _Papercraft_ ir noklusējuma kopa: viss instalētais, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un iegūst motīva krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Citu veidotu ikonu kopu varat instalēt ar _Izskats > Ikonas > Instalēt_ (vai `omarchy icons install <git url>`) un noņemt to sadaļā _Izskats > Ikonas > Noņemt_. _Izskats > Ikonas > Atjaunināt_ iegūst jaunākās instalēto kopu versijas.

Lai izveidotu savu kopu, lieciet ikonas mapē `~/.config/omarchy/icons/<name>/`, pa vienam failam katrai lietotnei, nosaucot to pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindas `Icon=`:

- Fails ar paplašinājumu `.svg` tiek rādīts tāds, kāds tas ir.
- Fails ar paplašinājumu `.svg.tpl` tiek zīmēts motīva krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai rādītu savu kopu izvēlnē. Bez tā Omarchy priekšskatījumu uzzīmē no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, lieciet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa diska paroli, un pieteikšanās ekrāns arī seko motīvam. Katru reizi, kad pārslēdzat motīvus, tie iegūst tā fonu, teksta, akcenta un sarkanās krāsas, kā arī tā paša attēlu Omarchy logotipa vietā, ja tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Motīvam var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

![Diska paroles ekrāns trīs motīvos, katrā ar Omarchy logotipu un paroles lauku attiecīgā motīva krāsās](images/themes-login.webp)

### Motīvi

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
