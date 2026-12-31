# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** Izberite _Vibe Studios > Theme_ v plošči agentov, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio temo riše kot namizje, medtem ko vaš agent dela na njej. Preklapljajte jo med okni, menijem in ploščami ter samo ozadjem, sami spremenite katero koli barvo ali ozadje in pritisnite _Apply theme_, ko vam je všeč. Izberite _Full theme_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, vrzeli in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _Add to this theme_ doda, kar temi manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kopirajte eno od obstoječih tem kot osnovo (poglejte v `/usr/share/omarchy/themes`), nato jo prilagodite po svojih željah.
- **Z Aether.** Vključena aplikacija Aether vam omogoča, da novo temo ustvarite s prijetnim GUI, v katerem se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij z `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporablja za ustvarjanje konfiguracij za:

- celotno lupino Omarchy (zgornja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- osvetlitev ozadja tipkovnice
- več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, nastavite `mode = "light"` na vrhu svoje datoteke `colors.toml`. Nato bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren svoje teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu vpraša za geslo pogona, in prijavni zaslon rišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, polje za geslo pa v njenem `foreground` in `red` za napačno geslo. Zanju ni treba priložiti ničesar dodatnega, tema pa lahko: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa ikone zaslona za zaustavitev. Majhne slike do 320 krat 200 slikovnih pik so obravnavane kot pixel art in povečane v celih korakih; večje slike se upodobijo gladko v polni ločljivosti (do 1920 krat 1200 za odklepanje in 960 krat 540 za zaustavitev). Da se slika premika, dodajte njene naslednje sličice poleg nje kot `unlock-2.png`, `unlock-3.png` in tako naprej (ali `shutdown-2.png`), do 16 enake velikosti: slika za odklepanje se predvaja, medtem ko se pogon odklepa, slika za zaustavitev pa, dokler se naprava ne izklopi. `unlock.png` ali `preview-unlock.png` poleg `colors.toml` se ne uporablja. Na računalnikih Mac z Apple Silicon zaslon za geslo pogona ohrani privzeti videz Omarchy ne glede na temo.

### Zvok ob zagonu

Tema vas lahko ob prijavi pozdravi z zvokom. Dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi, v koren svoje teme; vse, kar je daljše od dveh sekund in pol, se odreže. Zvoki ob zagonu so izklopljeni, dokler jih ne vklopite pod _Appearance > Sounds > Startup_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Da ga slišite znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko preseže barve in prinese svoje od vsakega od teh. Vidne so, dokler je vaša tema aktivna, in izbire, ki so si jih ljudje nastavili sami, se vrnejo ob naslednji temi:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md). Če želite uporabiti nabor, ki ga Omarchy že ima, ga namesto tega poimenujte v `theme.toml`: `name = "Cutout"` pod `[icons]`. Z obojim gredo vaše ikone čez ta nabor.
- `cursors/` vsebuje kazalce miške, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali senčilnik `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. Izbiro določita `family`, ime pisave, in `file`, njena datoteka v mapi: pod `[font]` v `shell.toml` za temo s `colors.toml` ali pod `[shell.font]` za temo s `theme.toml`, ki vsebuje celotno temo in prevzame mesto `colors.toml`. Terminal obdrži pisavo, ki so si jo ljudje izbrali, razen če ima `theme.toml` `font` pod `[terminal]`.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. Odložite datoteko v `~/.config/omarchy/themed/`, poimenovano po konfiguraciji, ki jo ustvari, plus pripona `.tpl`, in konfiguracijo zapišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot nadomestnimi oznakami. Ob vsaki zamenjavi teme se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Našteva vsako spremenljivko, ki jo lahko uporabite, poleg tega pa še modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalne RGB. Vaše predloge imajo prednost pred lastnimi predlogami Omarchy, zato lahko to uporabite tudi za preglasitev načina tematiziranja vgrajene aplikacije.

### Deljenje vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`) s tistim URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanjo veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, kot je presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Nameščanje teme nekoga drugega naj spremeni videz vašega namizja, nikoli pa tega, kar poganja. Zato Omarchy obe vrsti tem obravnava različno:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje kar koli želite. To je vaša naprava in vaša datoteka in Omarchy uporabi vse od tega.
- **Tema, nameščena iz repozitorija nekoga drugega** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vaši napravi poganjale kodo.

Kaj se iz nameščene teme zavrže in zakaj:

| Datoteka | Zakaj je zavržena |
| --- | --- |
| Vsaka datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš kompozitor poganja ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala poimenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Poimenuje razširitev za VSCode, ki naj se namesti |

Razen če ima tema `theme.toml`, vse drugo še vedno deluje natanko tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo zavrženo se na vaši napravi znova ustvari iz `colors.toml`. Če torej temo delite, je ne gradite okoli teh datotek. Enak videz namesto tega vstavite v `theme.toml` in deloval bo za vse, ki jo namestijo.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence, animacije, naslovne vrstice in okvirje slik, vrstico, meni in plošče, kazalce miške in logotip v About. Uredi lahko tudi vrstico, dock in ikone na namizju, in vaše se vrnejo, ko preklopite na drugo temo. Nato poleg nje sedijo samo slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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
