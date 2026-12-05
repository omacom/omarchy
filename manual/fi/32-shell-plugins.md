# Shell-laajennukset

Omarchy-työpöytä pyörii yhtenä pitkään elävänä Quickshell-prosessina nimeltä `omarchy-shell`, ja lähes kaikki, mitä näet näytöllä, on sen sisällä oleva laajennus. Palkki on laajennus. Samoin ovat siitä alas avautuvat paneelit, koko näytön peittävät näkymät kuten emoji-valitsin ja leikepöydän hallinta, itse Omarchy-valikko, lukitusnäyttö, polkit-valintaikkuna sekä taustalla toimivat palvelut, jotka tarkkailevat akkuasi ja lämmittävät näyttöäsi yöllä.

Se ei ole pelkkä toteutusyksityiskohta. Se tarkoittaa, että voit poistaa työpöydän osia käytöstä, vaihtaa ne toisiin tai kirjoittaa omiasi koskematta riviäkään Omarchyn lähdekoodia.

Ensimmäisen osapuolen laajennukset toimitetaan Omarchyn mukana, ja ne sijaitsevat kansiossa `$OMARCHY_PATH/shell/plugins/`. Kaikki itse lisäämäsi — omat kokeilusi tai jotain GitHubista löytämääsi — sijaitsevat kansiossa `~/.config/omarchy/plugins/`. Molemmat löydetään samalla tavalla käynnistyksen yhteydessä, mutta sisäänrakennetut saavat luotetut shell-rajapinnat, kun taas kolmannen osapuolen laajennukset saavat rajoitetun rajapinnan, joka on rajattu niiden omaan palveluun ja elinkaareen. Sisäänrakennettujen laajennusten kloonit säilyttävät vain alkuperäisen toiminnan edellyttämän lähdekohtaisen määrityksen ja käyttöliittymäkutsut.

## Näin näet, mitä sinulla on

```
omarchy plugin list
```

Tämä tulostaa jokaisen löydetyn laajennuksen sekä sen id:n, onko se käytössä, onko se ensimmäisen vai kolmannen osapuolen laajennus, sen lajit ja sen näyttönimen. Lisää `--json`, jos syötät sen jollekin muulle.

Laajennusten id:t ovat nimiavaruuksittain eroteltuja. Kaikki sisäänrakennetut alkavat etuliitteellä `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — ja tuo nimiavaruus on varattu, joten kolmannen osapuolen laajennus ei voi koskaan ottaa sitä käyttöönsä.

## Niiden ottaminen käyttöön ja poistaminen käytöstä

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Tai käytä valikkoa: kohdassa _Setup > Plugins_ ovat toiminnot Enable, Disable, Add, Clone ja Remove, joista jokaisella on valitsin, joka tarjoaa vain ne laajennukset, joille kyseinen toiminto on järkevä.

Käytössäolotila tallennetaan tiedostoon `~/.config/omarchy/shell.json`, ja sääntö eroaa hieman kahden laajennustyypin välillä. Kolmannen osapuolen laajennus on käytössä täsmälleen silloin, kun sen id esiintyy jossain kyseisessä tiedostossa — palkin asettelun merkintänä, `plugins[]`-luettelon merkintänä tai `bar.id`-arvona. Ensimmäisen osapuolen laajennukset, jotka eivät ole palkin widgettejä, toimivat päinvastoin: ne ovat oletusarvoisesti käytössä ja poistuvat käytöstä vain, kun ne on lueteltu kohdassa `disabledPlugins[]`.

Täydellä palkkilaajennuksella ei ole lainkaan käytöstä poistettua tilaa. Palkki on aina täsmälleen yksi, joten korvaat sen ottamalla käyttöön toisen. Palkin widgettien sijoittelua käsitellään kohdassa [yläpalkki](05-the-top-bar.md).

## Laajennuksen lisääminen gitistä

Kolmannen osapuolen laajennus on yksinkertaisesti git-repo, jonka juuressa on `manifest.json`.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Ennen kuin se tekee mitään, se kertoo sinulle suoraan, että laajennukset pyörivät mielivaltaisena, hiekkalaatikoimattomana koodina pitkään elävän shell-prosessisi sisällä, näyttää sinulle URL-osoitteen ja pyytää sinua vahvistamaan. Ota tämä vakavasti. Kolmannen osapuolen laajennusten rajapinta ei suoraan paljasta todennuspalveluita, ja korvaava palkki saa vain rajoitetut valmiudet määritettyä ei-todennukseen liittyvää käyttöliittymää varten. Visuaaliset laajennukset jakavat silti shellin QML-näkymän ja voivat kulkea tavallisten isäntäobjektien kautta, kun taas kaikki laajennuskoodi pyörii kaikella sillä, mihin käyttäjätilisi pääsee käsiksi. Todennustila suojataan erikseen pitämällä nuo palvelut tavoitettavissa olevan isäntäobjektiverkon ulkopuolella. Lisää vain repoja, joita olet valmis ajamaan, ja lue ne ennen kuin otat ne käyttöön.

Korvaava palkki voi renderöidä asennettuja widgettejä, mutta palveluihin tukeutuvien kolmannen osapuolen widgettien toiminnallisuus voi olla siellä rajoittunutta, koska palkki ei saa pyytää toisen laajennuksen elävää palveluobjektia. Vaihda takaisin sisäänrakennettuun `omarchy.bar`-palkkiin, jos tällainen widget tarvitsee kumppanipalveluaan.

Sitten se kloonaa repon valmisteluhakemistoon, vahvistaa manifestin, kieltäytyy asennuksesta, jos toinen laajennus on jo varannut kyseisen id:n, ja siirtää sen kansioon `~/.config/omarchy/plugins/<id>/`. Ilman `--enable`-valitsinta se kysyy, haluatko sen käyttöön nyt, ja voit sanoa ei ja mennä lukemaan koodin ensin. Kun haluat kertoa, mihin palkin widget menee, anna sille sijoittelu — `--section tray`, `--index 2` tai `--before`/`--after` toisen widgetin suhteen — mikä ottaa sen käyttöön juuri siellä kysymättä mitään. Se ei koskaan aja mitään laajennuksesta, ei koskaan suorita asennuskoukkua eikä koskaan pyydä sudoa — se kloonaa tiedostot, tarkistaa manifestin ja vaihtaa bitin IPC:n välityksellä.

Päivittäminen on saman työpuun nopea eteenpäinkelausveto:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilman id:tä se päivittää jokaisen hallussasi olevan gitillä hallitun laajennuksen. Se näyttää sinulle eron ennen sen käyttöönottoa, kieltäytyy päivittämästä, jos sinulla on paikallisia muutoksia, joiden ohi se ei voi kelata nopeasti eteenpäin, ja palauttaa aiemman tilan, jos uusi versio ei läpäise vahvistusta.

```
omarchy plugin remove acme.weather
```

Poistaminen poistaa laajennuksen ensin käytöstä ja sitten poistaa sen, jos se on git-työpuu (repo on edelleen ylätasolla), tai poistaa sen linkityksen, jos se on symbolinen linkki. Käsin tehdylle laajennuskansiolle, jossa ei ole git-repoa, tehdään sen kokonaan poistamisen sijaan aikaleimalla varustettu varmuuskopio laajennushakemiston sisälle.

## Sisäänrakennetun laajennuksen kloonaaminen muokattavaksi

Tämä on lempiosani. Jos haluat muuttaa sisäänrakennetun widgetin toimintaa, älä muokkaa tiedostoja kansion `$OMARCHY_PATH` alla — ne kuuluvat pakettiin, ja seuraava päivitys korvaa ne. Kloonaa se sen sijaan:

```
omarchy plugin clone omarchy.clock
```

Tämä kopioi koko laajennuksen kansioon `~/.config/omarchy/plugins/dhh.clock` (sinun käyttäjänimesi, ei minun), nimeää sen uudelleen muotoon "My Clock", ottaa sen käyttöön ja vaihtaa shellin sisäänrakennetusta kopiostasi — säilyttäen olemassa olevan palkin widgetin sijainnin ja asetukset. Lisää `--edit`, jos haluat avata uuden hakemiston `$EDITOR`-editorissasi heti, minkä valikon kohta _Setup > Plugins > Clone Plugin_ tekee puolestasi.

Käyttäjänimen etuliite pitää kloonisi id:n omana, joten sen jakaminen ei törmää kenenkään muun id:n kanssa. Alkuperäiselle sisäänrakennetulle id:lle tehdyt kutsut reititetään klooniisi, joten minkään, joka viittasi kohteeseen `omarchy.clock`, ei tarvitse muuttua. Ja jos sotket sen, `omarchy plugin remove dhh.clock` palauttaa sisäänrakennetun takaisin.

Tiedoston tallentaminen minne tahansa kansion `~/.config/omarchy/plugins/` alle lataa laajennuskoodin uudelleen automaattisesti, joten voit jättää editorin auki ja katsoa, kuinka muutoksesi tulevat näkyviin.

## Oman laajennuksen kirjoittaminen

Laajennus on hakemisto, jossa on `manifest.json` ja jonkin verran QML:ää. Manifesti ilmoittaa kentät `schemaVersion: 1`, `id`, `name`, `version`, yhden tai useamman kohteen kentässä `kinds` sekä `entryPoints`-objektin, joka osoittaa kunkin lajin QML-tiedostoon:

| Laji | Mitä se on |
|------|------------|
| `bar-widget` | Komponentti, jonka aktiivinen palkki voi sijoittaa osioon |
| `panel` | Pysyvä tai kutsuttaessa esiin tuleva kelluva ikkuna |
| `overlay` | Koko näytön peittävä näkymä |
| `menu` | Kutsuttaessa esiin tuleva valikkopinta |
| `service` | Taustalla toimiva singleton ilman käyttöliittymää |
| `bar` | Täysi palkki, joka korvaa sisäänrakennetun palkin |

Laajennus voi ilmoittaa useita lajeja kerralla — media-laajennus on sekä `service` että `bar-widget`. Palkin widgetit saavat ylimääräisen `barWidget`-lohkon, jossa on näyttönimi, kategoria, valinnainen `defaultSection` sekä `allowMultiple`, joka kertoo, onko järkevää, että niitä on palkissa useampi kuin yksi. Useimmat widgetit asettavat sen arvoon `false`; välistäjät ja ilmaisimet asettavat sen arvoon `true`.

Ennen kuin julkaiset mitään, tarkista se:

```
omarchy plugin validate ./my-plugin
```

Tämä ajaa samat tarkistukset, jotka shell tekee lataushetkellä: skeeman version, vaaditut kentät, id:n, joka ei ole varattu, aloituspisteet, jotka ovat turvallisia suhteellisia polkuja ja todella olemassa, aloituspisteen jokaiselle ilmoittamallesi lajille sekä sen, ettei kansion sisällä ole missään symbolisia linkkejä.

Laajennuskehitystä varten katso [shell-viite](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [ensimmäisen osapuolen laajennusluettelo](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Omasi jakaminen maailmalle

Kun olet tehnyt jotain, josta pidät, laita se julkiseen git-repoon. Se on koko jakelumekanismi — kuka tahansa voi sitten ajaa komennon `omarchy plugin add` URL-osoitettasi vasten ja saada sen toimimaan sekunneissa.

Jotta ihmiset todella löytäisivät sen, listaa se osoitteessa [plugins.omarchy.org](https://plugins.omarchy.org). Se on Omarchy-shell-laajennusten markkinapaikka, ja se on ensimmäinen paikka, josta kannattaa katsoa, kun mietit, onko joku jo rakentanut widgetin, jota olet aikeissa kirjoittaa. Selaa sitä ennen kuin aloitat!
