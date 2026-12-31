# Izdelava lastne teme

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ujemajoče se konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je vaša tema v tej mapi, je vključena v meni za izbiro teme.

Izdelate jo lahko na tri načine:

- **Z agentom.** V plošči z agenti izberite _Vibe Studios > Theme_, odprite Theme Studio iz zaganjalnika aplikacij ali zaženite `omarchy studio theme` ter opišite videz, razpoloženje ali kraj. Theme Studio temo med delom vašega agenta nariše kot namizje. Kliknite namizje, da vidite meni in plošče, in še enkrat, da vidite samo ozadje, sami spremenite katero koli barvo ali ozadje in pritisnite _Apply theme_, ko vam je všeč. Označite _A full theme_, da dobite temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, vrzeli in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _In this theme_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kot osnovo kopirajte eno od obstoječih tem (poiščite jih v `/usr/share/omarchy/themes`), nato pa jo prilagodite po svojih željah.
- **Z aplikacijo Aether.** Priložena aplikacija Aether vam omogoča ustvarjanje nove teme s prijetnim grafičnim vmesnikom za igranje z barvami in iskanje ozadij. Zaženite jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo morate prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporablja za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (vrhnja vrstica, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdelujete temo s svetlim načinom, na vrh datoteke `colors.toml` nastavite `mode = "light"`. Nato se samodejno poveže s svetlim načinom za vse aplikacije. (Deluje tudi, če v korensko mapo teme odložite prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za disk, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` vaše teme na njenem `background`, s poljem za geslo v njeni barvi `foreground` in `red` za napačno geslo. Zanje ni treba priložiti ničesar dodatnega, lahko pa tema vsebuje: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa ikone zaslona za zaustavitev. Majhne slike do 320 krat 200 slikovnih pik se obravnavajo kot pikselna grafika in povečajo v celih korakih; večje slike se upodobijo gladko v polni ločljivosti (do 1920 krat 1200 za odklepanje in 960 krat 540 za zaustavitev). Da se katera premika, poleg nje dodajte njene naslednje sličice kot `unlock-2.png`, `unlock-3.png` in tako naprej (ali `shutdown-2.png`), do 16 enake velikosti: slika za odklepanje se predvaja, medtem ko se disk odklepne, slika za zaustavitev pa, dokler se naprava ne izklopi. Datoteka `unlock.png` ali `preview-unlock.png` poleg `colors.toml` se ne uporablja. Na računalnikih Mac s procesorjem Apple Silicon zaslon za geslo za disk ne glede na temo ohrani privzeti videz sistema Omarchy.

### Zagonski zvok

Tema vas lahko ob prijavi pozdravi z zvokom. V korensko mapo teme dodajte `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar presega dve sekundi in pol, se odreže. Zagonski zvoki so izklopljeni, dokler jih ne vklopite pod _Appearance > Sounds > Startup_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišite. Če ga želite slišati znova, zaženite `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko preseže barve in prinese svoje od vsakega od teh. Prikazujejo se, dokler je vaša tema vklopljena, in tisto, kar so ljudje izbrali sami, se vrne z naslednjo temo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md). Če želite uporabiti nabor, ki ga Omarchy že ima, ga namesto tega poimenujte v `theme.toml`: `name = "Cutout"` pod `[icons]`. Z obojim gredo vaše ikone čez ta nabor.
- `cursors/` vsebuje kazalce miške, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali senčilnik `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. Eno izbereta `family`, ime pisave, in `file`, njena datoteka v mapi: pod `[font]` v `shell.toml` za temo s `colors.toml` ali pod `[shell.font]` za temo s `theme.toml`, ki vsebuje celotno temo in prevzame mesto `colors.toml`. Terminal ohrani pisavo, ki so jo ljudje izbrali, razen če ima `theme.toml` pisavo `font` pod `[terminal]`.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljate aplikacijo, ki ni na zgornjem seznamu, lahko Omarchy sami naučite, kako jo tematizirati, s predlogo. Odložite datoteko v `~/.config/omarchy/themed/`, poimenovano po konfiguraciji, ki jo ustvari, z dodatkom končnice `.tpl`, in napišite konfiguracijo z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot ogradami. Vsakič, ko zamenjate temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopirate. Navaja vse spremenljivke, ki jih lahko uporabite, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Vaše predloge imajo prednost pred lastnimi predlogami sistema Omarchy, zato lahko to uporabite tudi za preglasitev tega, kako se tematizira vgrajena aplikacija.

### Distribucija vaše teme

Če želite svojo temo deliti, jo postavite na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z uporabo _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`) s tem naslovom URL.

Repozitorij poimenujte `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno prikaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanjo veljajo pravila:

- Začeti se mora s črko, števko ali podčrtajem.
- Preostanek lahko vsebuje črke, števke, `.`, `_`, `+` in `-`.
- Velike črke se za vas pretvorijo v male.
- Vse drugo, kot je presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodate na [stran z dodatnimi temami](https://omarchy.org/themes/) tako, da pošljete pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev teme nekoga drugega naj spremeni, kako vaše namizje izgleda, nikoli pa, kaj izvaja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišete sami** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želite. To je vaša naprava in vaša datoteka in Omarchy uporabi vse.
- **Tema, nameščena iz repozitorija nekoga drugega** z `omarchy theme install`, ohrani vse, kar je barva, in izgubi peščico datotek, ki bi na vaši napravi izvajale kodo.

Kaj se iz nameščene teme odstrani in zakaj:

| Datoteka | Zakaj je odstranjena |
| --- | --- |
| Vsaka datoteka `.lua` | Datoteka `hyprland.lua` teme je Lua, ki jo vaš sestavljalnik izvaja ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala poimenuje program, ki ga vaš terminal zažene |
| `vscode.json` | Poimenuje razširitev VSCode, ki jo je treba namestiti |

Če tema nima `theme.toml`, vse ostalo še vedno deluje točno tako, kot je napisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo tisto, kar je bilo odstranjeno, se na vaši napravi znova ustvari iz `colors.toml`. Če torej distribuirate temo, je ne gradite okoli teh datotek. Enak videz namesto tega vstavite v `theme.toml` in deloval bo za vsakogar, ki jo namesti.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

Datoteka `theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, vrzeli, vogale, sence, animacije, naslovne vrstice in okvirje slik, vrstico, meni in plošče, kazalce miške in logotip v razdelku About. Lahko tudi razporedi vrstico, dok in ikone na namizju, vaše pa se vrnejo, ko preklopite na drugo temo. Nato poleg nje sedijo samo slike, starejše datoteke pa se prezrejo. Vsebuje lahko tudi svetlo in temno različico teme:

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
