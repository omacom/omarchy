# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöltä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi. Se löytyy myös Omarchy-valikosta kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun napataan osoitteita kuvien alatunnisteista tai verkkosivujen otsikoihin upotettuja puhelinnumeroita.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi.

Tuettuna on neljä sanelun taustajärjestelmää (ohjelmat, jotka tekevät litteroinnin), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikosta kohdasta _Setup > Dictation > Engine_. Taustajärjestelmän valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustajärjestelmä | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus tuoreissa asennuksissa kaikilla muilla kielillä, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus tuoreissa asennuksissa arabiassa, kiinassa, hollannissa, englannissa, ranskassa, saksassa, kreikassa, italiassa, japanissa, koreassa, puolassa, portugalissa, espanjassa ja vietnamissa, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lake -alustalla, jossa se toimii NPU:lla. Poistaa myös ”um”-täytteet ja väärät aloitukset | Ei mitään asetettavaa. Se kirjoittaa kaiken kerralla, kun lopetat, tai puhuessasi kohdalla _Setup > Dictation > Live_. Listaa nimet ja termit, jotka se ymmärtää väärin, kohtaan _Setup > Dictation > Words_, yksi riville. Kun se kuuntelee, musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda malli komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmoitusalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin, kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään pohjassa sanellaksesi. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa silti merkkinsä.
- Superwhisperin valitseminen poistaa sen oman pohjassa pidettävän pikanäppäimen käytöstä ja asettaa sen omaksi vaihtopikanäppäimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla saattaa edelleen olla `F9` push-to-talk-toimintoon tai `Super + Ctrl + X` sanelun vaihtamiseen. Myös agenttipaneeli käyttää yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun sidonnat kohdasta _Setup > Keyboard > Keybindings_.

Käytä omissa pikanäppäimissäsi ja komentosarjoissasi komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustajärjestelmä hoitaa tallennuksen ja litteroinnin.

### Toisen taustajärjestelmän lisääminen

Lisätaustajärjestelmät voivat integroitua muuttamatta Omarchyä:

- Tarjoa `PATH`-hakemistossa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy argumentit `start`, `stop` ja `toggle` ja palautuu nopeasti, epäonnistuessaan nollasta poikkeavalla tilakoodilla. Komennon `stop` on onnistuttava, kun palveluntarjoaja on joutilaana tai ei ole käytettävissä.
- Tarjoa asennusta varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustajärjestelmän ja tallentaa valinnan.
- Taustajärjestelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää valikkokohta kohtaan `setup.dictation.engine` Omarchy-valikkolaajennuksen kautta kutsuaksesi kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
