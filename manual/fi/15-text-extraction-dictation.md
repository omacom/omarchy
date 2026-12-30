# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa sitten valinnan nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tämä on erittäin hyödyllistä osoitteiden poimimiseen kuvien alatunnisteista tai puhelinnumeroiden poimimiseen verkkosivujen otsikoihin upotetuista numeroista.

![Ilmoitus, joka vahvistaa, että valinnan teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi.

Tuettuja on neljä sanelun taustaohjelmaa (ohjelmat, jotka tekevät litteroinnin), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustaohjelman valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa kaikissa muissa kielissä, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus uusissa asennuksissa arabiassa, kiinassa, hollannissa, englannissa, ranskassa, saksassa, kreikassa, italiassa, japanissa, koreassa, puolassa, portugalissa, espanjassa ja vietnamissa, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lake -koneissa, joissa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Ei mitään asetettavaa. Se kirjoittaa kaiken kerralla, kun lopetat, tai puhuessasi komennolla `omarchy dictation live on`. Kun se kuuntelee, musiikki ja videot keskeytyvät, yläpalkissa näkyy mikrofonikuvake ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda mallia komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmaisinalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös yhdessä toisen muokkausnäppäimen kanssa käytettynä, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään pohjassa sanelua varten. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa silti merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määritystä ei tarvita kansiossa `~/.config/hypr/`.
- Jos otit sanelun käyttöön ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi yhä olla `F9` push-to-talk-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös yhdistelmää `Super + Ctrl + X`. Vapauta nuo näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun sidonnat kohdasta _Setup > Keyboard > Keybindings_.

Omia pikanäppäimiä ja skriptejä varten käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma hoitaa tallennuksen ja litteroinnin.

### Toisen taustaohjelman lisääminen

Lisätaustaohjelmat voivat integroitua muuttamatta Omarchyä:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle` ja palautuu nopeasti, epäonnistuessaan nollasta poikkeavalla tilakoodilla. Komennon `stop` on onnistuttava, kun tarjoaja on joutilaana tai ei ole käytettävissä.
- Tarjoa asennusta varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää tarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää Defaults-valikkoon kohta Omarchy-valikkolaajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
