# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka barv, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** Izberite _Vibe Studios > Theme_ na plošči agentov, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio nariše temo kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite ozadje brez oken, sami spremenite katero koli barvo ali ozadje in pritisnite _Uporabi temo_, ko vam je všeč.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagodite po svojih željah.
- **Z aplikacijo Aether.** Vključena aplikacija Aether vam omogoča, da z lepim grafičnim vmesnikom ustvarite novo temo, se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) ter Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh datoteke `colors.toml` nastavite `mode = "light"`. Nato bo samodejno združena s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu vpraša za geslo pogona, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, pri čemer je polje za geslo v njeni barvi `foreground`, `red` pa za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, datoteka `unlock.png` ali `preview-unlock.png` teme pa se ne uporablja. Na računalnikih Mac z Apple Silicon zaslon za geslo pogona ohrani privzeti videz Omarchy ne glede na temo.

### Zvok ob zagonu

Tema vas lahko ob prijavi pozdravi z zvokom. V koren teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar presega dve sekundi in pol, je odrezano. Zvoki ob zagonu so izklopljeni, dokler jih ne vklopite pod _Videz > Zvoki > Zagon_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po konfiguraciji, ki jo ustvari, s končnico `.tpl`, in konfiguracijo zapišite z oznakami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot nadomestnimi oznakami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vsako spremenljivko, ki jo lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko s tem tudi preglasite, kako se tematizira vgrajena aplikacija.

### Razširjanje vaše teme

Če želite deliti svojo temo, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Videz > Tema > Namesti_ v meniju Omarchy (`Super + Space`) s tem naslovom URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male črke.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, je ob namestitvi zavrnjeno.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vse namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete zahtevo za združitev v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme bi morala spremeniti videz vašega namizja, nikoli pa tega, kar se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se iz nameščene teme izpusti in zakaj:

| Datoteka | Zakaj je izpuščena |
| --- | --- |
| Katera koli datoteka `.lua` | Datoteka `hyprland.lua` teme je Lua, ki jo vaš kompozitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala poimenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Poimenuje razširitev VSCode, ki jo je treba namestiti |

Če tema nima datoteke `theme.toml`, vse drugo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi se vsi ohranijo. Samo to, kar je bilo izpuščeno, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej razširjate temo, je ne gradite okoli teh datotek. Enak videz raje vstavite v `theme.toml` in deloval bo za vsakogar, ki jo namesti.

Omarchy obe vrsti razlikuje po tem, ali ima tema v sebi lasten repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

Datoteka `theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence in animacije, vrstico, meni in plošče, kazalce miške ter logotip v razdelku O programu. Nato so poleg nje samo slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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
