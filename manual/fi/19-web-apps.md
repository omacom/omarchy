# Verkkosovellukset

Verkkosovellus on verkkosivusto omassa kehyksettömässä ikkunassaan, jolla on oma merkintänsä Omarchy-valikossa ja sovellusruudukossa ja, jos haluat, oma pikanäppäimensä. Se tuntuu sovellukselta, mutta sen alla on selaimesi. Omarchyssa tulee mukana joukko niitä, ja voit lisätä minkä tahansa sivuston.

## Omien lisääminen

Lisää verkkosovellus Omarchy-valikon kohdasta _Install > Web App_ (`Super + Space`). Se kysyy sovelluksen nimeä, sovelluksen URL-osoitetta ja kuvakkeen URL-osoitetta, jos se ei saa haettua kuvaketta itse sivustolta. Monille suosituille verkkosovelluksille löydät hienoja PNG-kuvakkeita sivustolta [Dashboard Icons](https://dashboardicons.com).

Sen jälkeen se on käytettävissä Omarchy-valikosta (`Super + Space`). Jos haluat antaa sille pikanäppäimen tai muuttaa jotakin nykyisistä, mene kohtaan _Setup > Keyboard > Keybindings_.

Jos haluat poistaa verkkosovelluksen, mene vain Omarchy-valikon kohtaan _Remove > Web App_.

Kaksi asiaa, jotka kannattaa tietää:

- Kaikkiin tileihisi kannattaa kirjautua tavallisella selaimella ennen verkkosovellusten käyttöä. Kehyksetön ikkuna ei toimi hyvin 1Passwordin kanssa, joten on helpompaa olla valmiiksi kirjautuneena.
- Kun olet verkkosovelluksessa, voit kopioida nykyisen URL-osoitteen leikepöydälle näppäinyhdistelmällä `Alt + Shift + L`.

## Mukana tulevat verkkosovellukset

| Verkkosovellus | Pikanäppäin | Mikä se on |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` uutta sähköpostia varten) | Sähköpostipalvelu, joka on loistava vaihtoehto ihmisille, jotka ovat kyllästyneet Gmailiin, Outlookiin tai Apple Mailiin. Sen on tehnyt [37signals](https://37signals.com/), josta Omarchy sai alkunsa |
| HEY Calendar | `Super + Shift + C` | HEY:n mukana tuleva kalenteri |
| [Basecamp](https://basecamp.com/) | Omarchy-valikko | Projektinhallintapalvelu, joka auttaa pieniä tiimejä etenemään nopeammin, kun kaikki on yhdessä paikassa eikä sekamelskana Trellossa, Slackissa, Asanassa, Notionissa tai missä lie. Myös 37signalsin tekemä |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Maailman suosituin tekoälychatbotti |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI:n chatbotti |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Yksi maailman suosituimmista viestipalveluista. Se avautuu Omarchyn WhatsApp Slim -laajennuksella, joka saa sen noudattamaan teemaasi ja kutistaa keskusteluluettelon, kun ikkuna on kapea |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-valikko | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` uutta julkaisua varten) | Paikka, jonne uutiset tulevat ensimmäisenä |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Maailman suosituin videoalusta |
| [Netflix](https://www.netflix.com/) | Omarchy-valikko | Mukana uusissa asennuksissa |
| [Zoom](https://zoom.us/) | Omarchy-valikko | Yhdysvalloissa käytetyin videopuhelujärjestelmä. Omarchy paketoi Zoomin verkkoasiakkaan, ja Zoomin kokouslinkit avautuvat suoraan siihen. 40 minuutin kokouksia voi pitää ilman maksullista tiliä |
| [Discord](https://discord.com/) | Omarchy-valikko | Missä useimmat peli- ja avoimen lähdekoodin yhteisöt viettävät aikaa, myös [Omarchyn oma](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) on myös verkkosovellus, pikanäppäimellä `Super + Shift + M`. Kiinan versio vaihtaa palvelut, jotka eivät toimi Manner-Kiinassa, paikallisiin; katso [sovellusten käynnistäminen](10-hotkeys.md#launching-apps).

## Microsoft-sovellukset

Valitse _Install > Service > Microsoft_ lisätäksesi Outlookin, Wordin, Excelin, PowerPointin, Teamsin ja OneDriven verkkosovelluksina. Jokaisella sovelluksella on oma käynnistimensä ja se avautuu suoraan käyttäen kaupallisia Microsoft 365 -URL-osoitteita ja nykyistä selainprofiiliasi. Ne avautuvat samoihin kehyksettömiin ikkunoihin kuin Omarchyn muut verkkosovellukset; ne eivät asenna erillistä Teams for Linux -asiakasta.

Poista paketti kohdasta _Remove > Service > Microsoft_ tai poista yksittäisiä sovelluksia kohdasta _Remove > Web App_. Voit myös asentaa vain haluamasi sovellukset kohdan _Install > Web App_ kautta.

### Muut Microsoft-pilvet ja työprofiilit

Jos käytät valtio- tai suvereenipilveä, muokkaa URL-osoitetta asianmukaisen käynnistimen `Exec=`-rivillä kansiossa `~/.local/share/applications/`, esimerkiksi `Microsoft Teams.desktop`, käyttäen organisaatiosi antamaa URL-osoitetta. Kirjoita jokainen kirjaimellinen `%` tuolla rivillä muodossa `%%`. Muutokset tulevat voimaan seuraavalla käynnistyksellä. Paketin asennusohjelman ajaminen uudelleen korvaa sen käynnistimet oletus-URL-osoitteilla.

Jos haluat pitää työkirjautumiset erillään, lisää selaimen datakansio jokaisen käynnistimen `Exec=`-riville:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Korvaa esimerkkikansio valitsemallasi absoluuttisella polulla ja käytä samaa polkua kaikissa kuudessa käynnistimessä, jotta työkirjautumiset jaetaan niiden kesken. Verkkosovellukset käyttävät Omarchyn valittua tuettua selainta ja turvautuvat Chromeen ja sitten Chromiumiin, kun oletusselainta ei tueta.
