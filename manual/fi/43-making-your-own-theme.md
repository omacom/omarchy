# Oman teeman tekeminen

Teema on kansio hakemistossa `~/.config/omarchy/themes`. Sen ydin on yksi väritiedosto, `colors.toml`, josta Omarchy tekee vastaavat asetukset jokaiseen sovellukseen, jota se teemoittaa. Niin kauan kuin teemasi on kyseisessä kansiossa, se näkyy teemanvalintavalikossa.

Teeman voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelissa _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasua, tunnelmaa tai paikkaa. Theme Studio piirtää teeman työpöytänä samalla kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi valikon ja paneelit, ja napsauta uudelleen nähdäksesi vain taustakuvan, muuta mitä tahansa väriä tai taustakuvaa itse, ja paina _Apply theme_, kun olet tyytyväinen. Ruksaa _A full theme_ saadaksesi teeman, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma tila, ikkunoiden kulmat, välit ja reunukset, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (löydät niitä hakemistosta `/usr/share/omarchy/themes`), ja säädä sitä sitten mieleiseksesi.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman mukavassa graafisessa käyttöliittymässä, jossa voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäinyhdistelmällä `Super + Alt + Space`.

### Mitä `colors.toml` teemoittaa

Tärkein muokattava tiedosto on `colors.toml`. Se määrittää värijoukon, josta luodaan asetukset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedostosi `colors.toml` alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanaa käynnistyksen yhteydessä, sekä kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-taustalle, ja salasanakenttä käyttää sen `foreground`-väriä ja väriä `red` väärän salasanan kohdalla. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi tehdä niin: `splash/unlock.png` korvaa logon, ja `splash/shutdown.png` korvaa sammutusnäytön kuvakkeen. Pieniä, enintään 320 kertaa 200 pikselin kokoisia kuvia käsitellään pikselitaiteena ja ne suurennetaan kokonaisina kertoimina; suuremmat kuvat renderöidään tasaisesti täydellä tarkkuudella (enintään 1920 kertaa 1200 avausnäytössä ja 960 kertaa 540 sammutusnäytössä). Saadaksesi kuvan liikkumaan lisää sen seuraavat ruudut sen viereen nimillä `unlock-2.png`, `unlock-3.png` ja niin edelleen (tai `shutdown-2.png`), enintään 16 samankokoista ruutua: avauskuva toistuu aseman avaamisen aikana ja sammutuskuva, kunnes kone on sammunut. Tiedostoa `unlock.png` tai `preview-unlock.png` tiedoston `colors.toml` vieressä ei käytetä. Apple Silicon -Maceilla aseman salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen tiedosto `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin jälkeinen osa katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Appearance > Sounds > Startup_, jossa myös toistetaan nykyisen teeman ääni, jotta voit kuulla sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda mukanaan omansa jokaisesta näistä. Ne näkyvät teemasi ollessa käytössä, ja ihmisten itse valitsemat asetukset palaavat seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet, järjestettynä kuten [kuvakepaketti](39-themes.md). Käyttääksesi Omarchyssa jo olevaa pakettia nimeä se sen sijaan tiedostossa `theme.toml`: `name = "Cutout"` kohdan `[icons]` alle.
- `cursors/` sisältää hiiren kursorit, järjestettynä kuten kursoripaketti.
- `screensaver/` sisältää silmukassa toistuvan tiedoston `screensaver.mp4` tai shaderin `screensaver.frag`, jonka näytönohjain piirtää.
- `fonts/` sisältää fontit palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat fontin: kohdan `[font]` alle tiedostossa `shell.toml`, kun teemalla on `colors.toml`, tai kohdan `[shell.font]` alle, kun teemalla on `theme.toml`, joka sisältää koko teeman ja korvaa tiedoston `colors.toml`. Terminaali säilyttää ihmisten valitseman fontin, ellei tiedostossa `theme.toml` ole kohtaa `font` kohdan `[terminal]` alla.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto hakemistoon `~/.config/omarchy/themed/` nimettynä sen mukaan, minkä asetustiedoston se luo, lisättynä päätteellä `.tpl`, ja kirjoita asetukset käyttämällä paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` sekä paletin loppuosaa. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki käytettävissä olevat muuttujat sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman merkkiä `#` tai desimaalisina RGB-arvoina. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi laita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdassa _Appearance > Theme > Install_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repositorio muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkkänä nimellä `[themename]`. Kyseisestä `[themename]`-osasta tulee teeman hakemiston nimi, joten sitä koskevat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita, merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [ylimääräisten teemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy käsittelee näitä kahta teematyyppiä eri tavoin:

- **Itse kirjoittamasi teema** hakemistossa `~/.config/omarchy/themes` voi sisältää mitä tahansa. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa kaiken sen.
- **Jonkun toisen repositoriosta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken, mikä liittyy väreihin, ja menettää ne harvat tiedostot, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta poistetaan ja miksi:

| Tiedosto | Miksi se poistetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Terminaalin asetustiedostot (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalin asetustiedosto nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemalla ole tiedostoa `theme.toml`, kaikki muu toimii silti täsmälleen niin kuin teeman tekijä on kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä kaikki kuvakkeet, kursorit, näytönsäästäjä ja fontit säilytetään. Vain poistetut osat luodaan uudelleen tiedostosta `colors.toml` koneellasi. Jos siis jakelet teemaa, älä rakenna sitä näiden tiedostojen varaan. Laita samat ulkoasut sen sijaan tiedostoon `theme.toml`, niin ne toimivat kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teemalla oma git-repositorio sisällään, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Koko teema yhdessä tiedostossa

Tiedosto `theme.toml` voi sisältää kaiken: värit, kuinka läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kursorit sekä About-näkymässä olevan logon. Se voi myös järjestää palkin, telakan ja työpöydän kuvakkeet, ja omasi palaavat, kun vaihdat toiseen teemaan. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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

Vaihda niiden välillä komennoilla `omarchy theme mode light` ja `omarchy theme mode dark`. [Jokainen asetus on lueteltu täällä](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
