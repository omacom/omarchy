# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, jonka Omarchy muuttaa sopiviksi määrityksiksi jokaiselle teemoittamalleen sovellukselle. Niin kauan kuin teemasi on tuossa kansiossa, se näkyy teemanvalintavalikossa.

Sen voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai aja `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi valikon ja paneelit, ja uudelleen nähdäksesi vain taustakuvan, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun pidät siitä. Ruksaa _A full theme_ saadaksesi teeman, jossa on kaikki, mitä teema voi sisältää: vaalea ja tumma tila, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mitä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (katso polusta `/usr/share/omarchy/themes`), sitten viilaa sitä mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihanalla graafisella käyttöliittymällä, jolla voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä `colors.toml` teemoittaa

Päätiedosto, jota sinun on muokattava, on `colors.toml`. Se määrittää värijoukon, josta luodaan määritykset näille:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `colors.toml`-tiedostosi alkuun `mode = "light"`. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy aseman salasanaa käynnistettäessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, ja salasanakenttä käyttää väriä `foreground` ja väriä `red` väärän salasanan kohdalla. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceilla aseman salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin ylittävä osa katkaistaan. Käynnistysäänet ovat pois päältä, kunnes otat ne käyttöön kohdassa _Appearance > Sounds > Startup_, jossa myös toistetaan nykyisen teeman ääni, jotta kuulet sen. Kuule se uudelleen ajamalla `omarchy theme startup sound play`.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, jota ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto polkuun `~/.config/omarchy/themed/` ja nimeä se sen luoman määrityksen mukaan lisäämällä päätteeksi `.tpl`-pääte, ja kirjoita määritys käyttämällä paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` ja paletin loppuosaa. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Tuossa kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki käytettävissä olevat muuttujat sekä `_strip`- ja `_rgb`-muokkaajat sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalimuotoisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi sijoittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Silloin ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repo muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkkänä nimellä `[themename]`. Tuosta `[themename]`-osasta tulee teeman hakemiston nimi, joten sitä koskevat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai ei-englanninkielinen merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisätyksi [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se ajaa. Siksi Omarchy kohtelee näitä kahta teematyyppiä eri tavoin:

- **Itse kirjoittamasi teema** polussa `~/.config/omarchy/themes` voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa sitä kaikkea.
- **Jonkun toisen reposta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken, mikä liittyy väreihin, ja menettää sen pienen joukon tiedostoja, jotka ajaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan ja miksi:

| Tiedosto | Miksi se pudotetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi ajaa kirjautumisen yhteydessä |
| Terminaalien määritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalin määritys nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Jollei teemalla ole `theme.toml`-tiedostoa, kaikki muu toimii silti täsmälleen niin kuin teeman tekijä sen kirjoitti: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilyvät kaikki. Vain pudotetut osat luodaan uudelleen koneellasi `colors.toml`-tiedostosta. Jos siis jaat teemaa, älä rakenna sitä noiden tiedostojen varaan. Laita sama ulkoasu sen sijaan `theme.toml`-tiedostoon, niin se toimii kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repo, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Koko teema yhdessä tiedostossa

`theme.toml` voi sisältää kaiken: värit, sen, miten läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot ja animaatiot, palkin, valikon ja paneelit, hiiren kursorit ja About-näkymän logon. Silloin sen vieressä ovat vain kuvat, ja vanhemmat tiedostot ohitetaan. Se voi sisältää myös teeman vaalean ja tumman version:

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
