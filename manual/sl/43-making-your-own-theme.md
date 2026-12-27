# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, za katero ustvari temo. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Ustvarite jo lahko na tri načine:

- **Z agentom.** V plošči z agenti izberite _Vibe Studios > Theme_, iz zaganjalnika aplikacij odprite Theme Studio ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio temo med delom vašega agenta nariše kot namizje. Kliknite namizje, da vidite ozadje brez oken, sami spremenite katero koli barvo ali ozadje in pritisnite _Apply theme_, ko vam je všeč.
- **Ročno.** Za osnovo kopirajte eno od obstoječih tem (poiščite jih v `/usr/share/omarchy/themes`), nato pa jo prilagodite po svojih željah.
- **Z aplikacijo Aether.** Priložena aplikacija Aether vam omogoča, da z ljubkim vmesnikom GUI ustvarite novo temo, se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj pokrije colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh datoteke `colors.toml` nastavite `mode = "light"`. Nato bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v korensko mapo teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za disk, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, polje za geslo je v njeni barvi `foreground`, `red` pa se uporabi za napačno geslo. Zanju ni treba priložiti ničesar dodatnega, datoteka `unlock.png` ali `preview-unlock.png` teme pa se ne uporabi. Na računalnikih Mac z Apple Silicon zaslon za geslo za disk ne glede na temo ohrani privzeti videz Omarchy.

### Uporaba tem v aplikacijah, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki je ni na zgornjem seznamu, lahko Omarchy sami naučite, kako zanjo uporabiti temo, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, imenovano po konfiguraciji, ki jo ustvari, s končnico `.tpl`, in konfiguracijo zapišite tako, da kot ogrado uporabite `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto. Datoteka se ob vsaki zamenjavi teme znova ustvari z barvami te teme.

V tej mapi je za kopiranje na voljo podrobno komentirana datoteka `alacritty.toml.tpl.sample`. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalne vrednosti RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko na ta način tudi preglasite uporabo teme za vgrajeno aplikacijo.

### Distribucija vaše teme

Če želite svojo temo deliti z drugimi, jo objavite na javnem strežniku git, na primer GitHub. Nato jo lahko ljudje namestijo s tem naslovom URL prek možnosti _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`).

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se bo po namestitvi v meniju za izbiro teme pravilno prikazala samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanjo veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- V preostanku so lahko črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se namesto vas pretvorijo v male.
- Vse drugo, kot je presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj sme vsebovati nameščena tema

Namestitev tuje teme bi morala spremeniti videz vašega namizja, nikoli pa ne, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, izgubi pa peščico datotek, ki bi na vašem računalniku zagnale kodo.

Kaj se iz nameščene teme izpusti in zakaj:

| Datoteka | Zakaj je izpuščena |
| --- | --- |
| Katera koli datoteka `.lua` | Datoteka `hyprland.lua` teme je koda Lua, ki jo vaš komponitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Imenuje razširitev za VSCode, ki naj se namesti |

Vse drugo deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi se ohranijo. Samo kar je bilo izpuščeno, se na vašem računalniku znova ustvari iz `colors.toml`. Če torej distribuirate temo, je ne gradite okoli teh datotek.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.
