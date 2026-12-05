# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen ydin on yksi väritiedosto, `colors.toml`, josta Omarchy tekee yhteensopivat asetukset jokaiseen sovellukseen, jota se teemoittaa. Niin kauan kuin teemasi on kyseisessä kansiossa, se näkyy teeman valintavalikossa.

Sen tekemiseen on kaksi tapaa:

- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (löydät ne polusta `/usr/share/omarchy/themes`), ja hienosäädä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman mukavalla graafisella käyttöliittymällä, jolla voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Pääasiallinen tiedosto, jota sinun pitää muokata, on `colors.toml`. Se määrittää värijoukon, josta luodaan asetukset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Pääte (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat AI-työkalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedostosi `colors.toml` alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy levyn salasanaa käynnistyksen yhteydessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, salasanakenttä `foreground`-värillä ja väärä salasana `red`-värillä. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceissa levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota tiedosto kansioon `~/.config/omarchy/themed/` ja nimeä se luomansa asetustiedoston mukaan lisäämällä päätteeksi `.tpl`, ja kirjoita asetukset käyttämällä paikkamerkkeinä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` aina `{{ color15 }}` asti ja paletin loppuosaa. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on kattavasti kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Siinä luetellaan jokainen käytettävissä oleva muuttuja sekä `_strip`- ja `_rgb`-määreet sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi laita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Install > Style > Theme_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repo muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teeman valintavalikossa oikein pelkkänä `[themename]`-nimenä. Kyseisestä `[themename]`-osasta tulee teeman kansion nimi, joten sille on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isojen kirjainten tilalle muutetaan pienet automaattisesti.
- Mitä tahansa muuta, kuten välilyöntiä, lainausmerkkiä tai ei-englanninkielistä merkkiä, ei hyväksytä asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee näitä kahta teematyyppiä eri tavoin:

- **Teema, jonka kirjoitat itse** kansioon `~/.config/omarchy/themes`, voi sisältää mitä tahansa. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa sitä kaikkea.
- **Teema, joka on asennettu jonkun toisen reposta** komennolla `omarchy theme install`, säilyttää kaiken väreihin liittyvän ja menettää sen pienen joukon tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Pääteasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pääteasetukset nimeävät ohjelman, jonka pääte käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Kaikki muu toimii yhä täsmälleen niin kuin teeman tekijä sen kirjoitti: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilytetään kaikki. Vain se, mikä pudotettiin pois, luodaan uudelleen koneellasi tiedostosta `colors.toml`. Jos siis jaat teemaa, älä rakenna sitä noiden tiedostojen varaan.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repo, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.
