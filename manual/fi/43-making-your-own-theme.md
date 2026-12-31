# Oman teeman tekeminen

Teema on kansio hakemistossa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy tekee sopivat asetukset jokaiselle teemoittamalleen sovellukselle. Kunhan teemasi on kyseisessä kansiossa, se sisältyy teeman valintavalikkoon.

Sen tekemiseen on kolme tapaa:

- **Agentin avulla.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi valikon ja paneelit ja napsauta uudelleen nähdäksesi vain taustakuvan, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun pidät siitä. Rasti _A full theme_ saadaksesi teeman, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma tila, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät terminaalit, valikot, kohdistimet ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi jokin olemassa olevista teemoista pohjaksi (katso hakemistoa `/usr/share/omarchy/themes`) ja muokkaa sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihanalla graafisella käyttöliittymällä, jossa voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäinyhdistelmällä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein muokattava tiedosto on `colors.toml`. Se määrittää värijoukon, josta luodaan asetukset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjakovalitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston lisääminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanaa käynnistyksen yhteydessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille siten, että salasanakenttä on sen `foreground`-värillä ja väärän salasanan kohdalla käytössä on `red`. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi: `splash/unlock.png` korvaa logon ja `splash/shutdown.png` sammutusnäytön kuvakkeen. Pienet, enintään 320 x 200 pikselin kuvat käsitellään pikselitaiteena ja suurennetaan kokonaisin askelin; suuremmat kuvat renderöidään tasaisesti täydellä resoluutiolla (enintään 1920 x 1200 lukituksen avauksessa ja 960 x 540 sammutuksessa). Saadaksesi kuvan liikkumaan lisää sen seuraavat ruudut sen viereen nimillä `unlock-2.png`, `unlock-3.png` ja niin edelleen (tai `shutdown-2.png`), enintään 16 samankokoista: lukituksen avauskuva toistuu, kun aseman lukitus avautuu, ja sammutuskuva, kunnes kone on pois päältä. `colors.toml`-tiedoston vieressä olevaa `unlock.png`- tai `preview-unlock.png`-tiedostoa ei käytetä. Apple Silicon -Maceissa aseman salasanaa kysyvä näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin yli menevä katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Appearance > Sounds > Startup_, joka myös toistaa nykyisen teeman äänen, jotta voit kuulla sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kohdistimet, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda oman versionsa kustakin näistä. Ne näkyvät, kun teemasi on käytössä, ja se, mitä ihmiset olivat itse valinneet, palaa seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet, jotka on järjestetty kuten [kuvakkeistossa](39-themes.md). Käyttääksesi jotain Omarchyssa jo olevaa sarjaa nimeä se sen sijaan `theme.toml`-tiedostossa: `name = "Cutout"` kohdan `[icons]` alla. Kun molemmat ovat käytössä, omat kuvakkeesi asetetaan kyseisen sarjan päälle.
- `cursors/` sisältää hiiren kohdistimet, jotka on järjestetty kuten kohdistinsarjassa.
- `screensaver/` sisältää silmukassa toistuvan `screensaver.mp4`-tiedoston tai `screensaver.frag`-shaderin, jonka näytönohjain piirtää.
- `fonts/` sisältää fontit palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat yhden: kohdan `[font]` alla `shell.toml`-tiedostossa teemalla, jolla on `colors.toml`, tai kohdan `[shell.font]` alla teemalla, jolla on `theme.toml`, joka sisältää koko teeman ja korvaa `colors.toml`-tiedoston. Terminaali säilyttää ihmisten valitseman fontin, paitsi jos `theme.toml`-tiedostossa on `font` kohdan `[terminal]` alla.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Lisää tiedosto hakemistoon `~/.config/omarchy/themed/`, nimeä se sen luoman asetustiedoston mukaan ja lisää siihen `.tpl`-pääte, ja kirjoita asetukset käyttämällä paikkamerkkeinä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` - `{{ color15 }}` sekä loput paletista. Joka kerta, kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki käytettävissä olevat muuttujat sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB:nä. Omat mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan sen, miten sisäänrakennettua sovellusta teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi vie se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repo muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen oikein pelkkänä `[themename]`-nimenä teeman valintavalikossa. Kyseisestä `[themename]`-nimestä tulee teeman hakemiston nimi, joten sitä koskevat seuraavat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennushetkellä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [ylimääräisten teemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** hakemistoon `~/.config/omarchy/themes` voi sisältää mitä tahansa. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy käyttää kaikkea sitä.
- **Teema, joka on asennettu jonkun toisen reposta** komennolla `omarchy theme install` säilyttää kaiken, mikä on väriä, ja menettää sen kourallisen tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Luaa, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Terminaaliasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaaliasetus nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Jos teemassa ei ole `theme.toml`-tiedostoa, kaikki muu toimii silti täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä kaikki kuvakkeet, kohdistimet, näytönsäästäjä ja fontit säilytetään. Vain pudotetut osat luodaan koneellasi uudelleen `colors.toml`-tiedostosta. Jos siis jaat teemaa, älä rakenna sitä kyseisten tiedostojen varaan. Aseta samat ulkoasut sen sijaan `theme.toml`-tiedostoon, niin ne toimivat kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teemassa sisällään sen oma git-repo, mikä on se, mitä `omarchy theme install` jättää jälkeensä kloonatessaan sen.

## Yksi tiedosto koko teemalle

`theme.toml` voi sisältää kaiken: värit, sen, kuinka läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kohdistimet sekä About-kohdassa näkyvän logon. Se voi myös järjestää palkin, dockin ja työpöydän kuvakkeet, ja omasi palaavat, kun vaihdat toiseen teemaan. Silloin vain kuvat ovat sen vieressä, ja vanhemmat tiedostot ohitetaan. Se voi sisältää teemasta myös vaalean ja tumman version:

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
