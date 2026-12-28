# Teemat

Teema määrittää koko järjestelmän värit ja taustan kerralla. Omarchyssa on mukana kaksikymmentäkolme kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Appearance > Theme > Choose_ (`Super + Space`) tai siirtyä suoraan teemanvalitsimeen näppäimillä `Super + Ctrl + T`.

Jokainen teema tyylittelee työpöydän, päätteen, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa sinun on valittava Omarchy-teema manuaalisesti sovelluksen sisältä kohdasta _Appearance > Themes_.

Teemoissa on joukko taustakuvia, joiden välillä voit valita näppäimillä `Super + Ctrl + W`. Katso kohdasta [taustakuvat](40-backgrounds.md), miten lisäät omiasi.

Viimeinen kortti, _More themes_, avaa yhteisön tekemät teemat osoitteessa [themes.omarchy.org](https://themes.omarchy.org). Kirjoita hakeaksesi ja paina `Enter` asentaaksesi valitsemasi teeman ja vaihtaaksesi siihen. _Appearance > Theme > Update_ hakee niiden uusimmat versiot. Voit myös [tehdä oman teemasi](43-making-your-own-theme.md).

### Hiiren osoittimet

Avaa _Appearance > Cursors > Choose_ esikatsellaksesi settejä nykyisissä väreissäsi. **Kite**, oletus, sisältää taitetun osoittimen ja pyörivän renkaan. **Arcade** yhdistää porrastetut reunat ja pikselitiimalasin Arcade-kuvakkeisiin. **Monolith** on hillitty vaihtoehto: hännätön kiila, suorat reunat ja terävät kulmat kauttaaltaan sekä lohkoista muodostuva rengas odottamista varten. Kaikki kolme seuraavat värejäsi, kun vaihdat teemaa. Valitse **Adwaita** palataksesi tavalliseen osoittimeen.

Itse asentamasi osoitinteemat, paketista tai kansioon `~/.local/share/icons`, näkyvät samassa valitsimessa omalla esikatselullaan. Ne säilyttävät omat värinsä.

Voit myös ajaa komennot `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Asenna setti Git-arkistosta kohdasta _Appearance > Cursors > Install_ tai komennolla `omarchy cursors install <git-url>`. Poista setti kohdasta _Appearance > Cursors > Remove_ tai komennolla `omarchy cursors remove <name>`. Aktiivisen setin poistaminen tuo Kiten takaisin.

Työpöydän osoitin vaihtuu välittömästi. Jos ikkuna näyttää yhä edellistä osoitinta, sulje sovellus ja avaa se uudelleen käynnistimestä. Qt-, Electron-, XWayland- ja Flatpak-sovellukset voivat säilyttää käynnistyksen yhteydessä lataamansa osoittimen. Jo avoinna ollut pääte voi välittää edellisen valinnan aliprosesseilleen.

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreissä, joten ne vaihtuvat sen mukana. Ne tulevat kuvakesetistä, jonka valitset teemasta erikseen kohdasta _Appearance > Icons > Choose_ kunkin setin esikatseluista, samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tuleva, piirrettynä yhteen tyyliin. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Original_ näyttää jokaisen sovelluksen sen tekijän sille antamalla kuvakkeella.

#### Kuvakesettien asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakesetin kohdasta _Appearance > Icons > Install_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Appearance > Icons > Remove_. _Appearance > Icons > Update_ hakee asentamiesi settien uusimman version.

Tee oma setti sijoittamalla kuvakkeesi kansioon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohti, nimettyinä sovelluksen `.desktop`-tiedoston (sen käynnistysmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreissä: kirjoita värin kohdalle `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}`.
- Lisää `preview.png` näyttääksesi settisi valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussetti kansiossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Muuta oletussetin yksittäistä kuvaketta sijoittamalla oma versiosi kansioon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja kirjautuminen

Näyttö, joka kysyy levyn salasanaa tietokoneen käynnistyessä, sekä kirjautumisnäyttö seuraavat myös teemaa. Aina kun vaihdat teemaa, ne saavat sen taustan, tekstin, korostuksen ja punaiset värit sekä sen oman kuvan Omarchy-logon tilalle, jos sillä on sellainen, joten erillistä lukituksen avauksen ulkoasua ei tarvitse valita. Teemassa voi olla myös kuva sammutusnäyttöä varten. Apple Silicon -Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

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
