# Shell-laajennukset

Lähes kaikki, mitä näet Omarchy-työpöydällä, on laajennus: yläpalkki ja jokainen sen pienoisohjelma, siitä avautuvat paneelit, koko näytön peittävät näkymät kuten emoji-valitsin ja leikepöydän hallinta, itse Omarchy-valikko, lukitusnäyttö ja taustapalvelut, jotka tarkkailevat akkuasi ja lämmittävät näyttöäsi öisin. Ne kaikki toimivat yhden pitkään käynnissä olevan ohjelman nimeltä `omarchy-shell` sisällä, joka on rakennettu Quickshellin päälle.

Tällä on sinulle merkitystä, koska voit ottaa työpöydän osia pois käytöstä, vaihtaa niitä toisiin, lisätä muiden tekemiä tai kirjoittaa omiasi koskematta riviäkään Omarchyn lähdekoodia.

Niitä on kahta lajia:

- **Sisäänrakennetut laajennukset** tulevat Omarchyn mukana ja sijaitsevat kansiossa `$OMARCHY_PATH/shell/plugins/`. Niiden kaikkien tunnisteet alkavat etuliitteellä `omarchy.`, kuten `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. Tämä etuliite on varattu, joten kenenkään muun laajennus ei voi sitä vaatia.
- **Kolmannen osapuolen laajennukset** ovat mitä tahansa itse lisäämiäsi, omia kokeilujasi tai jotain verkosta löytämääsi. Ne sijaitsevat kansiossa `~/.config/omarchy/plugins/`, ja ne saavat shellistä rajoitetumman näkymän kuin sisäänrakennetut laajennukset.

## Mitä sinulla on käytössä

```
omarchy plugin list
```

Se tulostaa jokaisen laajennuksen tunnisteen, tiedon siitä, onko se käytössä, onko se sisäänrakennettu vai kolmannen osapuolen laajennus, sen tyypit ja sen näyttönimen. Lisää `--json`, jos syötät tulosteen jollekin muulle.

## Niiden ottaminen käyttöön ja poistaminen käytöstä

Käytä Omarchy-valikon (`Super + Space`) kohtaa _Setup > Plugins_, jossa ovat Enable, Disable, Add, Clone ja Remove, joista jokaisella on valitsin, joka tarjoaa vain kyseiseen toimintoon sopivat laajennukset. Tai päätteestä:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Itse palkki on laajennus, jolla ei ole pois päältä -tilaa. Palkkeja on aina täsmälleen yksi, joten korvaat sen ottamalla käyttöön toisen. Missä pienoisohjelmat palkissa sijaitsevat, käsitellään kohdassa [yläpalkki](09-the-top-bar.md).

## Sellaisen laajennuksen lisääminen, jonka joku muu on tehnyt

Aloita osoitteesta [plugins.omarchy.org](https://plugins.omarchy.org), Omarchy-shell-laajennusten markkinapaikasta. Kolmannen osapuolen laajennus on pelkkä git-tietovarasto, jonka juuressa on `manifest.json`, joten lisäät sellaisen sen URL-osoitteella kohdasta _Setup > Plugins > Add_ tai päätteestä:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Ennen kuin se tekee mitään, se näyttää sinulle URL-osoitteen ja pyytää sinua vahvistamaan. Ota tämä vakavasti: laajennus on hiekkalaatikon ulkopuolella toimivaa koodia, joka suoritetaan työpöytäsi sisällä ja jolla on pääsy kaikkeen, mihin käyttäjätilisi pääsee. Omarchy pitää todennuspalvelunsa kolmannen osapuolen laajennusten ulottumattomissa, mutta se on ainoa muuri. Lisää vain tietovarastoja, joita olet valmis suorittamaan, ja lue ne ennen kuin otat ne käyttöön.

Laajennuksen lisääminen vain kopioi tiedostoja. Se lataa tietovaraston, tarkistaa, että se on kelvollinen laajennus, kieltäytyy, jos toinen laajennus jo vaatii samaa tunnistetta, ja siirtää sen kansioon `~/.config/omarchy/plugins/<id>/`. Se ei koskaan suorita mitään laajennuksesta, ei koskaan suorita asennuskoukkua eikä koskaan pyydä sudoa. Ilman valitsinta `--enable` se kysyy, haluatko sen käyttöön nyt, ja voit sanoa ei ja mennä lukemaan koodia ensin.

Kun haluat kertoa, mihin palkin pienoisohjelma sijoitetaan, anna sille sijoittelu: `--section tray`, `--index 2` tai `--before`/`--after` toisen pienoisohjelman mukaan. Se ottaa sen käyttöön juuri siinä kohdassa kysymättä.

### Päivittäminen

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilman tunnistetta se päivittää jokaisen gitistä lisäämäsi laajennuksen. Se näyttää sinulle eron ennen sen käyttöönottoa, kieltäytyy päivittämästä, jos sinulla on paikallisia muutoksia, joiden ohi se ei voi edetä nopealla eteenpäinkelauksella, ja palauttaa aiemman tilan, jos uusi versio ei läpäise vahvistusta.

### Poistaminen

```
omarchy plugin remove acme.weather
```

Poistaminen ottaa laajennuksen ensin pois käytöstä ja sitten poistaa sen, jos se tuli gitistä (tietovarasto on edelleen verkossa), tai poistaa sen linkityksen, jos se on symbolinen linkki. Käsin tehdystä laajennuskansiosta, jolla ei ole git-tietovarastoa, ei poisteta suoraan, vaan se siirretään aikaleimalla varustettuun varmuuskopioon laajennuskansion sisällä.

## Sisäänrakennetun laajennuksen kloonaaminen sen muokkaamiseksi

Tämä on lempiosani. Jos haluat muuttaa, miten sisäänrakennettu pienoisohjelma käyttäytyy, älä muokkaa tiedostoja kansiossa `$OMARCHY_PATH`. Ne kuuluvat pakettiin, ja seuraava päivitys korvaa ne. Kloonaa se sen sijaan:

```
omarchy plugin clone omarchy.clock
```

Se kopioi koko laajennuksen kansioon `~/.config/omarchy/plugins/dhh.clock` (sinun käyttäjätunnuksesi, ei minun), nimeää sen uudelleen nimellä "Oma kello", ottaa sen käyttöön ja vaihtaa shellin sisäänrakennetusta kopiostasi, säilyttäen olemassa olevan palkin pienoisohjelman sijainnin ja asetukset. Lisää `--edit` avataksesi uuden kansion `$EDITOR`-editorissasi heti; valikon _Setup > Plugins > Clone_ tekee tämän puolestasi.

Käyttäjätunnusetuliite pitää kloonisi tunnisteen omana, joten sen jakaminen ei törmää kenenkään muun tunnisteeseen. Kaikki, mikä viittasi tunnisteeseen `omarchy.clock`, reititetään klooniisi, joten mitään muuta ei tarvitse päivittää. Ja jos sotket sen, `omarchy plugin remove dhh.clock` palauttaa sisäänrakennetun takaisin.

Tiedoston tallentaminen mihin tahansa kansion `~/.config/omarchy/plugins/` alle lataa laajennuksen uudelleen automaattisesti, joten voit jättää editorin auki ja katsella, miten muutoksesi tulevat näkyviin.

## Oman laajennuksen kirjoittaminen

Laajennus on kansio, jossa on `manifest.json` ja jonkin verran QML:ää, kieltä, jolla Quickshell-käyttöliittymät kirjoitetaan. Manifesti määrittelee `schemaVersion: 1`, tunnisteen `id`, kentät `name` ja `version`, yhden tai useamman tyypin `kinds` ja objektin `entryPoints`, joka osoittaa kullekin tyypille tarkoitettuun QML-tiedostoon:

| Tyyppi | Mikä se on |
|------|------------|
| `bar-widget` | Komponentti, jonka aktiivinen palkki voi sijoittaa osioon |
| `panel` | Pysyvä tai esiin kutsuttava kelluva ikkuna |
| `overlay` | Koko näytön peittävä näkymä |
| `menu` | Esiin kutsuttava valikkopinta |
| `service` | Taustalla toimiva singleton ilman käyttöliittymää |
| `bar` | Koko palkki, joka korvaa sisäänrakennetun |

Laajennus voi määritellä useita tyyppejä kerralla: media-laajennus on sekä `service` että `bar-widget`. Palkin pienoisohjelmat saavat ylimääräisen `barWidget`-lohkon, jossa on näyttönimi, luokka, valinnainen `defaultSection` ja `allowMultiple`, joka kertoo, onko järkeä pitää palkissa useampi kuin yksi sellainen. Useimmat pienoisohjelmat asettavat sen arvoon `false`; välit ja ilmaisimet asettavat sen arvoon `true`.

Ennen kuin julkaiset mitään, tarkista se:

```
omarchy plugin validate ./my-plugin
```

Se suorittaa samat tarkistukset kuin shell latausaikana: skeeman version, pakolliset kentät, tunnisteen, joka ei ole varattu, aloituspisteet, jotka ovat turvallisia suhteellisia polkuja ja jotka ovat todella olemassa, aloituspisteen jokaiselle väittämällesi tyypille sekä sen, ettei kansion sisällä ole missään symbolisia linkkejä.

Laajennuskehitystä varten katso [shell-viite](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [ensimmäisen osapuolen laajennusluettelo](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mitä kolmannen osapuolen laajennukset voivat ja eivät voi tehdä

- Kolmannen osapuolen laajennus saa käyttöliittymän, joka on rajattu sen omaan palveluun ja elinkaareen, ilman suoraa pääsyä todennuspalveluihin. Visuaaliset laajennukset jakavat silti shellin QML-näkymän, ja kaikki laajennuskoodi toimii kaikella sillä, mihin käyttäjätilisi pääsee.
- Sisäänrakennetun laajennuksen klooni säilyttää vain ne määritys- ja käyttöliittymäkutsut, joita sen alkuperäinen versio tarvitsi.
- Korvaava palkki voi näyttää asennettuja pienoisohjelmia, mutta kolmannen osapuolen pienoisohjelmalla, joka on riippuvainen omasta taustapalvelustaan, voi olla siellä rajoitettu toiminnallisuus, koska palkki ei saa pyytää toisen laajennuksen elävää palvelua. Vaihda takaisin sisäänrakennettuun laajennukseen `omarchy.bar`, jos tällainen pienoisohjelma tarvitsee kumppanipalveluaan.

### Miten käyttöönoton tila tallennetaan

Käyttöönoton tila sijaitsee tiedostossa `~/.config/omarchy/shell.json`. Kolmannen osapuolen laajennus on käytössä täsmälleen silloin, kun sen tunniste esiintyy jossakin kohtaa kyseistä tiedostoa: palkin asettelumerkintänä, merkintänä kohdassa `plugins[]` tai kohdassa `bar.id`. Sisäänrakennetut laajennukset, jotka eivät ole palkin pienoisohjelmia, ovat päinvastoin: ne ovat oletuksena käytössä ja poistuvat käytöstä vain, kun ne on lueteltu kohdassa `disabledPlugins[]`.

## Omasi jakaminen maailmalle

Kun olet tehnyt jotain, josta pidät, laita se julkiseen git-tietovarastoon. Siinä on koko jakelumekanismi: kuka tahansa voi sitten suorittaa komennon `omarchy plugin add` URL-osoitettasi vasten ja saada sen toimimaan sekunneissa.

Jotta ihmiset todella löytäisivät sen, listaa se osoitteessa [plugins.omarchy.org](https://plugins.omarchy.org). Se on myös ensimmäinen paikka, josta kannattaa katsoa, kun pohdit, onko joku jo rakentanut pienoisohjelman, jonka olet aikeissa kirjoittaa. Selaa sitä ennen kuin aloitat!
