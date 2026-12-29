# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena barvna datoteka, `colors.toml`, ki jo Omarchy spremeni v ujemajoče se konfiguracije za vsako aplikacijo, ki jo oblikuje. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** V plošči z agenti izberite _Vibe Studios > Theme_, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio temo nariše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite meni in plošče, in še enkrat, da vidite samo ozadje, sami spremenite katero koli barvo ali ozadje in pritisnite _Uporabi temo_, ko vam je všeč. Označite _Celotna tema_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, razmike in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _V tej temi_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato pa jo prilagajajte po mili volji.
- **Z Aether.** Priložena aplikacija Aether vam omogoča, da z ljubkim grafičnim vmesnikom ustvarite novo temo, se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj oblikuje colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporablja za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (vrhnja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh svoje datoteke `colors.toml` nastavite `mode = "light"`. Nato bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu vpraša po geslu za disk, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, pri čemer je polje za geslo v njenem `foreground`, `red` pa za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, tema pa lahko: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa mesto ikone zaslona za zaustavitev. Majhne slike do 320 krat 200 slikovnih pik so obravnavane kot pixel art in povečane v celih korakih; večje slike so gladko upodobljene v polni ločljivosti (do 1920 krat 1200 za odklepanje in 960 krat 540 za zaustavitev). Datoteka `unlock.png` ali `preview-unlock.png` poleg `colors.toml` se ne uporabi. Na računalnikih Mac s procesorjem Apple Silicon zaslon za geslo za disk obdrži privzeti videz Omarchy, ne glede na temo.

### Zvok ob zagonu

Tema vas lahko ob prijavi pozdravi z zvokom. V koren teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar presega dve sekundi in pol, je odrezano. Zvoki ob zagonu so izklopljeni, dokler jih ne vklopite pod _Videz > Zvoki > Zagon_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko gre dlje od barv in prinese tudi svoje od vsakega od tega. Prikazane so, dokler je vaša tema aktivna, izbor, ki so si ga ljudje nastavili sami, pa se vrne z naslednjo temo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md).
- `cursors/` vsebuje miškine kazalce, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali senčilnik `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. `family`, ime pisave, in `file`, njena datoteka v mapi, izbereta eno: pod `[font]` v `shell.toml` pri temi s `colors.toml` ali pod `[shell.font]` pri temi s `theme.toml`, ki vsebuje celotno temo in nadomesti `colors.toml`. Terminal obdrži pisavo, ki so si jo ljudje izbrali sami, razen če ima `theme.toml` pod `[terminal]` vrednost `font`.

### Oblikovanje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo oblikovati, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po konfiguraciji, ki jo ustvari, plus končnica `.tpl`, in konfiguracijo zapišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot nadomestnimi oznakami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred Omarchyjevimi, zato lahko s tem tudi preglasite, kako se oblikuje vgrajena aplikacija.

### Deljenje vaše teme

Če želite deliti svojo temo, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z URL-jem prek _Videz > Tema > Namesti_ v meniju Omarchy (`Super + Space`).

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se bo po namestitvi v meniju za izbiro teme pravilno prikazala samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, kot je presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Vašo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme naj spremeni videz vašega namizja, nikoli pa tega, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, izgubi pa peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se iz nameščene teme zavrže in zakaj:

| Datoteka | Zakaj se zavrže |
| --- | --- |
| Katera koli datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš kompozitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Imenuje razširitev za VSCode, ki naj se namesti |

Razen če ima tema `theme.toml`, vse ostalo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo zavrženo se na vašem računalniku znova ustvari iz `colors.toml`. Če torej delite temo, je ne gradite okoli teh datotek. Enak videz raje vstavite v `theme.toml` in deloval bo za vse, ki jo namestijo.

Omarchy vrsti loči po tem, ali ima tema v sebi lasten repozitorij git, ki ga `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, razmike, vogale, sence, animacije, naslovne vrstice in okvirje slik, vrstico, meni in plošče, miškine kazalce ter logotip v razdelku About. Lahko tudi razporedi vrstico, dok in ikone na namizju, vaše pa se vrnejo, ko preklopite na drugo temo. Takrat so poleg nje samo slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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
