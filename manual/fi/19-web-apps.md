# Verkkosovellukset

Verkkosovellus on verkkosivusto omassa kehyksettömässä ikkunassaan, omalla merkinnällään Omarchy-valikossa ja sovellusruudukossa ja, halutessasi, omalla pikanäppäimellään. Se tuntuu sovellukselta, mutta sen alla on selaimesi. Omarchyn mukana tulee joukko niitä, ja voit lisätä minkä tahansa sivuston.

## Omien lisääminen

Lisää verkkosovellus Omarchy-valikon kohdasta _Install > Web App_ (`Super + Space`). Se kysyy sinulta sovelluksen nimen, sovelluksen URL-osoitteen ja kuvakkeen URL-osoitteen, jos se ei saa haettua kuvaketta itse sivustolta. Saat loistavia PNG-kuvakkeita monille suosituille verkkosovelluksille sivustolta [Dashboard Icons](https://dashboardicons.com).

Sen jälkeen se on käytettävissä Omarchy-valikon kautta (`Super + Space`). Jos haluat antaa sille pikanäppäimen tai muuttaa jotain olemassa olevista, siirry kohtaan _Setup > Keyboard > Keybindings_.

Jos haluat poistaa verkkosovelluksen, siirry vain Omarchy-valikon kohtaan _Remove > Web App_.

Kaksi asiaa, jotka kannattaa tietää:

- On parasta kirjautua kaikkiin tileihisi tavallisella selaimella ennen verkkosovellusten käyttämistä. Kehyksetön ikkuna ei toimi hyvin 1Passwordin kanssa, joten on helpompaa olla jo kirjautuneena.
- Kun olet verkkosovelluksessa, voit kopioida nykyisen URL-osoitteen leikepöydälle näppäimillä `Alt + Shift + L`.

## Mukana asennetut verkkosovellukset

| Verkkosovellus | Pikanäppäin | Mikä se on |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Sähköposti | `Super + Shift + E` (`Super + Shift + Alt + E` uudelle sähköpostille) | Sähköpostipalvelu, joka on loistava vaihtoehto ihmisille, jotka ovat kyllästyneet Gmailiin, Outlookiin tai Apple Mailiin. Sen on tehnyt [37signals](https://37signals.com/), josta Omarchy sai alkunsa |
| HEY Calendar | `Super + Shift + C` | Kalenteri, joka tulee HEY:n mukana |
| [Basecamp](https://basecamp.com/) | Omarchy-valikko | Projektinhallintapalvelu, joka auttaa pieniä tiimejä etenemään nopeammin, kun kaikki on yhdessä paikassa Trellon, Slackin, Asanan, Notionin tai minkä tahansa sekamelskan sijaan. Myös 37signalsin tekemä |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Maailman suosituin tekoälychatbotti |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI:n chatbotti |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Yksi maailman suosituimmista viestipalveluista. Se avautuu Omarchyn WhatsApp Slim -laajennuksella, joka saa sen noudattamaan teemaasi ja tiivistää keskustelulistan, kun ikkuna on kapea |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` uudelle julkaisulle) | Missä uutiset syntyvät |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Maailman suosituin videoalusta |
| [Netflix](https://www.netflix.com/) | Omarchy-valikko | Sisältyy uusiin asennuksiin |
| [Zoom](https://zoom.us/) | Omarchy-valikko | Yhdysvalloissa käytetty suosituin videopuhelujärjestelmä. Omarchy käärii Zoomin web-asiakkaan, ja Zoom-kokouslinkit avautuvat suoraan siihen. 40 minuutin kokouksia voi pitää ilman maksullista tiliä |
| [Discord](https://discord.com/) | Omarchy-valikko | Paikka, jossa useimmat peli- ja avoimen lähdekoodin yhteisöt viettävät aikaa, mukaan lukien [Omarchyn oma](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) on myös verkkosovellus, näppäimillä `Super + Shift + M`. Kiina-versio vaihtaa palvelut, jotka eivät toimi Manner-Kiinassa, paikallisiin; katso [sovellusten käynnistäminen](10-hotkeys.md#launching-apps).

## Google-sovellukset

Uusissa asennuksissa on _Google Services_ -käynnistin Omarchy-valikossa. Avaa se, niin sen tilalle tulevat alla olevat verkkosovellukset.

Valitse _Install > Service > Google_ lisätäksesi Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets ja Slides verkkosovelluksina. Poista paketti kohdasta _Remove > Service > Google_ tai poista yksittäisiä sovelluksia kohdasta _Remove > Web App_. _Remove > Preinstalls_ jättää paketin paikalleen.

Kahdella niistä on pikanäppäimet, jotka avaavat sivuston riippumatta siitä, oletko asentanut paketin: `Super + Shift + Ctrl + G` Messagesille ja `Super + Shift + P` Photosille.

## Microsoft-sovellukset

Valitse _Install > Service > Microsoft_ lisätäksesi Outlook, Word, Excel, PowerPoint, Teams ja OneDrive verkkosovelluksina. Jokaisella sovelluksella on oma käynnistimensä, ja se avautuu suoraan käyttäen kaupallisia Microsoft 365 -URL-osoitteita ja olemassa olevaa selainprofiiliasi. Ne avautuvat samoissa kehyksettömissä ikkunoissa kuin Omarchyn muut verkkosovellukset; ne eivät asenna erillistä Teams for Linux -asiakasta.

Poista paketti kohdasta _Remove > Service > Microsoft_ tai poista yksittäisiä sovelluksia kohdasta _Remove > Web App_. Voit myös asentaa vain haluamasi sovellukset kohdan _Install > Web App_ kautta.

### Muut Microsoft-pilvet ja työprofiilit

Hallinnon tai suvereenin pilven tapauksessa muokkaa URL-osoitetta asianomaisen käynnistimen `Exec=`-rivillä kansiossa `~/.local/share/applications/`, kuten `Microsoft Teams.desktop`, käyttäen organisaatiosi antamaa URL-osoitetta. Kirjoita mikä tahansa kirjaimellinen `%` kyseisellä rivillä muodossa `%%`. Muutokset astuvat voimaan seuraavalla käynnistyksellä. Paketin asennusohjelman ajaminen uudelleen korvaa sen käynnistimet oletus-URL-osoitteilla.

Jotta työkirjautumiset pysyvät erillään, lisää selaimen datahakemisto jokaisen käynnistimen `Exec=`-riville:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Korvaa esimerkkihakemisto valitsemallasi absoluuttisella polulla ja käytä samaa polkua kaikissa kuudessa käynnistimessä, jotta työkirjautumiset jaetaan niiden kesken. Verkkosovellukset käyttävät Omarchyn valitsemaa tuettua selainta ja turvautuvat Chromeen ja sitten Chromiumiin, kun oletusselainta ei tueta.
