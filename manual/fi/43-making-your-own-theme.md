# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy tekee vastaavat määritykset jokaiseen teemoittamaansa sovellukseen. Niin kauan kuin teemasi on kyseisessä kansiossa, se näkyy teemanvalintavalikossa.

Sen voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse _Vibe Studios > Theme_ agenttipaneelissa, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöydäksi, kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi valikon ja paneelit ja uudelleen nähdäksesi vain taustakuvan, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun olet tyytyväinen. Valitse _A full theme_ saadaksesi teeman, jossa on kaikki mitä teemaan voi kuulua: vaalea ja tumma, ikkunoiden kulmat, välit ja reunat, animaatiot, läpinäkyvät terminaalit, valikot, kursorit ja logot. _In this theme_ näyttää, mitä teemassa on, ja lisää sen, mikä siitä puuttuu, joten yksinkertainen teema voi kasvaa myöhemmin.
- **Käsin.** Kopioi jokin olemassa olevista teemoista pohjaksi (katso `/usr/share/omarchy/themes`) ja hienosäädä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevassa Aether-sovelluksessa voit luoda uuden teeman mukavalla käyttöliittymällä, leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein hienosäädettävä tiedosto on `colors.toml`. Se määrittää värijoukon, josta luodaan määritykset:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedostosi `colors.toml` alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Toimii myös, jos pudotat teemasi juureen tyhjän tiedoston nimeltä `light.mode`.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy levyn salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, salasanakentän sen `foreground`-värillä ja `red`-värillä väärää salasanaa varten. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, mutta teema voi: `splash/unlock.png` astuu logon paikalle ja `splash/shutdown.png` sammutusnäytön kuvakkeen paikalle. Piirrä ne pikseligrafiikaksi, jossa on enintään 320 kertaa 200 pikseliä ja 16 väriä. Isommat kutistetaan siihen kokoon. Tiedoston `colors.toml` vieressä olevaa tiedostoa `unlock.png` tai `preview-unlock.png` ei käytetä. Apple Silicon -Maceissa levyn salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä, kun kirjaudut sisään. Lisää teemasi juureen noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin ylittävä osa katkaistaan. Käynnistysäänet ovat pois päältä, kunnes kytket ne päälle kohdasta _Appearance > Sounds > Startup_, joka myös soittaa nykyisen teeman äänen, jotta voit kuulla sen. Kuullaksesi sen uudelleen suorita `omarchy theme startup sound play`.

### Kuvakkeet, kursorit, näytönsäästäjä ja fontit

Teema voi mennä värejä pidemmälle ja tuoda omansa kustakin näistä. Ne näkyvät, kun teemasi on käytössä, ja se, minkä ihmiset olivat valinneet itse, palaa seuraavan teeman myötä:

- `icons/` sisältää sovelluskuvakkeet järjestettynä kuten [kuvakejoukko](39-themes.md).
- `cursors/` sisältää hiiren kursorit järjestettynä kuten kursorijoukko.
- `screensaver/` sisältää silmukkana toistuvan tiedoston `screensaver.mp4` tai shaderin `screensaver.frag`, jonka näytönohjain piirtää.
- `fonts/` sisältää fontit palkkia, valikoita ja ilmoituksia varten. `family`, fontin nimi, ja `file`, sen tiedosto kansiossa, valitsevat yhden: kohdassa `[font]` tiedostossa `shell.toml`, jos teemassa on `colors.toml`, tai kohdassa `[shell.font]`, jos teemassa on `theme.toml`, joka sisältää koko teeman ja korvaa tiedoston `colors.toml`. Terminaali säilyttää fontin, jonka ihmiset olivat valinneet.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto hakemistoon `~/.config/omarchy/themed/` nimettynä sen määrityksen mukaan, jonka se luo, plus `.tpl`-pääte, ja kirjoita määritys paikkamerkeillä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` sekä muulla paletilla. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on perusteellisesti kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Siinä luetellaan kaikki muuttujat, joita voit käyttää, sekä muokkaimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi laita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen kyseisellä URL-osoitteella Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`).

Nimeä repo muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkällä nimellä `[themename]`. Kyseisestä `[themename]`-osasta tulee teeman hakemiston nimi, joten sillä on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita, `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennuksen yhteydessä.

Näin `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Niinpä Omarchy kohtelee kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** hakemistoon `~/.config/omarchy/themes`, voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy käyttää siitä kaiken.
- **Teema, joka on asennettu jonkun toisen reposta** komennolla `omarchy theme install`, säilyttää kaiken, mikä on väriä, ja menettää ne harvat tiedostot, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautuessa |
| Terminaalien määritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaalin määritys nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Ellei teemassa ole tiedostoa `theme.toml`, kaikki muu toimii silti täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat, esikatselut sekä mahdolliset kuvakkeet, kursorit, näytönsäästäjä ja fontit säilyvät kaikki. Vain pudotetut osat luodaan uudelleen tiedostosta `colors.toml` koneellasi. Jos siis jaat teemaa, älä rakenna sitä noiden tiedostojen varaan. Laita sama ulkoasu sen sijaan tiedostoon `theme.toml`, niin se toimii kaikille, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä oma git-reponsa, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.

## Yksi tiedosto koko teemalle

Tiedosto `theme.toml` voi sisältää kaiken: värit, kuinka läpinäkyviä terminaalit ovat, ikkunoiden asettelun, välit, kulmat, varjot, animaatiot, otsikkopalkit ja kuvakehykset, palkin, valikon ja paneelit, hiiren kursorit sekä About-kohdan logon. Silloin vain kuvat ovat sen vieressä, ja vanhempia tiedostoja ei huomioida. Se voi sisältää myös teeman vaalean ja tumman version:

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
