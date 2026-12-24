# Teme

Tema naenkrat določi barve in ozadje celotnega sistema. Omarchy prinaša triindvajset čudovitih tem. Med njimi lahko izbirate prek _Videz > Tema_ v meniju Omarchy (`Super + Space`) ali pa skočite naravnost v izbirnik tem s `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, nadzornik dejavnosti (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) in celotno lupino Omarchy: zgornjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Pri Obsidian morate temo Omarchy v aplikaciji izbrati ročno prek _Videz > Teme_.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate s `Super + Ctrl + W`. Za dodajanje svojih glejte [ozadja](40-backgrounds.md).

Še več tem najdete na [strani z dodatnimi temami](https://omarchy.org/themes/) ali pa celo [ustvarite svojo temo](43-making-your-own-theme.md).

### Kazalci miške

Odprite _Videz > Kazalci_, da si predogledate nabore v svojih trenutnih barvah. **Kite** ima prepognjen kazalec in vrteč se obroč. **Arcade** združuje stopničaste robove in pikselsko peščeno uro z ikonami Arcade. Oba sledita vašim barvam, ko zamenjate teme. Izberite **Adwaita**, da se vrnete na standardni kazalec.

Teme kazalcev, ki jih namestite sami, iz paketa ali v `~/.local/share/icons`, se prikažejo v istem izbirniku s svojim predogledom. Obdržijo svoje barve.

Zaženete lahko tudi `omarchy cursors list`, `omarchy cursors current` in `omarchy cursors set Kite`. Nabor iz repozitorija Git namestite pod _Namesti > Slog > Kazalci_ ali z `omarchy cursors install <git-url>`. Če želite enega odstraniti, uporabite _Odstrani > Kazalci_ ali `omarchy cursors remove <name>`. Z odstranitvijo aktivnega nabora se vrne Adwaita.

Kazalec na namizju se spremeni takoj. Če okno še vedno prikazuje prejšnji kazalec, zaprite aplikacijo in jo znova odprite iz zaganjalnika. Aplikacije Qt, Electron, XWayland in Flatpak lahko obdržijo kazalec, ki so ga naložile ob zagonu. Terminal, ki ste ga že imeli odprtega, lahko prejšnjo izbiro prenese na svoje podrejene procese.

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in v doku so narisane v barvah vaše teme, zato se spremenijo skupaj z njo. Prihajajo iz nabora ikon, ki ga izberete ločeno od teme pod _Videz > Ikone_, iz predogledov vsakega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzet: vse, kar je nameščeno, narisano v enem slogu. Aplikacije, znane po svojem logotipu, kot so Chrome, HEY ali YouTube, obdržijo svojo obliko in prevzamejo barve teme.
- _Arcade_ iste aplikacije nariše kot 8-bitno pikselsko umetnost, kot bi jih prikazala stara igralna konzola.
- _Original_ vsako aplikacijo prikaže z ikono, ki ji jo je dal njen ustvarjalec.

#### Nameščanje in ustvarjanje naborov ikon

Nabor ikon, ki ga je ustvaril nekdo drug, lahko namestite z _Namesti > Slog > Ikone_ (ali `omarchy icons install <git url>`), in ga znova odstranite pod _Odstrani > Ikone_. _Posodobi > Dodatne ikone_ prenese najnovejšo različico naborov, ki ste jih namestili.

Če želite ustvariti svojega, svoje ikone postavite v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` aplikacije (njenem vnosu v zaganjalniku):

- Datoteka, ki se konča z `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča z `.svg.tpl`, je narisana v barvah teme: zapišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}` tja, kjer naj bo barva.
- Dodajte `preview.png`, da svoj nabor prikažete v izbirniku. Brez nje Omarchy nariše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče, od katerega lahko začnete. Če želite spremeniti eno ikono privzetega nabora, svojo različico postavite v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo za vaš disk, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, besedilo, poudarne in rdeče barve, zato ni ločenega videza za odklepanje, ki bi ga morali izbrati. Na računalnikih Mac z Apple Silicon zaslon z geslom za disk ne glede na temo obdrži privzeti videz Omarchy.

![Zaslon z geslom za disk v treh temah, vsaka z logotipom Omarchy in poljem za geslo v barvah te teme](images/themes-login.webp)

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
