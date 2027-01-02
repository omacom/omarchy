# Oman teeman tekeminen

Teema on kansio sijainnissa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, jonka Omarchy muuttaa yhteensopiviksi asetuksiksi jokaiseen sovellukseen, jonka se teemoittaa. Niin kauan kuin teemasi on tuossa kansiossa, se sisältyy teeman valintavalikkoon.

Teeman voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä samalla, kun agenttisi työstää sitä. Vaihda näkymää ikkunoiden, valikon ja paneelien sekä pelkän taustakuvan välillä, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun pidät siitä. Valitse _Full theme_, niin saat teeman, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma tila, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät päätteet, valikot, kohdistimet ja logot. _Add to this theme_ lisää sen, mitä teemasta puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi jokin olemassa olevista teemoista pohjaksi (katso kansiota `/usr/share/omarchy/themes`) ja hienosäädä sitä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihanalla GUI:lla, jossa voit leikkiä väreillä ja hakea taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Päätiedosto, jota sinun on muokattava, on `colors.toml`. Se määrittää värijoukon, josta luodaan asetukset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Pääte (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta tiedoston `colors.toml` alkuun `mode = "light"`. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Teeman juureen pudotettu tyhjä tiedosto nimeltä `light.mode` toimii myös.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy levyn salasanaa käynnistettäessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-taustalle, salasanakentän sen `foreground`-värillä ja värillä `red` väärän salasanan kohdalla. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi silti: tiedosto `splash/unlock.png` korvaa logon ja `splash/shutdown.png` sammutusnäytön kuvakkeen. Pienet kuvat, enintään 320 kertaa 200 pikseliä, käsitellään pikselitaiteena ja suurennetaan kokonaisin askelin; suuremmat kuvat renderöidään tasaisesti täydellä resoluutiolla (avauksessa enintään 1920 kertaa 1200 ja sammutuksessa 960 kertaa 540). Saat kuvan liikkumaan lisäämällä sen seuraavat ruudut sen viereen nimillä `unlock-2.png`, `unlock-3.png` ja niin edelleen (tai `shutdown-2.png`), enintään 16 samankokoista: avauskuva toistuu, kun levyn lukitus avataan, ja sammutuskuva, kunnes kone on sammunut. Tiedostoa `unlock.png` tai `preview-unlock.png` tiedoston `colors.toml` vieressä ei käytetä. Apple Silicon -Maceissa levyn salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen tiedosto `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin ylittävä katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Appearance > Sounds > Startup_, joka myös toistaa nykyisen teeman äänen, jotta voit kuulla sen. Kuule se uudelleen suorittamalla `omarchy theme startup sound play`.

### Kuvakkeet, kohdistimet, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda mukanaan omansa jokaisesta näistä. Ne näkyvät, kun teemasi on käytössä, ja ihmisten itse valitsemat palaavat seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet, jotka on järjestetty kuten [kuvakepaketti](39-themes.md). Jos haluat käyttää pakettia, joka Omarchylla jo on, nimeä se sen sijaan tiedostossa `theme.toml`: `name = "Cutout"` kohdan `[icons]` alla. Jos molemmat ovat olemassa, kuvakkeesi menevät tuon paketin päälle.
- `cursors/` sisältää hiiren kohdistimet, jotka on järjestetty kuten kohdistinpaketti.
- `screensaver/` sisältää silmukassa toistuvan tiedoston `screensaver.mp4` tai shaderin `screensaver.frag`, jonka näytönohjain piirtää.
- `fonts/` sisältää fontit palkkia, valikoita ja ilmoituksia varten. Fontin valitsevat `family`, fontin nimi, ja `file`, sen tiedosto kansiossa: kohdan `[font]` alla tiedostossa `shell.toml`, jos teemalla on `colors.toml`, tai kohdan `[shell.font]` alla, jos sillä on `theme.toml`, joka sisältää koko teeman ja korvaa tiedoston `colors.toml`. Pääte säilyttää ihmisten valitseman fontin, ellei tiedostossa `theme.toml` ole asetusta `font` kohdan `[terminal]` alla.

### Sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota kansioon `~/.config/omarchy/themed/` tiedosto, joka on nimetty sen luoman asetustiedoston mukaan ja jonka päätteeksi on lisätty `.tpl`, ja kirjoita asetukset käyttämällä paikkamerkkeinä kohteita `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` ja paletin loppuosaa. Joka kerta, kun vaihdat teemaa, tiedosto luodaan uudelleen tuon teeman väreillä.

Tuossa kansiossa on täysin kommentoitu tiedosto `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki muuttujat, joita voit käyttää, sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman merkkiä `#` tai desimaalisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`) tuolla URL:llä.

Nimeä repositorio muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teeman valintavalikossa oikein pelkkänä nimellä `[themename]`. Tuosta nimestä `[themename]` tulee teeman hakemiston nimi, joten sille on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai englantilaisiin aakkosiin kuulumaton merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkin toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee näitä kahta teemalajia eri tavalla:

- **Teema, jonka kirjoitat itse** kansioon `~/.config/omarchy/themes`, voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa kaiken siitä.
- **Teema, joka on asennettu jonkun toisen repositoriosta** komennolla `omarchy theme install`, säilyttää kaiken, mikä on väriä, ja menettää sen kourallisen tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Pääteasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pääteasetus nimeää ohjelman, jonka päätteesi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemalla ole tiedostoa `theme.toml`, kaikki muu toimii silti täsmälleen niin kuin teeman tekijä on sen kirjoittanut: tiedostot `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä mahdolliset kuvakkeet, kohdistimet, näytönsäästäjä ja fontit säilyvät kaikki. Vain pudotetut osat luodaan uudelleen tiedostosta `colors.toml` koneellasi. Jos siis jaat teemaa, älä rakenna sitä noiden tiedostojen varaan. Laita sama ulkoasu sen sijaan tiedostoon `theme.toml`, niin se toimii kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi lajia toisistaan siitä, onko teeman sisällä oma git-repositorio, mikä on se, mitä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Yksi tiedosto koko teemalle

Tiedosto `theme.toml` voi sisältää kaiken: värit, sen, kuinka läpinäkyviä päätteet ovat, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kohdistimet sekä logon kohdassa About. Se voi myös järjestää palkin, telakan ja työpöydän kuvakkeet, ja omasi palaavat, kun vaihdat toiseen teemaan. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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

Vaihda niiden välillä komennoilla `omarchy theme mode light` ja `omarchy theme mode dark`. [Kaikki asetukset on lueteltu täällä](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
