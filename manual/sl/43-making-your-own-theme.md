# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, iz katere Omarchy ustvari ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na dva načina:

- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato pa jo prilagodite po svojih željah.
- **Z aplikacijo Aether.** Priložena aplikacija Aether vam omogoča, da z ljubkim vmesnikom GUI ustvarite novo temo, se igrate z barvami in iščete ozadja. Zaženete jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornjo vrstico, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh datoteke `colors.toml` nastavite `mode = "light"`. Potem bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren vaše teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za pogon, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njeni `background`, pri čemer je polje za geslo v njeni `foreground`, `red` pa za napačno geslo. Zanju ni treba priložiti ničesar dodatnega, temina `unlock.png` ali `preview-unlock.png` pa se ne uporablja. Pri računalnikih Mac z Apple Silicon zaslon za geslo pogona ohrani privzeti videz Omarchy, ne glede na temo.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po konfiguraciji, ki jo ustvari, s končnico `.tpl`, in konfiguracijo zapišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` ter preostankom palete kot ogradi. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko s tem tudi preglasite, kako se tematizira vgrajena aplikacija.

### Distribucija vaše teme

Če želite svojo temo deliti, jo objavite na javnem strežniku git, kot je GitHub. Ljudje jo lahko nato namestijo s tem URL-jem prek _Namesti > Slog > Tema_ v meniju Omarchy (`Super + Space`).

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se bo po namestitvi v meniju za izbiro teme pravilno prikazovala zgolj kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanjo veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Karkoli drugega, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Torej se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme naj spremeni videz vašega namizja, nikoli pa tega, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar želite. To je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, izgubi pa peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se iz nameščene teme izloči in zakaj:

| Datoteka | Zakaj je izločena |
| --- | --- |
| Vsaka datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš sestavljalnik zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navede program, ki ga vaš terminal zažene |
| `vscode.json` | Navede razširitev za VSCode, ki jo je treba namestiti |

Vse drugo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi se vsi obdržijo. Samo izločeno se na vašem računalniku znova ustvari iz `colors.toml`. Če torej distribuirate temo, je ne gradite okoli teh datotek.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za sabo, ko jo klonira.
