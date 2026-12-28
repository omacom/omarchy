# Motīvi

Motīvs vienlaikus nosaka visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit trīs skaisti motīvi. Varat izvēlēties starp tiem, izmantojot _Appearance > Theme > Choose_ Omarchy izvēlnē (`Super + Space`), vai pāriet tieši uz motīvu atlasītāju ar `Super + Ctrl + T`.

Katrs motīvs noformē darbvirsmu, termināli, Neovim, Activity Monitor (btop), jūsu pārlūku (Chrome, Chromium, Edge vai Brave) un visu Omarchy apvalku: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy motīvs jāizvēlas manuāli pašā lietotnē, izmantojot _Appearance > Themes_.

Motīviem ir fona attēlu kopa, starp kuriem varat izvēlēties ar `Super + Ctrl + W`. Informāciju par savu attēlu pievienošanu skatiet sadaļā [foni](40-backgrounds.md).

Pēdējā kartīte _More themes_ atver kopienas veidotos motīvus vietnē [themes.omarchy.org](https://themes.omarchy.org). Sāciet rakstīt, lai meklētu, un nospiediet `Enter`, lai instalētu izvēlēto motīvu un pārslēgtos uz to. _Appearance > Theme > Update_ iegūst to jaunākās versijas. Varat arī [izveidot savu motīvu](43-making-your-own-theme.md).

### Peles kursori

Atveriet _Appearance > Cursors > Choose_, lai priekšskatītu kopas pašreizējās krāsās. **Kite**, noklusējuma kopa, ir ar salocītu rādītāju un griežošu gredzenu. **Arcade** apvieno pakāpjveida malas un pikseļu smilšu pulksteni ar Arcade ikonām. **Monolith** ir atturīgā kopa: bezastes ķīlis, taisnas malas un asi stūri viscaur, kā arī bloku gredzens gaidīšanai. Visas trīs seko jūsu krāsām, kad maināt motīvus. Izvēlieties **Adwaita**, lai atgrieztos pie standarta kursora.

Paša instalēti kursora motīvi — no pakotnes vai mapē `~/.local/share/icons` — parādās tajā pašā atlasītājā ar savu priekšskatījumu. Tie saglabā savas krāsas.

Varat arī palaist `omarchy cursors list`, `omarchy cursors current` un `omarchy cursors set Kite`. Instalējiet kopu no Git repozitorija, izmantojot _Appearance > Cursors > Install_ vai `omarchy cursors install <git-url>`. Lai noņemtu kopu, izmantojiet _Appearance > Cursors > Remove_ vai `omarchy cursors remove <name>`. Noņemot aktīvo kopu, atgriežas Kite.

Darbvirsmas rādītājs mainās nekavējoties. Ja kādā logā joprojām redzams iepriekšējais rādītājs, aizveriet lietotni un atveriet to no jauna no palaidēja. Qt, Electron, XWayland un Flatpak lietotnes var saglabāt kursoru, ko tās ielādēja startēšanas brīdī. Jau atvērts terminālis var nodot iepriekšējo izvēli saviem pakārtotajiem procesiem.

### Lietotņu ikonas

Lietotņu palaidējā un dokā ikonas ir zīmētas jūsu motīva krāsās, tāpēc tās mainās līdz ar to. Tās nāk no ikonu kopas, ko izvēlaties atsevišķi no motīva, izmantojot _Appearance > Icons > Choose_ un katras kopas priekšskatījumus, tieši tāpat, kā izvēlaties motīvu:

- _Papercraft_ ir noklusējums: viss, kas ir instalēts, ir zīmēts vienā stilā. Lietotnes, kas atpazīstamas pēc to logotipa, piemēram, Chrome, HEY vai YouTube, saglabā tā formu un iegūst motīva krāsas.
- _Arcade_ tās pašas lietotnes attēlo kā 8 bitu pikseļu mākslu, kā to darītu sena spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai piešķīris tās veidotājs.

#### Ikonu kopu instalēšana un izveide

Cita veidotu ikonu kopu varat instalēt ar _Appearance > Icons > Install_ (vai `omarchy icons install <git url>`) un noņemt to, izmantojot _Appearance > Icons > Remove_. _Appearance > Icons > Update_ iegūst jūsu instalēto kopu jaunāko versiju.

Lai izveidotu savu kopu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/` — vienu failu katrai lietotnei, nosauktu atbilstoši lietotnes `.desktop` faila (tās palaidēja ieraksta) rindai `Icon=`:

- Fails ar paplašinājumu `.svg` tiek rādīts tāds, kāds tas ir.
- Fails ar paplašinājumu `.svg.tpl` tiek zīmēts motīva krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet failu `preview.png`, lai jūsu kopa tiktu rādīta atlasītājā. Bez tā Omarchy izveido priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa diska paroli, un pieteikšanās ekrāns arī seko motīvam. Katru reizi, kad pārslēdzat motīvus, tie iegūst tā fona, teksta, akcenta un sarkanās krāsas, kā arī tā paša attēlu Omarchy logotipa vietā, ja tāds ir, tāpēc nav atsevišķi jāizvēlas atbloķēšanas noformējums. Motīvam var būt arī attēls izslēgšanas ekrānam. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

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
