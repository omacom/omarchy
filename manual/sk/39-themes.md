# Témy

Téma nastaví farby a pozadie celého systému naraz. Omarchy prichádza s tridsiatimi krásnymi témami. Medzi nimi si môžete vybrať cez _Vzhľad > Téma > Vybrať_ v ponuke Omarchy (`Super + Space`) alebo skočiť priamo do výberu tém pomocou `Super + Ctrl + T`.

Každá téma upravuje vzhľad pracovnej plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého prostredia Omarchy: horného panela, ponuky, upozornení, vyskakovacích okien hlasitosti a jasu a uzamknutej obrazovky. Pre Obsidian musíte tému Omarchy vybrať ručne cez _Vzhľad > Témy_ priamo v aplikácii.

Témy majú sadu obrázkov na pozadí, medzi ktorými si môžete vyberať pomocou `Super + Ctrl + W`. Pozrite si [pozadia](40-backgrounds.md), ak chcete pridať vlastné.

_Vintage Machines_ je samostatná karta takmer na konci. Stlačením `Enter` ju otvoríte a vyberiete si z _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ a _Omac OS X_, ktoré premenia celú pracovnú plochu na iný počítač, s vlastnými ikonami, ukazovateľmi, záhlaviami okien, panelom, šetričom obrazovky a uzamknutou obrazovkou. `Escape` vás vráti späť.

Posledná karta, _Ďalšie témy_, otvára témy vytvorené komunitou na [themes.omarchy.org](https://themes.omarchy.org). Píšte, ak chcete vyhľadávať, a stlačením `Enter` nainštalujete vybranú tému a prepnete na ňu. _Vzhľad > Téma > Aktualizovať_ získa ich najnovšie verzie. Môžete si tiež [vytvoriť vlastnú tému](43-making-your-own-theme.md).

### Ukazovatele myši

Otvorte _Vzhľad > Ukazovatele > Vybrať_, ak si chcete pozrieť ukážky sád vo vašich aktuálnych farbách. **Kite**, predvolená sada, má zložený ukazovateľ a otáčajúci sa kruh. **Arcade** spája stupňovité hrany a pixelové presýpacie hodiny s ikonami Arcade. **Monolith** je tá triezva: klin bez chvosta, rovné hrany a ostré rohy všade a kruh z blokov pri čakaní. Všetky tri sa prispôsobia vašim farbám, keď zmeníte tému. Vyberte **Adwaita**, ak sa chcete vrátiť k štandardnému ukazovateľu.

Témy ukazovateľov, ktoré si nainštalujete sami, z balíka alebo do `~/.local/share/icons`, sa zobrazia v rovnakom výbere s vlastnou ukážkou. Zachovávajú si vlastné farby.

Môžete tiež spustiť `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitára Git nainštalujete pod _Vzhľad > Ukazovatele > Inštalovať_ alebo pomocou `omarchy cursors install <git-url>`. Ak chcete niektorú odstrániť, použite _Vzhľad > Ukazovatele > Odstrániť_ alebo `omarchy cursors remove <name>`. Odstránením aktívnej sady sa vráti Kite.

Ukazovateľ na pracovnej ploche sa zmení okamžite. Ak okno stále zobrazuje predchádzajúci ukazovateľ, ukončite aplikáciu a znova ju otvorte zo spúšťača. Aplikácie Qt, Electron, XWayland a Flatpak si môžu ponechať ukazovateľ, ktorý načítali pri spustení. Terminál, ktorý už máte otvorený, môže predchádzajúcu voľbu odovzdať svojim podriadeným procesom.

### Ikony aplikácií

Ikony v spúšťači aplikácií a v doku sú vykreslené vo farbách vašej témy, takže sa menia spolu s ňou. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od témy pod _Vzhľad > Ikony > Vybrať_ z ukážok jednotlivých sád, rovnako ako si vyberáte tému:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, vykreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovávajú svoj tvar a preberajú farby témy.
- _Arcade_ vykresľuje tie isté aplikácie ako 8-bitové pixel art, ako by to urobila stará herná konzola.
- _Cutout_ ich vykresľuje ako výrazné ručne vystrihnuté výtlačky s papierovým okrajom. Je to sada, s ktorou prichádza _Bound_.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať pomocou _Vzhľad > Ikony > Inštalovať_ (alebo `omarchy icons install <git url>`) a znova ju odstrániť pod _Vzhľad > Ikony > Odstrániť_. _Vzhľad > Ikony > Aktualizovať_ stiahne najnovšiu verziu sád, ktoré máte nainštalované.

Ak si chcete vytvoriť vlastnú, umiestnite ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor pre každú aplikáciu, pomenovaný podľa riadka `Icon=` v súbore `.desktop` aplikácie (jej položke v spúšťači):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa vykreslí vo farbách témy: tam, kde má byť farba, napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}`.
- Pridajte `preview.png`, aby sa vaša sada zobrazovala vo výbere. Bez neho Omarchy vytvorí ukážku z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobrým miestom, odkiaľ začať. Ak chcete zmeniť jednu ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Spustenie a prihlásenie

Obrazovka, ktorá pri spustení počítača žiada heslo k disku, a prihlasovacia obrazovka tiež sledujú tému. Vždy, keď prepnete témy, preberú jej pozadie, text, akcentové a červené farby a jej vlastný obrázok namiesto loga Omarchy, ak ho má, takže neexistuje žiadny samostatný dizajn odomykania, ktorý by ste si museli vyberať. Téma môže mať aj obrázok pre obrazovku vypnutia. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

![Obrazovka hesla k disku v troch témach, každá s logom Omarchy a poľom na heslo vo farbách danej témy](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
