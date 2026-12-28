# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, jonka Omarchy muuttaa vastaaviksi asetuksiksi jokaiseen teemoittamaansa sovellukseen. Aina kun teemasi on kyseisessä kansiossa, se näkyy teemanvalintavalikossa.

Teeman voi tehdä kolmella tavalla:

- **Agentin kanssa.** Valitse agenttien paneelista _Vibe Studios > Theme_, avaa Theme Studio sovellusten käynnistimestä tai aja `omarchy studio theme` ja kuvaile tyyli, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työstää sitä. Klikkaa työpöytää nähdäksesi valikon ja paneelit, ja klikkaa uudelleen nähdäksesi vain taustakuvan, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun olet tyytyväinen. Ruksaa _A full theme_ saadaksesi teeman, jossa on kaikki mitä teema voi sisältää: vaalea ja tumma, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi jokin olemassa olevista teemoista pohjaksi (katso polusta `/usr/share/omarchy/themes`) ja säädä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman mukavassa GUI:ssa, jossa voit leikitellä väreillä ja etsiä taustoja. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein säädettävä tiedosto on `colors.toml`. Se määrittelee väriavaruuden, josta luodaan asetukset seuraaville:

- Koko Omarchy-shell (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille siten, että salasanakenttä on sen `foreground`-värillä ja `red`-värillä väärää salasanaa varten. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi: `splash/unlock.png` korvaa logon ja `splash/shutdown.png` sammutusnäytön kuvakkeen. Piirrä ne pikselitaiteena, enintään 320 x 200 pikseliä ja 16 väriä. Isommat kutistetaan siihen kokoon. `colors.toml`-tiedoston vieressä olevaa `unlock.png`- tai `preview-unlock.png`-tiedostoa ei käytetä. Apple Silicon -Maceilla aseman salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä sisäänkirjautumisen yhteydessä. Lisää teemasi juureen noin kahden sekunnin `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin ylittävä osa leikataan pois. Käynnistysäänet ovat pois päältä, kunnes kytket ne päälle kohdasta _Appearance > Sounds > Startup_, joka myös soittaa nykyisen teeman äänen, jotta voit kuulla sen. Kuullaksesi sen uudelleen aja `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda omansa jokaiseen näistä. Ne näkyvät teemasi ollessa käytössä, ja se mitä ihmiset olivat itse valinneet, palaa takaisin seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet järjestettynä kuten [kuvakekokoelma](39-themes.md).
- `cursors/` sisältää hiiren kursorit järjestettynä kuten kursorikokoelma.
- `screensaver/` sisältää silmukassa toistuvan `screensaver.mp4`-tiedoston tai `screensaver.frag`-shaderin näytönohjaimen piirrettäväksi.
- `fonts/` sisältää fontteja palkkiin, valikoihin ja ilmoituksiin. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat yhden: teemalle, jossa on `colors.toml`, kohdassa `[font]` tiedostossa `shell.toml`, tai teemalle, jossa on `theme.toml`, kohdassa `[shell.font]`; `theme.toml` sisältää koko teeman ja korvaa `colors.toml`-tiedoston. Terminaali säilyttää ihmisten valitseman fontin, ellei `theme.toml`-tiedostossa ole `font`-asetusta kohdassa `[terminal]`.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, jota ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto polkuun `~/.config/omarchy/themed/` nimettyä sen luoman asetustiedoston mukaan lisättynä `.tpl`-päätteellä ja kirjoita asetukset käyttämällä paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` ja loput väripaletista. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kansiossa on kattavasti kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki käytettävissä olevat muuttujat sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalimuotoisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi sijoittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Silloin ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`) käyttämällä kyseistä URL:ia.

Nimeä repo muotoon `omarchy-[themename]-theme`, ja teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkkänä `[themename]`-nimenä. Kyseisestä `[themename]`-osasta tulee teeman hakemiston nimi, joten sille on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loput voivat sisältää kirjaimia, numeroita, merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englanninkielinen merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkuun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se ajaa. Siksi Omarchy kohtelee kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** polkuun `~/.config/omarchy/themes`, voi sisältää mitä tahansa. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa kaiken siitä.
- **Toisen repossa asennettu teema** komennolla `omarchy theme install` säilyttää kaiken, mikä liittyy väreihin, ja menettää ne harvat tiedostot, jotka ajaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Luaa, jonka komposiittorisi ajaa sisäänkirjautumisessa |
| Terminaalin asetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalin asetustiedosto nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemassa ole `theme.toml`-tiedostoa, kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä on kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustat, esikatselut ja mahdolliset kuvakkeet, kursorit, näytönsäästäjä ja fontit säilytetään kaikki. Vain pudotetut osat luodaan uudelleen `colors.toml`-tiedostosta koneellasi. Jos siis jaat teemaa, älä rakenna sitä näiden tiedostojen varaan. Sijoita samat ulkoasut sen sijaan `theme.toml`-tiedostoon, niin ne toimivat kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä oma git-repo, mikä on se, mitä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Koko teema yhdessä tiedostossa

`theme.toml` voi sisältää kaiken: värit, kuinka läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kursorit ja About-näkymän logon. Se voi myös järjestää palkin, dockin ja työpöydän kuvakkeet, ja omasi palaavat takaisin, kun vaihdat toiseen teemaan. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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
