# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa ruudulla tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi ruudulta alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) joukosta.

Tämä on erittäin hyödyllistä osoitteiden nappaamiseen kuvien alatunnisteista tai verkkosivujen otsikoihin upotetuista puhelinnumeroista.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` painettuna ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään, kun päästät irti. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuetuna on neljä sanelun taustajärjestelmää (ohjelmat, jotka tekevät litteroinnin), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustajärjestelmän valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustajärjestelmä | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus tuoreissa asennuksissa kaikissa muissa kielissä, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus tuoreissa asennuksissa arabiassa, kiinassa, hollannissa, englannissa, ranskassa, saksassa, kreikassa, italiassa, japanissa, koreassa, puolassa, portugalissa, espanjassa ja vietnamissa, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lakella, jossa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Ei mitään asetettavaa. Kun se kuuntelee, musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda malli komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin lokerokuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen määritenäppäimen kanssa, joten käytä `Left Alt` pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin, kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään painettuna sanellaksesi. AltGr painettuna yhdessä toisen näppäimen kanssa kirjoittaa silti oman merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimekseen `Ctrl + Alt + Space`, pitäen sen erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määritystä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla saattaa edelleen olla `F9` paina-ja-puhu-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös näppäinyhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidokset kohdasta _Setup > Keyboard > Keybindings_.

Omia pikanäppäimiä ja skriptejä varten käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustajärjestelmä hoitaa tallennuksen ja litteroinnin.

### Toisen taustajärjestelmän lisääminen

Lisätaustajärjestelmät voivat integroitua muuttamatta Omarchya:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle` ja palautuu nopeasti, epäonnistuessaan nollasta poikkeavalla tilakoodilla. Komennon `stop` on onnistuttava, kun palveluntarjoaja on käyttämättömänä tai ei käytettävissä.
- Tarjoa `omarchy-install-dictation-<backend>` asennusta varten; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustajärjestelmän ja tallentaa valinnan.
- Taustajärjestelmien nimet käyttävät pieniä kirjaimia, numeroita ja väliviivoja.
- Lisää Defaults-valikkoon merkintä Omarchy-valikkolaajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
