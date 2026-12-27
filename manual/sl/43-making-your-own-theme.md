# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Obstajajo trije načini, kako jo izdelate:

- **Z agentom.** V panelu agentov izberite _Vibe Studios > Theme_, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio temo nariše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite meni in panele, in znova, da vidite samo ozadje, sami spremenite katero koli barvo ali ozadje in pritisnite _Uporabi temo_, ko vam je všeč. Označite _Celotna tema_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, vrzeli in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _V tej temi_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagodite po svojih željah.
- **Z Aether.** Priložena aplikacija Aether vam omogoča, da ustvarite novo temo z ljubkim grafičnim vmesnikom, s katerim se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, vnosno metodo in izbirnik deljenja zaslona
- Osvetlitev tipkovnice
- Več orodij z umetno inteligenco (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh datoteke `colors.toml` nastavite `mode = "light"`. Nato se samodejno poveže s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren teme odložite prazno datoteko z imenom `light.mode`.)

### Zaslona ob zagonu in prijavi

Zaslon, ki ob zagonu zahteva geslo za pogon, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njeni `background`, pri čemer je polje za geslo v njeni `foreground` in `red` za napačno geslo. Zanju ni treba priložiti ničesar dodatnega, tema pa lahko: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa ikone zaslona za zaustavitev. Narišite ju kot pikselno grafiko velikosti do 320 krat 200 pikslov in 16 barv. Večje se skrčijo na to velikost. Datoteka `unlock.png` ali `preview-unlock.png` ob `colors.toml` se ne uporabi. Na računalnikih Apple Silicon Mac zaslon za geslo za pogon ohrani privzeti videz Omarchy ne glede na temo.

### Zagonski zvok

Tema vas lahko ob prijavi pozdravi z zvokom. V koren teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav` dolg približno dve sekundi; vse, kar presega dve sekundi in pol, se odreže. Zagonski zvoki so izklopljeni, dokler jih ne vklopite pod _Videz > Zvoki > Zagon_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko gre dlje od barv in prinese svoje od vsakega od teh. Prikazujejo se, dokler je vaša tema vklopljena, in tisto, kar so si ljudje izbrali sami, se vrne z naslednjo temo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md).
- `cursors/` vsebuje miškine kazalce, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali senčilnik `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. `family`, ime pisave, in `file`, njena datoteka v mapi, izbereta eno: pod `[font]` v `shell.toml` za temo s `colors.toml` ali pod `[shell.font]` za temo s `theme.toml`, ki vsebuje celotno temo in prevzame mesto `colors.toml`. Terminal ohrani pisavo, ki so si jo ljudje izbrali.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. Odložite datoteko v `~/.config/omarchy/themed/` z imenom po konfiguraciji, ki jo ustvari, plus končnico `.tpl`, ter zapišite konfiguracijo z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot ogradami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko to uporabite tudi za preglasitev tega, kako se tematizira vgrajena aplikacija.

### Deljenje vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Videz > Tema > Namesti_ v meniju Omarchy (`Super + Space`) s tem URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. To `[themename]` postane ime imenika teme, zato zanjo veljajo pravila:

- Začeti se mora s črko, številko ali podčrtajem.
- Preostanek lahko vsebuje črke, številke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Vašo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev teme nekoga drugega naj spremeni videz vašega namizja, nikoli pa tega, kar se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka in Omarchy uporabi vse.
- **Tema, nameščena iz repozitorija nekoga drugega** z `omarchy theme install`, ohrani vse, kar je barva, in izgubi peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se iz nameščene teme izpusti in zakaj:

| Datoteka | Zakaj je izpuščena |
| --- | --- |
| Vsaka datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš komponitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala poimenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Poimenuje razširitev VSCode, ki jo je treba namestiti |

Razen če ima tema `theme.toml`, vse drugo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo tisto, kar je bilo izpuščeno, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej temo delite, je ne gradite okoli teh datotek. Enak videz raje vstavite v `theme.toml` in deloval bo za vse, ki jo namestijo.

Omarchy obe vrsti razlikuje po tem, ali ima tema v sebi svoj repozitorij git, kar je tisto, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence in animacije, vrstico, meni in panele, miškine kazalce ter logotip v razdelku About. Nato so ob njej samo slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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

Med njima preklapljate z `omarchy theme mode light` in `omarchy theme mode dark`. [Vsaka nastavitev je navedena tukaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
