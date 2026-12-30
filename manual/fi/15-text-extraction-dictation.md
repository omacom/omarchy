# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä olevasta tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ yhdessä muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tämä on erittäin kätevää, kun poimit osoitteita kuvien alatunnisteista tai puhelinnumeroita verkkosivujen otsikoihin upotettuna.

![Ilmoitus, joka vahvistaa, että valinnan teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttöalueeseen. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi.

Neljää sanelun taustaohjelmaa (ohjelmia, jotka tekevät litteroinnin) tuetaan, ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Dictation > Engine_. Taustaohjelman valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa kaikissa muissa kielissä, joissa `Alt + Space` -yhdistelmän painaminen ensimmäistä kertaa asentaa sen (65MB:n lataus). Käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus uusissa asennuksissa arabiaksi, kiinaksi, hollanniksi, englanniksi, ranskaksi, saksaksi, kreikaksi, italiaksi, japaniksi, koreaksi, puolaksi, portugaliksi, espanjaksi ja vietnamiksi, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lake -koneissa, joissa se toimii NPU:lla. Poistaa myös "um"-täytteet ja väärät aloitukset | Ei mitään asetettavaa. Se kirjoittaa kaiken kerralla, kun lopetat, tai puhuessasi kohdan _Setup > Dictation > Live_ avulla. Ikkunassa, johon sanelet, olevat nimet tulevat oikein, koska se lukee ikkunaa puhuessasi tallentamatta tai lähettämättä mitään. Listaa muut nimet ja termit, jotka se saa väärin, kohtaan _Setup > Dictation > Words_, yksi riville. Kun se kuuntelee, musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda malli komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmaisinalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin, kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään pohjassa sanellaksesi. AltGr yhdessä toisen näppäimen kanssa kirjoittaa silti sen merkin.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita kansiossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi edelleen olla `F9` paina-ja-puhu-toimintoa varten tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös `Super + Ctrl + X` -yhdistelmää. Vapauta nuo näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun sidonnat kohdasta _Setup > Keyboard > Keybindings_.

Käytä omissa pikanäppäimissäsi ja skripteissäsi komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma huolehtii tallentamisesta ja litteroinnista.

### Toisen taustaohjelman lisääminen

Muut taustaohjelmat voivat integroitua muuttamatta Omarchya:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle` ja palaa ripeästi, epäonnistuessaan nollasta poikkeavalla tilakoodilla. `stop`-komennon on onnistuttava, kun palveluntarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa `omarchy-install-dictation-<backend>` asennusta varten; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu komentoa `omarchy-dictation-use <backend>` onnistuneen asennuksen jälkeen, mikä pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää valikkokohta kohtaan `setup.dictation.engine` Omarchy-valikkolaajennuksen kautta kutsuaksesi tuota valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
