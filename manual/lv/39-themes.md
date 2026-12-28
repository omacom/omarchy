# Tēmas

Tēma vienlaikus nosaka visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit trīs skaistas tēmas. Tās var izvēlēties, izmantojot _Izskats > Tēma > Izvēlēties_ Omarchy izvēlnē (`Super + Space`), vai pāriet tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma veido darbvirsmas, termināļa, Neovim, Activity Monitor (btop), jūsu pārlūka (Chrome, Chromium, Edge vai Brave) un visas Omarchy čaulas noformējumu: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma manuāli jāizvēlas, izmantojot _Izskats > Tēmas_ lietotnē.

Tēmām ir fona attēlu kopa, starp kuriem varat izvēlēties ar `Super + Ctrl + W`. Skatiet [fonus](40-backgrounds.md), lai pievienotu savus.

Vēl vairāk tēmu varat atrast [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori > Izvēlēties_, lai priekšskatītu kopas pašreizējās krāsās. **Kite**, noklusējuma variants, ir ar salocītu rādītāju un griezošos gredzenu. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgais variants: ķīlis bez astes, taisnas malas un asi stūri viscaur, kā arī bloku gredzens gaidīšanai. Visi trīs seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Kursora tēmas, ko instalējat pats, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Izskats > Kursori > Instalēt_ vai ar `omarchy cursors install <git-url>`. Lai noņemtu kādu, izmantojiet _Izskats > Kursori > Noņemt_ vai `omarchy cursors remove <name>`. Aktīvās kopas noņemšana atgriež Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaišanas programmas. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas laikā. Terminālis, kas jau bija atvērts, var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Lietotņu palaišanas programmā un dokā ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās tai līdzi. Tās nāk no ikonu kopas, kuru izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas > Izvēlēties_, no katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma variants: viss, kas nāk instalēts, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ zīmē tās pašas lietotnes kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ rāda katru lietotni ar ikonu, ko tai piešķīris tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Varat instalēt kāda cita veidotu ikonu kopu sadaļā _Izskats > Ikonas > Instalēt_ (vai ar `omarchy icons install <git url>`) un noņemt to atkal sadaļā _Izskats > Ikonas > Noņemt_. _Izskats > Ikonas > Atjaunināt_ iegūst jaunāko versiju kopām, kuras esat instalējis.

Lai izveidotu savu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaišanas ieraksta) rindiņas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}` vietā, kur jābūt krāsai.
- Pievienojiet `preview.png`, lai rādītu savu kopu atlasītājā. Bez tā Omarchy zīmē priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdzat tēmas, tie iegūst tās fonu, tekstu, akcenta un sarkanās krāsas, kā arī tās pašas attēlu Omarchy logotipa vietā, ja tai tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Tēmai var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
