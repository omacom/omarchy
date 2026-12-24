# Teemat

Teema asettaa koko järjestelmän värit ja taustan kerralla. Omarchyssa on mukana kaksikymmentäkolme kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Ulkoasu > Teema_ (`Super + Space`) tai hypätä suoraan teeman valitsimeen näppäimillä `Super + Ctrl + T`.

Jokainen teema tyylittelee työpöydän, terminaalin, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa sinun täytyy valita Omarchy-teema manuaalisesti sovelluksen sisältä kohdasta _Ulkoasu > Teemat_.

Teemoissa on joukko taustakuvia, joiden välillä voit valita näppäimillä `Super + Ctrl + W`. Katso ohjeet omien kuvien lisäämiseen kohdasta [taustakuvat](40-backgrounds.md).

Löydät vielä lisää teemoja [lisäteemojen sivulta](https://omarchy.org/themes/) tai voit jopa [tehdä oman teemasi](43-making-your-own-theme.md).

### Hiirikursorit

Avaa _Ulkoasu > Kursorit_ esikatsellaksesi settejä nykyisillä väreilläsi. **Kite**-kursorissa on taitettu osoitin ja pyörivä rengas. **Arcade** yhdistää porrastetut reunat ja pikselitiimalasin Arcade-kuvakkeisiin. Molemmat seuraavat värejäsi, kun vaihdat teemaa. Valitse **Adwaita** palataksesi vakiokursoriin.

Itse asentamasi kursoriteemat, paketista tai kansioon `~/.local/share/icons`, näkyvät samassa valitsimessa omalla esikatselullaan. Ne säilyttävät omat värinsä.

Voit myös ajaa komennot `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Asenna setti Git-tietovarastosta kohdasta _Asenna > Tyyli > Kursorit_ tai komennolla `omarchy cursors install <git-url>`. Poista setti kohdasta _Poista > Kursorit_ tai komennolla `omarchy cursors remove <name>`. Aktiivisen setin poistaminen tuo Adwaitan takaisin.

Työpöydän osoitin vaihtuu välittömästi. Jos ikkuna näyttää edelleen edellistä osoitinta, sulje sovellus ja avaa se uudelleen käynnistimestä. Qt-, Electron-, XWayland- ja Flatpak-sovellukset voivat säilyttää käynnistyksen yhteydessä lataamansa kursorin. Jo avoinna ollut terminaali voi välittää edellisen valinnan lapsiprosesseilleen.

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreillä, joten ne vaihtuvat sen mukana. Ne tulevat kuvakesetistä, jonka valitset teemasta erikseen kohdasta _Ulkoasu > Kuvakkeet_ kunkin setin esikatseluista samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tulevat sovellukset piirrettynä yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Original_ näyttää jokaisen sovelluksen kuvakkeella, jonka sen tekijä on sille antanut.

#### Kuvakesettien asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakesetin kohdasta _Asenna > Tyyli > Kuvakkeet_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Poista > Kuvakkeet_. _Päivitä > Lisäkuvakkeet_ hakee asentamiesi settien uusimman version.

Tee oma settisi laittamalla kuvakkeesi kansioon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohden, nimettynä sovelluksen `.desktop`-tiedoston (sen käynnistysmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreillä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` kohtaan, johon väri tulee.
- Lisää `preview.png` näyttääksesi settisi valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussetti kansiossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Muuta oletussetin yksittäistä kuvaketta laittamalla oma versiosi kansioon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja kirjautuminen

Näyttö, joka kysyy levysi salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö seuraavat myös teemaa. Joka kerta kun vaihdat teemaa, ne saavat sen taustan, tekstin, korostusvärin ja punaiset värit, joten erillistä lukituksen avaamisen ulkoasua ei tarvitse valita. Apple Silicon -Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

![Levyn salasananäyttö kolmessa teemassa, kussakin Omarchy-logo ja salasanakenttä kyseisen teeman väreissä](images/themes-login.webp)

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
