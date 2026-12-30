# Teme

Tema hkrati nastavi barve in ozadje celotnega sistema. Omarchy prinaša devetindvajset čudovitih tem. Med njimi lahko izbirate prek _Videz > Tema > Izberi_ v meniju Omarchy (`Super + Space`) ali pa skočite neposredno na izbirnik tem z `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, Activity Monitor (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) in celotno lupino Omarchy: zgornjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy ročno izbrati prek _Videz > Teme_ znotraj aplikacije.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate z `Super + Ctrl + W`. O dodajanju lastnih preberite v [ozadja](40-backgrounds.md).

_Vintage Machines_ je svoja kartica blizu konca. Pritisnite `Enter`, da jo odprete, in izberite med _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ in _Omac OS X_, ki celotno namizje spremenijo v drug računalnik, z lastnimi ikonami, kazalci, naslovnimi vrsticami, vrstico, ohranjevalnikom zaslona in zaklenjenim zaslonom. `Escape` vas vrne nazaj.

Zadnja kartica, _Več tem_, odpre teme, ki jih je ustvarila skupnost, na [themes.omarchy.org](https://themes.omarchy.org). Vtipkajte za iskanje in pritisnite `Enter`, da namestite izbrano in preklopite nanjo. _Videz > Tema > Posodobi_ pridobi njihove najnovejše različice. Lahko tudi [ustvarite svojo temo](43-making-your-own-theme.md).

### Miškini kazalci

Odprite _Videz > Kazalci > Izberi_, če si želite predogledati nabore v svojih trenutnih barvah. **Kite**, privzeti, ima zložen kazalec in vrteč se obroč. **Arcade** stopničaste robove in pikselsko peščeno uro združuje z ikonami Arcade. **Monolith** je trezni: klin brez repa, ravni robovi in ostri vogali povsod ter obroč iz blokov za čakanje. Vsi trije sledijo vašim barvam, ko zamenjate temo. Izberite **Adwaita**, če se želite vrniti na standardni kazalec.

Teme kazalcev, ki jih namestite sami, iz paketa ali v `~/.local/share/icons`, se prikažejo v istem izbirniku z lastnim predogledom. Ohranjijo svoje barve.

Lahko tudi zaženete `omarchy cursors list`, `omarchy cursors current` in `omarchy cursors set Kite`. Nabor namestite iz repozitorija Git pod _Videz > Kazalci > Namesti_ ali z `omarchy cursors install <git-url>`. Če želite enega odstraniti, uporabite _Videz > Kazalci > Odstrani_ ali `omarchy cursors remove <name>`. Odstranitev aktivnega nabora vrne Kite.

Namizni kazalec se spremeni takoj. Če okno še vedno prikazuje prejšnji kazalec, zaprite aplikacijo in jo znova odprite iz zaganjalnika. Aplikacije Qt, Electron, XWayland in Flatpak lahko ohranijo kazalec, ki so ga naložile ob zagonu. Terminal, ki ste ga že imeli odprtega, lahko prejšnjo izbiro prenese na svoje podprocese.

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in doku so narisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Prihajajo iz nabora ikon, ki ga izberete ločeno od teme pod _Videz > Ikone > Izberi_, med predogledi posameznih naborov, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, narisano v enem slogu. Aplikacije, prepoznavne po svojem logotipu, kot so Chrome, HEY ali YouTube, ohranijo svojo obliko in prevzamejo barve teme.
- _Arcade_ iste aplikacije nariše kot 8-bitno pikselsko grafiko, kot bi jih stara igralna konzola.
- _Original_ vsako aplikacijo prikaže z ikono, ki ji jo je dal njen ustvarjalec.

#### Nameščanje in ustvarjanje naborov ikon

Nabor ikon, ki ga je ustvaril nekdo drug, lahko namestite z _Videz > Ikone > Namesti_ (ali `omarchy icons install <git url>`) in ga znova odstranite pod _Videz > Ikone > Odstrani_. _Videz > Ikone > Posodobi_ pridobi najnovejšo različico naborov, ki jih imate nameščene.

Če želite ustvariti svojega, postavite ikone v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` aplikacije (njen vnos v zaganjalniku):

- Datoteka, ki se konča na `.svg`, je prikazana taka, kot je.
- Datoteka, ki se konča na `.svg.tpl`, je narisana v barvah teme: zapišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}`, kamor sodi barva.
- Dodajte `preview.png`, da svoj nabor prikažete v izbirniku. Brez nje Omarchy nariše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Če želite spremeniti eno samo ikono privzetega nabora, postavite svojo različico v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo vašega pogona, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, barve besedila, poudarka in rdečo ter njeno lastno sliko namesto logotipa Omarchy, če jo ima, zato ni ločenega videza za odklepanje, ki bi ga morali izbrati. Tema ima lahko tudi sliko za zaslon ob izklopu. Na računalnikih Mac z Apple Silicon zaslon za geslo pogona ohrani privzeti videz Omarchy ne glede na temo.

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

 ![bound](../themes/bound/preview.png)
_Bound_
