# Ustvarjanje lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** V plošči agentov izberite _Vibe Studios > Theme_, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` ter opišite videz, razpoloženje ali kraj. Theme Studio temo nariše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite ozadje brez oken, sami spremenite katero koli barvo ali ozadje in pritisnite _Uporabi temo_, ko vam je všeč.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagajajte po mili volji.
- **Z Aether.** Priložena aplikacija Aether vam omogoča, da z lepim GUI ustvarite novo temo, se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (vrstica na vrhu, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, nastavite `mode = "light"` na vrhu svoje `colors.toml`. Nato se bo samodejno povezala s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren svoje teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za disk, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njeni `background`, pri čemer je polje za geslo v njeni `foreground`, `red` pa za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, temina `unlock.png` ali `preview-unlock.png` pa se ne uporablja. Pri računalnikih Mac z Apple Silicon zaslon za geslo za disk ohrani privzeti videz Omarchy ne glede na temo.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. Odložite datoteko v `~/.config/omarchy/themed/`, poimenovano po konfiguraciji, ki jo ustvari, plus končnica `.tpl`, in konfiguracijo napišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot ogradami. Ob vsaki zamenjavi teme se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vsako spremenljivko, ki jo lahko uporabite, plus modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred Omarchyjevimi, zato lahko s tem tudi preglasite, kako se tematizira vgrajena aplikacija.

### Distribucija vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Videz > Tema > Namesti_ v meniju Omarchy (`Super + Space`) s tem URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže kot samo `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, številko ali podčrtajem.
- Preostanek lahko vsebuje črke, številke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme naj spremeni, kako vaše namizje izgleda, nikoli pa, kaj poganja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaša naprava in vaša datoteka in Omarchy uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vaši napravi poganjale kodo.

Kaj se iz nameščene teme zavrže in zakaj:

| File | Why it's dropped |
| --- | --- |
| Katera koli datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš kompozitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navede program, ki ga vaš terminal zažene |
| `vscode.json` | Določa razširitev za VSCode, ki naj se namesti |

Razen če ima tema `theme.toml`, vse ostalo še vedno deluje točno tako, kot je napisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi se vsi obdržijo. Samo to, kar je bilo zavrženo, se na vaši napravi znova ustvari iz `colors.toml`. Če torej distribuirate temo, je ne gradite okoli teh datotek. Enak videz namesto tega vstavite v `theme.toml` in deloval bo pri vseh, ki jo namestijo.

Omarchy obe vrsti razlikuje po tem, ali ima tema v sebi lasten repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence in animacije, vrstico, meni in plošče, kazalce miške ter logotip v O programu. Potem so poleg nje samo slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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
