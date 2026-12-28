# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöllä olevasta tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` valitaksesi näytöltä alueen tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se on myös Omarchy-valikon kohdassa _Trigger > Capture_ yhdessä muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tämä on erittäin hyödyllistä osoitteiden nappaamiseen kuvien alatunnisteista tai verkkosivustojen otsikoihin upotetuista puhelinnumeroista.

![Ilmoitus, joka vahvistaa, että valinnan teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin sanelemasi teksti ilmestyy kohdistettuun syöttöalueeseen, kun päästät irti. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuettuna on neljä sanelun taustajärjestelmää (ohjelmaa, jotka tekevät transkription), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustajärjestelmän valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustajärjestelmä | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus uusissa asennuksissa, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 420MB:n lataus. Poistaa myös "um"-täytesanat ja väärät aloitukset, vain englanniksi | Mitään ei tarvitse määrittää. Kun se kuuntelee, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunassa |
| [Voxtype](https://voxtype.io/) | Toimii koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda mallia komennolla `voxtype setup model` ja muita asetuksia tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii koneellasi. Lataa puhemallinsa määrityksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmaisinalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Suorita `omarchy default dictation` nähdäksesi, mikä on valittuna.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimissä, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin, kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki pohjassa yksinään sanellaksesi. AltGr yhdessä toisen näppäimen kanssa painettuna kirjoittaa silti merkkinsä.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pidettävän pikanäppäimen ja asettaa sen oman vaihtopikanäppäimeksi `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi edelleen olla `F9` pikapuhetta varten tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttien paneeli käyttää myös yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidonnat kohdasta _Setup > Keyboard > Keybindings_.

Käytä omissa pikanäppäimissäsi ja skripteissäsi komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustajärjestelmä hoitaa tallennuksen ja transkription.

### Toisen taustajärjestelmän lisääminen

Muut taustajärjestelmät voivat integroitua muuttamatta Omarchya:

- Tarjoa `PATH`-hakemistossa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy komennot `start`, `stop` ja `toggle` ja palaa nopeasti, epäonnistuessaan nollasta poikkeavalla tilalla. Komennon `stop` on onnistuttava, kun palveluntarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa määritystä varten `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu onnistuneen määrityksen jälkeen komentoa `omarchy-dictation-use <backend>`, joka pysäyttää edellisen taustajärjestelmän ja tallentaa valinnan.
- Taustajärjestelmien nimissä käytetään pieniä kirjaimia, numeroita ja väliviivoja.
- Lisää Defaults-valikon kohta Omarchy-valikon laajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
