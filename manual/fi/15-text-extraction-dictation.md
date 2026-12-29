# Tekstin poiminta ja sanelu

Kaksi tapaa saada tekstiä ilman kirjoittamista: poimi se mistä tahansa ruudulla näkyvästä tai puhu se.

### Tekstin poiminta

Paina `Super + Ctrl + Print Screen` ja valitse ruudulta alue tekstin poimintaa varten. Tesseract, avoimen lähdekoodin OCR (tekstintunnistus) -moottori, muuntaa valinnan sitten nopeasti tekstiksi ja sijoittaa sen leikepöydälle. Sitten painat vain `Super + V` liittääksesi sen. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Capture_ muiden [kaappaustyökalujen](14-screenshots-recording.md) kanssa.

Tämä on erittäin hyödyllistä osoitteiden poimimiseen kuvien alatunnisteista tai verkkosivujen otsikoihin upotetuista puhelinnumeroista.

![Ilmoitus, joka vahvistaa, että valinnasta poimittu teksti kopioitiin leikepöydälle](images/text-extraction.webp)

### Sanelu

Pidä `Right Alt` pohjassa ja puhu, niin saneltu teksti ilmestyy kohdistettuun syöttökenttään. Tai aloita sanelu painamalla `Alt + Space` ja lopeta painamalla sitä uudelleen.

Tuettuna on neljä sanelun taustaohjelmaa (ohjelmat, jotka tekevät transkription), ja samat pikanäppäimet toimivat jokaisen kanssa. Valitse yksi Omarchy-valikon kohdasta _Setup > Defaults > Dictation_. Taustaohjelman valitseminen asentaa sen tarvittaessa ja tekee siitä sanelun oletuksen.

| Taustaohjelma | Miten se toimii | Asetukset |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Oletus tuoreissa asennuksissa kaikissa muissa kielissä, käyttää pilvikäsittelyä ilman offline-mallien latauksia | Sen oma asetusikkuna, jossa valitset pilvi- tai paikallisen käsittelyn. `omarchy update` pitää sen ajan tasalla |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Oletus tuoreissa asennuksissa arabian, hollannin, englannin, espanjan, italian, japanin, kiinan, korean, kreikan, portugalin, puolan, ranskan, saksan ja vietnamin kielillä, ja se tunnistaa itse, mitä niistä puhut. Toimii kokonaan omalla koneellasi, ilman tiliä tai taustapalvelua. 430MB:n lataus, plus noin 440MB Intel Panther Lakella, jossa se toimii NPU:lla. Poistaa myös "um"-täytesanat ja väärät aloitukset | Ei mitään asetettavaa. Se kirjoittaa jokaisella tauolla puhuessasi. Kuunnellessaan musiikki ja videot keskeytyvät, mikrofonikuvake näkyy yläpalkissa ja hehku seuraa ääntäsi ikkunan alareunaa pitkin |
| [Voxtype](https://voxtype.io/) | Toimii omalla koneellasi. Lataa englannin perusmallin, joka vie 150MB | Vaihda mallia komennolla `voxtype setup model` ja muita asetuksia tiedostossa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Toimii omalla koneellasi. Lataa puhemallinsa asennuksen aikana ja toimii `hex.service`-käyttäjäpalveluna | Avaa sen ikkuna yläpalkin ilmaisinalueen kuvakkeesta tai suorittamalla `hex` vaihtaaksesi mallia ja muita asetuksia |

Katso valittuna oleva suorittamalla `omarchy default dictation`.

Muutama asia, jotka kannattaa tietää näppäimistä:

- `Right Alt` käynnistää sanelun myös, kun sitä käytetään yhdessä toisen muokkausnäppäimen kanssa, joten käytä `Left Alt` -näppäintä pikanäppäimiin, jotka tarvitsevat Alt-näppäintä.
- Näppäimistöasetteluissa, joissa `Right Alt` on AltGr, myös silloin kun tällainen asettelu on yksi niistä, joihin vaihdat, pidä sitä hetki pohjassa yksinään sanellaksesi. AltGr painettuna yhdessä toisen näppäimen kanssa kirjoittaa silti merkkinsä.
- Superwhisperin valitseminen poistaa sen oman pohjassa pidettävän pikanäppäimen käytöstä ja asettaa sen oman vaihtopikanäppäimen muotoon `Ctrl + Alt + Space`, jolloin se pysyy erillään Omarchyn tallennusnäppäimistä. Superwhisper vaatii vähintään yhden oman tallennuspikanäppäimen, ja sen peruutuspikanäppäin pysyy käytettävissä. Superwhisperin määrityksiä ei tarvita hakemistossa `~/.config/hypr/`.
- Jos määritit sanelun ennen kuin `Alt + Space` tuli oletukseksi, sinulla voi edelleen olla `F9` push-to-talk-toiminnolle tai `Super + Ctrl + X` sanelun vaihtamiseen. Agenttipaneeli käyttää myös yhdistelmää `Super + Ctrl + X`. Vapauta nämä näppäimet sovelluksille ja paneelille poistamalla kaikki vanhat sanelusidonnat kohdasta _Setup > Keyboard > Keybindings_.

Omia pikanäppäimiäsi ja skriptejäsi varten käytä komentoja `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valittu taustaohjelma huolehtii tallennuksesta ja transkriptiosta.

### Toisen taustaohjelman lisääminen

Muut taustaohjelmat voivat integroitua muuttamatta Omarchya:

- Tarjoa `PATH`-polussa suoritettava tiedosto nimeltä `omarchy-dictation-<backend>`, joka hyväksyy argumentit `start`, `stop` ja `toggle` ja palautuu viipymättä, virhetilanteessa nollasta poikkeavalla tilakoodilla. `stop`-komennon on onnistuttava, kun tarjoaja on käyttämättömänä tai ei ole käytettävissä.
- Tarjoa `omarchy-install-dictation-<backend>` asennusta varten; `omarchy default dictation <backend>` käynnistää sen. Se määrittää tarjoajan ja kutsuu komentoa `omarchy-dictation-use <backend>` onnistuneen asennuksen jälkeen, mikä pysäyttää edellisen taustaohjelman ja tallentaa valinnan.
- Taustaohjelmien nimissä käytetään pieniä kirjaimia, numeroita ja yhdysmerkkejä.
- Lisää Defaults-valikkoon kohta Omarchy-valikon laajennuksen kautta kutsumaan kyseistä valitsinta.
- Valinnainen työpöytäintegraatio voi sijaita tiedostossa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
