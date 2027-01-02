# Tēmas

Tēma vienlaikus nosaka visas sistēmas krāsas un fonu. Omarchy komplektā ir trīsdesmit skaistas tēmas. Tās var izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Izskats > Tēma > Izvēlēties_ vai tieši atvērt tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian lietotnē Omarchy tēma jāizvēlas manuāli sadaļā _Izskats > Tēmas_.

Katrai tēmai ir fona attēlu kopa, starp kuriem var izvēlēties ar `Super + Ctrl + W`. Skatiet [fonus](40-backgrounds.md), lai pievienotu savus.

_Vintage Machines_ ir atsevišķa kartīte gandrīz pašās beigās. Nospiediet `Enter`, lai to atvērtu un izvēlētos _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ un _Omarchy XP_, kas visu darbvirsmu pārvērš citā datorā ar savām ikonām, rādītājiem, virsrakstjoslām, joslu, ekrānsaudzētāju un bloķēšanas ekrānu. `Escape` atgriež atpakaļ.

Pēdējā kartīte _More themes_ atver kopienas veidotās tēmas vietnē [themes.omarchy.org](https://themes.omarchy.org). Rakstiet, lai meklētu, un nospiediet `Enter`, lai instalētu izvēlēto tēmu un pārslēgtos uz to. _Izskats > Tēma > Atjaunināt_ iegūst to jaunākās versijas. Varat arī [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas pašreizējās krāsās. **Kite**, noklusējuma kopa, ir ar salocītu rādītāju un rotējošu gredzenu. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgā kopa: bezastes ķīlis, taisnas malas un asi stūri viscaur, kā arī bloku gredzens gaidīšanai. Visas trīs seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Paša instalētās kursora tēmas — no pakotnes vai mapē `~/.local/share/icons` — tiek rādītas tajā pašā atlasītājā ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Izskats > Kursori > Instalēt_ vai ar `omarchy cursors install <git-url>`. Lai kādu noņemtu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Aktīvās kopas noņemšana atjauno Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaišanas programmas. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas brīdī. Jau atvērts terminālis var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Lietotņu palaišanas programmā un dokā ikonas ir uzzīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar tēmu. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas > Izvēlēties_, pēc katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma kopa: viss, kas nāk instalēts, uzzīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Cutout_ tās zīmē kā treknas, ar roku grieztas apdrukas ar papīra malu. Tā ir kopa, kas nāk komplektā ar _Bound_.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu var instalēt ar _Izskats > Ikonas > Instalēt_ (vai `omarchy icons install <git url>`), un noņemt to sadaļā _Izskats > Ikonas > Noņemt_. _Izskats > Ikonas > Atjaunināt_ iegūst jūsu instalēto kopu jaunākās versijas.

Lai izveidotu savu kopu, lieciet ikonas mapē `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tā palaišanas ieraksta) rindas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopa tiktu rādīta atlasītājā. Ja tāda nav, Omarchy uzzīmē priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, lieciet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Ikreiz, kad maināt tēmas, tie iegūst tās fonu, teksta, akcenta un sarkanās krāsas, kā arī tās pašas attēlu Omarchy logotipa vietā, ja tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Tēmai var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

![Diska paroles ekrāns trīs tēmās, katrā Omarchy logotips un paroles lauks attiecīgās tēmas krāsās](images/themes-login.webp)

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
