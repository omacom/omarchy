# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä näkyvästä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Laukaisu > Kaappaus_ yhdessä muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun poimit osoitteita kuvien alatunnisteista tai puhelinnumeroita verkkosivujen otsikoihin upotetusta tekstistä.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Neljää sanelun taustaohjelmaa (ohjelmat, jotka tekevät litteroinnin) tuetaan, ja samat pikanäppäimet toimivat niistä jokaisella. Valitse yksi Omarchy-valikon kohdasta _Asetukset > Sanelu > Moottori_. Taustaohjelman valinta asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa kaikissa muissa kielissä, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. Sen pitää ajan tasalla `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus uusissa asennuksissa arabiassa, kiinassa, hollannissa, englannissa, ranskassa, saksassa, kreikassa, italiassa, japanissa, koreassa, puolassa, portugalissa, espanjassa ja vietnamissa, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lake -koneissa, joissa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Ei mitään asetettavaa. Se kirjoittaa kaiken kerralla, kun lopetat, tai puhuessasi kohdan _Asetukset > Sanelu > Live_ avulla. Ikkunassa, johon sanelet, esiintyvät nimet tulevat oikein, koska se lukee ikkunaa puhuessasi tallentamatta tai lähettämättä mitään. Listaa muut nimet ja termit, jotka se saa väärin, kohtaan _Asetukset > Sanelu > Sanat_, yksi riville. Kuunnellessaan musiikki ja videot pysähtyvät, yläpalkissa näkyy mikrofonikuvake ja ikkunan alareunassa hehku seuraa ääntäsi |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda malli komennolla `voxtype setup model` ja muuta muita asetuksia tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin tarjotinkuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä niistä on valittuna.

Muutama asia näppäimistä:

- `Right Alt` käynnistää sanelun myös yhdessä toisen muokkausnäppäimen kanssa käytettynä, joten käytä Altia vaativissa pikanäppäimissä näppäintä `Left Alt`.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun tällainen asettelu on yksi niistä, joiden välillä vaihdat, pidä sitä hetki yksinään pohjassa sanellaksesi. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa silti merkkinsä.
- Superwhisperin valinta poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin asetuksia ei tarvita kohdassa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla saattaa edelleen olla `F9` paina ja puhu -toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös näppäinyhdistelmää `Super + Ctrl + X`. Vapauta nuo näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun sidokset kohdasta _Asetukset > Näppäimistö > Näppäinsidokset_.

Käytä omissa pikanäppäimissäsi ja skripteissäsi komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma hoitaa tallennuksen ja litteroinnin.

### Toisen taustaohjelman lisääminen

Muut taustaohjelmat voivat integroitua ilman Omarchyn muuttamista:

- Tarjoa `PATH`-hakemistossa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle`, palaa viipymättä ja palauttaa epäonnistuessaan nollasta poikkeavan tilan. Komennon `stop` on onnistuttava, kun tarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa asennusta varten `omarchy-install-dictation-<backend>`; komento `omarchy default dictation <backend>` käynnistää sen. Se määrittää tarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää Omarchy-valikon laajennuksella valikkokohta kohtaan `setup.dictation.engine` kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
