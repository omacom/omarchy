# Oman teeman tekeminen

Teema on kansio hakemistossa `~/.config/omarchy/themes`. Sen ydin on yksi väritiedosto, `colors.toml`, josta Omarchy luo keskenään sopivat asetukset jokaiselle teemoittamalleen sovellukselle. Niin kauan kuin teemasi on kyseisessä kansiossa, se näkyy teemanvalintavalikossa.

Teeman voi tehdä kolmella tavalla:

- **Agentin avulla.** Valitse agenttipaneelista _Make something cool > Theme_, avaa Theme Studio sovelluskäynnistimestä tai aja `omarchy studio theme` ja kuvaile ulkoasu, tunnelma tai paikka. Theme Studio piirtää teeman työpöydäksi agenttisi työstäessä sitä. Klikkaa työpöytää nähdäksesi taustakuvan ilman ikkunoita, muuta mitä tahansa väriä tai taustakuvaa itse ja paina _Apply theme_, kun olet tyytyväinen.
- **Käsin.** Kopioi pohjaksi yksi olemassa olevista teemoista (katso hakemistosta `/usr/share/omarchy/themes`) ja säädä se sitten mielesi mukaan.
- **Aetherilla.** Mukana tulevalla Aether-sovelluksella voit luoda uuden teeman mukavassa graafisessa käyttöliittymässä, jossa voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se sovellusruudukosta näppäinyhdistelmällä `Super + Alt + Space`.

### Mitä colors.toml teemoittaa

Tärkein muokattava tiedosto on `colors.toml`. Se määrittää värisarjan, jonka perusteella luodaan asetukset seuraaville:

- Koko Omarchy-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö) ja Hyprland
- Terminaali (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muut Chromium-selaimet
- Neovim, Helix, VSCode ja Obsidian
- Qt-sovellukset, sovelluskuvakkeet, syöttömenetelmä ja näytönjaon valitsin
- Näppäimistön taustavalo
- Useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr)

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedoston `colors.toml` alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Myös tyhjän tiedoston nimeltä `light.mode` pudottaminen teemasi juureen toimii.)

### Käynnistys- ja kirjautumisnäytöt

Näyttö, joka pyytää levyn salasanaa käynnistyksessä, ja kirjautumisnäyttö piirtävät Omarchy-logon teemasi `accent`-värillä sen `background`-värille, ja salasanakenttä käyttää `foreground`-väriä sekä `red`-väriä väärälle salasanalle. Niitä varten ei tarvitse toimittaa mitään ylimääräistä, eikä teeman `unlock.png`- tai `preview-unlock.png`-tiedostoa käytetä. Apple Silicon -Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Sellaisten sovellusten teemoittaminen, joita Omarchy ei kata

Jos käytät sovellusta, joka ei ole yllä olevassa luettelossa, voit opettaa Omarchyn teemoittamaan sen itse mallipohjalla. Pudota hakemistoon `~/.config/omarchy/themed/` tiedosto, jonka nimi on sen luoman asetustiedoston nimi plus `.tpl`-pääte, ja kirjoita asetukset käyttäen paikkamerkkejä `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` sekä loput väripaletista. Aina vaihtaessasi teemaa tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kyseisessä kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, jonka voit kopioida pohjaksi. Se luettelee kaikki käytettävissä olevat muuttujat sekä muokkaajat `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisina RGB-arvoina. Mallipohjasi ovat etusijalla Omarchyn omiin nähden, joten tällä tavalla voit myös ohittaa, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jakaaksesi teemasi laita se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen Omarchy-valikon kohdasta _Install > Style > Theme_ (`Super + Space`) kyseisellä URL-osoitteella.

Nimeä repo `omarchy-[themename]-theme`, ja teema näkyy asennuksen jälkeen teemanvalintavalikossa oikein pelkkänä nimellä `[themename]`. Tuo `[themename]` muuttuu teeman hakemiston nimeksi, joten sille on sääntöjä:

- Sen on alettava kirjaimella, numerolla tai alaviivalla.
- Loppuosassa voi olla kirjaimia, numeroita, `.`, `_`, `+` ja `-`.
- Isot kirjaimet muutetaan pieniksi puolestasi.
- Kaikki muu, kuten välilyönti, lainausmerkki tai englantiin kuulumaton merkki, hylätään asennuksen yhteydessä.

Niinpä `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` asentuvat kaikki ongelmitta.

Voit saada teemasi lisätyksi [ylimääräisten teemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [omarchy-site-repoon](https://github.com/omacom-io/omarchy-site).

### Mitä asennettu teema voi sisältää

Toisen tekemän teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se ajaa. Siksi Omarchy kohtelee kahta teematyyppiä eri tavalla:

- **Itse kirjoittamasi teema** hakemistossa `~/.config/omarchy/themes` voi sisältää mitä tahansa haluat. Se on sinun koneesi ja sinun tiedostosi, ja Omarchy soveltaa kaiken siitä.
- **Toisen henkilön reposta komennolla `omarchy theme install` asennettu teema** säilyttää kaiken, mikä liittyy väreihin, ja menettää ne harvat tiedostot, jotka suorittaisivat koodia koneellasi.

Mitä asennetusta teemasta poistetaan ja miksi:

| Tiedosto | Miksi se poistetaan |
| --- | --- |
| Mikä tahansa `.lua`-tiedosto | Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautumisen yhteydessä |
| Terminaaliasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminaaliasetus nimeää ohjelman, jonka terminaalisi käynnistää |
| `vscode.json` | Se nimeää asennettavan VSCode-laajennuksen |

Kaikki muu toimii yhä täsmälleen niin kuin teeman tekijä sen kirjoitti: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilytetään kaikki. Vain poistetut osat luodaan koneellasi uudelleen `colors.toml`-tiedoston perusteella. Jos siis jaat teemaa, älä rakenna sitä näiden tiedostojen varaan.

Omarchy erottaa nämä kaksi tyyppiä siitä, onko teeman sisällä sen oma git-repo, minkä `omarchy theme install` jättää jälkeensä kloonatessaan.
