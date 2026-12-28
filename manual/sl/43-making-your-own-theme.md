# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka barv, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se nastavitve za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** Izberite _Vibe Studios > Theme_ na plošči agentov, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio temo nariše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite meni in plošče, in še enkrat, da vidite samo ozadje, sami spremenite katerokoli barvo ali ozadje in pritisnite _Apply theme_, ko vam je všeč. Označite _A full theme_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, vrzeli in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _In this theme_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje raste.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagajajte, dokler vam ne bo povsem po godu.
- **Z aplikacijo Aether.** Priložena aplikacija Aether vam omogoča, da novo temo ustvarite z ljubkim GUI, se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira `colors.toml`

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje nastavitev za:

- Celotno lupino Omarchy (zgornjo vrstico, meni, obvestila, OSD in zaklenjeni zaslon) ter Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh svoje `colors.toml` nastavite `mode = "light"`. Nato bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren svoje teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu vpraša za geslo pogona, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njeni `background`, pri čemer je polje za geslo v njeni `foreground`, `red` pa za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, tema pa lahko: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa ikone zaslona za zaustavitev. Narišite ju kot pikselno grafiko velikosti do 320 krat 200 pikslov in 16 barv. Večji sta pomanjšani na to velikost. `unlock.png` ali `preview-unlock.png` ob `colors.toml` se ne uporabi. Na računalnikih Apple Silicon Mac zaslon za geslo pogona ohrani privzeti videz Omarchy ne glede na temo.

### Zvok ob zagonu

Tema vas lahko ob prijavi pozdravi z zvokom. V koren svoje teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar presega dve sekundi in pol, se odreže. Zvoki ob zagonu so izklopljeni, dokler jih ne vklopite pod _Appearance > Sounds > Startup_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko preseže barve in od vsakega prinese svoje. Prikazujejo se, dokler je vaša tema vklopljena, in tisto, kar so si ljudje izbrali sami, se vrne z naslednjo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md).
- `cursors/` vsebuje miškine kazalce, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali shader `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. `family`, ime pisave, in `file`, njena datoteka v mapi, izbereta eno: pod `[font]` v `shell.toml` za temo s `colors.toml` ali pod `[shell.font]` za temo s `theme.toml`, ki vsebuje celotno temo in prevzame mesto `colors.toml`. Terminal obdrži pisavo, ki so si jo ljudje izbrali.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki je ni na zgornjem seznamu, lahko Omarchy sami naučite, da jo tematizira s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po nastavitvi, ki jo ustvari, s pripono `.tpl`, in nastavitev zapišite z nadomestki `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostankom palete. Ob vsaki menjavi teme se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko s tem tudi prepišete, kako se tematizira vgrajena aplikacija.

### Distribucija vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, na primer GitHub. Nato jo lahko ljudje namestijo z _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`) s tem URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se bo po namestitvi v meniju za izbiro teme pravilno prikazala samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Karkoli drugega, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme naj spremeni videz vašega namizja, nikoli pa tega, kar poganja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje karkoli želite. To je vaš računalnik in vaša datoteka in Omarchy uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vašem računalniku poganjale kodo.

Kaj se odstrani iz nameščene teme in zakaj:

| Datoteka | Zakaj se odstrani |
| --- | --- |
| Vsaka datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš kompositor požene ob prijavi |
| Nastavitve terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Nastavitev terminala poimenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Poimenuje razširitev za VSCode, ki naj se namesti |

Razen če ima tema `theme.toml`, vse drugo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo tisto, kar je bilo odstranjeno, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej distribuirate temo, je ne gradite okoli teh datotek. Isti videz raje vstavite v `theme.toml` in deloval bo za vsakogar, ki jo namesti.

Omarchy obe vrsti loči po tem, ali ima tema v sebi lasten repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence, animacije, naslovne vrstice in okvirje slik, vrstico, meni in plošče, miškine kazalce ter logotip v About. Nato so ob njem le še slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Med njima preklapljajte z `omarchy theme mode light` in `omarchy theme mode dark`. [Vsaka nastavitev je navedena tukaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
