# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä näkyvästä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja asettaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ yhdessä muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tästä on paljon apua, kun kaappaat osoitteita kuvien alatunnisteista tai puhelinnumeroita verkkosivujen otsikoihin upotettuna.

![Ilmoitus, joka vahvistaa, että valinnan teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` painettuna ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään, kun päästät irti. Tai paina `Alt + Space` aloittaaksesi sanelun ja paina sitä uudelleen lopettaaksesi sen.

Tuettuja sanelutaustajärjestelmiä (transkription tekeviä ohjelmia) on neljä, ja samat pikanäppäimet toimivat niiden kaikkien kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustajärjestelmän valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustajärjestelmä | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa, käyttää pilvikäsittelyä ilman erillisten offline-mallien lataamista | Sen oma asetusikkuna, jossa valitset pilvi- tai paikalliskäsittelyn. Sen pitää ajan tasalla `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB lataus, plus noin 440MB Intel Panther Lake -koneissa, joissa se toimii NPU:lla. Poistaa myös "um"-äänet ja väärät aloitukset | Mitään ei tarvitse määrittää. Kun se kuuntelee, musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunassa |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa perusenglannin mallin, joka vie 150MB | Vaihda malli komennolla `voxtype setup model` ja muita asetuksia tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin tarjotinkuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka näppäimistä kannattaa tietää:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä Alt-näppäintä vaativiin pikanäppäimiin.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös kun sellainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki yksinään painettuna sanellaksesi. Kun AltGr-näppäintä painetaan yhdessä toisen näppäimen kanssa, se kirjoittaa silti merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimekseen `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, käytössäsi voi edelleen olla `F9` paina-puhuaksesi-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Myös agenttien paneeli käyttää yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun näppäinsidonnat kohdasta _Setup > Keyboard > Keybindings_.

Omia pikanäppäimiä ja skriptejä varten käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustajärjestelmä hoitaa tallennuksen ja transkription.

### Toisen taustajärjestelmän lisääminen

Muut taustajärjestelmät voivat integroitua ilman Omarchyn muuttamista:

- Tarjoa `PATH`-muuttujassa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy argumentit `start`, `stop` ja `toggle`, palaa nopeasti ja palauttaa epäonnistuessaan nollasta poikkeavan tilan. `stop`-komennon on onnistuttava, kun tarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa asennusta varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää tarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää aiemman taustajärjestelmän ja tallentaa valinnan.
- Taustajärjestelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää Defaults-valikkoon kohta Omarchy-valikon laajennuksen kautta kyseisen valitsimen kutsumiseksi.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
