# Oman teeman tekeminen

Teema on kansio hakemistossa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy tekee yhteensopivat määritykset jokaiselle teemoittamalleen sovellukselle. Niin kauan kuin teemasi on kyseisessä kansiossa, se näkyy teeman valintavalikossa.

Sellaisen voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovellusten käynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työskentelee sen parissa. Napsauta työpöytää nähdäksesi valikon ja paneelit, napsauta uudelleen nähdäksesi vain taustakuvan, muuta itse mitä tahansa väriä tai taustakuvaa ja paina _Käytä teemaa_, kun pidät siitä. Valitse _Täysi teema_ saadaksesi sellaisen, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _Tässä teemassa_ näyttää, mitä teemassa on, ja lisää puuttuvat osat, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (katso hakemistosta `/usr/share/omarchy/themes`) ja säädä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihanalla GUI:lla, jolla voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein säädettävä tiedosto on `colors.toml`. Se määrittelee väriavaruuden, josta luodaan määritykset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytön jakamisen valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedoston `colors.toml` alkuun. Silloin se yhdistetään automaattisesti kaikkien sovellusten vaaleaan tilaan. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja sisäänkirjautumisnäytöt

Käynnistyksen yhteydessä levyn salasanaa kysyvä näyttö ja sisäänkirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värin päälle, salasanakentän sen `foreground`-värillä ja `red`-värillä väärän salasanan kohdalla. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi: tiedosto `splash/unlock.png` asetetaan logon tilalle ja tiedosto `splash/shutdown.png` sammutusnäytön kuvakkeen tilalle. Piirrä ne pikselitaiteena, jossa on enintään 320 kertaa 200 pikseliä ja 16 väriä. Suuremmat kutistetaan siihen kokoon. Tiedostoa `unlock.png` tai `preview-unlock.png` tiedoston `colors.toml` vieressä ei käytetä. Apple Silicon -Maceissa levyn salasanaa kysyvä näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin pituinen tiedosto `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin ylittävä osa katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Ulkoasu > Äänet > Käynnistys_, joka myös soittaa nykyisen teeman äänen, jotta kuulet sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda mukanaan omansa jokaisesta näistä. Ne näkyvät, kun teemasi on käytössä, ja ihmisten itse valitsemat vaihtoehdot palaavat seuraavan teeman myötä:

- Hakemistossa `icons/` ovat sovelluskuvakkeet, järjestettyinä kuten [kuvakekokoelmassa](39-themes.md).
- Hakemistossa `cursors/` ovat hiiren kursorit, järjestettyinä kuten kursorikokoelmassa.
- Hakemistossa `screensaver/` on silmukassa toistuva `screensaver.mp4` tai näytönohjaimen piirrettäväksi tarkoitettu `screensaver.frag`-shader.
- Hakemistossa `fonts/` ovat palkin, valikoiden ja ilmoitusten fontit. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat fontin: kohdassa `[font]` tiedostossa `shell.toml` teemalla, jolla on `colors.toml`, tai kohdassa `[shell.font]` teemalla, jolla on `theme.toml`, joka sisältää koko teeman ja korvaa tiedoston `colors.toml`. Terminaali säilyttää ihmisten valitseman fontin.

### Niiden sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota hakemistoon `~/.config/omarchy/themed/` tiedosto, jonka nimi koostuu sen luoman määritystiedoston nimestä ja päätteestä `.tpl`, ja kirjoita määritys käyttämällä paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` sekä muuta väripalettia. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kansiossa on täysin kommentoitu `alacritty.toml.tpl.sample`, josta voit ottaa mallia. Siinä luetellaan kaikki käytettävissä olevat muuttujat sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman merkkiä `#` tai desimaalimuotoisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten tällä tavalla voit myös ohittaa sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen kyseisellä URL-osoitteella kohdasta _Ulkoasu > Teema > Asenna_ Omarchy-valikossa (`Super + Space`).

Nimeä repositorio muodossa `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teeman valintavalikossa oikein pelkkänä nimellä `[themename]`. Kyseisestä nimestä `[themename]` tulee teeman hakemiston nimi, joten sille on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita ja merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Mikä tahansa muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee näitä kahta teemalajia eri tavoin:

- **Itse kirjoittamasi teema** hakemistossa `~/.config/omarchy/themes` voi sisältää mitä tahansa. Kone ja tiedosto ovat sinun, ja Omarchy käyttää kaiken.
- **Jonkun toisen repositoriosta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken väreihin liittyvän ja menettää sen pienen joukon tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta poistetaan ja miksi:

| Tiedosto | Miksi se poistetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa sisäänkirjautumisen yhteydessä |
| Terminaalimääritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalimääritys nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemalla ole tiedostoa `theme.toml`, kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä mahdolliset kuvakkeet, kursorit, näytönsäästäjä ja fontit säilyvät kaikki. Vain poistetut osat luodaan uudelleen tiedostosta `colors.toml` koneellasi. Jos siis jaat teemaa, älä rakenna sitä näiden tiedostojen varaan. Laita sama ulkoasu sen sijaan tiedostoon `theme.toml`, niin se toimii kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi lajia toisistaan sen perusteella, onko teeman sisällä oma git-repositorio, minkä `omarchy theme install` jättää jälkeensä kloonatessaan sen.

## Yksi tiedosto koko teemalle

Tiedosto `theme.toml` voi sisältää kaiken: värit, sen, miten läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot ja animaatiot, palkin, valikon ja paneelit, hiiren kursorit sekä Tietoja-kohdassa olevan logon. Silloin vain kuvat ovat sen vieressä, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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
