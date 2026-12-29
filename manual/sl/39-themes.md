# Teme

Tema naenkrat določi barve in ozadje celotnega sistema. Omarchy ima osemindvajset čudovitih tem. Med njimi lahko izbirate prek _Appearance > Theme > Choose_ v meniju Omarchy (`Super + Space`) ali pa neposredno skočite do izbirnika tem s `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, Activity Monitor (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) in celotno lupino Omarchy: zgornjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy izbrati ročno prek _Appearance > Themes_ znotraj aplikacije.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate z uporabo `Super + Ctrl + W`. Za dodajanje lastnih si oglejte [ozadja](40-backgrounds.md).

_Vintage Machines_ je samostojna kartica blizu konca. Pritisnite `Enter`, da jo odprete, in izberite med _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ in _Omac OS X_, ki celotno namizje spremenijo v drug računalnik, z lastnimi ikonami, kazalci, naslovnimi vrsticami, vrstico, ohranjevalnikom zaslona in zaklenjenim zaslonom. `Escape` vas vrne nazaj.

Zadnja kartica, _More themes_, odpre teme, ki jih je naredila skupnost, na [themes.omarchy.org](https://themes.omarchy.org). Vtipkajte, če želite iskati, in pritisnite `Enter`, da namestite izbrano temo in preklopite nanjo. _Appearance > Theme > Update_ pridobi njihove najnovejše različice. Lahko tudi [naredite svojo temo](43-making-your-own-theme.md).

### Kazalci miške

Odprite _Appearance > Cursors > Choose_, da si predogledate nabore v svojih trenutnih barvah. **Kite**, privzeti, ima zložen kazalec in vrteč se obroč. **Arcade** stopničaste robove in pikselno peščeno uro povezuje z ikonami Arcade. **Monolith** je trezni: klin brez repa, ravni robovi in ostri vogali povsod ter obroč iz kock za čakanje. Vsi trije sledijo vašim barvam, ko zamenjate temo. Izberite **Adwaita**, da se vrnete na standardni kazalec.

Teme kazalcev, ki jih namestite sami, iz paketa ali v `~/.local/share/icons`, se prikažejo v istem izbirniku z lastnim predogledom. Obdržijo svoje barve.

Zaženete lahko tudi `omarchy cursors list`, `omarchy cursors current` in `omarchy cursors set Kite`. Nabor iz repozitorija Git namestite pod _Appearance > Cursors > Install_ ali z `omarchy cursors install <git-url>`. Za odstranitev uporabite _Appearance > Cursors > Remove_ ali `omarchy cursors remove <name>`. Odstranitev aktivnega nabora vrne Kite.

Kazalec na namizju se spremeni takoj. Če okno še vedno prikazuje prejšnji kazalec, zaprite aplikacijo in jo znova odprite iz zaganjalnika. Aplikacije Qt, Electron, XWayland in Flatpak lahko obdržijo kazalec, ki so ga naložile ob zagonu. Terminal, ki ste ga že imeli odprtega, lahko prejšnjo izbiro prenese na svoje podrejene procese.

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in v doku so narisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Prihajajo iz nabora ikon, ki ga izberete ločeno od teme pod _Appearance > Icons > Choose_, med predogledi vsakega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, narisano v enem slogu. Aplikacije, prepoznavne po svojem logotipu, kot so Chrome, HEY ali YouTube, obdržijo svojo obliko in prevzamejo barve teme.
- _Arcade_ iste aplikacije nariše kot 8-bitno pikselno umetnost, kot bi jih stara igralna konzola.
- _Original_ vsako aplikacijo prikaže z ikono, ki ji jo je dal njen izdelovalec.

#### Nameščanje in izdelava naborov ikon

Nabor ikon, ki ga je naredil nekdo drug, lahko namestite z _Appearance > Icons > Install_ (ali `omarchy icons install <git url>`) in ga znova odstranite pod _Appearance > Icons > Remove_. _Appearance > Icons > Update_ pridobi najnovejšo različico naborov, ki ste jih namestili.

Če želite narediti svojega, postavite svoje ikone v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` iz datoteke `.desktop` te aplikacije (njenega vnosa v zaganjalniku):

- Datoteka, ki se konča na `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča na `.svg.tpl`, je narisana v barvah teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}`, kamor gre barva.
- Dodajte `preview.png`, da svoj nabor prikažete v izbirniku. Brez njega Omarchy nariše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Če želite spremeniti eno samo ikono privzetega nabora, postavite svojo različico v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo za vaš pogon, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njano ozadje, besedilo, poudarjeno in rdečo barvo ter njeno lastno sliko namesto logotipa Omarchy, če jo ima, zato ni ločene oblike za odklepanje, ki bi jo morali izbrati. Tema ima lahko tudi sliko za zaslon ob zaustavitvi. Na računalnikih Apple Silicon Mac zaslon za geslo pogona obdrži privzeti videz Omarchy ne glede na temo.

![Zaslon za geslo pogona v treh temah, vsaka z logotipom Omarchy in poljem za geslo v barvah te teme](images/themes-login.webp)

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
