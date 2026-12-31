# Tēmas

Tēma vienlaikus iestata visas sistēmas krāsas un fonu. Omarchy nāk ar trīsdesmit skaistām tēmām. Tu vari tās izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Appearance > Theme > Choose_ vai pāriet tieši uz tēmu izvēlni, izmantojot `Super + Ctrl + T`.

Katra tēma noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), tavu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma jāizvēlas manuāli pašā lietotnē sadaļā _Appearance > Themes_.

Tēmām ir fona attēlu kopums, no kuriem vari izvēlēties, izmantojot `Super + Ctrl + W`. Skati [fonus](40-backgrounds.md), lai pievienotu savus.

_Vintage Machines_ ir atsevišķa kartīte gandrīz pašās beigās. Nospied `Enter`, lai to atvērtu, un izvēlies starp _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ un _Omac OS X_, kas visu darbvirsmu pārvērš citā datorā, ar savām ikonām, rādītājiem, virsrakstjoslām, joslu, ekrānsaudzētāju un bloķēšanas ekrānu. `Escape` atgriež atpakaļ.

Pēdējā kartīte _More themes_ atver kopienas veidotās tēmas vietnē [themes.omarchy.org](https://themes.omarchy.org). Raksti, lai meklētu, un nospied `Enter`, lai instalētu izvēlēto tēmu un pārslēgtos uz to. _Appearance > Theme > Update_ iegūst to jaunākās versijas. Tu vari arī [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atver _Appearance > Cursors > Choose_, lai priekšskatītu kopumus tavās pašreizējās krāsās. **Kite**, noklusējuma variants, ir salocīts rādītājs un rotējošs gredzens. **Arcade** apvieno pakāpjveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgais: bezastes ķīlis, viscaur taisnas malas un asi stūri, un bloku gredzens gaidīšanai. Visi trīs seko tavām krāsām, kad maini tēmas. Izvēlies **Adwaita**, lai atgrieztos pie standarta kursora.

Kursora tēmas, ko instalē pats, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā izvēlnē ar savu priekšskatījumu. Tās saglabā savas krāsas.

Tu vari arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalē kopumu no Git repozitorija sadaļā _Appearance > Cursors > Install_ vai ar `omarchy cursors install <git-url>`. Lai noņemtu kādu, izmanto _Appearance > Cursors > Remove_ vai `omarchy cursors remove <name>`. Aktīvā kopuma noņemšana atgriež Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logs joprojām rāda iepriekšējo rādītāju, aizver lietotni un atver to no jauna no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas brīdī. Terminālis, ko jau biji atvēris, var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Ikonas lietotņu palaidējā un dokā ir zīmētas tavas tēmas krāsās, tāpēc tās mainās līdz ar to. Tās nāk no ikonu kopuma, ko tu izvēlies atsevišķi no tēmas sadaļā _Appearance > Icons > Choose_, no katra kopuma priekšskatījumiem, tāpat kā izvēlies tēmu:

- _Papercraft_ ir noklusējums: viss, kas nāk instalēts, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un pieņem tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Cutout_ tās zīmē kā treknas ar rokām grieztas izdrukas ar papīra malu. Tas ir kopums, ar ko nāk _Bound_.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopumu instalēšana un veidošana

Cita veidotu ikonu kopumu tu vari instalēt ar _Appearance > Icons > Install_ (vai `omarchy icons install <git url>`), un noņemt to atkal sadaļā _Appearance > Icons > Remove_. _Appearance > Icons > Update_ iegūst tavu instalēto kopumu jaunāko versiju.

Lai izveidotu savu, liec ikonas mapē `~/.config/omarchy/icons/<name>/`, pa vienam failam katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: raksti `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}` tur, kur pienākas krāsai.
- Pievieno `preview.png`, lai tavu kopumu rādītu izvēlnē. Bez tā Omarchy zīmē priekšskatījumu no tavām ikonām.

Noklusējuma kopums mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopuma ikonu, liec savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa tava diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdz tēmas, tie pārņem tās fonu, teksta, akcenta un sarkanās krāsas, kā arī tās pašas attēlu Omarchy logotipa vietā, ja tai tāds ir, tāpēc nav atsevišķa atbloķēšanas noformējuma, ko izvēlēties. Tēmai var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
