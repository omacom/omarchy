# Tēmas

Tēma vienā piegājienā iestata visas sistēmas krāsas un fonu. Omarchy ir divdesmit trīs skaistas tēmas. Tās var atlasīt Omarchy izvēlnē (`Super + Space`), izmantojot _Appearance > Theme > Choose_, vai pāriet tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūkprogrammu (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma ir jāatlasa manuāli pašā lietotnē, izmantojot _Appearance > Themes_.

Tēmām ir fonu kopa, starp kuriem var izvēlēties ar `Super + Ctrl + W`. Kā pievienot savus, skatiet [fonos](40-backgrounds.md).

Vēl vairāk tēmu atradīsiet [papildu tēmu lapā](https://omarchy.org/themes/) un varat pat [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Appearance > Cursors > Choose_, lai priekšskatītu kopas jūsu pašreizējās krāsās. **Kite**, noklusētā kopa, ir ar salocītu rādītāju un rotējošu gredzenu. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgā: bezastes ķīlis, taisnas malas un asi stūri viscaur, bet gaidīšanai — bloku gredzens. Visas trīs seko jūsu krāsām, kad maināt tēmas. Atlasiet **Adwaita**, lai atgrieztos pie standarta kursora.

Kursoru tēmas, ko instalējat pats — no pakotnes vai `~/.local/share/icons` —, parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tām paliek pašām savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija, izmantojot _Appearance > Cursors > Install_, vai ar `omarchy cursors install <git-url>`. Lai kopu noņemtu, izmantojiet _Appearance > Cursors > Remove_ vai `omarchy cursors remove <name>`. Noņemot aktīvo kopu, atgriežas Kite.

Darbvirsmas rādītājs mainās uzreiz. Ja kādā logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var paturēt kursoru, ko tās ielādēja startēšanas laikā. Jau atvērts terminālis var nodot iepriekšējo izvēli saviem bērnprocesiem.

### Lietotņu ikonas

Lietotņu palaidējā un dokā redzamās ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās tai līdzi. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas, izmantojot _Appearance > Icons > Choose_, no katras kopas priekšskatījumiem tāpat, kā izvēlaties tēmu:

- _Papercraft_ ir noklusētā kopa: viss, kas ir instalēts, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un izveide

Cita izveidotu ikonu kopu varat instalēt ar _Appearance > Icons > Install_ (vai `omarchy icons install <git url>`) un noņemt ar _Appearance > Icons > Remove_. _Appearance > Icons > Update_ ielādē instalēto kopu jaunāko versiju.

Lai izveidotu savu, lieciet savas ikonas `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu atbilstoši lietotnes `.desktop` faila (tās palaidēja ieraksta) rindai `Icon=`:

- Fails, kura nosaukums beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kura nosaukums beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, ierakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopa tiktu rādīta atlasītājā. Bez tā Omarchy izveido priekšskatījumu no jūsu ikonām.

Noklusētā kopa `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusētās kopas ikonu, ielieciet savu versiju `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas, datoram startējoties, paprasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdzat tēmas, tie iegūst tās fonu, teksta, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas noformējuma, kas būtu jāizvēlas. Apple Silicon Mac datoros diska paroles ekrāns neatkarīgi no tēmas saglabā Omarchy noklusēto izskatu.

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
