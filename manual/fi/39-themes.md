# Teemat

Teema asettaa koko järjestelmän värit ja taustan kerralla. Omarchyn mukana tulee kolmekymmentä kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Ulkoasu > Teema > Valitse_ (`Super + Space`) tai hypätä suoraan teemanvalitsimeen näppäimillä `Super + Ctrl + T`.

Jokainen teema tyylittelee työpöydän, terminaalin, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa Omarchy-teema on valittava käsin sovelluksen kohdasta _Ulkoasu > Teemat_.

Teemoissa on joukko taustakuvia, joiden välillä voit valita näppäimillä `Super + Ctrl + W`. Katso [taustakuvat](40-backgrounds.md), jos haluat lisätä omiasi.

_Vintage Machines_ on oma korttinsa lähellä loppua. Avaa se painamalla `Enter` ja valitse _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ tai _Omac OS X_, jotka muuttavat koko työpöydän toiseksi tietokoneeksi omine kuvakkeineen, osoittimineen, otsikkopalkeineen, palkkeineen, näytönsäästäjineen ja lukitusnäyttöineen. `Escape` vie takaisin.

Viimeinen kortti, _More themes_, avaa yhteisön tekemät teemat osoitteessa [themes.omarchy.org](https://themes.omarchy.org). Kirjoita hakeaksesi ja paina `Enter` asentaaksesi valitsemasi teeman ja vaihtaaksesi siihen. _Ulkoasu > Teema > Päivitä_ hakee niiden uusimmat versiot. Voit myös [tehdä oman teemasi](43-making-your-own-theme.md).

### Hiiren osoittimet

Avaa _Ulkoasu > Osoittimet > Valitse_ esikatsellaksesi sarjoja nykyisissä väreissäsi. **Kite**, oletus, käyttää taitettua osoitinta ja pyörivää rengasta. **Arcade** yhdistää porrastetut reunat ja pikselitiimalasin Arcade-kuvakkeisiin. **Monolith** on hillitty vaihtoehto: hännätön kiila, suorat reunat ja kovat kulmat kaikkialla sekä lohkoista muodostuva rengas odottamiseen. Kaikki kolme seuraavat värejäsi, kun vaihdat teemaa. Valitse **Adwaita** palataksesi vakio-osoittimeen.

Itse asentamasi osoitinteemat, paketista tai kansioon `~/.local/share/icons`, näkyvät samassa valitsimessa omalla esikatselullaan. Ne säilyttävät omat värinsä.

Voit myös ajaa komennot `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Asenna sarja Git-repositoriosta kohdasta _Ulkoasu > Osoittimet > Asenna_ tai komennolla `omarchy cursors install <git-url>`. Poista sarja kohdasta _Ulkoasu > Osoittimet > Poista_ tai komennolla `omarchy cursors remove <name>`. Aktiivisen sarjan poistaminen tuo Kiten takaisin.

Työpöydän osoitin vaihtuu heti. Jos ikkuna näyttää edelleen edellisen osoittimen, sulje sovellus ja avaa se uudelleen käynnistimestä. Qt-, Electron-, XWayland- ja Flatpak-sovellukset voivat säilyttää käynnistyksen yhteydessä lataamansa osoittimen. Jo avoinna ollut terminaali voi välittää edellisen valinnan aliprosesseilleen.

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreissä, joten ne muuttuvat sen mukana. Ne tulevat kuvakesarjasta, jonka valitset teemasta erikseen kohdasta _Ulkoasu > Kuvakkeet > Valitse_ kunkin sarjan esikatseluista samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tuleva piirrettynä yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Cutout_ piirtää ne rohkeina käsin leikattuina painokuvina, joissa on paperireuna. Se on sarja, jonka _Bound_ tuo mukanaan.
- _Original_ näyttää jokaisen sovelluksen sen tekijän sille antamalla kuvakkeella.

#### Kuvakesarjojen asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakesarjan kohdasta _Ulkoasu > Kuvakkeet > Asenna_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Ulkoasu > Kuvakkeet > Poista_. _Ulkoasu > Kuvakkeet > Päivitä_ hakee asentamiesi sarjojen uusimman version.

Tee oma sarjasi laittamalla kuvakkeesi kansioon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohden, nimettyinä sovelluksen `.desktop`-tiedoston (sen käynnistinmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreissä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` kohtaan, johon väri tulee.
- Lisää `preview.png` näyttääksesi sarjasi valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussarja kansiossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Jos haluat muuttaa oletussarjan yksittäisen kuvakkeen, laita oma versiosi kansioon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja sisäänkirjautuminen

Näyttö, joka kysyy levyn salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö seuraavat myös teemaa. Aina kun vaihdat teemaa, ne ottavat käyttöön sen taustan, tekstin, korostuksen ja punaiset värit sekä sen oman kuvan Omarchy-logon tilalle, jos sillä sellainen on, joten erillistä lukituksen avauksen ulkoasua ei tarvitse valita. Teemalla voi olla myös kuva sammutusnäyttöä varten. Apple Silicon Maceissa levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

![Levyn salasananäyttö kolmessa teemassa, joista jokaisessa Omarchy-logo ja salasanakenttä ovat kyseisen teeman väreissä](images/themes-login.webp)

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
