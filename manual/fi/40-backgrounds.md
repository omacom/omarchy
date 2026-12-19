# Taustakuvat

Jokaisen teeman mukana tulee oma taustakuvasarjansa. Paina `Super + Ctrl + W` valitaksesi nykyisen teemasi taustakuvien joukosta. Teema, jolla ei ole lainkaan omia taustakuvia, saa yhden sen väreistä piirrettynä: Omarchy-logon teeman korostusvärillä sen taustavärin päällä.

## Omien lisääminen

Lisätaustakuvat säilytetään teemakohtaisesti, joten lisäämäsi näkyy vain sen teeman kanssa, johon sen lisäsit. Lisääminen tapahtuu näin:

1. Siirry kohtaan _Install > Style > Background_ Omarchy-valikossa (`Super + Space`). Se avaa kansion, jossa nykyisen teemasi taustakuvat säilytetään.
2. Paina `Super + Shift + F` käynnistääksesi toisen tiedostonhallinnan, etsi taustakuvasi ja kopioi se sinne.
3. Paina `Super + Ctrl + W`, niin se on mukana vaihtoehdoissa.

Omien lisääminen teemaan, jolla ei ollut lainkaan taustakuvia, korvaa piirretyn logotaustakuvan.

Löydät valtavan kokoelman hienoja kuratoituja taustakuvia osoitteesta [dharmx/walls](https://github.com/dharmx/walls).

## Videotaustakuvat

Taustakuvat voivat olla videoita yhtä hyvin kuin pysäytyskuvia. Pudota `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- tai `avi`-tiedosto samaan kansioon, niin se näkyy kuvien rinnalla.

Videoita toistaa OWE wallpaper engine. Se purkaa videon kerran kaikkia näyttöjä varten, toistaa sen äänen oletusäänilähdön kautta ja pysäyttää toiston aina, kun mikään ei voi nähdä sitä. Videotapetti kuluttaa silti huomattavasti enemmän virtaa kuin pysäytyskuvatapetti.

Lukitusnäyttö näyttää videotaustakuvasta pysäytetyn ruudun samalla tavalla kuin se näyttää animoidusta GIF-kuvasta pysäytetyn ruudun.

## Introt ja loopit

Teema voi antaa pysäytyskuvataustalle kahdenlaisia oheisvideoita. Kumpikaan ei näy taustakuvan valitsimessa.

| | Intro | Loop |
| --- | --- | --- |
| Mikä se on | Lyhyt video, joka toistetaan kerran, minkä jälkeen palataan pysäytyskuvaan | Saman kuvan hiljainen versio, joka liikkuu jatkuvasti ja näytetään pysäytyskuvan paikalla |
| Tiedosto kohteelle `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Milloin se toistuu | Käynnistyksessä, kun vaihdat teemaan, jossa kyseinen taustakuva on valittuna, ja kun valitset kyseisen taustakuvan. Ei silloin, kun päivität teeman. | Koko ajan, intron jälkeen, jos sellainen on. Akkukäytössä näytetään sen sijaan pysäytyskuva, ja looppi palaa, kun kytket laitteen verkkovirtaan. |

Valinta _Appearance > Animations Off_ kytkee pois sekä introt että loopit, ja Omarchy tekee tämän oletuksena virtuaalikoneessa. Jos haluat kytkeä pois vain introt, aja `omarchy theme bg intro toggle`.
