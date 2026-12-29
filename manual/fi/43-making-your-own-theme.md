# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen ydin on yksi väritiedosto, `colors.toml`, jonka Omarchy muuntaa yhteensopiviksi asetuksiksi jokaiseen sovellukseen, jota se teemoittaa. Niin kauan kuin teemasi on siinä kansiossa, se sisältyy teeman valintavalikkoon.

Teeman tekemiseen on kolme tapaa:

- **Agentin avulla.** Valitse agenttipaneelissa _Vibe Studios > Teema_, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöydäksi, kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi valikon ja paneelit ja napsauta uudelleen nähdäksesi vain taustakuvan, muuta itse mitä tahansa väriä tai taustakuvaa ja paina _Käytä teemaa_, kun pidät siitä. Valitse _Täysi teema_ saadaksesi teeman, jossa on kaikki, mitä teemaan voi sisältyä: vaalea ja tumma, ikkunoiden kulmat, raot ja reunukset, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _Tässä teemassa_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (katso kansiosta `/usr/share/omarchy/themes`) ja viilaa sitä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevan Aether-sovelluksen avulla voit luoda uuden teeman ihanassa graafisessa käyttöliittymässä, jossa voit leikkiä väreillä ja hakea taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Päätiedosto, jota sinun on muokattava, on `colors.toml`. Se määrittelee värijoukon, jota käytetään asetusten luomiseen seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytön jakamisen valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän tiedoston nimeltä `light.mode` pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka pyytää aseman salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värin päälle. Salasanakenttä käyttää sen `foreground`-väriä ja `red`-väriä väärälle salasanalle. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi toimittaa: `splash/unlock.png` korvaa logon ja `splash/shutdown.png` korvaa sammutusnäytön kuvakkeen. Pienet, enintään 320 × 200 pikselin kuvat käsitellään pikselitaiteena ja suurennetaan kokonaislukukertoimilla; suuremmat kuvat renderöityvät pehmeästi täydellä tarkkuudella (enintään 1920 × 1200 lukituksen avaamisessa ja 960 × 540 sammutuksessa). `colors.toml`-tiedoston vieressä olevaa `unlock.png`- tai `preview-unlock.png`-tiedostoa ei käytetä. Apple Silicon -Maceilla aseman salasanaa pyytävä näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin jälkeinen katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Ulkoasu > Äänet > Käynnistys_, joka myös toistaa nykyisen teeman äänen, jotta voit kuulla sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda mukanaan omansa jokaisesta näistä. Ne näkyvät, kun teemasi on käytössä, ja se, mitä ihmiset olivat itse valinneet, palaa seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet järjestettyinä kuten [kuvakepaketti](39-themes.md).
- `cursors/` sisältää hiiren kursorit järjestettyinä kuten kursoripaketti.
- `screensaver/` sisältää silmukkana toistuvan `screensaver.mp4`-tiedoston tai `screensaver.frag`-varjostimen, jonka näytönohjain piirtää.
- `fonts/` sisältää fontit palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat yhden: kohdan `[font]` alla tiedostossa `shell.toml` teemalle, jossa on `colors.toml`, tai kohdan `[shell.font]` alla teemalle, jossa on `theme.toml`, joka sisältää koko teeman ja korvaa `colors.toml`-tiedoston. Terminaali säilyttää ihmisten valitseman fontin, ellei `theme.toml`-tiedostossa ole `font`-määritystä kohdan `[terminal]` alla.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjan avulla. Pudota tiedosto kansioon `~/.config/omarchy/themed/` nimettynä sen luoman asetustiedoston mukaan ja lisättynä `.tpl`-päätteellä ja kirjoita asetukset paikkamerkeillä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` ja muulla väripaletilla paikkamerkkeinä. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Saman kansion täysin kommentoitu `alacritty.toml.tpl.sample` on kopioitavissa pohjaksi. Se luettelee kaikki käytettävissä olevat muuttujat sekä `_strip`- ja `_rgb`-muokkaajat sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisina RGB-arvoina. Omat mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi laita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdassa _Ulkoasu > Teema > Asenna_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repositorio muotoon `omarchy-[themename]-theme`, niin teema näkyy oikein pelkkänä nimellä `[themename]` teeman valintavalikossa asennuksen jälkeen. Kyseisestä `[themename]`-nimestä tulee teeman hakemiston nimi, joten sille on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosassa voi olla kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englanninkielinen merkki, hylätään asennushetkellä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [lisäteemasivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** kansioon `~/.config/omarchy/themes`, voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy käyttää sitä kaikkea.
- **Teema, joka on asennettu jonkun toisen repositoriosta** komennolla `omarchy theme install`, säilyttää kaiken, mikä on väriä, ja menettää sen pienen joukon tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Luaa, jonka kompositorisi suorittaa kirjautuessasi |
| Terminaaliasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaaliasetus nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemassa ole `theme.toml`-tiedostoa, kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä kaikki kuvakkeet, kursorit, näytönsäästäjä ja fontit säilyvät. Vain pudotetut osat luodaan uudelleen `colors.toml`-tiedostosta koneellasi. Jos siis jakelet teemaa, älä rakenna sitä näiden tiedostojen varaan. Laita sama ulkoasu sen sijaan `theme.toml`-tiedostoon, niin se toimii kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repositorio, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Yksi tiedosto koko teemalle

`theme.toml` voi sisältää kaiken: värit, kuinka läpinäkyviä terminaalit ovat, ikkunoiden asettelun, raot, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kursorit ja About-kohdassa olevan logon. Se voi myös järjestää palkin, telakan ja työpöydän kuvakkeet, ja omasi palaavat, kun vaihdat toiseen teemaan. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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
