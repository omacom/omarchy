# Tēmas

Tēma vienlaikus nosaka visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit trīs skaistas tēmas. Tās varat izvēlēties sadaļā _Izskats > Tēma_ Omarchy izvēlnē (`Super + Space`) vai doties tieši uz tēmu atlasītāju, izmantojot `Super + Ctrl + T`.

Katra tēma noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Lietotnē Obsidian Omarchy tēma ir jāizvēlas manuāli sadaļā _Izskats > Tēmas_ pašā lietotnē.

Tēmām ir fonu attēlu kopa, no kuras varat izvēlēties, izmantojot `Super + Ctrl + W`. Skatiet [fonus](40-backgrounds.md), lai pievienotu savus.

Vēl vairāk tēmu varat atrast [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidot savu tēmu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Izskats > Kursori_, lai priekšskatītu kopas savās pašreizējās krāsās. **Kite**, noklusējuma kopa, ir ar salocītu rādītāju un griezošos gredzenu. **Arcade** apvieno pakāpienveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. Abas seko jūsu krāsām, kad maināt tēmas. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Kursoru tēmas, ko instalējat pats, no pakotnes vai mapē `~/.local/share/icons`, parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tās saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija sadaļā _Instalēt > Stils > Kursori_ vai ar `omarchy cursors install <git-url>`. Lai kādu noņemtu, izmantojiet _Noņemt > Kursori_ vai `omarchy cursors remove <name>`. Noņemot aktīvo kopu, atgriežas Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas brīdī. Terminālis, kas jau bija atvērts, var nodot iepriekšējo izvēli saviem apakšprocesiem.

### Lietotņu ikonas

Ikonas lietotņu palaidējā un dokā tiek zīmētas jūsu tēmas krāsās, tāpēc tās mainās kopā ar to. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas_, no katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējums: viss, kas ir instalēts, uzzīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un pieņem tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Varat instalēt kāda cita veidotu ikonu kopu sadaļā _Instalēt > Stils > Ikonas_ (vai ar `omarchy icons install <git url>`) un noņemt to atkal sadaļā _Noņemt > Ikonas_. _Atjaunināt > Papildu ikonas_ iegūst jaunāko versiju kopām, ko esat instalējis.

Lai izveidotu savu, ielieciet savas ikonas mapē `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai rādītu savu kopu atlasītājā. Ja tāda nav, Omarchy uzzīmē priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ielieciet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdzat tēmas, tie pārņem tās fona, teksta, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas dizaina, kas būtu jāizvēlas. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
