# Kako narediti lastno temo

Tema je mapa v `~/.config/omarchy/themes`. Njeno srce je ena datoteka z barvami, `colors.toml`, ki jo Omarchy pretvori v ustrezne konfiguracije za vsako aplikacijo, ki jo tematizira. Dokler je tvoja tema v tej mapi, je vključena v meni za izbiro teme.

Izdelati jo je mogoče na tri načine:

- **Z agentom.** V plošči z agenti izberi _Vibe Studios > Theme_, odpri Theme Studio iz zaganjalnika aplikacij ali zaženi `omarchy studio theme` in opiši videz, razpoloženje ali kraj. Theme Studio nariše temo kot namizje, medtem ko tvoj agent dela na njej. Klikni namizje, da vidiš meni in plošče, in še enkrat, da vidiš samo ozadje, sam spremeni katero koli barvo ali ozadje in pritisni _Apply theme_, ko ti je všeč. Označi _A full theme_, da dobiš temo z vsem, kar tema lahko vsebuje: svetlo in temno, vogale oken, razmike in obrobe, animacije, prosojne terminale, menije, kazalce in logotipe. _In this theme_ pokaže, kaj tema ima, in doda, kar ji manjka, tako da lahko preprosta tema pozneje zraste.
- **Ročno.** Kopiraj eno od obstoječih tem kot osnovo (poglej v `/usr/share/omarchy/themes`), nato pa jo prilagajaj po mili volji.
- **Z aplikacijo Aether.** Priložena aplikacija Aether ti omogoča, da z ljubkim GUI ustvariš novo temo, se igraš z barvami in iščeš ozadja. Zaženi jo iz mreže aplikacij s `Super + Alt + Space`.

### Kaj tematizira colors.toml

Glavna datoteka, ki jo moraš prilagoditi, je `colors.toml`. Določa nabor barv, ki se uporablja za ustvarjanje konfiguracij za:

- Celotno lupino Omarchy (zgornjo vrstico, meni, obvestila, OSD in zaklenjeni zaslon) in Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) in btop
- Chrome in druge brskalnike Chromium
- Neovim, Helix, VSCode in Obsidian
- Aplikacije Qt, ikone aplikacij, način vnosa in izbirnik za deljenje zaslona
- Osvetlitev tipkovnice
- Več orodij AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Svetli način

Če izdeluješ temo s svetlim načinom, na vrh svoje datoteke `colors.toml` nastavi `mode = "light"`. Nato bo samodejno združena s svetlim načinom za vse aplikacije. (Deluje tudi, če v koren svoje teme spustiš prazno datoteko z imenom `light.mode`.)

### Zagonski in prijavni zaslon

Zaslon, ki ob zagonu zahteva geslo za disk, in prijavni zaslon narišeta logotip Omarchy v barvi `accent` tvoje teme na njenem `background`, s poljem za geslo v njenem `foreground` in `red` za napačno geslo. Zanj ni treba priložiti ničesar dodatnega, lahko pa tema to stori: `splash/unlock.png` prevzame mesto logotipa, `splash/shutdown.png` pa ikone zaslona za zaustavitev. Nariši ju kot pikselno grafiko velikosti do 320 krat 200 pikslov in 16 barv. Večji sta pomanjšani na to velikost. Datoteka `unlock.png` ali `preview-unlock.png` poleg `colors.toml` se ne uporablja. Na računalnikih Mac z Apple Silicon zaslon za geslo za disk ohrani privzeti videz Omarchy, ne glede na temo.

### Zagonski zvok

Tema te lahko ob prijavi pozdravi z zvokom. V koren svoje teme dodaj `startup.mp3`, `startup.ogg` ali `startup.wav`, dolg približno dve sekundi; vse, kar je daljše od dveh sekund in pol, se odreže. Zagonski zvoki so izklopljeni, dokler jih ne vklopiš pod _Appearance > Sounds > Startup_, kjer se predvaja tudi zvok trenutne teme, da ga lahko slišiš. Če ga želiš slišati znova, zaženi `omarchy theme startup sound play`.

### Ikone, kazalci, ohranjevalnik zaslona in pisave

Tema lahko preseže barve in prinese svoje od vsakega od tega. Pokažejo se, medtem ko je tvoja tema vklopljena, in kar so si ljudje izbrali sami, se vrne z naslednjo temo:

- `icons/` vsebuje ikone aplikacij, razporejene kot [nabor ikon](39-themes.md).
- `cursors/` vsebuje miškine kazalce, razporejene kot nabor kazalcev.
- `screensaver/` vsebuje `screensaver.mp4`, ki se predvaja v zanki, ali senčilnik `screensaver.frag`, ki ga nariše grafična kartica.
- `fonts/` vsebuje pisave za vrstico, menije in obvestila. `family`, ime pisave, in `file`, njena datoteka v mapi, izbereta eno: pod `[font]` v `shell.toml` za temo s `colors.toml` ali pod `[shell.font]` za temo s `theme.toml`, ki vsebuje celotno temo in prevzame mesto `colors.toml`. Terminal obdrži pisavo, ki so si jo ljudje izbrali, razen če ima `theme.toml` pod `[terminal]` vrednost `font`.

### Tematiziranje aplikacij, ki jih Omarchy ne pokriva

Če uporabljaš aplikacijo, ki je ni na zgornjem seznamu, lahko Omarchy sam naučiš, kako jo tematizirati, s predlogo. Spusti datoteko v `~/.config/omarchy/themed/`, poimenovano po konfiguraciji, ki jo ustvari, plus končnica `.tpl`, in konfiguracijo napiši z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` in preostalo paleto kot nadomestne oznake. Vsakič, ko zamenjaš temo, se datoteka znova ustvari z barvami te teme.

V tej mapi je v celoti komentirana datoteka `alacritty.toml.tpl.sample`, iz katere lahko kopiraš. Navaja vsako spremenljivko, ki jo lahko uporabiš, ter modifikatorja `_strip` in `_rgb` za aplikacije, ki želijo svoje barve brez `#` ali kot decimalni RGB. Tvoje predloge imajo prednost pred lastnimi predlogami Omarchy, zato lahko s tem tudi preglasiš, kako se tematizira vgrajena aplikacija.

### Distribucija tvoje teme

Če želiš deliti svojo temo, jo postavi na javni strežnik git, kot je GitHub. Nato jo lahko ljudje namestijo z _Appearance > Theme > Install_ v meniju Omarchy (`Super + Space`) s tem URL.

Repozitorij poimenuj `omarchy-[themename]-theme` in tema se po namestitvi v meniju za izbiro teme pravilno pokaže samo kot `[themename]`. Ta `[themename]` postane ime imenika teme, zato zanj veljajo pravila:

- Začeti se mora s črko, številko ali podčrtajem.
- Preostali del lahko vsebuje črke, številke, `.`, `_`, `+` in `-`.
- Velike črke se zate pretvorijo v male.
- Vse drugo, na primer presledek, narekovaj ali neangleški znak, se ob namestitvi zavrne.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` in `omarchy-c++-theme` vsi namestijo brez težav.

Svojo temo lahko dodaš na [stran z dodatnimi temami](https://omarchy.org/themes/), tako da pošlješ pull request v [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kaj lahko vsebuje nameščena tema

Namestitev tuje teme bi morala spremeniti, kako je videti tvoje namizje, nikoli pa, kaj poganja. Zato Omarchy obe vrsti tem obravnava drugače:

- **Tema, ki jo napišeš sam** v `~/.config/omarchy/themes`, lahko vsebuje, kar koli želiš. To je tvoj računalnik in tvoja datoteka in Omarchy uporabi vse.
- **Tema, nameščena iz tujega repozitorija** z `omarchy theme install`, obdrži vse, kar je barva, in izgubi peščico datotek, ki bi na tvojem računalniku poganjale kodo.

Kaj se iz nameščene teme zavrže in zakaj:

| Datoteka | Zakaj se zavrže |
| --- | --- |
| Katera koli datoteka `.lua` | Datoteka `hyprland.lua` teme je Lua, ki jo tvoj kompozitor zažene ob prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala poimenuje program, ki ga tvoj terminal zažene |
| `vscode.json` | Poimenuje razširitev VSCode, ki jo je treba namestiti |

Razen če ima tema `theme.toml`, vse drugo še vedno deluje točno tako, kot je napisal avtor teme: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ozadja, predogledi ter vse ikone, kazalci, ohranjevalnik zaslona in pisave se ohranijo. Samo to, kar je bilo zavrženo, se na tvojem računalniku znova ustvari iz `colors.toml`. Če torej distribuiraš temo, je ne gradi okoli teh datotek. Namesto tega daj isti videz v `theme.toml` in deloval bo za vsakogar, ki jo namesti.

Omarchy obe vrsti loči po tem, ali ima tema v sebi svoj repozitorij git, kar `omarchy theme install` pusti za seboj, ko klonira.

## Ena datoteka za celotno temo

`theme.toml` lahko vsebuje vse: barve, kako prosojni so terminali, postavitev oken, razmike, vogale, sence, animacije, naslovne vrstice in okvirje slik, vrstico, meni in plošče, miškine kazalce in logotip v razdelku About. Lahko tudi uredi vrstico, dok in ikone na namizju, in tvoje se vrnejo, ko preklopiš na drugo temo. Nato poleg nje sedijo samo slike in starejše datoteke se prezrejo. Lahko vsebuje tudi svetlo in temno različico teme:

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

Med njima preklapljaj z `omarchy theme mode light` in `omarchy theme mode dark`. [Vsaka nastavitev je navedena tukaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
