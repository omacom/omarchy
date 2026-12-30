# Oman teeman tekeminen

Teema on kansio hakemistossa `~/.config/omarchy/themes`. Sen ydin on yksi väritiedosto, `colors.toml`, jonka Omarchy muuntaa yhteensopiviksi määrityksiksi jokaiselle teemoittamalleen sovellukselle. Niin kauan kuin teemasi on kyseisessä kansiossa, se sisältyy teemanvalintavalikkoon.

Tekemiseen on kolme tapaa:

- **Agentin avulla.** Valitse _Vibe Studios > Theme_ agenttipaneelissa, avaa Theme Studio sovelluskäynnistimestä tai aja `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työskentelee sen parissa. Napsauta työpöytää nähdäksesi valikon ja paneelit ja uudelleen nähdäksesi vain taustakuvan, muuta itse mitä tahansa väriä tai taustakuvaa ja paina _Apply theme_, kun pidät lopputuloksesta. Rastita _A full theme_ saadaksesi teeman, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma tila, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (katso hakemistosta `/usr/share/omarchy/themes`) ja säädä sitä sitten mielesi mukaan.
- **Aetherilla.** Mukana tuleva Aether-sovellus antaa sinun luoda uuden teeman viehättävällä GUI:lla, jossa voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein muokattava tiedosto on `colors.toml`. Se määrittää värivalikoiman, jonka perusteella luodaan määritykset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti kaikkien sovellusten vaaleaan tilaan. (Tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii myös.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille. Salasanakenttä käyttää `foreground`-väriä ja väärän salasanan kohdalla `red`-väriä. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi sisältää seuraavat: `splash/unlock.png` korvaa logon ja `splash/shutdown.png` sammutusnäytön kuvakkeen. Pienet kuvat, enintään 320 x 200 pikseliä, käsitellään pikselitaiteena ja suurennetaan kokonaisin askelin; suuremmat kuvat renderöityvät tasaisesti täydellä resoluutiolla (avauksessa enintään 1920 x 1200 ja sammutuksessa enintään 960 x 540). Saadaksesi kuvan liikkumaan lisää sen seuraavat ruudut sen viereen nimillä `unlock-2.png`, `unlock-3.png` ja niin edelleen (tai `shutdown-2.png`), enintään 16 samankokoista ruutua: avauskuva toistuu, kun asemaa avataan, ja sammutuskuva toistuu, kunnes kone on pois päältä. `colors.toml`-tiedoston vieressä olevaa `unlock.png`- tai `preview-unlock.png`-tiedostoa ei käytetä. Apple Silicon -Maceissa aseman salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav` teemasi juureen; kaikki kahden ja puolen sekunnin yli menevä katkaistaan. Käynnistysäänet ovat pois käytöstä, kunnes otat ne käyttöön kohdassa _Appearance > Sounds > Startup_, joka myös toistaa nykyisen teeman äänen, jotta voit kuulla sen. Kuullaksesi sen uudelleen aja `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi ulottua värejä pidemmälle ja tuoda mukanaan omansa jokaisesta näistä. Ne ovat näkyvissä, kun teemasi on käytössä, ja ihmisten itse valitsemat vaihtoehdot palaavat seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet järjestettynä kuten [kuvakekokoelma](39-themes.md).
- `cursors/` sisältää hiiren kursorit järjestettynä kuten kursorikokoelma.
- `screensaver/` sisältää silmukassa toistuvan `screensaver.mp4`-tiedoston tai `screensaver.frag`-shaderin, jonka näytönohjain piirtää.
- `fonts/` sisältää fontteja palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat fontin: `colors.toml`-tiedoston sisältävässä teemassa kohdassa `[font]` tiedostossa `shell.toml` tai `theme.toml`-tiedoston sisältävässä teemassa kohdassa `[shell.font]`. `theme.toml` sisältää koko teeman ja korvaa `colors.toml`-tiedoston. Terminaali säilyttää ihmisten valitseman fontin, ellei `theme.toml`-tiedostossa ole `font`-asetusta kohdassa `[terminal]`.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallin avulla. Pudota tiedosto hakemistoon `~/.config/omarchy/themed/`, nimeä se sen luoman määrityksen mukaan ja lisää `.tpl`-pääte. Kirjoita määritys käyttämällä paikkamerkkeinä arvoja `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` ja paletin loppuosaa. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on perusteellisesti kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida pohjan. Se luettelee jokaisen käytettävissä olevan muuttujan sekä `_strip`- ja `_rgb`-muokkaajat sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB:nä. Mallisi ovat etusijalla Omarchyn omiin malleihin nähden, joten voit käyttää niitä myös ohittamaan sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen kyseisellä URL-osoitteella Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`).

Nimeä repo muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkällä nimellä `[themename]`. Tuosta `[themename]`-osasta tulee teeman hakemiston nimi, joten sitä koskevat seuraavat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennushetkellä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemasivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** hakemistoon `~/.config/omarchy/themes`, voi sisältää mitä tahansa haluat. Kone ja tiedosto ovat sinun, ja Omarchy soveltaa kaiken sen sisällön.
- **Teema, joka on asennettu jonkun toisen reposta** komennolla `omarchy theme install`, säilyttää kaiken väreihin liittyvän ja menettää sen pienen joukon tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan ja miksi:

| Tiedosto | Miksi se pudotetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Luaa, jonka komposiittorisi suorittaa kirjautuessa |
| Terminaalimääritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalimääritys nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemalla ole `theme.toml`-tiedostoa, kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä sen kirjoitti: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä mahdolliset kuvakkeet, kursorit, näytönsäästäjä ja fontit säilyvät kaikki. Vain pudotetut tiedostot luodaan uudelleen koneellasi `colors.toml`-tiedoston perusteella. Jos siis jakelet teemaa, älä rakenna sitä noiden tiedostojen varaan. Sisällytä sama ulkoasu sen sijaan `theme.toml`-tiedostoon, niin se toimii kaikilla, jotka asentavat teeman.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repo. Juuri sen `omarchy theme install` jättää jälkeensä kloonatessaan teeman.

## Yksi tiedosto koko teemalle

`theme.toml` voi sisältää kaiken: värit, terminaalien läpinäkyvyyden, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kursorit sekä Tietoja-kohdan logon. Se voi myös järjestää palkin, telakan ja työpöydän kuvakkeet, ja omasi palaavat, kun vaihdat toiseen teemaan. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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

Vaihda niiden välillä komennoilla `omarchy theme mode light` ja `omarchy theme mode dark`. [Jokainen asetus on luetteloitu täällä](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
