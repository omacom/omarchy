# Verkkosovellukset

Verkkosovellus on verkkosivusto omassa kehyksettömässä ikkunassaan, omalla merkinnällään Omarchy-valikossa ja sovellusruudukossa ja, jos haluat, omalla pikanäppäimellään. Se tuntuu sovellukselta, mutta sen alla on selaimesi. Omarchy sisältää joukon niitä valmiina, ja voit lisätä minkä tahansa sivuston.

## Omien lisääminen

Lisää verkkosovellus Omarchy-valikon kohdasta _Asenna > Verkkosovellus_ (`Super + Space`). Se kysyy sovelluksen nimen, sovelluksen URL-osoitteen ja kuvakkeen URL-osoitteen, jos se ei voi noutaa kuvaketta sivustolta itse. Monille suosituille verkkosovelluksille saat hienoja PNG-kuvakkeita sivustolta [Dashboard Icons](https://dashboardicons.com).

Sen jälkeen se on käytettävissä Omarchy-valikon kautta (`Super + Space`). Jos haluat antaa sille pikanäppäimen tai muuttaa jotakin olemassa olevaa, mene kohtaan _Asetukset > Näppäimistö > Pikanäppäimet_.

Jos haluat poistaa verkkosovelluksen, mene vain Omarchy-valikossa kohtaan _Poista > Verkkosovellus_.

Kaksi asiaa, jotka kannattaa tietää:

- On parasta kirjautua kaikille tileillesi tavallisella selaimella ennen verkkosovellusten käyttöä. Kehyksetön ikkuna ei toimi hyvin 1Passwordin kanssa, joten on helpompaa olla jo kirjautuneena sisään.
- Kun olet verkkosovelluksessa, voit kopioida nykyisen URL-osoitteen leikepöydälle näppäinyhdistelmällä `Alt + Shift + L`.

## Valmiiksi asennetut verkkosovellukset

| Verkkosovellus | Pikanäppäin | Mikä se on |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` uudelle sähköpostille) | Sähköpostipalvelu, joka on loistava vaihtoehto ihmisille, jotka ovat kyllästyneet Gmailiin, Outlookiin tai Apple Mailiin. Sen on tehnyt [37signals](https://37signals.com/), josta Omarchy sai alkunsa |
| HEY Calendar | `Super + Shift + C` | Kalenteri, joka tulee HEYn mukana |
| [Basecamp](https://basecamp.com/) | Omarchy-valikko | Projektinhallintapalvelu, joka auttaa pieniä tiimejä etenemään nopeammin, kaikki yhdessä paikassa sen sijaan, että käytössä olisi sekamelska Trelloa, Slackia, Asanaa, Notionia tai mitä tahansa. Myös 37signalsin tekemä |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Maailman suosituin AI-keskustelubotti |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI:n keskustelubotti |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Yksi maailman suosituimmista viestipalveluista. Se avautuu Omarchyn WhatsApp Slim -laajennuksella, joka saa sen noudattamaan teemaasi ja kutistaa keskusteluluettelon, kun ikkuna on kapea |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-valikko | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` uudelle julkaisulle) | Paikka, jossa uutiset syntyvät ensimmäisenä |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Maailman suosituin videoalusta |
| [Netflix](https://www.netflix.com/) | Omarchy-valikko | Mukana uusissa asennuksissa |
| [Zoom](https://zoom.us/) | Omarchy-valikko | Yhdysvalloissa käytetyin videokeskustelujärjestelmä. Omarchy paketoi Zoomin verkkosovelluksen, ja Zoom-kokouslinkit avautuvat suoraan siihen. 40 minuutin kokouksia voi pitää ilman maksullista tiliä |
| [Discord](https://discord.com/) | Omarchy-valikko | Paikka, jossa useimmat peli- ja avoimen lähdekoodin yhteisöt viettävät aikaa, mukaan lukien [Omarchyn oma](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) on myös verkkosovellus, näppäinyhdistelmällä `Super + Shift + M`. Kiina-versio vaihtaa palvelut, jotka eivät toimi Manner-Kiinassa, paikallisiin; katso [sovellusten käynnistäminen](10-hotkeys.md#launching-apps).

## Microsoft-sovellukset

Valitse _Asenna > Palvelu > Microsoft_ lisätäksesi Outlookin, Wordin, Excelin, PowerPointin, Teamsin ja OneDriven verkkosovelluksina. Jokaisella sovelluksella on oma käynnistimensä ja se avautuu suoraan käyttäen kaupallisia Microsoft 365 -URL-osoitteita ja olemassa olevaa selainprofiiliasi. Ne avautuvat samoissa kehyksettömissä ikkunoissa kuin Omarchyn muut verkkosovellukset; ne eivät asenna erillistä Teams for Linux -sovellusta.

Poista paketti kohdasta _Poista > Palvelut > Microsoft_ tai poista yksittäisiä sovelluksia kohdasta _Poista > Verkkosovellus_. Voit myös asentaa vain haluamasi sovellukset kohdan _Asenna > Verkkosovellus_ kautta.

### Muut Microsoft-pilvet ja työprofiilit

Jos käytät valtio- tai suvereenia pilveä, muokkaa URL-osoitetta asianomaisen käynnistimen `Exec=`-rivillä kansiossa `~/.local/share/applications/`, esimerkiksi `Microsoft Teams.desktop`, käyttäen organisaatiosi antamaa URL-osoitetta. Kirjoita jokainen kirjaimellinen `%` kyseisellä rivillä muodossa `%%`. Muutokset astuvat voimaan seuraavalla käynnistyksellä. Paketin asennusohjelman ajaminen uudelleen korvaa sen käynnistimet oletus-URL-osoitteilla.

Jotta työkirjautumiset pysyvät erillään, lisää selaimen datahakemisto jokaisen käynnistimen `Exec=`-riviin:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Korvaa esimerkkihakemisto valitsemallasi absoluuttisella polulla ja käytä samaa polkua kaikissa kuudessa käynnistimessä, jotta työkirjautumiset jaetaan niiden kesken. Verkkosovellukset käyttävät Omarchyn valittua tuettua selainta ja siirtyvät Chromeen ja sitten Chromiumiin, kun oletusselain ei ole tuettu.
