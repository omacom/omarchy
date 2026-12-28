# Témy

Téma nastaví farby a pozadie celého systému naraz. Omarchy prichádza s dvadsiatimi tromi krásnymi témami. Vyberať medzi nimi môžete cez _Vzhľad > Téma > Vybrať_ v menu Omarchy (`Super + Space`) alebo môžete skočiť priamo do výberu tém pomocou `Super + Ctrl + T`.

Každá téma upraví štýl pracovnej plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého shellu Omarchy: horného panela, menu, oznámení, vyskakovacích okien hlasitosti a jasu aj zamykacej obrazovky. V prípade Obsidian musíte tému Omarchy vybrať ručne cez _Vzhľad > Témy_ priamo v aplikácii.

Témy majú sadu obrázkov na pozadie, medzi ktorými môžete vyberať pomocou `Super + Ctrl + W`. Informácie o pridaní vlastných nájdete v časti [pozadia](40-backgrounds.md).

Posledná karta, _Ďalšie témy_, otvorí témy vytvorené komunitou na [themes.omarchy.org](https://themes.omarchy.org). Písaním vyhľadávajte a stlačením `Enter` nainštalujete tú, ktorú ste si vybrali, a prepnete na ňu. _Vzhľad > Téma > Aktualizovať_ získa ich najnovšie verzie. Môžete si tiež [vytvoriť vlastnú tému](43-making-your-own-theme.md).

### Kurzory myši

Otvorte _Vzhľad > Kurzory > Vybrať_, ak si chcete pozrieť náhľady sád vo svojich aktuálnych farbách. **Kite**, predvolená sada, má zložený ukazovateľ a točiaci sa krúžok. **Arcade** kombinuje stupňovité okraje a pixelové presýpacie hodiny s ikonami Arcade. **Monolith** je tá triezva: klin bez chvosta, rovné okraje a tvrdé rohy všade a krúžok z blokov na čakanie. Všetky tri pri zmene témy sledujú vaše farby. Ak sa chcete vrátiť k štandardnému kurzoru, vyberte **Adwaita**.

Témy kurzorov, ktoré si nainštalujete sami, z balíka alebo do `~/.local/share/icons`, sa zobrazia v tom istom výbere s vlastným náhľadom. Zachovávajú si vlastné farby.

Môžete tiež spustiť `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z Git repozitára nainštalujete cez _Vzhľad > Kurzory > Inštalovať_ alebo pomocou `omarchy cursors install <git-url>`. Ak ju chcete odstrániť, použite _Vzhľad > Kurzory > Odstrániť_ alebo `omarchy cursors remove <name>`. Odstránenie aktívnej sady vráti Kite.

Ukazovateľ na pracovnej ploche sa zmení okamžite. Ak okno stále zobrazuje predchádzajúci ukazovateľ, aplikáciu ukončite a znova ju otvorte zo spúšťača. Aplikácie Qt, Electron, XWayland a Flatpak si môžu ponechať kurzor, ktorý načítali pri spustení. Terminál, ktorý už máte otvorený, môže predchádzajúcu voľbu odovzdať svojim potomkom.

### Ikony aplikácií

Ikony v spúšťači aplikácií a v docku sú vykreslené vo farbách vašej témy, takže sa menia spolu s ňou. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od témy cez _Vzhľad > Ikony > Vybrať_, z náhľadov jednotlivých sád, rovnako ako si vyberáte tému:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, vykreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovávajú svoj tvar a preberajú farby témy.
- _Arcade_ vykresľuje tie isté aplikácie ako 8-bitové pixel art, ako by to urobila stará herná konzola.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať cez _Vzhľad > Ikony > Inštalovať_ (alebo `omarchy icons install <git url>`) a znova ju odstrániť cez _Vzhľad > Ikony > Odstrániť_. _Vzhľad > Ikony > Aktualizovať_ načíta najnovšiu verziu sád, ktoré máte nainštalované.

Ak si chcete vytvoriť vlastnú, umiestnite svoje ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor pre každú aplikáciu, pomenovaný podľa riadka `Icon=` v súbore `.desktop` aplikácie (jej položke v spúšťači):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa vykreslí vo farbách témy: tam, kam patrí farba, napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}`.
- Pridajte `preview.png`, aby sa vaša sada zobrazila vo výbere. Bez neho Omarchy vykreslí náhľad z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobrým miestom, z ktorého môžete vychádzať. Ak chcete zmeniť jednu ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Spustenie a prihlásenie

Obrazovka, ktorá pri spustení počítača žiada heslo k disku, a prihlasovacia obrazovka tiež sledujú tému. Vždy, keď prepnete témy, prevezmú jej pozadie, text, akcentovú a červenú farbu a jej vlastný obrázok namiesto loga Omarchy, ak ho má, takže netreba vyberať žiadny samostatný dizajn odomknutia. Téma môže mať aj obrázok pre obrazovku vypínania. Na počítačoch Apple Silicon Mac si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

![Obrazovka s heslom k disku v troch témach, každá s logom Omarchy a poľom pre heslo vo farbách danej témy](images/themes-login.webp)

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
