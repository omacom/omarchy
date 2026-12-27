# Oman teeman tekeminen

Teema on kansio hakemistossa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy tekee yhteensopivat asetukset jokaiseen sovellukseen, jota se teemoittaa. Niin kauan kuin teemasi on siinä kansiossa, se on mukana teeman valintavalikossa.

Teeman voi tehdä kolmella tavalla:

- **Agentin kanssa.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai aja `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä samalla, kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi taustakuvan ilman ikkunoita, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun pidät siitä.
- **Käsin.** Kopioi jokin olemassa olevista teemoista pohjaksi (katso hakemistosta `/usr/share/omarchy/themes`) ja hio sitä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihanalla graafisella käyttöliittymällä, jossa voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Päätiedosto, jota sinun pitää muokata, on `colors.toml`. Se määrittää värisarjan, josta luodaan asetukset näille:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Pääte (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, salasanakenttä sen `foreground`-värillä ja `red` väärästä salasanasta. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceilla aseman salasanaa kysyvä näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota hakemistoon `~/.config/omarchy/themed/` tiedosto, joka on nimetty sen luoman asetustiedoston mukaan ja jossa on `.tpl`-pääte, ja kirjoita asetukset käyttämällä paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` aina `{{ color15 }}` asti sekä loput väripaletista. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Siinä kansiossa on täysin kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Siinä luetellaan jokainen käytettävissä oleva muuttuja sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisina RGB-arvoina. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten tällä voit myös ohittaa sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repo muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teeman valintavalikossa oikein pelkkänä `[themename]`-nimenä. Tuosta `[themename]`-osasta tulee teeman hakemiston nimi, joten sillä on sääntönsä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosassa saa olla kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennusvaiheessa.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [ylimääräisten teemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se ajaa. Siksi Omarchy kohtelee kahta teematyyppiä eri tavalla:

- **Itse kirjoittamasi teema** hakemistossa `~/.config/omarchy/themes` voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa sitä kaikkea.
- **Toisen reposta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken, mikä on väriä, ja menettää sen pienen joukon tiedostoja, jotka ajaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi ajaa kirjautuessa |
| Pääteasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pääteasetus nimeää ohjelman, jonka pääte käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemalla ole `theme.toml`-tiedostoa, kaikki muu toimii yhä täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilyvät kaikki. Vain pudotetut osat luodaan uudelleen koneellasi tiedostosta `colors.toml`. Jos siis jaat teemaa, älä rakenna sitä näiden tiedostojen varaan. Laita sama ulkoasu sen sijaan `theme.toml`-tiedostoon, niin se toimii kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teemalla oma git-repo sen sisällä — sen `omarchy theme install` jättää jälkeensä kloonatessaan.

## Koko teema yhdessä tiedostossa

`theme.toml` voi sisältää kaiken: värit, sen, kuinka läpinäkyviä päätteet ovat, ikkunoiden asettelun, välit, kulmat, varjot ja animaatiot, palkin, valikon ja paneelit, hiiren kohdistimet sekä About-näkymän logon. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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
