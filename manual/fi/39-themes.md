# Teemat

Teema asettaa koko järjestelmän värit ja taustan kerralla. Omarchyssa on mukana kolmekymmentä kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Appearance > Theme > Choose_ (`Super + Space`) tai siirtyä suoraan teeman valitsimeen näppäimillä `Super + Ctrl + T`.

Jokainen teema tyylittää työpöydän, päätteen, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa Omarchy-teema on valittava käsin sovelluksen sisältä kohdasta _Appearance > Themes_.

Teemoilla on joukko taustakuvia, joista voit valita näppäimillä `Super + Ctrl + W`. Katso [taustakuvat](40-backgrounds.md), jos haluat lisätä omiasi.

_Vintage Machines_ on oma korttinsa lähellä loppua. Avaa se painamalla `Enter` ja valitse _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ tai _Omarchy XP_, jotka muuttavat koko työpöydän toiseksi tietokoneeksi omine kuvakkeineen, osoittimineen, otsikkopalkeineen, palkkeineen, näytönsäästäjineen ja lukitusnäyttöineen. `Escape` palauttaa takaisin.

Viimeinen kortti, _More themes_, avaa yhteisön tekemät teemat osoitteessa [themes.omarchy.org](https://themes.omarchy.org). Kirjoita hakeaksesi ja asenna valitsemasi ja vaihda siihen painamalla `Enter`. _Appearance > Theme > Update_ hakee niiden uusimmat versiot. Voit myös [tehdä oman teemasi](43-making-your-own-theme.md).

### Hiiren osoittimet

Avaa _Appearance > Cursors > Choose_ esikatsellaksesi sarjoja nykyisillä väreilläsi. **Kite**, oletus, on taitettu osoitin ja pyörivä rengas. **Arcade** yhdistää porrastetut reunat ja pikselitiimalasin Arcade-kuvakkeisiin. **Monolith** on hillitty vaihtoehto: hännätön kiila, suorat reunat ja kovat kulmat läpi koko sarjan sekä palikoista muodostuva rengas odottamista varten. Kaikki kolme seuraavat värejäsi, kun vaihdat teemaa. Palaa tavalliseen osoittimeen valitsemalla **Adwaita**.

Itse asentamasi osoitinteemat, paketista tai kansioon `~/.local/share/icons`, näkyvät samassa valitsimessa omalla esikatselullaan. Ne säilyttävät omat värinsä.

Voit myös ajaa komennot `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Asenna sarja Git-repositoriosta kohdasta _Appearance > Cursors > Install_ tai komennolla `omarchy cursors install <git-url>`. Poista sarja kohdasta _Appearance > Cursors > Remove_ tai komennolla `omarchy cursors remove <name>`. Aktiivisen sarjan poistaminen palauttaa Kiten käyttöön.

Työpöydän osoitin vaihtuu heti. Jos ikkuna näyttää yhä edellistä osoitinta, sulje sovellus ja avaa se uudelleen käynnistimestä. Qt-, Electron-, XWayland- ja Flatpak-sovellukset voivat säilyttää käynnistyksen yhteydessä lataamansa osoittimen. Jo avoinna ollut pääte voi välittää edellisen valinnan aliprosesseilleen.

### Sovelluskuvakkeet

Sovelluskäynnistimessä ja dockissa olevat kuvakkeet piirretään teemasi väreillä, joten ne vaihtuvat sen mukana. Ne tulevat kuvakesarjasta, jonka valitset teemasta erikseen kohdasta _Appearance > Icons > Choose_ kunkin sarjan esikatseluista samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tuleva, piirrettynä yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Cutout_ piirtää ne rohkeina käsin leikattuina painokuvina, joissa on paperireuna. Se on sarja, jonka mukana _Bound_ tulee.
- _Original_ näyttää jokaisen sovelluksen kuvakkeella, jonka sen tekijä sille antoi.

#### Kuvakesarjojen asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakesarjan kohdasta _Appearance > Icons > Install_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Appearance > Icons > Remove_. _Appearance > Icons > Update_ hakee asentamiesi sarjojen uusimman version.

Tee omasi laittamalla kuvakkeesi kansioon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohden, nimettynä sovelluksen `.desktop`-tiedoston (sen käynnistysmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreillä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` kohtaan, johon väri kuuluu.
- Lisää `preview.png`, niin sarjasi näkyy valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussarja kansiossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Jos haluat vaihtaa oletussarjan yksittäisen kuvakkeen, laita oma versiosi kansioon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja kirjautuminen

Näyttö, joka kysyy asemasi salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö seuraavat myös teemaa. Aina kun vaihdat teemaa, ne saavat sen tausta-, teksti-, korostus- ja punaiset värit sekä sen oman kuvan Omarchy-logon tilalle, jos sillä sellainen on, joten erillistä lukituksen avaamisen ulkoasua ei tarvitse valita. Teemalla voi olla myös kuva sammutusnäyttöä varten. Apple Silicon -Maceilla aseman salasanaa kysyvä näyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

![Aseman salasanaa kysyvä näyttö kolmessa teemassa, jokaisessa Omarchy-logo ja salasanakenttä kyseisen teeman väreissä](images/themes-login.webp)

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
