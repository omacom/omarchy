# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, jonka Omarchy muuntaa yhteensopiviksi määrityksiksi jokaista teemoittamaansa sovellusta varten. Kun teemasi on kyseisessä kansiossa, se näkyy teeman valintavalikossa.

Sen voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Vibe Studios > Teema_, avaa Theme Studio sovellusten käynnistimestä tai suorita `omarchy studio theme`, ja kuvaile ulkoasua, tunnelmaa tai paikkaa. Theme Studio piirtää teeman työpöytänä, kun agenttisi työstää sitä. Klikkaa työpöytää nähdäksesi valikon ja paneelit, ja klikkaa uudelleen nähdäksesi pelkän taustakuvan, muuta itse mitä tahansa väriä tai taustakuvaa, ja paina _Ota teema käyttöön_, kun pidät siitä. Ruksi _Kokonainen teema_ saadaksesi teeman, jossa on kaikki mitä teema voi sisältää: vaalea ja tumma tila, ikkunoiden kulmat, välit ja reunat, animaatiot, läpikuultavat terminaalit, valikot, kursorit ja logot. _Tässä teemassa_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi jokin olemassa olevista teemoista pohjaksi (katso kansiosta `/usr/share/omarchy/themes`) ja hienosäädä sitä mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman miellyttävällä graafisella käyttöliittymällä, leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäinyhdistelmällä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein hienosäädettävä tiedosto on `colors.toml`. Se määrittelee värijoukon, jonka perusteella luodaan määritykset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat AI-työkalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii myös.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanan käynnistyksen yhteydessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-taustalle, salasanakentän sen `foreground`-värillä ja `red`-värillä väärää salasanaa varten. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi tehdä niin: `splash/unlock.png` korvaa logon ja `splash/shutdown.png` sammutusnäytön kuvakkeen. Piirrä ne pikselitaiteena, jonka koko on enintään 320 x 200 pikseliä ja jossa on 16 väriä. Suuremmat pienennetään tuohon kokoon. `colors.toml`-tiedoston vieressä olevaa `unlock.png`- tai `preview-unlock.png`-tiedostoa ei käytetä. Apple Silicon -Maceilla aseman salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin jälkeen katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Ulkoasu > Äänet > Käynnistys_, jossa myös toistetaan nykyisen teeman ääni, jotta voit kuulla sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi ylittää pelkät värit ja tuoda mukanaan omansa jokaisesta näistä. Ne näkyvät, kun teemasi on käytössä, ja se, mitä ihmiset olivat itse valinneet, tulee takaisin seuraavan teeman mukana:

- `icons/` sisältää sovelluskuvakkeet, jotka on järjestetty kuten [kuvakekokoelmassa](39-themes.md).
- `cursors/` sisältää hiiren kursorit, jotka on järjestetty kuten kursorikokoelmassa.
- `screensaver/` sisältää silmukkana toistuvan `screensaver.mp4`-tiedoston tai `screensaver.frag`-shaderin, jonka näytönohjain piirtää.
- `fonts/` sisältää fontteja palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat yhden: kohdan `[font]` alta tiedostossa `shell.toml`, kun teemalla on `colors.toml`, tai kohdan `[shell.font]` alta, kun teemalla on `theme.toml`, joka sisältää koko teeman ja korvaa `colors.toml`-tiedoston. Terminaali säilyttää ihmisten valitseman fontin, ellei `theme.toml`-tiedostossa ole `font`-asetusta kohdan `[terminal]` alla.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjan avulla. Pudota tiedosto kansioon `~/.config/omarchy/themed/` nimettynä sen määrityksen mukaan, jonka se luo, lisättynä `.tpl`-päätteellä, ja kirjoita määritys käyttäen paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` ja paletin loppuosia paikkamerkkeinä. Joka kerta, kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on täysin kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki käytettävissä olevat muuttujat sekä `_strip`- ja `_rgb`-muokkaajat sovelluksia varten, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisessa RGB-muodossa. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittaaksesi tavan, jolla sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi sijoita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Ulkoasu > Teema > Asenna_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repositorio muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen oikein pelkkänä `[themename]`-nimenä teeman valintavalikossa. Tuosta `[themename]`-osasta tulee teeman hakemiston nimi, joten sitä koskevat säännöt:

- Sen täytyy alkaa kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englanninkielinen merkki, hylätään asennusvaiheessa.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy käsittelee kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** kansioon `~/.config/omarchy/themes`, voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa sitä kaikkea.
- **Teema, joka on asennettu jonkun toisen repositoriosta** komennolla `omarchy theme install`, säilyttää kaiken, mikä on värejä, ja menettää ne muutamat tiedostot, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta poistetaan ja miksi:

| Tiedosto | Miksi se poistetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautuessasi |
| Terminaalimääritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalimääritys nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemalla ole `theme.toml`-tiedostoa, kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä sen kirjoitti: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut ja mahdolliset kuvakkeet, kursorit, näytönsäästäjä ja fontit säilyvät kaikki. Vain poistetut osat luodaan uudelleen `colors.toml`-tiedostosta koneellasi. Jos siis jaat teemaa, älä rakenna sitä noiden tiedostojen varaan. Sijoita samat ulkoasut sen sijaan `theme.toml`-tiedostoon, niin ne toimivat kaikille, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repositorio, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Yksi tiedosto koko teemalle

`theme.toml` voi sisältää kaiken: värit, sen, kuinka läpikuultavia terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kursorit sekä Tietoja-näkymässä olevan logon. Silloin sen vieressä ovat vain kuvat ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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
