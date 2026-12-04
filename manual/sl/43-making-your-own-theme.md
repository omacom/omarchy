# Izdelava lastne teme

Svoje teme lahko dodate v `~/.config/omarchy/themes`. Preprosto kopirajte eno od obstoječih kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagodite po svojih željah. Dokler je vaša tema v tej mapi, bo vključena v meni za izbiro teme.

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Ta določa nabor barv, ki se nato uporabi za ustvarjanje konfiguracij za terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome in druge brskalnike Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, aplikacije Qt, osvetlitev tipkovnice, vnosno metodo, izbirnik za deljenje zaslona, ikone aplikacij, več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr) in celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon).

Za ustvarjanje nove teme lahko uporabite tudi priloženo aplikacijo Aether z ljubkim grafičnim vmesnikom, s katerim se lahko igrate z barvami in iščete ozadja. Preprosto jo zaženite iz mreže aplikacij s `Super + Alt + Space`.

### Kaj lahko vsebuje nameščena tema

Tema, ki jo sami napišete v `~/.config/omarchy/themes`, lahko vsebuje karkoli želite — to je vaš računalnik in vaša datoteka, Omarchy pa uporabi vse.

Tema, ki jo namestite iz repozitorija nekoga drugega z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vašem računalniku zagnale kodo: katerokoli datoteko `.lua`, konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) in `vscode.json`. `hyprland.lua` teme je Lua, ki jo vaš kompozitor zažene ob prijavi, konfiguracija terminala imenuje program, ki ga zažene vaš terminal, `vscode.json` pa imenuje razširitev VSCode, ki jo je treba namestiti. Namestitev tuje teme bi morala spremeniti videz vašega namizja, nikoli pa tega, kaj se na njem izvaja.

Vse ostalo še vedno deluje natanko tako, kot je zapisal avtor teme — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja in predogledi so vsi ohranjeni. Le tisto, kar je bilo zavrženo, se na vašem računalniku znova ustvari iz `colors.toml`.

Omarchy obe loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira. Tako tema, ki ste jo napisali sami, ostane vaša, tista, ki ste jo prenesli z interneta, pa ostane zgolj barve.

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh svoje datoteke `colors.toml` nastavite `mode = "light"`. Potem bo samodejno povezana s svetlim načinom za vse aplikacije. (Stari način, pri katerem v koren teme odložite prazno datoteko z imenom `light.mode`, prav tako še vedno deluje.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za pogon, in prijavni zaslon izrišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, s poljem za geslo v njenem `foreground` in `red` za napačno geslo. Zanje ni treba dodati ničesar dodatnega: Omarchy ne uporablja več `unlock.png` ali `preview-unlock.png` teme. Na računalnikih Mac z Apple Silicon zaslon za geslo za pogon obdrži privzeti videz Omarchy ne glede na temo.

### Uporaba teme v aplikacijah, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki je ni na tem seznamu, lahko Omarchy sami naučite, kako zanjo uporabiti temo, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po konfiguraciji, ki jo ustvari, zraven pa dodajte končnico `.tpl`, in konfiguracijo zapišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot nadomestnimi znaki. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate — navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko s tem tudi preglasite, kako se tema uporabi za vgrajeno aplikacijo.

### Distribucija vaše teme

Če želite svojo temo distribuirati, da jo lahko uporabljajo tudi drugi, jo morate objaviti na javnem strežniku git, kot je GitHub. Nato jo lahko ljudje namestijo z _Install > Style > Theme_ v meniju Omarchy s tem URL-jem. Priporočljivo je, da upoštevate dogovor o poimenovanju `omarchy-[themename]-theme`, saj se bo tema po namestitvi v meniju za izbiro teme pravilno prikazala samo kot `[themename]`.

Ta preostali `[themename]` postane ime imenika teme, zato mora biti takšno, ki ga Omarchy lahko varno posreduje naprej: začeti se mora s črko, številko ali podčrtajem, preostali del pa lahko vsebuje črke, številke, `.`, `_`, `+` in `-`. Velike črke se za vas pretvorijo v male, vse drugo — presledek, narekovaj, neangleški znak — pa se ob namestitvi zavrne, namesto da bi se pretvorilo v ime imenika. Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Ne pozabite, da se ob namestitvi iz repozitorija vse datoteke `.lua`, konfiguracije terminala ali `vscode.json`, ki jih tema vsebuje, zavržejo, zato teme ne gradite okoli njih.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).
