# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen ydin on yksi väritiedosto, `colors.toml`, josta Omarchy tekee yhteensopivat konfiguraatiot jokaiselle teemoittamalleen sovellukselle. Kunhan teemasi on kyseisessä kansiossa, se näkyy teemanvalintavalikossa.

Teeman voi tehdä kolmella tavalla:

- **Agentilla.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai aja `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä agenttisi työstäessä sitä. Klikkaa työpöytää nähdäksesi taustakuvan ilman ikkunoita, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun olet tyytyväinen.
- **Käsin.** Kopioi pohjaksi yksi olemassa olevista teemoista (katso polusta `/usr/share/omarchy/themes`) ja hienosäädä sitä mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihastuttavalla graafisella käyttöliittymällä, jossa voit leikkiä väreillä ja hakea taustoja. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein hienosäädettävä tiedosto on `colors.toml`. Se määrittelee värijoukon, josta luodaan konfiguraatiot:

- Koko Omarchy-kuorelle (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprlandille
- Päätteelle (Foot/Alacritty/Ghostty/Kitty) ja btopille
- Chromelle ja muille Chromium-selaimille
- Neovimille, Helixille, VS Codelle ja Obsidianille
- Qt-sovelluksille, sovelluskuvakkeille, syöttötavalle ja ruudunjaon valitsimelle
- Näppäimistön taustavalolle
- Useille tekoälytyökaluille (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `colors.toml`-tiedostosi alkuun `mode = "light"`. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Toimii myös, jos pudotat teemasi juureen tyhjän tiedoston nimeltä `light.mode`.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka pyytää levyn salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille. Salasanakentässä käytetään sen `foreground`-väriä ja väärän salasanan kohdalla `red`-väriä. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Käynnistysääni

Teema voi tervehtiä sinua äänellä kirjautuessasi. Lisää teemasi juureen noin kahden sekunnin mittainen `startup.mp3`, `startup.ogg` tai `startup.wav`; kaikki kahden ja puolen sekunnin ylittävä osa katkaistaan. Käynnistysäänet ovat pois päältä, kunnes kytket ne päälle kohdassa _Appearance > Sounds > Startup_, jossa myös soitetaan nykyisen teeman ääni, jotta voit kuulla sen. Kuullaksesi sen uudelleen aja `omarchy theme startup sound play`.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto polkuun `~/.config/omarchy/themed/`, nimeä se sen konfiguraation mukaan, jonka se luo, lisäten päätteeksi `.tpl`, ja kirjoita konfiguraatio käyttämällä paikkamerkkeinä kohteita `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` sekä paletin loppuosaa. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on perusteellisesti kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Siinä luetellaan kaikki käytettävissä olevat muuttujat sekä `_strip`- ja `_rgb`-muokkaajat sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisina RGB-arvoina. Mallipohjillasi on etusija Omarchyn omiin nähden, joten voit käyttää tätä myös muuttamaan sitä, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon (`Super + Space`) kohdasta _Appearance > Theme > Install_ kyseisellä URL-osoitteella.

Nimeä repositorio muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkkänä `[themename]`-nimellä. Kyseisestä `[themename]`-osasta tulee teeman hakemiston nimi, joten sitä koskevat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai muu kuin englannin kielen merkki, hylätään asennusvaiheessa.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se ajaa. Siksi Omarchy kohtelee näitä kahta teematyyppiä eri tavoin:

- **Itse kirjoittamasi teema** polussa `~/.config/omarchy/themes` voi sisältää mitä tahansa. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy ottaa kaiken käyttöön.
- **Jonkun toisen repositoriosta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken, mikä liittyy väreihin, ja menettää sen pienen joukon tiedostoja, jotka ajaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan ja miksi:

| Tiedosto | Miksi se pudotetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi ajaa kirjautuessasi |
| Päätekonfiguraatiot (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Päätekonfiguraatio nimeää ohjelman, jonka päätteesi käynnistää |
| `vscode.json` | Se nimeää asennettavan VS Code -laajennuksen |

Ellei teemalla ole `theme.toml`-tiedostoa, kaikki muu toimii yhä täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustat ja esikatselut säilyvät kaikki. Vain pudotetut osat luodaan uudelleen koneellasi `colors.toml`-tiedostosta. Jos siis jaat teemaa, älä rakenna sitä näiden tiedostojen varaan. Laita sama ulkoasu sen sijaan `theme.toml`-tiedostoon, niin se toimii kaikilla, jotka asentavat sen.

Omarchy erottaa nämä kaksi tyyppiä toisistaan sen perusteella, onko teeman sisällä oma git-repositorio — juuri sen `omarchy theme install` jättää jälkeensä kloonatessaan.

## Yksi tiedosto koko teemalle

`theme.toml` voi sisältää kaiken: värit, sen, miten läpinäkyviä päätteet ovat, ikkunoiden asettelun, välit, kulmat, varjot ja animaatiot, palkin, valikon ja paneelit, hiiren kursorit sekä About-kohdan logon. Silloin sen rinnalla ovat vain kuvat, ja vanhemmat tiedostot jätetään huomiotta. Siihen mahtuu myös teeman vaalea ja tumma versio:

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
