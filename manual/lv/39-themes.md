# Tēmas

Tēma nosaka visas sistēmas krāsas un fonu vienlaikus. Omarchy nāk ar divdesmit trim skaistām tēmām. Tās var izvēlēties, izmantojot _Appearance > Theme_ Omarchy izvēlnē (`Super + Space`) vai doties tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma nosaka darbvirsmas, termināļa, Neovim, Activity Monitor (btop), jūsu pārlūka (Chrome, Chromium, Edge vai Brave) un visa Omarchy apvalka izskatu: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus, kā arī bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma lietotnē ir jāizvēlas manuāli sadaļā _Appearance > Themes_.

Tēmām ir fonu attēlu kopa, starp kuriem varat izvēlēties ar `Super + Ctrl + W`. Skatiet [foni](40-backgrounds.md), lai pievienotu savus.

Vēl vairāk tēmu varat atrast [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Appearance > Cursors_, lai priekšskatītu kopas jūsu pašreizējās krāsās. **Kite** ir salocīts rādītājs un griezošs gredzens. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. Abas seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Kursoru tēmas, ko instalējat paši, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Install > Style > Cursors_ vai ar `omarchy cursors install <git-url>`. Lai noņemtu kopu, izmantojiet _Remove > Cursors_ vai `omarchy cursors remove <name>`. Aktīvās kopas noņemšana atjauno Adwaita.

Darbvirsmas rādītājs mainās nekavējoties. Ja logs joprojām rāda iepriekšējo rādītāju, aizveriet un no jauna atveriet lietotni no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas laikā. Terminālis, kas jau bija atvērts, var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Ikonas lietotņu palaidējā un dokā ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar tēmu. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas sadaļā _Appearance > Icons_, izmantojot katras kopas priekšskatījumus, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējums: viss, kas nāk uzinstalēts, ir zīmēts vienā stilā. Lietotnes, kas atpazīstamas pēc to logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un pieņem tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Varat instalēt ikonu kopu, ko veidojis kāds cits, sadaļā _Install > Style > Icons_ (vai ar `omarchy icons install <git url>`) un noņemt to sadaļā _Remove > Icons_. _Update > Extra Icons_ iegūst jaunāko versiju kopām, ko esat instalējuši.

Lai izveidotu savu, ielieciet ikonas mapē `~/.config/omarchy/icons/<name>/` — vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopu rādītu atlasītājā. Ja tāda nav, Omarchy uzzīmē priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ielieciet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad maināt tēmas, tie pieņem tās fonu, tekstu, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas dizaina, ko izvēlēties. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
