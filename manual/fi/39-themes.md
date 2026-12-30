# Teemat

Teema määrittää koko järjestelmän värit ja taustan kerralla. Omarchyssa on mukana kolmekymmentä kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Ulkoasu > Teema > Valitse_ (`Super + Space`) tai siirtyä suoraan teeman valitsimeen näppäinyhdistelmällä `Super + Ctrl + T`.

Jokainen teema muotoilee työpöydän, päätteen, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa sinun on valittava Omarchy-teema käsin sovelluksen kohdasta _Ulkoasu > Teemat_.

Teemoilla on joukko taustakuvia, joiden välillä voit valita näppäinyhdistelmällä `Super + Ctrl + W`. Katso kohdasta [taustakuvat](40-backgrounds.md), miten lisäät omiasi.

_Vintage Machines_ on oma korttinsa lähellä loppua. Avaa se painamalla `Enter` ja valitse vaihtoehdoista _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ja _Omac OS X_, jotka muuttavat koko työpöydän toiseksi tietokoneeksi omine kuvakkeineen, osoittimineen, otsikkopalkeineen, palkkeineen, näytönsäästäjineen ja lukitusnäyttöineen. `Escape` palaa takaisin.

Viimeinen kortti, _More themes_, avaa yhteisön tekemät teemat osoitteessa [themes.omarchy.org](https://themes.omarchy.org). Hae kirjoittamalla ja asenna valitsemasi teema ja vaihda siihen painamalla `Enter`. _Ulkoasu > Teema > Päivitä_ hakee niiden uusimmat versiot. Voit myös [tehdä oman teemasi](43-making-your-own-theme.md).

### Hiiren osoittimet

Avaa _Ulkoasu > Osoittimet > Valitse_ esikatsellaksesi sarjoja nykyisissä väreissäsi. **Kite**, oletus, sisältää taitetun osoittimen ja pyörivän renkaan. **Arcade** yhdistää porrastetut reunat ja pikselitiimalasin Arcade-kuvakkeisiin. **Monolith** on hillitty vaihtoehto: hännätön kiila, suorat reunat ja terävät kulmat kauttaaltaan sekä palikoista muodostuva rengas odottamista varten. Kaikki kolme seuraavat värejäsi, kun vaihdat teemaa. Valitse **Adwaita**, kun haluat palata tavalliseen osoittimeen.

Itse asentamasi osoitinteemat, paketista tai kansioon `~/.local/share/icons`, näkyvät samassa valitsimessa omalla esikatselullaan. Ne säilyttävät omat värinsä.

Voit myös ajaa komennot `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Asenna sarja Git-repositoriosta kohdasta _Ulkoasu > Osoittimet > Asenna_ tai komennolla `omarchy cursors install <git-url>`. Poista sarja kohdasta _Ulkoasu > Osoittimet > Poista_ tai komennolla `omarchy cursors remove <name>`. Aktiivisen sarjan poistaminen palauttaa Kiten käyttöön.

Työpöydän osoitin vaihtuu heti. Jos ikkuna näyttää edelleen edellistä osoitinta, sulje sovellus ja avaa se uudelleen käynnistimestä. Qt-, Electron-, XWayland- ja Flatpak-sovellukset voivat säilyttää osoittimen, jonka ne latasivat käynnistyessään. Jo avoinna ollut pääte voi välittää edellisen valinnan lapsiprosesseilleen.

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreillä, joten ne muuttuvat sen mukana. Ne tulevat kuvakesarjasta, jonka valitset teemasta erikseen kohdasta _Ulkoasu > Kuvakkeet > Valitse_ kunkin sarjan esikatseluista samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettu piirretään yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Original_ näyttää jokaisen sovelluksen kuvakkeella, jonka sen tekijä on sille antanut.

#### Kuvakesarjojen asentaminen ja tekeminen

Voit asentaa toisen tekemän kuvakesarjan kohdasta _Ulkoasu > Kuvakkeet > Asenna_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Ulkoasu > Kuvakkeet > Poista_. _Ulkoasu > Kuvakkeet > Päivitä_ hakee asentamiesi sarjojen uusimman version.

Tee omasi sijoittamalla kuvakkeesi kansioon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohti, nimettynä sovelluksen `.desktop`-tiedoston (sen käynnistinmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreillä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` kohtaan, johon väri tulee.
- Lisää `preview.png` näyttääksesi sarjasi valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussarja kansiossa `/usr/share/omarchy/icons/papercraft/` on hyvä paikka aloittaa. Muuta oletussarjan yksittäistä kuvaketta sijoittamalla oma versiosi kansioon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja sisäänkirjautuminen

Näyttö, joka kysyy aseman salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö seuraavat myös teemaa. Joka kerta kun vaihdat teemaa, ne saavat sen taustan, tekstin, korostusvärin ja punaiset värit sekä sen oman kuvan Omarchy-logon tilalla, jos sillä sellainen on, joten erikseen valittavaa lukituksen avauksen ulkoasua ei ole. Teemalla voi olla myös kuva sammutusnäyttöä varten. Apple Silicon -Maceissa aseman salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

![Aseman salasananäyttö kolmessa teemassa, kussakin Omarchy-logo ja salasanakenttä kyseisen teeman väreissä](images/themes-login.webp)

### Teemat

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
