# Teemat

Teema asettaa koko järjestelmän värit ja taustan kerralla. Omarchyssa on mukana kaksikymmentäkolme kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Appearance > Theme_ (`Super + Space`) tai hypätä suoraan teeman valitsimeen näppäinyhdistelmällä `Super + Ctrl + T`.

Jokainen teema tyylittää työpöydän, terminaalin, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa sinun on valittava Omarchy-teema käsin sovelluksen sisältä kohdasta _Appearance > Themes_.

Teemoissa on joukko taustakuvia, joiden välillä voit valita näppäinyhdistelmällä `Super + Ctrl + W`. Katso omien kuvien lisäämisestä kohdasta [taustakuvat](40-backgrounds.md).

Löydät vielä enemmän teemoja [lisäteemojen sivulta](https://omarchy.org/themes/) tai voit vaikka [tehdä oman teemasi](43-making-your-own-theme.md).

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreillä, joten ne muuttuvat sen mukana. Ne tulevat kuvakejoukosta, jonka valitset teemasta erikseen kohdasta _Appearance > Icons_ kunkin joukon esikatseluista, samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tuleva, piirrettynä yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Original_ näyttää jokaisen sovelluksen kuvakkeella, jonka sen tekijä on sille antanut.

#### Kuvakejoukkojen asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakejoukon kohdasta _Install > Style > Icons_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Remove > Icons_. _Update > Extra Icons_ hakee asentamiesi joukkojen uusimman version.

Tee oma joukkosi laittamalla kuvakkeesi hakemistoon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohden, nimettynä sovelluksen `.desktop`-tiedoston (sen käynnistysmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreillä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` paikkaan, johon väri tulee.
- Lisää `preview.png`, jotta joukkosi näkyy valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletusjoukko hakemistossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Jos haluat muuttaa oletusjoukon yksittäisen kuvakkeen, laita oma versiosi hakemistoon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja kirjautuminen

Näyttö, joka kysyy levysi salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö noudattavat myös teemaa. Aina kun vaihdat teemaa, ne saavat sen tausta-, teksti-, korostus- ja punaiset värit, joten erillistä lukituksen avaamisen ulkoasua ei tarvitse valita. Apple Silicon -Maceissa levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

![Levyn salasananäyttö kolmessa teemassa, jokaisessa Omarchy-logo ja salasanakenttä kyseisen teeman väreissä](images/themes-login.webp)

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
