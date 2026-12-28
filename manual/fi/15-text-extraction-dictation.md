# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa ruudulla näkyvästä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi ruudulta alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikosta kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun poimit osoitteita kuvien alatunnisteista tai puhelinnumeroita verkkosivujen otsikoihin upotetuista teksteistä.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin sanelemasi teksti ilmestyy kohdistettuun syöttökenttään, kun päästät irti. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuettuja sanelun taustajärjestelmiä (ohjelmia, jotka tekevät transkription) on neljä, ja samat pikanäppäimet toimivat niiden kaikkien kanssa. Valitse yksi Omarchy-valikosta kohdasta _Setup > Defaults > Dictation_. Taustajärjestelmän valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustajärjestelmä | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Oma asetusikkunansa, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 420 Mt:n lataus. Poistaa myös "um"-täytesanat ja väärät aloitukset, vain englanniksi | Ei mitään asetettavaa. Mikrofonikuvake näkyy yläpalkissa, kun se kuuntelee |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150 Mt | Vaihda mallia komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin tarjotinkuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun sellainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki pohjassa yksinään sanellaksesi. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa edelleen oman merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimekseen `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi edelleen olla `F9` push-to-talk-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Myös agenttipaneeli käyttää yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun sidonnat kohdasta _Setup > Keyboard > Keybindings_.

Omille pikanäppäimillesi ja skripteillesi käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustajärjestelmä hoitaa tallennuksen ja transkription.

### Toisen taustajärjestelmän lisääminen

Muut taustajärjestelmät voivat integroitua muuttamatta Omarchya:

- Tarjoa `PATH`-hakemistopolussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle` ja palautuu nopeasti, epäonnistuessaan nollasta poikkeavalla tilakoodilla. Komennon `stop` on onnistuttava, kun tarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa asennusta varten `omarchy-install-dictation-<backend>`; komento `omarchy default dictation <backend>` käynnistää sen. Se määrittää tarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustajärjestelmän ja tallentaa valinnan.
- Taustajärjestelmien nimissä käytetään pieniä kirjaimia, numeroita ja väliviivoja.
- Lisää Defaults-valikkoon kohta Omarchy-valikon laajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
