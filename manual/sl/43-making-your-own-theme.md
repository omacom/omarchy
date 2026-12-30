# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo oblikuje. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** V plošči z agenti izberite _Vibe Studios > Theme_, iz zaganjalnika aplikacij odprite Theme Studio ali zaženite `omarchy studio theme` in opišite videz, razpoloženje ali kraj. Theme Studio temo nariše kot namizje, medtem ko vaš agent dela na njej. Kliknite namizje, da vidite meni in plošče, in znova, da vidite samo ozadje, sami spremenite katero koli barvo ali ozadje in pritisnite _Apply theme_, ko vam je všeč. Označite _A full theme_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, vrzeli in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _In this theme_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kot osnovo kopirajte eno od obstoječih tem (poglejte v `/usr/share/omarchy/themes`), nato pa jo prilagodite po svojih željah.
- **Z Aether.** Priložena aplikacija Aether vam omogoča, da novo temo ustvarite s prijetnim grafičnim vmesnikom, s katerim se igrate z barvami in iščete ozadja. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj obarva colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporabi za ustvarjanje konfiguracij za:

- celotno lupino Omarchy (zgornjo vrstico, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- osvetlitev tipkovnice
- več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh datoteke `colors.toml` nastavite `mode = "light"`. Nato bo samodejno povezana s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za disk, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, polje za geslo pa v njenem `foreground` in z `red` za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, tema pa lahko: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa ikone zaslona za zaustavitev. Majhne slike do 320 krat 200 slikovnih pik se obravnavajo kot pikselna grafika in se povečajo v celih korakih; večje slike se gladko izrišejo v polni ločljivosti (do 1920 krat 1200 za odklepanje in 960 krat 540 za zaustavitev). Če želite, da se katera premika, poleg nje dodajte njene naslednje sličice kot `unlock-2.png`, `unlock-3.png` in tako naprej (ali `shutdown-2.png`), do 16 enake velikosti: slika za odklepanje se predvaja, medtem ko se disk odklepa, slika za zaustavitev pa, dokler se naprava ne izklopi. `unlock.png` ali `preview-unlock.png` poleg `colors.toml` se ne uporabi. Na računalnikih Mac z Apple Silicon zaslon za geslo za disk ohrani privzeti videz Omarchy ne glede na temo.

### Zagonski zvok

Tema vas lahko ob prijavi pozdravi z zvokom. V koren teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar traja dlje od dveh sekund in pol, je odrezano. Zagonski zvoki so izklopljeni, dokler jih ne vklopite pod _Appearance > Sounds > Startup_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko preseže barve in prinese svoje od vsakega od tega. Prikazane so, dokler je vaša tema vklopljena, in tisto, kar so si ljudje izbrali sami, se vrne z naslednjo temo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md).
- `cursors/` vsebuje kazalce miške, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali senčilnik `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. `family`, ime pisave, in `file`, njena datoteka v mapi, izbereta eno: pod `[font]` v `shell.toml` za temo s `colors.toml` ali pod `[shell.font]` za temo s `theme.toml`, ki vsebuje celotno temo in prevzame mesto `colors.toml`. Terminal obdrži pisavo, ki so si jo ljudje izbrali, razen če ima `theme.toml` `font` pod `[terminal]`.

### Oblikovanje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo oblikovati, s predlogo. V `~/.config/omarchy/themed/` odložite datoteko, poimenovano po konfiguraciji, ki jo ustvari, s pripono `.tpl`, in konfiguracijo zapišite z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot ogradnimi oznakami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred predlogami Omarchy, zato lahko to uporabite tudi za preglasitev oblikovanja vgrajene aplikacije.

### Deljenje vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`) s tem URL-jem.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Torej se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev teme nekoga drugega bi morala spremeniti videz vašega namizja, nikoli pa tega, kaj se na njem izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaša naprava in vaša datoteka in Omarchy uporabi vse.
- **Tema, nameščena iz repozitorija nekoga drugega** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na vaši napravi zagnale kodo.

Kaj se zavrže iz nameščene teme in zakaj:

| Datoteka | Zakaj je zavržena |
| --- | --- |
| Vsaka datoteka `.lua` | `hyprland.lua` teme je Lua, ki jo vaš skladatelj zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program, ki ga zažene vaš terminal |
| `vscode.json` | Imenuje razširitev VSCode, ki jo je treba namestiti |

Razen če ima tema `theme.toml`, vse drugo še vedno deluje točno tako, kot je zapisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se obdržijo. Samo tisto, kar je bilo zavrženo, se na vaši napravi znova ustvari iz `colors.toml`. Če torej temo delite, je ne gradite okoli teh datotek. Enak videz raje vstavite v `theme.toml` in deloval bo za vse, ki jo namestijo.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence, animacije, naslovne vrstice in okvirje slik, vrstico, meni in plošče, kazalce miške in logotip v About. Uredi lahko tudi vrstico, dok in ikone na namizju, in vaše se vrnejo, ko preklopite na drugo temo. Nato poleg nje sedijo samo slike in starejše datoteke se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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

Med njima preklopite z `omarchy theme mode light` in `omarchy theme mode dark`. [Vse nastavitve so navedene tukaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
