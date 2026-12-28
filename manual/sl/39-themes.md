# Teme

Tema naenkrat nastavi barve in ozadje celotnega sistema. Omarchy ima osemindvajset čudovitih tem. Med njimi lahko izbirate prek _Appearance > Theme > Choose_ v meniju Omarchy (`Super + Space`) ali pa z `Super + Ctrl + T` skočite naravnost do izbirnika tem.

Vsaka tema oblikuje namizje, terminal, Neovim, Activity Monitor (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) in celotno lupino Omarchy: zgornjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy ročno izbrati prek _Appearance > Themes_ v aplikaciji.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate z `Super + Ctrl + W`. Za dodajanje lastnih slik glejte [ozadja](40-backgrounds.md).

_Vintage Machines_ je pri koncu svoja kartica. Pritisnite `Enter`, da jo odprete, in izberite med _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ in _Omac OS X_, ki celotno namizje spremenijo v drug računalnik z lastnimi ikonami, kazalci, naslovnimi vrsticami, vrstico in ohranjevalnikom zaslona. Z `Escape` se vrnete nazaj.

Zadnja kartica, _More themes_, odpre teme, ki jih je izdelala skupnost, na [themes.omarchy.org](https://themes.omarchy.org). Vtipkajte za iskanje in pritisnite `Enter`, da namestite izbrano temo in preklopite nanjo. _Appearance > Theme > Update_ pridobi njihove najnovejše različice. Izdelate lahko tudi [lastno temo](43-making-your-own-theme.md).

### Kazalci miške

Odprite _Appearance > Cursors > Choose_, da si ogledate predogled naborov v svojih trenutnih barvah. **Kite**, privzeti nabor, ima prepognjen kazalec in vrteč se obroč. **Arcade** združuje stopničaste robove in pikselno peščeno uro z ikonami Arcade. **Monolith** je trezni nabor: klin brez repa, ravni robovi in ostri vogali povsod ter obroč iz blokov za čakanje. Vsi trije sledijo vašim barvam, ko zamenjate temo. Izberite **Adwaita**, da se vrnete na standardni kazalec.

Teme kazalcev, ki jih namestite sami, iz paketa ali v `~/.local/share/icons`, se prikažejo v istem izbirniku z lastnim predogledom. Ohranjajo svoje barve.

Izvedete lahko tudi `omarchy cursors list`, `omarchy cursors current` in `omarchy cursors set Kite`. Nabor iz repozitorija Git namestite pod _Appearance > Cursors > Install_ ali z `omarchy cursors install <git-url>`. Za odstranitev uporabite _Appearance > Cursors > Remove_ ali `omarchy cursors remove <name>`. Odstranitev aktivnega nabora vrne Kite.

Kazalec na namizju se spremeni takoj. Če okno še vedno prikazuje prejšnji kazalec, zaprite aplikacijo in jo znova odprite iz zaganjalnika. Aplikacije Qt, Electron, XWayland in Flatpak lahko ohranijo kazalec, ki so ga naložile ob zagonu. Terminal, ki ste ga že imeli odprtega, lahko prejšnjo izbiro prenese na svoje podrejene procese.

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in v doku so narisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Izhajajo iz nabora ikon, ki ga izberete ločeno od teme pod _Appearance > Icons > Choose_, iz predogledov vsakega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, narisano v enem slogu. Aplikacije, znane po svojem logotipu, kot so Chrome, HEY ali YouTube, ohranijo svojo obliko in prevzamejo barve teme.
- _Arcade_ nariše iste aplikacije kot 8-bitno pikselno grafiko, kot bi to storila stara igralna konzola.
- _Original_ prikaže vsako aplikacijo z ikono, ki ji jo je dal njen avtor.

#### Nameščanje in izdelava naborov ikon

Nabor ikon, ki ga je izdelal nekdo drug, lahko namestite z _Appearance > Icons > Install_ (ali `omarchy icons install <git url>`) in ga znova odstranite pod _Appearance > Icons > Remove_. _Appearance > Icons > Update_ pridobi najnovejšo različico naborov, ki jih imate nameščenih.

Če želite izdelati svojega, svoje ikone postavite v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` aplikacije (njenem vnosu v zaganjalniku):

- Datoteka, ki se konča z `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča z `.svg.tpl`, je narisana v barvah teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}` tja, kamor gre barva.
- Dodajte `preview.png`, da svoj nabor prikažete v izbirniku. Brez nje Omarchy nariše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Če želite spremeniti eno samo ikono privzetega nabora, svojo različico postavite v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo za vaš pogon, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, besedilo, poudarno in rdečo barvo ter njeno lastno sliko namesto logotipa Omarchy, če jo ima, zato ni ločenega dizajna za odklepanje, ki bi ga bilo treba izbrati. Tema ima lahko tudi sliko za zaslon ob zaustavitvi. Na računalnikih Apple Silicon Mac zaslon za geslo pogona ohrani privzeti videz Omarchy ne glede na temo.

![Zaslon za geslo pogona v treh temah, vsak z logotipom Omarchy in poljem za geslo v barvah te teme](images/themes-login.webp)

### Teme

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
