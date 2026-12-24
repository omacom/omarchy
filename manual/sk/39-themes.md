# Motívy

Motív nastavuje farby a pozadie celého systému naraz. Omarchy prichádza s dvadsiatimi tromi krásnymi motívmi. Môžete si medzi nimi vybrať cez _Vzhľad > Motív_ v menu Omarchy (`Super + Space`) alebo prejsť priamo do výberu motívu pomocou `Super + Ctrl + T`.

Každý motív upravuje štýl plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého prostredia Omarchy: horného panela, menu, oznámení, vyskakovacích okien hlasitosti a jasu a zamykacej obrazovky. V prípade Obsidian musíte motív Omarchy vybrať manuálne cez _Vzhľad > Motívy_ vnútri aplikácie.

Motívy majú sadu obrázkov pozadia, medzi ktorými môžete vyberať pomocou `Super + Ctrl + W`. Pozrite si [pozadia](40-backgrounds.md), kde sa dozviete, ako pridať vlastné.

Ešte viac motívov nájdete na [stránke s ďalšími motívmi](https://omarchy.org/themes/) alebo si dokonca [vytvorte vlastný motív](43-making-your-own-theme.md).

### Kurzory myši

Otvorte _Vzhľad > Kurzory_, aby ste si prezreli sady vo svojich aktuálnych farbách. **Kite** má skladaný ukazovateľ a točiaci sa krúžok. **Arcade** spája stupňovité okraje a pixelové presýpacie hodiny s ikonami Arcade. Obidva nasledujú vaše farby, keď zmeníte motívy. Vyberte **Adwaita**, ak sa chcete vrátiť k štandardnému kurzoru.

Témy kurzorov, ktoré si nainštalujete sami, z balíka alebo do `~/.local/share/icons`, sa zobrazia v tom istom výbere s vlastnou ukážkou. Zachovávajú si vlastné farby.

Môžete tiež spustiť `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z Git repozitára nainštalujete pod _Inštalovať > Štýl > Kurzory_ alebo pomocou `omarchy cursors install <git-url>`. Ak ju chcete odstrániť, použite _Odstrániť > Kurzory_ alebo `omarchy cursors remove <name>`. Odstránením aktívnej sady sa vráti Adwaita.

Ukazovateľ na ploche sa zmení okamžite. Ak okno stále zobrazuje predchádzajúci ukazovateľ, ukončite aplikáciu a znova ju otvorte zo spúšťača. Aplikácie Qt, Electron, XWayland a Flatpak si môžu ponechať kurzor, ktorý načítali pri spustení. Terminál, ktorý už máte otvorený, môže predchádzajúcu voľbu odovzdať svojim dcérskym procesom.

### Ikony aplikácií

Ikony v spúšťači aplikácií a docku sú vykreslené vo farbách vášho motívu, takže sa menia spolu s ním. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od motívu pod _Vzhľad > Ikony_, z ukážok každej sady, rovnakým spôsobom, ako si vyberáte motív:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, vykreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovávajú svoj tvar a preberajú farby motívu.
- _Arcade_ vykresľuje tie isté aplikácie ako 8-bit pixel art, ako by to robila stará herná konzola.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať pomocou _Inštalovať > Štýl > Ikony_ (alebo `omarchy icons install <git url>`) a znova ju odstrániť pod _Odstrániť > Ikony_. _Aktualizovať > Extra ikony_ stiahne najnovšiu verziu sád, ktoré máte nainštalované.

Ak si chcete vytvoriť vlastnú, umiestnite svoje ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor pre každú aplikáciu, pomenovaný podľa riadka `Icon=` v súbore `.desktop` aplikácie (jej položke v spúšťači):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa vykreslí vo farbách motívu: napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}` tam, kam patrí farba.
- Pridajte `preview.png`, aby sa vaša sada zobrazila vo výbere. Bez neho Omarchy vykreslí ukážku z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobrým miestom, odkiaľ začať. Ak chcete zmeniť jednu ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Spúšťanie a prihlásenie

Obrazovka, ktorá pri spustení počítača žiada heslo k disku, a prihlasovacia obrazovka tiež nasledujú motív. Zakaždým, keď prepnete motívy, prevezmú jeho pozadie, text, zvýrazňujúcu a červenú farbu, takže nie je potrebné vyberať samostatný dizajn odomknutia. Na počítačoch Apple Silicon Mac si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na motív.

![Obrazovka hesla k disku v troch motívoch, každá s logom Omarchy a poľom na heslo vo farbách daného motívu](images/themes-login.webp)

### Motívy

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
