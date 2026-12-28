# Témy

Téma nastaví farby a pozadie celého systému naraz. Omarchy prichádza s dvadsiatimi tromi krásnymi témami. Môžete si medzi nimi vybrať cez _Appearance > Theme > Choose_ v ponuke Omarchy (`Super + Space`) alebo prejsť priamo do výberu témy pomocou `Super + Ctrl + T`.

Každá téma upravuje vzhľad pracovnej plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého prostredia Omarchy: horného panela, ponuky, upozornení, vyskakovacích okien hlasitosti a jasu a uzamknutej obrazovky. V aplikácii Obsidian musíte tému Omarchy vybrať ručne cez _Appearance > Themes_ vnútri aplikácie.

Témy majú sadu obrázkov pozadia, medzi ktorými môžete prepínať pomocou `Super + Ctrl + W`. Pozrite si [pozadia](40-backgrounds.md) pre pridanie vlastných.

Ďalšie témy nájdete na [stránke ďalších tém](https://omarchy.org/themes/) alebo si dokonca [vytvorte vlastnú tému](43-making-your-own-theme.md).

### Kurzory myši

Otvorte _Appearance > Cursors > Choose_, ak si chcete pozrieť ukážky sád vo vašich aktuálnych farbách. **Kite**, predvolená sada, má zložený ukazovateľ a točiaci sa prstenec. **Arcade** spája stupňovité okraje a pixelové presýpacie hodiny s ikonami Arcade. **Monolith** je tá triezva: klin bez chvosta, rovné hrany a ostré rohy všade a prstenec z blokov pri čakaní. Všetky tri sa prispôsobia vašim farbám, keď zmeníte tému. Vyberte **Adwaita**, ak sa chcete vrátiť k štandardnému kurzoru.

Témy kurzora, ktoré si nainštalujete sami, z balíka alebo do `~/.local/share/icons`, sa zobrazia v tom istom výbere s vlastnou ukážkou. Zachovávajú si vlastné farby.

Môžete tiež spustiť `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitára Git nainštalujete cez _Appearance > Cursors > Install_ alebo príkazom `omarchy cursors install <git-url>`. Ak ju chcete odstrániť, použite _Appearance > Cursors > Remove_ alebo `omarchy cursors remove <name>`. Odstránením aktívnej sady sa vráti Kite.

Ukazovateľ na pracovnej ploche sa zmení okamžite. Ak okno stále zobrazuje predchádzajúci ukazovateľ, ukončite aplikáciu a znova ju otvorte zo spúšťača. Aplikácie Qt, Electron, XWayland a Flatpak si môžu ponechať kurzor, ktorý načítali pri spustení. Terminál, ktorý už máte otvorený, môže predchádzajúcu voľbu odovzdať svojim potomkom.

### Ikony aplikácií

Ikony v spúšťači aplikácií a v doku sú nakreslené vo farbách vašej témy, takže sa menia spolu s ňou. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od témy cez _Appearance > Icons > Choose_, z ukážok jednotlivých sád, rovnakým spôsobom, ako si vyberáte tému:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, nakreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovávajú svoj tvar a preberajú farby témy.
- _Arcade_ kreslí tie isté aplikácie ako 8-bitové pixelové umenie, aké by vytvorila stará herná konzola.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať cez _Appearance > Icons > Install_ (alebo `omarchy icons install <git url>`) a znova ju odstrániť cez _Appearance > Icons > Remove_. _Appearance > Icons > Update_ stiahne najnovšiu verziu sád, ktoré máte nainštalované.

Ak si chcete vytvoriť vlastnú, umiestnite svoje ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor pre každú aplikáciu, pomenovaný podľa riadku `Icon=` v súbore `.desktop` aplikácie (jej položky v spúšťači):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa nakreslí vo farbách témy: napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}` tam, kam patrí farba.
- Pridajte `preview.png`, aby sa vaša sada zobrazila vo výbere. Bez neho Omarchy vytvorí ukážku z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobrým miestom, odkiaľ začať. Ak chcete zmeniť jednu ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Zavedenie systému a prihlásenie

Obrazovka, ktorá pri spustení počítača žiada heslo k vášmu disku, a prihlasovacia obrazovka tiež sledujú tému. Pri každej zmene témy preberú jej pozadie, text, zvýrazňujúcu a červenú farbu a jej vlastný obrázok namiesto loga Omarchy, ak ho má, takže netreba vyberať osobitný dizajn odomykania. Téma môže mať aj obrázok pre obrazovku vypínania. Na počítačoch Mac s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

![Obrazovka hesla k disku v troch témach, každá s logom Omarchy a poľom pre heslo vo farbách danej témy](images/themes-login.webp)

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
