# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi sitä mistä tahansa näytöllä olevasta tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` ja valitse näytöltä alue tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun haluat poimia osoitteita kuvien alatunnisteista tai puhelinnumeroita verkkosivujen otsikoihin upotetuista teksteistä.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuettuja sanelun taustaohjelmia (ohjelmia, jotka tekevät litteroinnin) on neljä, ja samat pikanäppäimet toimivat niiden kaikkien kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustaohjelman valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus tuoreissa asennuksissa kaikissa muissa kielissä. Käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus tuoreissa asennuksissa arabiaksi, kiinaksi, hollanniksi, englanniksi, ranskaksi, saksaksi, kreikaksi, italiaksi, japaniksi, koreaksi, puolaksi, portugaliksi, espanjaksi ja vietnamiksi, ja se kuulee itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi ilman tiliä tai taustapalvelua. 430 Mt:n lataus ja lisäksi noin 440 Mt Intel Panther Lake -koneissa, joissa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Mitään ei tarvitse määrittää. Se kirjoittaa puhuessasi tai kaiken kerralla, kun lopetat komennolla `omarchy dictation live off`. Kuunnellessaan se keskeyttää musiikin ja videot, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunassa |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150 Mt | Vaihda mallia komennolla `voxtype setup model` ja muita asetuksia tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa määrityksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmaisinalueen kuvakkeesta tai suorittamalla `hex`, niin voit vaihtaa mallia ja muita asetuksia |

Katso valittu taustaohjelma suorittamalla `omarchy default dictation`.

Muutama asia näppäimistä:

- `Right Alt` käynnistää sanelun myös yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään pohjassa sanellaksesi. AltGr painettuna yhdessä toisen näppäimen kanssa kirjoittaa edelleen merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtokytkimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` -yhdistelmästä tuli oletus, sinulla saattaa edelleen olla `F9` push-to-talk-toiminnolle tai `Super + Ctrl + X` sanelun kytkemiseen. Myös agenttipaneeli käyttää yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidonnat kohdasta _Setup > Keyboard > Keybindings_.

Käytä omissa pikanäppäimissäsi ja skripteissäsi komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma hoitaa tallennuksen ja litteroinnin.

### Toisen taustaohjelman lisääminen

Muut taustaohjelmat voivat integroitua ilman Omarchyn muuttamista:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle`, palautuu nopeasti ja palauttaa epäonnistuessaan nollasta poikkeavan tilan. Komennon `stop` on onnistuttava, kun palveluntarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa määritystä varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu onnistuneen määrityksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja väliviivoja.
- Lisää Oletukset-valikon kohta Omarchy-valikon laajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
