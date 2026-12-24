# Teme

Tema naenkrat določi barve in ozadje celotnega sistema. Omarchy ima triindvajset čudovitih tem. Med njimi lahko izbirate prek _Videz > Tema_ v meniju Omarchy (`Super + Space`) ali pa neposredno odprete izbirnik tem s `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, Activity Monitor (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) ter celotno lupino Omarchy: vrhnjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy izbrati ročno prek _Videz > Teme_ znotraj aplikacije.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate s `Super + Ctrl + W`. Glejte [ozadja](40-backgrounds.md) za dodajanje svojih.

Še več tem lahko najdete na [strani z dodatnimi temami](https://omarchy.org/themes/) ali celo [izdelate svojo temo](43-making-your-own-theme.md).

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in v doku so izrisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Izhajajo iz nabora ikon, ki ga izberete ločeno od teme prek _Videz > Ikone_, iz predogledov posameznega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, je izrisano v enem slogu. Aplikacije, znane po svojem logotipu, kot so Chrome, HEY ali YouTube, ohranijo svojo obliko in prevzamejo barve teme.
- _Arcade_ izriše iste aplikacije kot 8-bitno pikselsko grafiko, kot bi jo stara igralna konzola.
- _Original_ prikaže vsako aplikacijo z ikono, ki ji jo je dal njen izdelovalec.

#### Nameščanje in ustvarjanje naborov ikon

Nabor ikon, ki ga je izdelal nekdo drug, lahko namestite prek _Namesti > Slog > Ikone_ (ali `omarchy icons install <git url>`), odstranite pa ga znova prek _Odstrani > Ikone_. _Posodobi > Dodatne ikone_ pridobi najnovejšo različico naborov, ki jih imate nameščene.

Če želite izdelati svojega, svoje ikone postavite v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` te aplikacije (njenem vnosu v zaganjalniku):

- Datoteka, ki se konča na `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča na `.svg.tpl`, je izrisana v barvah teme: tam, kjer gre barva, zapišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}`.
- Dodajte `preview.png`, da bo vaš nabor prikazan v izbirniku. Brez njega Omarchy izriše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Če želite spremeniti eno samo ikono privzetega nabora, svojo različico postavite v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo za disk, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, besedilo, poudarno in rdečo barvo, zato ni ločenega videza za odklepanje, ki bi ga morali izbirati. Na računalnikih Apple Silicon Mac zaslon za geslo za disk ohrani privzeti videz Omarchy ne glede na temo.

![Zaslon za geslo za disk v treh temah, vsak z logotipom Omarchy in poljem za geslo v barvah te teme](images/themes-login.webp)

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
