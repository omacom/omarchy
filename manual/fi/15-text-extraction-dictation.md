# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä näkyvästä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikosta kohdasta _Trigger > Capture_ yhdessä muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun poimit osoitteita kuvien alatunnisteista tai verkkosivujen otsikoihin upotettuja puhelinnumeroita.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuettuja on kolme sanelun taustaohjelmaa (ohjelmat, jotka tekevät litteroinnin), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikosta kohdasta _Setup > Dictation > Engine_. Taustaohjelman valinta asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus tuoreissa asennuksissa kaikissa muissa kielissä, joissa `Alt + Space` -näppäinyhdistelmän painaminen ensimmäistä kertaa asentaa sen (65MB lataus). Käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus tuoreissa asennuksissa arabian, kiinan, hollannin, englannin, ranskan, saksan, kreikan, italian, japanin, korean, puolan, portugalin, espanjan ja vietnamin kielillä, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB lataus, plus noin 440MB Intel Panther Lake -koneilla, joissa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Mitään ei tarvitse määrittää. Se kirjoittaa kaiken kerralla, kun lopetat, tai samalla kun puhut, kun käytössä on _Setup > Dictation > Live_. Sen ikkunan nimet, johon sanelet, tulevat oikein, koska se lukee ikkunaa puhuessasi tallentamatta tai lähettämättä mitään. Listaa muut nimet ja termit, jotka se saa väärin, kohtaan _Setup > Dictation > Words_, yksi riville. Kun se kuuntelee, musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa määrityksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin tarjotinkuvakkeesta tai suorittamalla `hex` muuttaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia näppäimistä:

- `Right Alt` käynnistää sanelun myös yhdessä toisen muokkausnäppäimen kanssa käytettynä, joten käytä `Left Alt` -näppäintä pikanäppäimiin, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään pohjassa sanellaksesi. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa silti oman merkkinsä.
- Superwhisperin valinta poistaa sen oman pohjassa pidettävän pikanäppäimen käytöstä ja asettaa sen omaksi vaihtokytkimekseen `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita kansiossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi yhä olla `F9` paina-ja-puhu-toimintoa varten tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidokset kohdasta _Setup > Keyboard > Keybindings_.

Omia pikanäppäimiä ja skriptejä varten käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma hoitaa tallennuksen ja litteroinnin.

### Toisen taustaohjelman lisääminen

Muut taustaohjelmat voivat integroitua muuttamatta Omarchya:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle`, palaa ripeästi ja palauttaa epäonnistuessaan nollasta poikkeavan tilakoodin. Komennon `stop` on onnistuttava, kun tarjoaja on joutilaana tai ei ole käytettävissä.
- Tarjoa määritystä varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää tarjoajan ja kutsuu onnistuneen määrityksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja väliviivoja.
- Lisää Omarchy-valikon laajennuksella valikkokohta kohtaan `setup.dictation.engine` kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
