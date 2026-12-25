# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka barv, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** V plošči agentov izberite _Make something cool > Theme_, iz zaganjalnika aplikacij odprite Theme Studio ali zaženite `omarchy studio theme` ter opišite videz, razpoloženje ali kraj. Theme Studio temo nariše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite ozadje brez oken, sami spremenite katero koli barvo ali ozadje in pritisnite _Apply theme_, ko vam je všeč.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagodite po svojih željah.
- **Z Aether.** Priložena aplikacija Aether vam omogoča, da ustvarite novo temo z lepim grafičnim vmesnikom za igranje z barvami in iskanje ozadij. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporablja za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, vnosno metodo in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh svoje datoteke `colors.toml` nastavite `mode = "light"`. Nato bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren teme odložite prazno datoteko z imenom `light.mode`.)

### Zaslona za zagon in prijavo

Zaslon, ki ob zagonu vpraša za geslo pogona, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njeni `background`, pri čemer je polje za geslo v njeni `foreground`, `red` pa za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, temina `unlock.png` ali `preview-unlock.png` pa se ne uporablja. Na računalnikih Apple Silicon Mac zaslon za geslo pogona ohrani privzeti videz Omarchy ne glede na temo.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. Odložite datoteko v `~/.config/omarchy/themed/`, poimenovano po konfiguraciji, ki jo ustvari, plus pripona `.tpl`, in napišite konfiguracijo s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` ter preostankom palete kot ogradami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vsako spremenljivko, ki jo lahko uporabite, poleg modifikatorjev `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalne RGB. Vaše predloge imajo prednost pred lastnimi predlogami Omarchy, zato lahko to uporabite tudi za prepisovanje načina, kako se tematizira vgrajena aplikacija.

### Distribucija vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`) s tem URL-jem.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, je ob namestitvi zavrnjeno.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme bi morala spremeniti videz vašega namizja, nikoli pa tega, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka in Omarchy uporabi vse od tega.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se zavrže iz nameščene teme in zakaj:

| Datoteka | Zakaj je zavržena |
| --- | --- |
| Katera koli datoteka `.lua` | Temina `hyprland.lua` je Lua, ki jo vaš kompozitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Imenuje razširitev VSCode, ki jo je treba namestiti |

Vse drugo še vedno deluje točno tako, kot je napisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi so vsi ohranjeni. Samo to, kar je bilo zavrženo, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej distribuirate temo, je ne gradite okoli teh datotek.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar za seboj pusti `omarchy theme install`, ko ga klonira.
