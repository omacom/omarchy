# Témy

Téma nastaví farby a pozadie celého systému naraz. Omarchy prichádza s dvadsiatimi ôsmimi krásnymi témami. Môžete si medzi nimi vybrať cez _Appearance > Theme > Choose_ v menu Omarchy (`Super + Space`) alebo skočiť priamo do výberu témy pomocou `Super + Ctrl + T`.

Každá téma upraví štýl pracovnej plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého shellu Omarchy: horný panel, menu, upozornenia, vyskakovacie okná hlasitosti a jasu a uzamknutú obrazovku. Pre Obsidian musíte tému Omarchy vybrať ručne cez _Appearance > Themes_ vo vnútri aplikácie.

Témy majú sadu obrázkov na pozadie, medzi ktorými môžete vyberať pomocou `Super + Ctrl + W`. Pozrite si [pozadia](40-backgrounds.md), ak chcete pridať vlastné.

_Vintage Machines_ je vlastná karta blízko konca. Stlačte `Enter`, aby ste ju otvorili a vybrali si z _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ a _Omac OS X_, ktoré premenia celú pracovnú plochu na iný počítač, s vlastnými ikonami, ukazovateľmi, titulnými lištami, panelom, šetričom obrazovky a uzamknutou obrazovkou. `Escape` vás vráti späť.

Posledná karta, _More themes_, otvára témy vytvorené komunitou na [themes.omarchy.org](https://themes.omarchy.org). Píšte, aby ste hľadali, a stlačte `Enter`, aby ste nainštalovali tú, ktorú ste si vybrali, a prepli na ňu. _Appearance > Theme > Update_ získa ich najnovšie verzie. Môžete si tiež [vytvoriť vlastnú tému](43-making-your-own-theme.md).

### Kurzory myši

Otvorte _Appearance > Cursors > Choose_, aby ste si prezreli sady vo vašich aktuálnych farbách. **Kite**, predvolený, má zložený ukazovateľ a točiaci sa krúžok. **Arcade** spája stupňovité hrany a pixelové presýpacie hodiny s ikonami Arcade. **Monolith** je ten triezvy: klin bez chvosta, rovné hrany a tvrdé rohy všade a krúžok z blokov na čakanie. Všetky tri nasledujú vaše farby, keď meníte témy. Vyberte **Adwaita**, aby ste sa vrátili k štandardnému kurzoru.

Témy kurzorov, ktoré si nainštalujete sami, z balíka alebo do `~/.local/share/icons`, sa zobrazia v tom istom výbere s vlastným náhľadom. Zachovávajú si vlastné farby.

Môžete tiež spustiť `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Nainštalujte sadu z Git repozitára pod _Appearance > Cursors > Install_ alebo pomocou `omarchy cursors install <git-url>`. Na odstránenie jednej použite _Appearance > Cursors > Remove_ alebo `omarchy cursors remove <name>`. Odstránenie aktívnej sady vráti späť Kite.

Ukazovateľ na pracovnej ploche sa zmení okamžite. Ak okno stále zobrazuje predchádzajúci ukazovateľ, ukončite a znova otvorte aplikáciu zo spúšťača. Aplikácie Qt, Electron, XWayland a Flatpak si môžu ponechať kurzor, ktorý načítali pri spustení. Terminál, ktorý už máte otvorený, môže predchádzajúcu voľbu odovzdať svojim podriadeným procesom.

### Ikony aplikácií

Ikony v spúšťači aplikácií a docku sú vykreslené vo farbách vašej témy, takže sa menia spolu s ňou. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od témy pod _Appearance > Icons > Choose_, z náhľadov každej sady, rovnakým spôsobom, ako si vyberáte tému:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, vykreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovávajú svoj tvar a preberajú farby témy.
- _Arcade_ vykresľuje tie isté aplikácie ako 8-bitový pixel art, ako by to urobila stará herná konzola.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať pomocou _Appearance > Icons > Install_ (alebo `omarchy icons install <git url>`), a znova ju odstrániť pod _Appearance > Icons > Remove_. _Appearance > Icons > Update_ načíta najnovšiu verziu sád, ktoré máte nainštalované.

Ak si chcete vytvoriť vlastnú, umiestnite svoje ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor na aplikáciu, pomenovaný podľa riadku `Icon=` v súbore `.desktop` danej aplikácie (jej záznam v spúšťači):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa vykreslí vo farbách témy: napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}` tam, kam patrí farba.
- Pridajte `preview.png`, aby sa vaša sada zobrazila vo výbere. Bez neho Omarchy vykreslí náhľad z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobrým miestom, odkiaľ začať. Ak chcete zmeniť jednu ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Spustenie a prihlásenie

Obrazovka, ktorá pri spustení počítača žiada heslo k vášmu disku, a prihlasovacia obrazovka tiež nasledujú tému. Zakaždým, keď prepnete témy, prevezmú jej pozadie, text, akcent a červené farby a jej vlastný obrázok namiesto loga Omarchy, ak ho má, takže neexistuje žiadny samostatný dizajn odomknutia, ktorý by ste si museli vyberať. Téma môže mať aj obrázok pre obrazovku vypnutia. Na počítačoch Apple Silicon Mac si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

![Obrazovka s heslom k disku v troch témach, každá s logom Omarchy a poľom na heslo vo farbách danej témy](images/themes-login.webp)

### Témy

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
