# Oman teeman tekeminen

Voit lisätä omia teemojasi hakemistoon `~/.config/omarchy/themes`. Kopioi vain jokin olemassa olevista pohjaksi (katso hakemistosta `/usr/share/omarchy/themes`) ja säädä sitten mielesi mukaan. Kunhan teemasi on siinä kansiossa, se näkyy teeman valintavalikossa.

Tärkein säädettävä tiedosto on `colors.toml`. Se määrittää värisarjan, josta sitten luodaan määritykset päätteelle (Foot/Alacritty/Ghostty/Kitty), btopille, Chromelle ja muille Chromium-selaimille, Hyprlandille, Neovimille, Helixille, VS Codelle, Obsidianille, Qt-sovelluksille, näppäimistön taustavalolle, syöttömenetelmälle, näytönjaon valitsimelle, sovelluskuvakkeille, useille tekoälytyökaluille (Claude, Pi, Hermes, T3 Code, Herdr) ja koko Omarchy-kuorelle (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö).

Voit luoda uuden teeman myös mukana tulevalla Aether-sovelluksella, jonka ihanassa GUI-käyttöliittymässä voit leikkiä väreillä ja hakea taustakuvia. Käynnistä se vain sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä asennettu teema voi sisältää

Itse hakemistoon `~/.config/omarchy/themes` kirjoittamasi teema voi sisältää mitä tahansa haluat — kone ja tiedosto ovat sinun, ja Omarchy ottaa kaiken käyttöön.

Jonkun toisen repositoriosta komennolla `omarchy theme install` asentamasi teema säilyttää kaiken, mikä on väriä, ja menettää sen pienen joukon tiedostoja, jotka suorittaisivat koodia koneellasi: kaikki `.lua`-tiedostot, päätteen määritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) ja `vscode.json`. Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä, päätteen määritys nimeää ohjelman, jonka päätteesi käynnistää, ja `vscode.json` nimeää asennettavan VSCode-laajennuksen. Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa.

Kaikki muu toimii yhä täsmälleen niin kuin teeman tekijä on sen kirjoittanut — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilytetään kaikki. Vain pois pudotetut osat luodaan uudelleen tiedostosta `colors.toml` koneellasi.

Omarchy erottaa nämä kaksi siitä, onko teeman sisällä sen oma git-repositorio, minkä `omarchy theme install` jättää jälkeensä kloonatessaan. Näin itse kirjoittamasi teema pysyy omana teemanasi ja internetistä hakemasi pysyy väreinä.

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedoston `colors.toml` alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Vanha tapa pudottaa tyhjä tiedosto nimeltä `light.mode` teemasi juureen toimii yhä myös.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka kysyy levyn salasanaa käynnistyksen yhteydessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, salasanakenttä sen `foreground`-värillä ja väärä salasana värillä `red`. Niitä varten ei tarvitse toimittaa mitään ylimääräistä: Omarchy ei enää käytä teeman tiedostoja `unlock.png` tai `preview-unlock.png`. Apple Silicon -Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, jota ei ole siinä luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota hakemistoon `~/.config/omarchy/themed/` tiedosto, joka on nimetty sen luoman määrityksen mukaan ja jonka perään on lisätty `.tpl`-pääte, ja kirjoita määritys käyttäen paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` ja loput paletista. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Siinä kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida — siinä luetellaan jokainen käytettävissä oleva muuttuja sekä muuntimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jos haluat jakaa teemaasi niin, että muut voivat käyttää sitä, sinun on laitettava se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Install > Style > Theme_ käyttämällä kyseistä URL-osoitetta. On suositeltavaa noudattaa nimeämiskäytäntöä `omarchy-[themename]-theme`, koska teema näkyy asennuksen jälkeen teeman valintavalikossa oikein pelkkänä nimellä `[themename]`.

Siitä jäljelle jäävästä `[themename]`-osasta tulee teeman hakemiston nimi, joten sen on oltava sellainen, jota Omarchy voi käsitellä turvallisesti: sen on alettava kirjaimella, numerolla tai alaviivalla, ja loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`. Isot kirjaimet muutetaan pieniksi puolestasi, mutta kaikki muu — välilyönti, lainausmerkki, ei-englanninkielinen merkki — hylätään asennusvaiheessa sen sijaan, että siitä tehtäisiin hakemiston nimi. Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Muista, että kun teema on asennettu repositoriosta, sen mukana tulevat `.lua`-tiedostot, päätteen määritykset tai `vscode.json` pudotetaan pois, joten älä rakenna teemaa niiden varaan.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).
