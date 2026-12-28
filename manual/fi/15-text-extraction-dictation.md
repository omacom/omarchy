# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä näkyvästä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa sitten valinnan nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Paina sitten vain `Super + V` liittääksesi sen. Se löytyy myös Omarchyn valikosta kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) ohella.

Tämä on erittäin hyödyllistä osoitteiden poimimiseen kuvien alatunnisteista tai verkkosivujen otsikoihin upotetuista puhelinnumeroista.

![Ilmoitus, joka vahvistaa, että valinnan teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` painettuna ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttöalueeseen, kun päästät irti. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuettuja sanelun taustaohjelmia (ohjelmia, jotka tekevät litteroinnin) on neljä, ja samat pikanäppäimet toimivat niistä jokaisen kanssa. Valitse yksi Omarchyn valikosta kohdasta _Setup > Defaults > Dictation_. Taustaohjelman valinta asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Backend | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB lataus ja lisäksi noin 440MB Intel Panther Lakella, jossa se toimii NPU:lla. Poistaa myös "öö"-täytesanat ja väärät aloitukset | Ei mitään asetettavaa. Kuuntelun aikana mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda mallia komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmaisinalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun vaihdat sellaiseen asetteluun, pidä sitä hetki yksinään painettuna sanellaksesi. AltGr painettuna yhdessä toisen näppäimen kanssa kirjoittaa silti merkkinsä.
- Superwhisperin valinta poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen omaksi vaihtopikanäppäimeksi `Ctrl + Alt + Space`, joten se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos otit sanelun käyttöön ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi yhä olla `F9` push-to-talk-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös yhdistelmää `Super + Ctrl + X`. Vapauta nuo näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidonnat kohdasta _Setup > Keyboard > Keybindings_.

Käytä omissa pikanäppäimissäsi ja skripteissäsi komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma hoitaa tallennuksen ja litteroinnin.

### Uuden taustaohjelman lisääminen

Lisätaustaohjelmat voidaan integroida muuttamatta Omarchyä:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle`, palaa nopeasti ja palauttaa epäonnistuessaan nollasta poikkeavan tilakoodin. Komennon `stop` on onnistuttava, kun palveluntarjoaja on joutilaana tai ei ole käytettävissä.
- Tarjoa asennusta varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu onnistuneen asennuksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää Defaults-valikkoon kohta Omarchyn valikkolaajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
