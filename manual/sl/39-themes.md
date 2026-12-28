# Teme

Tema naenkrat nastavi barve in ozadje celotnega sistema. Omarchy je opremljen s triindvajsetimi čudovitimi temami. Med njimi lahko izbirate prek _Videz > Tema > Izberi_ v meniju Omarchy (`Super + Space`) ali skočite neposredno na izbirnik tem z `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, Nadzornik dejavnosti (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) in celotno lupino Omarchy: zgornjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy ročno izbrati prek _Videz > Teme_ znotraj aplikacije.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate z `Super + Ctrl + W`. Za dodajanje svojih glejte [ozadja](40-backgrounds.md).

Zadnja kartica, _Več tem_, odpre teme, ki jih je ustvarila skupnost, na [themes.omarchy.org](https://themes.omarchy.org). Vtipkajte za iskanje in pritisnite `Enter`, da namestite tisto, ki ste jo izbrali, in preklopite nanjo. _Videz > Tema > Posodobi_ pridobi njihove najnovejše različice. Lahko tudi [ustvarite svojo temo](43-making-your-own-theme.md).

### Kazalci miške

Odprite _Videz > Kazalci > Izberi_, da si ogledate predogled naborov v svojih trenutnih barvah. **Kite**, privzeti, ima zložen kazalec in vrteč se obroč. **Arcade** združuje stopničaste robove in pikselno peščeno uro z ikonami Arcade. **Monolith** je trezen: klin brez repa, ravni robovi in ostri vogali povsod ter obroč iz blokov za čakanje. Vsi trije sledijo vašim barvam, ko zamenjate temo. Izberite **Adwaita**, da se vrnete na standardni kazalec.

Teme kazalcev, ki jih namestite sami, iz paketa ali v `~/.local/share/icons`, se prikažejo v istem izbirniku z lastnim predogledom. Obdržijo svoje barve.

Lahko tudi zaženete `omarchy cursors list`, `omarchy cursors current` in `omarchy cursors set Kite`. Nabor iz skladišča Git namestite pod _Videz > Kazalci > Namesti_ ali z `omarchy cursors install <git-url>`. Za odstranitev uporabite _Videz > Kazalci > Odstrani_ ali `omarchy cursors remove <name>`. Odstranitev aktivnega nabora vrne Kite.

Kazalec na namizju se spremeni takoj. Če okno še vedno prikazuje prejšnji kazalec, zaprite aplikacijo in jo znova odprite iz zaganjalnika. Aplikacije Qt, Electron, XWayland in Flatpak lahko obdržijo kazalec, ki so ga naložile ob zagonu. Terminal, ki ste ga že imeli odprtega, lahko prejšnjo izbiro prenese na svoje podrejene procese.

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in doku so narisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Izhajajo iz nabora ikon, ki ga izberete ločeno od teme pod _Videz > Ikone > Izberi_, iz predogledov vsakega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, narisano v enem slogu. Aplikacije, znane po svojem logotipu, kot so Chrome, HEY ali YouTube, obdržijo njegovo obliko in prevzamejo barve teme.
- _Arcade_ nariše iste aplikacije kot 8-bitno pikselno umetnost, kot bi jih stara igralna konzola.
- _Original_ prikaže vsako aplikacijo z ikono, ki ji jo je dal njen ustvarjalec.

#### Namestitev in ustvarjanje naborov ikon

Nabor ikon, ki ga je ustvaril nekdo drug, lahko namestite z _Videz > Ikone > Namesti_ (ali `omarchy icons install <git url>`) in ga znova odstranite pod _Videz > Ikone > Odstrani_. _Videz > Ikone > Posodobi_ pridobi najnovejšo različico naborov, ki jih imate nameščene.

Da ustvarite svojega, postavite svoje ikone v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` aplikacije (njenem vnosu v zaganjalniku):

- Datoteka, ki se konča na `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča na `.svg.tpl`, je narisana v barvah teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}`, kamor spada barva.
- Dodajte `preview.png`, da svoj nabor prikažete v izbirniku. Brez njega Omarchy nariše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Da spremenite eno samo ikono privzetega nabora, postavite svojo različico v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo za vaš disk, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, besedilo, poudarne in rdeče barve ter njeno lastno sliko namesto logotipa Omarchy, če jo ima, zato ni ločenega videza za odklepanje, ki bi ga bilo treba izbrati. Tema ima lahko tudi sliko za zaslon za zaustavitev. Na računalnikih Mac z Apple Silicon zaslon za geslo za disk ohrani privzeti videz Omarchy ne glede na temo.

![Zaslon za geslo za disk v treh temah, vsaka z logotipom Omarchy in poljem za geslo v barvah te teme](images/themes-login.webp)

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
