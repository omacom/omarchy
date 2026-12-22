# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä kirjoittamatta sitä: poimi se mistä tahansa näytöltä tai puhu se.

### Tekstin poiminta

Valitse näytöltä alue tekstin poimintaa varten painamalla `Super + Ctrl + Print Screen`. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten vain painat `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tämä on erittäin kätevää osoitteiden poimimiseen kuvien alatunnisteista tai verkkosivujen otsikoihin upotetuista puhelinnumeroista.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään, kun päästät irti. Tai paina `Alt + Space` aloittaaksesi sanelun ja uudelleen lopettaaksesi sen.

Tuettuja on kolme sanelun taustaohjelmaa (ohjelmat, jotka tekevät litteroinnin), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustaohjelman valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletuksena uusissa asennuksissa, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikalliskäsittelyn. Sen pitää ajan tasalla `omarchy update` |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englanninkielisen perusmallin, joka vie 150MB | Vaihda malli komennolla `voxtype setup model`, ja muut asetukset tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmoitusalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Katso valittuna oleva suorittamalla `omarchy default dictation`.

Muutama asia näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` pikanäppäimille, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin, kun tällainen asettelu on yksi niistä, joiden välillä vaihdat, pidä sitä hetki yksinään pohjassa sanelua varten. AltGr:n painaminen yhdessä toisen näppäimen kanssa kirjoittaa silti sen merkin.
- Superwhisperin valitseminen poistaa käytöstä sen oman pohjassa pitämisen pikanäppäimen ja asettaa sen oman vaihtopikanäppäimen muotoon `Ctrl + Alt + Space`, pitäen sen erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määritystä ei tarvita kansiossa `~/.config/hypr/`.
- Jos otit sanelun käyttöön ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi edelleen olla `F9` puhu-painamalla-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös näppäinyhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelun sidonnat kohdasta _Setup > Keyboard > Keybindings_.

Omia pikanäppäimiä ja skriptejä varten käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma hoitaa tallennuksen ja litteroinnin.

### Toisen taustaohjelman lisääminen

Muut taustaohjelmat voivat integroitua ilman muutoksia Omarchyyn:

- Tarjoa `PATH`:ssa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy arvot `start`, `stop` ja `toggle` ja palautuu nopeasti, epäonnistuessaan nollasta poikkeavalla tilakoodilla. `stop`:n on onnistuttava, kun palveluntarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa `omarchy-install-dictation-<backend>` asennusta varten; `omarchy default dictation <backend>` käynnistää sen. Se määrittää palveluntarjoajan ja kutsuu komentoa `omarchy-dictation-use <backend>` onnistuneen asennuksen jälkeen, mikä pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää Defaults-valikon kohta Omarchy-valikkolaajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita kansiossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
