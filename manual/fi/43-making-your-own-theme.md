# Oman teeman tekeminen

Teema on kansio kansiossa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy tekee yhteensopivat konfiguraatiot jokaiselle sovellukselle, jota se teemoittaa. Niin kauan kuin teemasi on tuon kansion sisällä, se sisältyy teemanvalintavalikkoon.

Teeman tekemiseen on kolme tapaa:

- **Agentin avulla.** Valitse _Vibe Studios > Theme_ agenttipaneelissa, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työskentelee sen parissa. Napsauta työpöytää nähdäksesi valikon ja paneelit, ja uudelleen nähdäksesi vain taustakuvan, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun pidät siitä. Rasti _A full theme_ saadaksesi teeman, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma, ikkunoiden kulmat, välit ja reunukset, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (katso `/usr/share/omarchy/themes`), muokkaa sitten mielesi mukaan.
- **Aetherilla.** Sisällytetty Aether-sovellus antaa sinun luoda uuden teeman ihanalla GUI:lla, jossa voit leikkiä väreillä ja hakea taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein muokattava tiedosto on `colors.toml`. Se määrittelee väriavaruuden, josta luodaan konfiguraatiot seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Sitten se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii myös.)

### Käynnistys- ja kirjautumisnäytöt

Käynnistyksen yhteydessä aseman salasanaa kysyvä näyttö ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-taustaa vasten, salasanakentän ollessa sen `foreground`-värillä ja `red`-värillä väärän salasanan sattuessa. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceilla aseman salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav` teemasi juureen; kaikki kahden ja puolen sekunnin yli menevä katkaistaan. Käynnistysäänet ovat pois päältä, kunnes kytket ne päälle kohdassa _Appearance > Sounds > Startup_, joka myös toistaa nykyisen teeman äänen, jotta voit kuulla sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda omansa jokaisesta näistä. Ne näkyvät, kun teemasi on käytössä, ja se, mitä ihmiset olivat itse valinneet, palaa seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeita, järjestettynä kuten [kuvakepaketti](39-themes.md).
- `cursors/` sisältää hiiren kursoreita, järjestettynä kuten kursoripaketti.
- `screensaver/` sisältää silmukkana toistuvan `screensaver.mp4`-tiedoston tai `screensaver.frag`-shaderin, jonka näytönohjain piirtää.
- `fonts/` sisältää fontteja palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat fontin: kohdassa `[font]` tiedostossa `shell.toml` teemalle, jossa on `colors.toml`, tai kohdassa `[shell.font]` teemalle, jossa on `theme.toml`, joka sisältää koko teeman ja korvaa `colors.toml`-tiedoston. Terminaali säilyttää fontin, jonka ihmiset valitsivat.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto kansioon `~/.config/omarchy/themed/` nimettynä sen luoman konfiguraation mukaan plus `.tpl`-pääte, ja kirjoita konfiguraatio käyttäen paikkamerkkeinä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` aina `{{ color15 }}` asti sekä loput värivalikoimasta. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Siinä kansiossa on täysin kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Siinä luetellaan jokainen muuttuja, jota voit käyttää, sekä `_strip`- ja `_rgb`-muokkaajat sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB:nä. Omat mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi laita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen käyttämällä kohtaa _Appearance > Theme > Install_ Omarchy-valikossa (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repo `omarchy-[themename]-theme`, niin teema näkyy oikein pelkkänä `[themename]` teemanvalintavalikossa asennuksen jälkeen. Tuosta `[themename]` tulee teeman hakemiston nimi, joten sitä koskevat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosassa saa olla kirjaimia, numeroita, `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai ei-englantilainen merkki, hylätään asennushetkellä.

Joten `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkin toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy käsittelee näitä kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** kansiossa `~/.config/omarchy/themes` voi sisältää mitä tahansa haluat. Kone on sinun ja tiedosto on sinun, ja Omarchy ottaa käyttöön kaiken sen.
- **Teema, joka on asennettu jonkun toisen reposta** komennolla `omarchy theme install` säilyttää kaiken, mikä liittyy väreihin, ja menettää sen kourallisen tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Terminaalikonfiguraatiot (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalikonfiguraatio nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemassa ole `theme.toml`-tiedostoa, kaikki muu toimii silti täsmälleen niin kuin teeman tekijä sen kirjoitti: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä mahdolliset kuvakkeet, kursorit, näytönsäästäjä ja fontit säilytetään kaikki. Vain se, mikä pudotettiin pois, luodaan uudelleen `colors.toml`-tiedostosta koneellasi. Joten jos jaat teemaa, älä rakenna sitä noiden tiedostojen varaan. Laita sama ulkoasu sen sijaan `theme.toml`-tiedostoon, niin se toimii kaikille, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repo, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Yksi tiedosto koko teemalle

`theme.toml` voi sisältää kaiken: värit, sen, kuinka läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot ja animaatiot, palkin, valikon ja paneelit, hiiren kursorit sekä About-kohdassa olevan logon. Silloin vain kuvat ovat sen vieressä, ja vanhemmat tiedostot jätetään huomiotta. Se voi sisältää myös teeman vaalean ja tumman version:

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
