# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä olevasta tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa sitten valinnan nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ yhdessä muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun haluat napata osoitteita kuvien alatunnisteista tai puhelinnumeroita verkkosivujen otsikoihin upotettuna.

![Ilmoitus, joka vahvistaa, että valinnan teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttöalueeseen. Tai aloita sanelu painamalla `Alt + Space` ja lopeta painamalla sitä uudelleen.

Tuettuna on kaksi sanelun taustajärjestelmää (ohjelmaa, jotka tekevät litteroinnin), ja samat pikanäppäimet toimivat molemmilla. Valitse yksi Omarchy-valikon kohdasta _Setup > Dictation > Engine_. Taustajärjestelmän valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustajärjestelmä | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa kaikissa muissa kielissä; `Alt + Space` -näppäinyhdistelmän painaminen ensimmäistä kertaa asentaa sen (65MB:n lataus). Käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus uusissa asennuksissa kielillä arabia, kiina, hollanti, englanti, ranska, saksa, kreikka, italia, japani, korea, puola, portugali, espanja ja vietnam, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lake -koneissa, joissa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Ei mitään asetettavaa. Se kirjoittaa kaiken kerralla, kun lopetat, tai samalla kun puhut kohdan _Setup > Dictation > Live_ avulla. Ikkunassa, johon sanelet, olevat nimet tulevat oikein, koska se lukee ikkunaa puhuessasi tallentamatta tai lähettämättä mitään. Listaa muut nimet ja termit, jotka se saa väärin, kohtaan _Setup > Dictation > Words_, yksi riville. Sen kuunnellessa musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunassa |

Aja `omarchy default dictation` nähdäksesi, kumpi on valittuna.

Muutama asia näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään pohjassa sanelua varten. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa silti merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita kansiossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi vielä olla `F9` paina-ja-puhu-toimintoa varten tai `Super + Ctrl + X` sanelun vaihtamiseen. Myös agenttipaneeli käyttää yhdistelmää `Super + Ctrl + X`. Vapauta nuo näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidokset kohdasta _Setup > Keyboard > Keybindings_.

Omissa pikanäppäimissäsi ja skripteissäsi käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustajärjestelmä hoitaa tallennuksen ja litteroinnin.

### Toisen taustajärjestelmän lisääminen

Lisää taustajärjestelmiä voi integroida muuttamatta Omarchya:

- Tarjoa `PATH`-hakemistossa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy argumentit `start`, `stop` ja `toggle`, palautuu nopeasti ja palauttaa epäonnistuessaan nollasta poikkeavan tilakoodin. Komennon `stop` on onnistuttava, kun palveluntarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa `omarchy-install-dictation-<backend>` asennusta varten; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustajärjestelmän ja tallentaa valinnan.
- Taustajärjestelmien nimissä käytetään pieniä kirjaimia, numeroita ja väliviivoja.
- Lisää valikkokohta kohtaan `setup.dictation.engine` Omarchy-valikkolaajennuksen kautta kutsuaksesi kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
