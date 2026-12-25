# Taustakuvat

Jokaisen teeman mukana tulee sen oma taustakuvasarja. Paina `Super + Ctrl + W` valitaksesi nykyisen teemasi taustakuvien joukosta. Teema, jolla ei ole omia taustakuvia, saa yhden sen väreistä piirrettynä: Omarchy-logon teeman korostusvärillä teeman taustavärin päällä.

## Omien lisääminen

Lisätaustakuvat säilytetään teemoittain, joten lisäämäsi kuva näkyy vain sen teeman kanssa, johon sen lisäsit. Lisää omasi näin:

1. Siirry Omarchy-valikossa kohtaan _Appearance > Background > Install_ (`Super + Space`). Se avaa kansion, jossa nykyisen teemasi taustakuvat säilytetään.
2. Paina `Super + Shift + F` käynnistääksesi toisen tiedostonhallinnan, etsi taustakuvasi ja kopioi se sinne.
3. Paina `Super + Ctrl + W`, niin se on mukana vaihtoehdoissa.

Oman kuvan lisääminen teemaan, jolla ei ollut yhtään taustakuvaa, korvaa piirretyn logotaustakuvan.

Löydät valtavan kokoelman hienoja, huolella koottuja taustakuvia kokoelmasta [dharmx/walls](https://github.com/dharmx/walls).

## Videotaustakuvat

Taustakuvat voivat olla myös videoita still-kuvien lisäksi. Pudota `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- tai `avi`-tiedosto samaan kansioon, niin se ilmestyy kuvien rinnalle.

Videot toistaa OWE-taustakuvamoottori. Se purkaa videon kerran kaikkia näyttöjä varten, toistaa sen äänen oletusäänilähdön kautta ja pysäyttää toiston aina, kun mikään ei voi nähdä sitä. Videotaustakuva kuluttaa silti paljon enemmän virtaa kuin still-kuva.

Lukitusnäyttö näyttää videotaustakuvasta still-kehyksen, samalla tavalla kuin se näyttää animoidusta GIF-tiedostosta still-kehyksen.

## Introt ja silmukat

Teema voi antaa still-taustakuvalle kahdenlaisia seuralaisvideoita. Kumpikaan ei näy taustakuvan valitsimessa.

| | Intro | Silmukka |
| --- | --- | --- |
| Mikä se on | Lyhyt video, joka toistuu kerran ja palaa sitten still-kuvaan | Hiljainen versio samasta kuvasta, joka liikkuu jatkuvasti ja näytetään still-kuvan tilalla |
| Tiedosto taustakuvalle `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Milloin se toistuu | Käynnistyksessä, kun vaihdat teemaan, jossa kyseinen taustakuva on valittuna, ja kun valitset kyseisen taustakuvan. Ei silloin, kun päivität teemaa. | Koko ajan, intron jälkeen, jos sellainen on. Akkuvirralla näytetään sen sijaan still-kuva, ja silmukka palaa, kun kytket laitteen verkkovirtaan. |

_Appearance > Animations Off_ -valinta kytkee pois sekä introt että silmukat, ja Omarchy tekee tämän oletuksena VM:ssä. Jos haluat kytkeä pois vain introt, suorita `omarchy theme bg intro toggle`.
