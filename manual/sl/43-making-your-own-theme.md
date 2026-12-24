# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** V plošči z agenti izberite _Ustvari nekaj kul > Tema_, iz zaganjalnika aplikacij odprite Theme Studio ali zaženite `omarchy studio theme` ter opišite videz, razpoloženje ali kraj. Theme Studio temo riše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite ozadje brez oken, sami spremenite katero koli barvo ali ozadje in pritisnite _Uporabi temo_, ko vam je všeč.
- **Ročno.** Kot osnovo kopirajte eno od obstoječih tem (poglejte v `/usr/share/omarchy/themes`), nato pa jo prilagodite po svojih željah.
- **Z Aether.** Priložena aplikacija Aether vam omogoča, da novo temo ustvarite z lepim grafičnim vmesnikom za igranje z barvami in iskanje ozadij. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporablja za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice v ozadju
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh svoje `colors.toml` nastavite `mode = "light"`. Nato se bo samodejno povezala s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren svoje teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za pogon, in prijavni zaslon rišeta logotip Omarchy v barvi `accent` vaše teme na njeni `background`, pri čemer je polje za geslo v njeni `foreground`, `red` pa za napačno geslo. Zanjima ni treba priložiti ničesar dodatnega, temina `unlock.png` ali `preview-unlock.png` pa se ne uporablja. Na računalnikih Mac z Apple Silicon zaslon za geslo za pogon obdrži privzeti videz Omarchy, ne glede na temo.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po konfiguraciji, ki jo ustvari, plus pripona `.tpl`, in konfiguracijo napišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot nadomestnimi oznakami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana `alacritty.toml.tpl.sample`, ki jo lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalne RGB. Vaše predloge imajo prednost pred Omarchyjevimi, zato lahko to uporabite tudi za preglasitev načina tematiziranja vgrajene aplikacije.

### Deljenje vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Namesti > Slog > Tema_ v meniju Omarchy (`Super + Space`) s tem URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanjo veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vse namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev teme nekoga drugega naj spremeni videz vašega namizja, nikoli pa tega, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse.
- **Tema, nameščena iz repozitorija nekoga drugega** z `omarchy theme install`, obdrži vse, kar je barva, izgubi pa peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se iz nameščene teme zavrže in zakaj:

| Datoteka | Zakaj se zavrže |
| --- | --- |
| Katera koli datoteka `.lua` | Temina `hyprland.lua` je Lua, ki jo vaš sestavljalnik zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program, ki ga zažene vaš terminal |
| `vscode.json` | Imenuje razširitev za VSCode, ki se namesti |

Vse drugo še vedno deluje točno tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi se vsi ohranijo. Samo to, kar je bilo zavrženo, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej temo delite, je ne gradite okoli teh datotek.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar je tisto, kar `omarchy theme install` pusti za seboj, ko klonira.
