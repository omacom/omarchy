# Selaimet

Omarchy toimitetaan [Google Chrome](https://www.google.com/chrome/) oletusselaimena. `Super + Shift + Return` (tai `Super + Shift + B`) avaa sen, ja `Super + Shift + Alt + B` avaa yksityisen ikkunan. Se on teemoitettu vastaamaan muuta järjestelmääsi, ja sen sisällä jokainen [verkkosovellus](19-web-apps.md) toimii.

![Google Chrome Omarchy-teemassa näyttämässä omarchy.org-sivustoa](images/browsers-chrome.webp)

Chrome avautuu suoraan selainikkunaan: tervetulonäyttöä tai kirjautumiskehotetta ei ole, käyttötilastoja ja kaatumisraportteja ei lähetetä Googlelle, ja mainosten tietosuojakehotteet on kytketty pois päältä. Voit silti kirjautua Google-tilillesi profiilipainikkeesta milloin tahansa, kun haluat synkronoinnin.

Jos Chrome ei ole makuusi, et ole jumissa sen kanssa. Omarchy-valikon kohdasta _Asenna > Selain_ löydät [Chromiumin](https://www.chromium.org/) (pelkän avoimen lähdekoodin version, josta Chrome on tehty), Edgen, Braven, Brave Originin, Firefoxin, [Zenin](https://zen-browser.app/) ja [Ladybirdin](https://ladybird.org/) (Edge vain x86-koneilla). Valitse yksi, niin Omarchy asentaa sen, määrittää sen järkevillä oletuksilla ja soveltaa siihen nykyistä teemaasi.

## Tee yhdestä oletus

Selaimen asentaminen ei tee siitä oletusta. Vaihtaaksesi siirry kohtaan _Asetukset > Oletukset > Selain_ ja valitse yksi. Nykyinen oletus on merkitty valintamerkillä, ja sellaisen selaimen valitseminen, jota sinulla ei vielä ole, asentaa sen ensin.

Terminaalista se käy näin:

```bash
omarchy default browser firefox
```

Suorita se ilman argumenttia, niin se kertoo nykyisen oletuksen. Tämä asettaa oletuksen koko järjestelmälle, joten eivät vain Omarchyn pikanäppäimet seuraa mukana. Kaikki, mikä avaa linkin, chat-sovelluksesta terminaalikomentoon, menee valitsemaasi selaimeen.

## Copy URL ja Download Video

Chromium-perheen selaimet (Chromium itse, Chrome, Edge, Brave ja Brave Origin) tulevat kolmella Omarchy-laajennuksella: kaksi niistä ulottuu selaimen ulkopuolelle muuhun järjestelmääsi, ja yksi siistii WhatsAppia.

**Copy URL** laittaa nykyisen välilehden osoitteen leikepöydällesi näppäimillä `Alt + Shift + L`. Se on nopeampaa kuin osoitepalkkiin napsauttaminen ja kopioiminen, ja koska se kulkee järjestelmän leikepöydän eikä selaimen kautta, saat Omarchy-ilmoituksen, joka vahvistaa sen, ja URL on heti käytettävissä [leikepöydän historiassa](11-unified-clipboard-history.md) ja jokaisessa muussa sovelluksessa. Työkalupalkissa on myös painike, jos mieluummin napsautat.

**Download Video** nappaa katsomallasi sivulla toistettavan videon näppäimillä `Alt + Shift + D`. Se luovuttaa URL:n [yt-dlp](https://github.com/yt-dlp/yt-dlp):lle, joten se toimii paljon muuallakin kuin YouTubessa, ja lataus päätyy kansioon `~/Videos`. Ilmoitus seuraa latausta sen nimellä ja koolla ja toistaa videon, kun napsautat sitä lopussa. Jos lataus epäonnistuu, se kertoo miksi ja tarjoaa mahdollisuuden yrittää uudelleen. Aseta `OMARCHY_YTDLP_DIR`, jos haluat tiedostojen menevän mieluummin muualle. Katso [FAQ](51-faq.md), josta näet, minne ympäristömuuttujat laitetaan.

Molemmat laajennukset keskustelevat Omarchyn kanssa pienen apurin kautta, joka asennetaan puolestasi selaimen mukana. Se on osa, joka antaa verkkosivun videon päätyä kotikansioosi ja URL:n päätyä leikepöytäsi historiaan, mitä tavallinen laajennus ei pysty tekemään yksinään.

**WhatsApp Slim** saa WhatsApp Webin seuraamaan järjestelmäteemaasi ja kutistaa sen chat-listan, kun ikkuna on kapea.

Nämä ovat vain Chromium-perheelle. Firefox ja Zen eivät saa niitä.

## Firefox ja Zen

Firefox ja Zen ovat eri perhettä, joten ne saavat erilaista kohtelua: Omarchy määrittää ne järkevillä oletuksilla ja vaihtaa ne natiiviin Wayland-tilaan (Wayland on näyttöjärjestelmä, jolla Omarchy toimii), jonka haluat murto-osasakaalausta ja sujuvaa kosketuslevyn vieritystä varten.

Ne eivät saa yllä olevia Chromium-laajennuksia, eikä Omarchy teemoita niitä, joten nuo kokemuksen osat ovat sinun määritettävissäsi.

## Ladybird

Ladybird on alusta alkaen kirjoitettu selain, jolla on oma moottorinsa Chromiumin tai Firefoxin moottorin sijaan. Se on yhä alfavaiheessa, joten odota sivustoja, jotka eivät vielä toimi, ja Omarchy asentaa sen sellaisenaan: ei laajennuksia, ei teemaa, ei käytäntöjä. Sillä ei ole myöskään yksityistä ikkunaa, joten `Super + Shift + Alt + B` avaa sen väliaikaisella profiililla, joka poistetaan, kun suljet sen. [Verkkosovellukset](19-web-apps.md) toimivat edelleen Chromessa tai Chromiumissa.

## Selaimen poistaminen uudelleen

Minkä tahansa näistä selaimista, Chrome mukaan lukien, voi poistaa kohdasta _Poista > Selain_. Linkit menevät sitten Chromeen tai Chromiumiin, jos toinen niistä on yhä asennettuna.
