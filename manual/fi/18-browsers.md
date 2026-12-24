# Selaimet

Omarchy toimitetaan [Google Chrome](https://www.google.com/chrome/) oletusselaimena. `Super + Shift + Return` (tai `Super + Shift + B`) avaa sen, ja `Super + Shift + Alt + B` avaa yksityisen ikkunan. Se on teemoitettu muuhun järjestelmääsi sopivaksi, ja sen sisällä jokainen [verkkosovellus](19-web-apps.md) toimii.

![Google Chrome Omarchy-teemassa, näkymänä omarchy.org](images/browsers-chrome.webp)

Chrome avautuu suoraan selainikkunaan: ei ole tervetulonäyttöä tai kirjautumiskehotetta, käyttötilastoja ja kaatumisraportteja ei lähetetä Googlelle, ja mainosten tietosuojakehotteet on kytketty pois päältä. Voit silti kirjautua Google-tilillesi profiilipainikkeesta milloin tahansa, kun haluat synkronoinnin.

Jos Chrome ei ole makuusi, et ole jumissa sen kanssa. Omarchy-valikon kohdasta _Install > Browser_ löydät [Chromiumin](https://www.chromium.org/) (pelkän avoimen lähdekoodin version, josta Chrome on tehty), Edgen, Braven, Brave Originin, Firefoxin, [Zenin](https://zen-browser.app/) ja [Ladybirdin](https://ladybird.org/) (Edge vain x86-koneilla). Valitse yksi, niin Omarchy asentaa sen, määrittää siihen järkevät oletukset ja ottaa nykyisen teemasi käyttöön siinä.

## Yhden asettaminen oletukseksi

Selaimen asentaminen ei tee siitä oletusta. Vaihtaaksesi siirry kohtaan _Setup > Defaults > Browser_ ja valitse yksi. Nykyinen oletus on merkitty valintamerkillä, ja sellaisen selaimen valitseminen, jota sinulla ei vielä ole, asentaa sen ensin.

Terminaalista se onnistuu näin:

```bash
omarchy default browser firefox
```

Suorita se ilman argumenttia, niin se kertoo nykyisen oletuksen. Tämä asettaa oletuksen koko järjestelmään, joten eivät vain Omarchyn pikanäppäimet seuraa mukana. Kaikki, mikä avaa linkin, chat-sovelluksesta terminaalikomentoon, menee valitsemaasi selaimeen.

## Copy URL ja Download Video

Chromium-perheen selaimissa (itse Chromium, Chrome, Edge, Brave ja Brave Origin) on mukana kolme Omarchy-laajennusta: kaksi, jotka ulottuvat selaimen ulkopuolelle muuhun järjestelmääsi, ja yksi, joka siistii WhatsAppia.

**Copy URL** laittaa nykyisen välilehden osoitteen leikepöydällesi näppäinyhdistelmällä `Alt + Shift + L`. Se on nopeampaa kuin osoitepalkkiin klikkaaminen ja kopioiminen, ja koska se kulkee järjestelmän leikepöydän eikä selaimen oman kautta, saat Omarchy-ilmoituksen vahvistukseksi ja URL on heti käytettävissä [leikepöydän historiassa](11-unified-clipboard-history.md) ja jokaisessa muussa sovelluksessa. Siinä on myös työkalupalkin painike, jos klikkaat mieluummin.

**Download Video** nappaa katsomallasi sivulla toistettavan videon näppäinyhdistelmällä `Alt + Shift + D`. Se luovuttaa URL-osoitteen [yt-dlp](https://github.com/yt-dlp/yt-dlp):lle, joten se toimii paljon useammalla kuin pelkällä YouTubella, ja lataus päätyy kansioon `~/Videos`. Edistyminen näkyy samassa näytön ilmoitusnäkymässä, jota äänenvoimakkuus ja kirkkaus käyttävät, ja se päivittyy paikoillaan sen sijaan, että ilmoituksia kasaantuisi. Aseta `OMARCHY_YTDLP_DIR`, jos haluat tiedostojen menevän mieluummin muualle. Katso [FAQ](51-faq.md) -osiosta, minne ympäristömuuttujat sijoitetaan.

Molemmat laajennukset keskustelevat Omarchyn kanssa pienen apuohjelman kautta, joka asennetaan puolestasi selaimen mukana. Se on se osa, jonka ansiosta verkkosivun video voi päätyä kotihakemistoosi ja URL-osoite leikepöytäsi historiaan, mihin tavallinen laajennus ei yksin pysty.

**WhatsApp Slim** saa WhatsApp Webin noudattamaan järjestelmäteemaasi ja kutistaa sen chat-listan, kun ikkuna on kapea.

Nämä ovat vain Chromium-perheelle. Firefox ja Zen eivät niitä saa.

## Firefox ja Zen

Firefox ja Zen ovat eri perhettä, joten niitä kohdellaan eri tavalla: Omarchy määrittää niihin järkevät oletukset ja kytkee ne natiiviin Wayland-tilaan (Wayland on näyttöjärjestelmä, jolla Omarchy toimii), minkä haluat murto-osasuurennusta ja sulavaa kosketuslevyn vieritystä varten.

Ne eivät saa edellä mainittuja Chromium-laajennuksia, eikä Omarchy teemoita niitä, joten ne osat käyttökokemuksesta ovat sinun määritettävissäsi.

## Ladybird

Ladybird on alusta alkaen uudelleen kirjoitettu selain, jolla on oma moottorinsa Chromiumin tai Firefoxin moottorin sijaan. Se on yhä alfavaiheessa, joten odota sivustoja, jotka eivät vielä toimi, ja Omarchy asentaa sen sellaisenaan: ei laajennuksia, ei teemaa, ei käytäntöjä. Sillä ei ole myöskään yksityistä ikkunaa, joten `Super + Shift + Alt + B` avaa sen väliaikaisella profiililla, joka poistetaan, kun suljet sen. [Verkkosovellukset](19-web-apps.md) toimivat edelleen Chromessa tai Chromiumissa.

## Selaimen poistaminen

Mikä tahansa näistä selaimista, Chrome mukaan lukien, voidaan poistaa kohdasta _Remove > Browser_. Linkit menevät sitten Chromeen tai Chromiumiin, jos toinen niistä on yhä asennettuna.
