# Kuoren laajennukset

Lähes kaikki, mitä näet Omarchy-työpöydällä, on laajennus: yläpalkki ja jokainen sen pienoisohjelma, siitä avautuvat paneelit, koko näytön peittokuvat, kuten emoji-valitsin ja leikepöydän hallinta, itse Omarchy-valikko, lukitusnäyttö sekä taustapalvelut, jotka tarkkailevat akkuasi ja lämmittävät näyttösi sävyä yöllä. Ne kaikki toimivat yhdessä pitkäikäisessä ohjelmassa nimeltä `omarchy-shell`, joka on rakennettu Quickshellin päälle.

Sillä on merkitystä sinulle, koska sen ansiosta voit kytkeä työpöydän osia pois päältä, vaihtaa ne toisiin, lisätä muiden tekemiä tai kirjoittaa omiasi koskematta riviäkään Omarchyn lähdekoodia.

Niitä on kahta lajia:

- **Sisäänrakennetut laajennukset** toimitetaan Omarchyn mukana, ja ne sijaitsevat kansiossa `$OMARCHY_PATH/shell/plugins/`. Niiden tunnukset alkavat kaikki merkkijonolla `omarchy.`, kuten `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. Etuliite on varattu, joten kenenkään muun laajennus ei voi ottaa sitä käyttöön.
- **Kolmannen osapuolen laajennukset** ovat mitä tahansa itse lisäämääsi, omia kokeilujasi tai jotain verkosta löytämääsi. Ne sijaitsevat kansiossa `~/.config/omarchy/plugins/`, ja ne saavat kuoresta rajoitetumman näkymän kuin sisäänrakennetut laajennukset.

## Mitä sinulla on asennettuna

```
omarchy plugin list
```

Tämä tulostaa jokaisen laajennuksen sekä sen tunnuksen, tiedon siitä, onko se käytössä, onko se sisäänrakennettu vai kolmannen osapuolen laajennus, sen lajit ja sen näyttönimen. Lisää `--json`, jos syötät tulosteen jollekin muulle.

## Niiden kytkeminen päälle ja pois päältä

Käytä Omarchy-valikon kohtaa _Setup > Plugins_ (`Super + Space`), jossa ovat Enable, Disable, Add, Clone ja Remove, ja jokaisella niistä on valitsin, joka tarjoaa vain kyseisen toiminnon kannalta järkevät laajennukset. Tai käytä päätettä:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Itse palkki on laajennus, jolla ei ole pois päältä -tilaa. Palkkeja on aina täsmälleen yksi, joten korvaat sen ottamalla käyttöön toisen. Pienoisohjelmien sijoittelua palkissa käsitellään [yläpalkkia käsittelevässä luvussa](09-the-top-bar.md).

Omarchyn työpöydän valtuutuskehotteet (Polkit) tarvitsevat lukitusnäyttöä vahvistamaan, että lukitus on avattu. Jos poistat laajennuksen `omarchy.lock` käytöstä ilman toimivaa korvaajaa, työpöytä hylkää pyynnöt näyttämättä kehotetta, vaikka käyttäisit työpöytää parhaillaan. Suorita `omarchy plugin enable omarchy.lock` ja yritä toimintoa uudelleen. Tämä ei muuta sitä, miten `sudo` toimii päätteessä.

## Jonkun toisen tekemän laajennuksen lisääminen

Aloita osoitteesta [plugins.omarchy.org](https://plugins.omarchy.org), joka on Omarchy-kuorilaajennusten markkinapaikka. Kolmannen osapuolen laajennus on pelkkä git-tietovarasto, jonka juuressa on `manifest.json`, joten lisäät sellaisen sen URL-osoitteella kohdasta _Setup > Plugins > Add_ tai päätteestä:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Ennen kuin se tekee mitään, se näyttää sinulle URL-osoitteen ja pyytää vahvistusta. Ota se vakavasti: laajennus on hiekkalaatikon ulkopuolella toimivaa koodia, joka ajetaan työpöytäsi sisällä ja jolla on pääsy kaikkeen, mihin käyttäjätilisi pääsee. Omarchy pitää todennuspalvelunsa kolmannen osapuolen laajennusten ulottumattomissa, mutta se on ainoa muuri. Lisää vain tietovarastoja, joita olet valmis ajamaan, ja lue ne ennen kuin otat ne käyttöön.

Laajennuksen lisääminen vain kopioi tiedostoja. Se lataa tietovaraston, tarkistaa, että se on kelvollinen laajennus, kieltäytyy, jos toinen laajennus jo käyttää samaa tunnusta, ja siirtää sen kansioon `~/.config/omarchy/plugins/<id>/`. Se ei koskaan aja mitään laajennuksesta, ei koskaan suorita asennuskoukkua eikä koskaan pyydä sudo-oikeuksia. Ilman valitsinta `--enable` se kysyy, haluatko ottaa sen käyttöön heti, ja voit kieltäytyä ja mennä lukemaan koodin ensin.

Kun haluat määrittää, mihin palkin pienoisohjelma sijoitetaan, anna sille sijoittelu: `--section tray`, `--index 2` tai `--before`/`--after` toisen pienoisohjelman mukaan. Tämä ottaa sen käyttöön suoraan siinä kohdassa kysymättä.

### Päivittäminen

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilman tunnusta se päivittää kaikki gitistä lisäämäsi laajennukset. Se näyttää sinulle erot ennen niiden käyttöönottoa ja kieltäytyy päivityksistä, jotka korvaisivat paikallisia muokkauksia tai ohitettuja tiedostoja. Se vahvistaa päivityksen yhdessä säilytettyjen paikallisten muokkausten kanssa ennen asennetun kopion muuttamista. Jos vahvistus epäonnistuu, asennettu versio ja paikalliset muokkaukset pysyvät ennallaan.

### Poistaminen

```
omarchy plugin remove acme.weather
```

Poistaminen poistaa laajennuksen ensin käytöstä ja poistaa sen sitten, jos se tuli gitistä (tietovarasto on edelleen verkossa), tai poistaa sen linkityksen, jos kyseessä on symbolinen linkki. Käsin tehty laajennuskansio, jolla ei ole git-tietovarastoa, siirretään laajennushakemiston sisällä olevaan aikaleimalla varustettuun varmuuskopioon sen sijaan, että se poistettaisiin suoraan.

## Sisäänrakennetun laajennuksen kloonaaminen sen muokkaamista varten

Tämä on lempiosani. Jos haluat muuttaa sisäänrakennetun pienoisohjelman toimintaa, älä muokkaa tiedostoja kansion `$OMARCHY_PATH` alla. Ne kuuluvat pakettiin, ja seuraava päivitys korvaa ne. Kloonaa se sen sijaan:

```
omarchy plugin clone omarchy.clock
```

Tämä kopioi koko laajennuksen kansioon `~/.config/omarchy/plugins/dhh.clock` (sinun käyttäjänimesi, ei minun), nimeää sen uudelleen nimellä "My Clock", ottaa sen käyttöön ja vaihtaa kuoren sisäänrakennetusta laajennuksesta kopioosi säilyttäen olemassa olevan palkin pienoisohjelman sijainnin ja asetukset. Lisää `--edit`, jos haluat avata uuden hakemiston `$EDITOR`-editorissasi heti, minkä valikon kohta _Setup > Plugins > Clone_ tekee puolestasi.

Käyttäjänimen etuliite pitää kloonisi tunnuksen omana, joten sen jakaminen ei törmää kenenkään muun klooniin. Kaikki, mikä viittasi tunnukseen `omarchy.clock`, reititetään klooniisi, joten mitään muuta ei tarvitse päivittää. Ja jos sotket sen, `omarchy plugin remove dhh.clock` palauttaa sisäänrakennetun laajennuksen.

Tiedoston tallentaminen mihin tahansa kansion `~/.config/omarchy/plugins/` alle lataa laajennuksen uudelleen automaattisesti, joten voit pitää editorin auki ja seurata, miten muutoksesi tulevat näkyviin.

## Oman laajennuksen kirjoittaminen

Laajennus on hakemisto, jossa on `manifest.json` ja jonkin verran QML-koodia, kieltä, jolla Quickshell-käyttöliittymät kirjoitetaan. Luettelo määrittää `schemaVersion: 1`, tunnuksen `id`, kentät `name` ja `version`, yhden tai useamman arvon kohtaan `kinds` sekä objektin `entryPoints`, joka osoittaa kunkin lajin QML-tiedostoon:

| Laji | Mitä se on |
|------|------------|
| `bar-widget` | Komponentti, jonka aktiivinen palkki voi sijoittaa osioon |
| `panel` | Pysyvä tai esiin kutsuttava kelluva ikkuna |
| `overlay` | Koko näytön peittokuva |
| `menu` | Esiin kutsuttava valikkopinta |
| `service` | Päätön singleton ilman käyttöliittymää |
| `bar` | Koko palkki, joka korvaa sisäänrakennetun palkin |

Laajennus voi määrittää useita lajeja kerralla: medialajennus on sekä `service` että `bar-widget`. Palkin pienoisohjelmat saavat lisäksi lohkon `barWidget`, jossa on näyttönimi, luokka, valinnainen `defaultSection` ja `allowMultiple`, joka kertoo, onko palkissa järkevää olla useampi kuin yksi sellainen. Useimmat pienoisohjelmat asettavat sen arvoon `false`; välikappaleet ja ilmaisimet asettavat sen arvoon `true`.

Ennen kuin julkaiset mitään, tarkista se:

```
omarchy plugin validate ./my-plugin
```

Tämä suorittaa samat tarkistukset, jotka kuori tekee lataushetkellä: skeeman version, pakolliset kentät, tunnuksen, joka ei ole varattu, aloituspisteet, jotka ovat turvallisia suhteellisia polkuja ja todella olemassa, aloituspisteen jokaiselle ilmoittamallesi lajille, eikä kansion sisällä ole missään symbolisia linkkejä.

Laajennuskehitystä varten katso [kuoren viiteopas](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [virallisten laajennusten luettelo](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mitä kolmannen osapuolen laajennukset voivat ja eivät voi tehdä

- Kolmannen osapuolen laajennus saa käyttöliittymän, joka on rajattu sen omaan palveluun ja elinkaareen, ilman suoraa pääsyä todennuspalveluihin. Visuaaliset laajennukset jakavat silti kuoren QML-näkymän, ja kaikki laajennuskoodi ajetaan kaikella sillä, mihin käyttäjätilisi pääsee.
- Sisäänrakennetun laajennuksen klooni säilyttää vain ne määritys- ja käyttöliittymäkutsut, joita sen alkuperäinen versio tarvitsi.
- Korvaava palkki voi näyttää asennettuja pienoisohjelmia, mutta kolmannen osapuolen pienoisohjelma, joka on riippuvainen omasta taustapalvelustaan, voi toimia siellä rajoitetusti, koska palkki ei saa pyytää toisen laajennuksen elävää palvelua. Vaihda takaisin sisäänrakennettuun laajennukseen `omarchy.bar`, jos tällainen pienoisohjelma tarvitsee kumppanipalveluaan.

### Miten käyttöönottotila tallennetaan

Käyttöönottotila sijaitsee tiedostossa `~/.config/omarchy/shell.json`. Kolmannen osapuolen laajennus on käytössä täsmälleen silloin, kun sen tunnus esiintyy jossain kyseisessä tiedostossa: palkin asettelun merkintänä, merkintänä kohdassa `plugins[]` tai arvona `bar.id`. Sisäänrakennetut laajennukset, jotka eivät ole palkin pienoisohjelmia, toimivat päinvastoin: ne ovat oletuksena päällä ja kytkeytyvät pois vain, kun ne luetellaan kohdassa `disabledPlugins[]`.

## Oman laajennuksesi jakaminen maailmalle

Kun olet tehnyt jotain, josta pidät, sijoita se julkiseen git-tietovarastoon. Siinä on koko jakelumekanismi: kuka tahansa voi sen jälkeen suorittaa komennon `omarchy plugin add` URL-osoitteellasi ja saada sen toimimaan sekunneissa.

Jotta ihmiset todella löytävät sen, listaa se osoitteessa [plugins.omarchy.org](https://plugins.omarchy.org). Se on myös ensimmäinen paikka, josta kannattaa katsoa, kun mietit, onko joku jo rakentanut pienoisohjelman, jota olet aikeissa kirjoittaa. Selaa sitä ennen kuin aloitat!
