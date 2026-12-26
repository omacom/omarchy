# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy tekee yhteensopivat määritykset jokaiseen sovellukseen, jonka se teemoittaa. Kunhan teemasi on siinä kansiossa, se sisältyy teemanvalintavalikkoon.

Teeman voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Vibe Studios > Theme_, avaa Theme Studio sovelluskäynnistimestä tai aja `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä, kun agenttisi työstää sitä. Napsauta työpöytää nähdäksesi taustakuvan ilman ikkunoita, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun pidät siitä.
- **Käsin.** Kopioi pohjaksi yksi olemassa olevista teemoista (katso `/usr/share/omarchy/themes`) ja hienosäädä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihastuttavalla graafisella käyttöliittymällä, leikkiä väreillä ja hakea taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein hienosäädettävä tiedosto on `colors.toml`. Se määrittää värisarjan, josta luodaan määritykset seuraaville:

- Koko Omarchy shell (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Pääte (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Käynnistyksessä levyn salasanaa kysyvä näyttö ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, salasanakentän ollessa sen `foreground`-värillä ja `red`-värillä väärän salasanan kohdalla. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota `~/.config/omarchy/themed/`-kansioon tiedosto, joka on nimetty sen luoman määrityksen mukaan ja johon on lisätty `.tpl`-pääte, ja kirjoita määritys paikkamerkeillä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` sekä muulla paletilla. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Siinä kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida. Se luettelee kaikki käytettävissä olevat muuttujat sekä muuntimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalimuotoisena RGB:nä. Omat mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sen jälkeen ihmiset voivat asentaa sen kyseisellä URL-osoitteella Omarchy-valikon kohdasta _Appearance > Theme > Install_ (`Super + Space`).

Anna repon nimeksi `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkkänä `[themename]`-nimenä. Tuosta `[themename]`-osasta tulee teeman hakemiston nimi, joten sillä on sääntönsä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Mitään muuta, kuten välilyöntiä, lainausmerkkiä tai englantiin kuulumatonta merkkiä, ei hyväksytä asennusvaiheessa.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se ajaa. Siksi Omarchy kohtelee näitä kahta teematyyppiä eri tavoin:

- **Itse kirjoittamasi teema** kansiossa `~/.config/omarchy/themes` voi sisältää mitä tahansa. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy ottaa käyttöön kaiken sen sisällön.
- **Jonkun toisen reposta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken, mikä on väriä, ja menettää sen pienen joukon tiedostoja, jotka ajaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi ajaa kirjautumisen yhteydessä |
| Päätteen määritykset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Päätteen määritys nimeää ohjelman, jonka pääteohjelmasi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennoksen |

Kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilyvät kaikki. Vain pudotetut osat luodaan koneellasi uudelleen `colors.toml`-tiedostosta. Jos siis jaat teemaa, älä rakenna sitä noiden tiedostojen varaan.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repo, jonka `omarchy theme install` jättää jälkeensä kloonatessaan.
