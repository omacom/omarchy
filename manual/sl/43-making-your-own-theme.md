# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Obstajajo trije načini, kako jo izdelate:

- **Z agentom.** Izberite _Vibe Studios > Tema_ na plošči agentov, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` ter opišite videz, razpoloženje ali kraj. Theme Studio temo riše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite meni in plošče, in še enkrat, da vidite samo ozadje, sami spremenite katero koli barvo ali ozadje in pritisnite _Uporabi temo_, ko vam je všeč. Označite _Celotna tema_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, vrzeli in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _V tej temi_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagodite po svojih željah.
- **Z aplikacijo Aether.** Priložena aplikacija Aether vam omogoča ustvarjanje nove teme z ljubkim grafičnim vmesnikom, s katerim se lahko igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornjo vrstico, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik deljenja zaslona
- Osvetlitev tipkovnice
- Več orodij umetne inteligence (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrhu datoteke `colors.toml` nastavite `mode = "light"`. Nato bo samodejno združena s svetlim načinom za vse aplikacije. (Enako deluje, če v koren teme odložite prazno datoteko z imenom `light.mode`.)

### Zaslona ob zagonu in prijavi

Zaslon, ki ob zagonu zahteva geslo za pogon, in prijavni zaslon rišeta logotip Omarchy v barvi `accent` vaše teme na njeni barvi `background`, pri čemer je polje za geslo v njeni barvi `foreground`, napačno geslo pa v barvi `red`. Zanju vam ni treba priložiti ničesar dodatnega, datoteka `unlock.png` ali `preview-unlock.png` teme pa se ne uporabi. Na računalnikih Apple Silicon Mac zaslon za geslo za pogon ohrani privzeti videz Omarchy ne glede na temo.

### Zvok ob prijavi

Tema vas lahko ob prijavi pozdravi z zvokom. V koren teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar presega dve sekundi in pol, je odrezano. Zvoki ob prijavi so izklopljeni, dokler jih ne vklopite pod _Videz > Zvoki > Zagon_, kjer se tudi predvaja zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko gre dlje od barv in prinese svoje različice vsakega od teh. Prikazujejo se, dokler je vaša tema vklopljena, tisto, kar so si ljudje izbrali sami, pa se vrne z naslednjo temo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md).
- `cursors/` vsebuje kazalce miške, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje datoteko `screensaver.mp4`, ki se predvaja v zanki, ali senčnik `screensaver.frag`, ki ga izriše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. `family`, ime pisave, in `file`, njena datoteka v mapi, izbereta eno: pod `[font]` v `shell.toml` za temo z datoteko `colors.toml` ali pod `[shell.font]` za temo z datoteko `theme.toml`, ki vsebuje celotno temo in nadomešča `colors.toml`. Terminal ohrani pisavo, ki so si jo ljudje izbrali sami.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki je ni na zgornjem seznamu, lahko Omarchy sami naučite, da jo tematizira, s predlogo. Odložite datoteko v `~/.config/omarchy/themed/`, poimenovano po konfiguraciji, ki jo ustvari, plus pripona `.tpl`, in konfiguracijo zapišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot ograde. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je popolnoma komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vsako spremenljivko, ki jo lahko uporabite, poleg modifikatorjev `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalne RGB. Vaše predloge imajo prednost pred lastnimi predlogami Omarchy, zato lahko to uporabite tudi za preglasitev načina tematiziranja vgrajene aplikacije.

### Deljenje vaše teme

Če želite deliti svojo temo, jo postavite na javni strežnik git, kot je GitHub. Ljudje jo nato lahko namestijo z _Videz > Tema > Namesti_ v meniju Omarchy (`Super + Space`) s tem URL-jem.

Poimenujte repozitorij `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, številko ali podčrtajem.
- Preostali del lahko vsebuje črke, številke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, je ob namestitvi zavrnjeno.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vse namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme naj spremeni videz vašega namizja, nikoli pa tega, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse od tega.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vašem računalniku izvajale kodo.

Kaj se iz nameščene teme odstrani in zakaj:

| Datoteka | Zakaj je odstranjena |
| --- | --- |
| Katera koli datoteka `.lua` | Datoteka `hyprland.lua` teme je Lua, ki jo vaš sestavljalnik zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala poimenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Poimenuje razširitev VSCode, ki jo je treba namestiti |

Razen če tema ima `theme.toml`, vse drugo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo tisto, kar je bilo odstranjeno, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej delite temo, je ne gradite okoli teh datotek. Enak videz raje vstavite v `theme.toml` in deloval bo za vse, ki jo namestijo.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar je tisto, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

Datoteka `theme.toml` lahko vsebuje vse: barve, prosojnost terminalov, postavitev oken, vrzeli, vogale, sence in animacije, vrstico, meni in plošče, kazalce miške ter logotip v razdelku O programu. Potem so ob njej samo slike, starejše datoteke pa so prezrte. Vsebuje lahko tudi svetlo in temno različico teme:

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
