# Shell-laajennukset

Lähes kaikki, mitä näet Omarchy-työpöydällä, on laajennus: yläpalkki ja jokainen sen pienoisohjelma, siitä avautuvat paneelit, koko näytön peittävät näkymät kuten emoji-valitsin ja leikepöydän hallinta, itse Omarchy-valikko, lukitusnäyttö sekä taustapalvelut, jotka tarkkailevat akkuasi ja lämmittävät näyttöäsi yöllä. Ne kaikki toimivat yhden pitkään käynnissä olevan ohjelman, Quickshelliin rakennetun `omarchy-shell`-ohjelman, sisällä.

Se on sinulle tärkeää, koska voit siksi kytkeä työpöydän osia pois päältä, vaihtaa ne toisiin, lisätä muiden tekemiä osia tai kirjoittaa omiasi koskematta riviäkään Omarchyn lähdekoodia.

Niitä on kahta lajia:

- **Sisäänrakennetut laajennukset** toimitetaan Omarchyn mukana ja sijaitsevat kohteessa `$OMARCHY_PATH/shell/plugins/`. Niiden kaikkien tunnisteet alkavat `omarchy.`, kuten `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. Etuliite on varattu, joten kukaan muu ei voi ottaa sitä laajennukselleen.
- **Kolmannen osapuolen laajennukset** ovat kaikkea, mitä lisäät itse: omia kokeilujasi tai jotain verkosta löytämääsi. Ne sijaitsevat kohteessa `~/.config/omarchy/plugins/` ja saavat rajoitetumman näkymän shelliin kuin sisäänrakennetut laajennukset.

## Mitä sinulla on käytössä

```
omarchy plugin list
```

Se tulostaa jokaisen laajennuksen sekä sen tunnisteen, onko se käytössä, onko se sisäänrakennettu vai kolmannen osapuolen laajennus, sen lajit ja sen näyttönimen. Lisää `--json`, jos syötät tulosteen jollekin muulle.

## Niiden kytkeminen päälle ja pois

Käytä Omarchy-valikon kohdetta _Asetukset > Laajennukset_ (`Super + Space`), jossa ovat Ota käyttöön, Poista käytöstä, Lisää, Kloonaa ja Poista sekä kullekin valitsin, joka tarjoaa vain kyseiselle toiminnolle järkevät laajennukset. Tai päätteestä:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Itse palkki on laajennus, jolla ei ole pois päältä -tilaa. Palkkeja on aina täsmälleen yksi, joten korvaat sen ottamalla toisen käyttöön. Pienoisohjelmien sijainti palkissa on käsitelty kohdassa [yläpalkki](09-the-top-bar.md).

Omarchyn työpöydän valtuutuskehotteet (Polkit) tarvitsevat lukitusnäytön vahvistamaan, että lukitus on avattu. Jos poistat `omarchy.lock`-laajennuksen käytöstä ilman toimivaa korvaajaa, työpöytä hylkää pyynnöt näyttämättä kehotetta, vaikka käyttäisit työpöytää parhaillaan. Suorita `omarchy plugin enable omarchy.lock` ja yritä toimintoa uudelleen. Tämä ei muuta sitä, miten `sudo` toimii päätteessä.

## Jonkun muun tekemän laajennuksen lisääminen

Aloita osoitteesta [plugins.omarchy.org](https://plugins.omarchy.org), Omarchy-shell-laajennusten kauppapaikasta. Kolmannen osapuolen laajennus on pelkkä git-repo, jonka juuressa on `manifest.json`, joten lisäät sen sen URL-osoitteella kohdasta _Asetukset > Laajennukset > Lisää_ tai päätteestä:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Ennen kuin se tekee mitään, se näyttää sinulle URL-osoitteen ja pyytää vahvistusta. Ota se vakavasti: laajennus on hiekkalaatikon ulkopuolella toimivaa koodia työpöytäsi sisällä, ja se pääsee kaikkeen, mihin käyttäjätilisikin pääsee. Omarchy pitää todennuspalvelunsa kolmannen osapuolen laajennusten ulottumattomissa, mutta se on ainoa muuri. Lisää vain repoja, joita olet valmis suorittamaan, ja lue ne ennen niiden käyttöönottoa.

Laajennuksen lisääminen vain kopioi tiedostoja. Se lataa repon, tarkistaa, että se on kelvollinen laajennus, kieltäytyy, jos toinen laajennus käyttää jo samaa tunnistetta, ja siirtää sen kohteeseen `~/.config/omarchy/plugins/<id>/`. Se ei koskaan suorita mitään laajennuksesta, ei koskaan suorita asennuskoukkua eikä koskaan pyydä sudoa. Ilman `--enable`-valitsinta se kysyy, haluatko sen käyttöön nyt, ja voit sanoa ei ja mennä lukemaan koodin ensin.

Jos haluat kertoa, mihin palkin pienoisohjelma sijoitetaan, anna sille sijoitus: `--section tray`, `--index 2` tai `--before`/`--after` toisen pienoisohjelman mukaan. Se ottaa sen käyttöön juuri siinä eikä kysy.

### Päivittäminen

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilman tunnistetta se päivittää jokaisen gitistä lisäämäsi laajennuksen. Se näyttää sinulle eron ennen sen käyttöönottoa, kieltäytyy päivittämästä, jos sinulla on paikallisia muutoksia, joiden ohi se ei voi edetä pikakelauksella, ja peruu päivityksen, jos uusi versio ei läpäise validoinnissa.

### Poistaminen

```
omarchy plugin remove acme.weather
```

Poistaminen poistaa laajennuksen ensin käytöstä ja sitten poistaa sen, jos se tuli gitistä (repo on edelleen verkossa), tai irrottaa sen linkityksen, jos se on symlinkki. Käsin tehty laajennuskansio, jossa ei ole git-repoa, siirretään laajennushakemiston sisällä olevaan aikaleimalla nimettyyn varmuuskopioon sen sijaan, että se poistettaisiin suoraan.

## Sisäänrakennetun kloonaaminen sen muokkaamista varten

Tämä on lempiosani. Jos haluat muuttaa sisäänrakennetun pienoisohjelman toimintaa, älä muokkaa kohteen `$OMARCHY_PATH` alla olevia tiedostoja. Ne kuuluvat paketille, ja seuraava päivitys korvaa ne. Kloonaa se sen sijaan:

```
omarchy plugin clone omarchy.clock
```

Se kopioi koko laajennuksen kohteeseen `~/.config/omarchy/plugins/dhh.clock` (sinun käyttäjätunnuksesi, ei minun), nimeää sen uudelleen muotoon "My Clock", ottaa sen käyttöön ja vaihtaa shellin sisäänrakennetusta kopiostasi, säilyttäen olemassa olevan palkin pienoisohjelman sijainnin ja asetukset. Lisää `--edit`, jos haluat avata uuden hakemiston heti `$EDITOR`-editorissasi, mitä valikon _Asetukset > Laajennukset > Kloonaa_ tekee puolestasi.

Käyttäjätunnusetuliite pitää kloonisi tunnisteen omana, joten sen jakaminen ei törmää kenenkään muun kanssa. Kaikki, mikä viittasi tunnisteeseen `omarchy.clock`, ohjataan klooniisi, joten mitään muuta ei tarvitse päivittää. Ja jos sotket sen, `omarchy plugin remove dhh.clock` palauttaa sisäänrakennetun.

Tiedoston tallentaminen mihin tahansa kohteen `~/.config/omarchy/plugins/` alle lataa laajennuksen uudelleen automaattisesti, joten voit pitää editorin auki ja katsoa muutostesi tulevan voimaan.

## Oman laajennuksen kirjoittaminen

Laajennus on hakemisto, jossa on `manifest.json` ja jonkin verran QML:ää, kieltä, jolla Quickshell-rajapinnat kirjoitetaan. Manifesti ilmoittaa `schemaVersion: 1`, tunnisteen `id`, `name`, `version`, yhden tai useamman `kinds`-lajin sekä `entryPoints`-objektin, joka osoittaa kunkin lajin QML-tiedostoon:

| Laji | Mikä se on |
|------|------------|
| `bar-widget` | Komponentti, jonka aktiivinen palkki voi pudottaa osioon |
| `panel` | Pysyvä tai esiin kutsuttava kelluva ikkuna |
| `overlay` | Koko näytön peittävä näkymä |
| `menu` | Esiin kutsuttava valikkopinta |
| `service` | Ilman käyttöliittymää toimiva päätön singleton |
| `bar` | Koko palkki, joka korvaa sisäänrakennetun |

Laajennus voi ilmoittaa useita lajeja kerralla: media-laajennus on sekä `service` että `bar-widget`. Palkin pienoisohjelmat saavat ylimääräisen `barWidget`-lohkon, jossa on näyttönimi, kategoria, valinnainen `defaultSection` ja `allowMultiple`, joka kertoo, onko palkissa järkevää olla useampi kuin yksi sellainen. Useimmat pienoisohjelmat asettavat sen arvoon `false`; välikkeet ja ilmaisimet asettavat sen arvoon `true`.

Ennen kuin julkaiset mitään, tarkista se:

```
omarchy plugin validate ./my-plugin
```

Se suorittaa samat tarkistukset kuin shell lataushetkellä: skeeman version, vaaditut kentät, tunnisteen, joka ei ole varattu, aloituspisteet, jotka ovat turvallisia suhteellisia polkuja ja todella olemassa, aloituspisteen jokaiselle väittämällesi lajille sekä sen, ettei kansion sisällä ole missään symlinkkejä.

Laajennuskehitystä varten katso [shellin viiteopas](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [ensimmäisen osapuolen laajennusluettelo](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mitä kolmannen osapuolen laajennukset voivat ja eivät voi tehdä

- Kolmannen osapuolen laajennus saa rajapinnan, joka on rajattu sen omaan palveluun ja elinkaareen, ilman suoraa pääsyä todennuspalveluihin. Visuaaliset laajennukset jakavat silti shellin QML-näkymän, ja kaikki laajennuskoodi toimii kaikella sillä, mihin käyttäjätilisi pääsee.
- Sisäänrakennetun klooni säilyttää vain alkuperäisensä tarvitsemat määritys- ja käyttöliittymäkutsut.
- Korvaava palkki voi näyttää asennettuja pienoisohjelmia, mutta omaan taustapalveluunsa nojaavan kolmannen osapuolen pienoisohjelman toiminnallisuus voi olla siellä rajoittunutta, koska palkki ei saa pyytää toisen laajennuksen elävää palvelua. Vaihda takaisin sisäänrakennettuun `omarchy.bar`-palkkiin, jos tällainen pienoisohjelma tarvitsee kumppanipalveluaan.

### Miten käyttöönoton tila tallennetaan

Käyttöönoton tila sijaitsee kohteessa `~/.config/omarchy/shell.json`. Kolmannen osapuolen laajennus on käytössä täsmälleen silloin, kun sen tunniste esiintyy jossain kyseisessä tiedostossa: palkin asettelumerkintänä, merkintänä kohdassa `plugins[]` tai kohteena `bar.id`. Muut sisäänrakennetut laajennukset kuin palkin pienoisohjelmat toimivat päinvastoin: ne ovat oletuksena päällä ja kytkeytyvät pois vain, kun ne on lueteltu kohdassa `disabledPlugins[]`.

## Omasi jakaminen maailmalle

Kun olet tehnyt jotain, mistä pidät, laita se julkiseen git-repoon. Se on koko jakelumekanismi: kuka tahansa voi sitten suorittaa `omarchy plugin add` URL-osoitettasi vasten ja saada sen toimimaan sekunneissa.

Jotta ihmiset todella löytävät sen, listaa se osoitteessa [plugins.omarchy.org](https://plugins.omarchy.org). Se on myös ensimmäinen paikka, josta kannattaa katsoa, kun mietit, onko joku jo rakentanut pienoisohjelman, jota olet aikeissa kirjoittaa. Selaa sitä ennen kuin aloitat!
