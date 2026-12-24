# Oman teeman tekeminen

Teema on kansio polussa `~/.config/omarchy/themes`. Sen sydän on yksi väritiedosto, `colors.toml`, josta Omarchy muodostaa yhteensopivat asetukset kaikkiin sovelluksiin, joita se teemoittaa. Niin kauan kuin teemasi on kyseisessä kansiossa, se näkyy teemanvalintavalikossa.

Sen voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Tee jotain siistiä > Teema_, avaa Theme Studio sovelluskäynnistimestä tai suorita `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöytänä agenttisi työskennellessä sen parissa. Napsauta työpöytää nähdäksesi taustakuvan ilman ikkunoita, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Käytä teemaa_, kun se miellyttää sinua.
- **Käsin.** Kopioi yksi olemassa olevista teemoista pohjaksi (löydät ne polusta `/usr/share/omarchy/themes`) ja viilaa sitä sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman ihastuttavalla graafisella käyttöliittymällä, leikkiä väreillä ja hakea taustakuvia. Käynnistä se sovellusruudukosta näppäimillä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein muokattava tiedosto on `colors.toml`. Se määrittää värijoukon, josta luodaan asetukset seuraaville:

- Koko Omarchyn kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Pääte (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttötapa ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` `colors.toml`-tiedostosi alkuun. Silloin se yhdistetään automaattisesti kaikkien sovellusten vaaleaan tilaan. (Tyhjän `light.mode`-nimisen tiedoston pudottaminen teemasi juureen toimii myös.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka pyytää levyn salasanan käynnistyksen yhteydessä, sekä kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värin päälle, salasanakentän sen `foreground`-värillä ja `red`-värillä väärän salasanan yhteydessä. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceilla levyn salasanan näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, jota ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjan avulla. Pudota tiedosto polkuun `~/.config/omarchy/themed/`, nimeä se sen luoman asetustiedoston mukaan lisäämällä päätteeksi `.tpl` ja kirjoita asetukset käyttämällä paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`:sta `{{ color15 }}`:een ulottuvia paikkamerkkejä sekä muuta väripalettia. Joka kerta kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kansiossa on perusteellisesti kommentoitu `alacritty.toml.tpl.sample`, josta voit kopioida pohjan. Se luettelee kaikki käytettävissä olevat muuttujat sekä `_strip`- ja `_rgb`-muuntimet sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalimuotoisena RGB:nä. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten voit käyttää tätä myös ohittamaan, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jaa teemasi laittamalla se julkiselle git-palvelimelle, kuten GitHubiin. Sen jälkeen ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Ulkoasu > Teema > Asenna_ (`Super + Space`) kyseisen URL-osoitteen avulla.

Nimeä repositorio muotoon `omarchy-[themename]-theme`, niin teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkällä nimellä `[themename]`. Tästä `[themename]`-osasta tulee teeman kansion nimi, joten sitä koskevat seuraavat säännöt:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosa voi sisältää kirjaimia, numeroita sekä merkkejä `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai englantiin kuulumaton merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Saat teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repositorioon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa. Siksi Omarchy kohtelee näitä kahta teematyyppiä eri tavoin:

- **Itse kirjoittamasi teema** polussa `~/.config/omarchy/themes` voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy ottaa kaiken käyttöön.
- **Toisen repositoriosta asennettu teema** komennolla `omarchy theme install` säilyttää kaiken väreihin liittyvän ja menettää sen pienen joukon tiedostoja, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta pudotetaan pois ja miksi:

| Tiedosto | Miksi se pudotetaan pois |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Pääteasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pääteasetus nimeää ohjelman, jonka pääte käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Kaikki muu toimii yhä täsmälleen niin kuin teeman tekijä on sen kirjoittanut: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilytetään kaikki. Vain pudotetut osat luodaan uudestaan koneellasi `colors.toml`-tiedoston perusteella. Jos siis jaat teemaasi, älä rakenna sitä näiden tiedostojen varaan.

Omarchy erottaa nämä kaksi tyyppiä toisistaan sen perusteella, onko teeman sisällä sen oma git-repositorio, mikä on juuri se, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.
