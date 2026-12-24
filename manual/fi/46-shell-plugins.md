# Shell-laajennukset

Melkein kaikki, mitä näet Omarchy-työpöydällä, on laajennus: yläpalkki ja jokainen sen widgetti, siitä avautuvat paneelit, koko näytön peittävät näkymät kuten emoji-valitsin ja leikepöydän hallinta, itse Omarchy-valikko, lukitusnäyttö ja taustapalvelut, jotka tarkkailevat akkuasi ja lämmittävät näyttöäsi yöllä. Ne kaikki toimivat yhden pitkään käynnissä olevan ohjelman sisällä nimeltä `omarchy-shell`, joka on rakennettu Quickshellin päälle.

Tällä on sinulle merkitystä, koska sen ansiosta voit kytkeä työpöydän osia pois päältä, vaihtaa niitä, lisätä muiden tekemiä tai kirjoittaa omiasi koskematta riviäkään Omarchyn lähdekoodia.

Niitä on kahta lajia:

- **Sisäänrakennetut laajennukset** toimitetaan Omarchyn mukana ja ne sijaitsevat kansiossa `$OMARCHY_PATH/shell/plugins/`. Niiden tunnisteet alkavat kaikki etuliitteellä `omarchy.`, kuten `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. Tämä etuliite on varattu, joten kenenkään muun laajennus ei voi ottaa sitä käyttöön.
- **Kolmannen osapuolen laajennukset** ovat kaikkea, mitä lisäät itse, omia kokeilujasi tai jotain, minkä löysit verkosta. Ne sijaitsevat kansiossa `~/.config/omarchy/plugins/`, ja ne saavat sisäänrakennettuihin verrattuna rajoitetumman näkymän shelliin.

## Mitä sinulla on

```
omarchy plugin list
```

Se tulostaa jokaisen laajennuksen tunnisteineen, onko se käytössä, onko se sisäänrakennettu vai kolmannen osapuolen, sen lajit ja sen näyttönimen. Lisää `--json`, jos syötät sen jollekin muulle.

## Niiden kytkeminen päälle ja pois

Käytä Omarchy-valikon kohtaa _Asetukset > Laajennukset_ (`Super + Space`), jossa on Ota käyttöön, Poista käytöstä, Lisää, Kloonaa ja Poista, jokaisella valitsin, joka tarjoaa vain kyseiseen toimintoon sopivat laajennukset. Tai päätteestä:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Itse palkki on laajennus, jolla ei ole pois päältä -tilaa. Palkkeja on aina täsmälleen yksi, joten korvaat sen ottamalla käyttöön toisen. Widgettien sijainti palkissa käsitellään kohdassa [yläpalkki](09-the-top-bar.md).

## Jonkun muun tekemän laajennuksen lisääminen

Aloita osoitteesta [plugins.omarchy.org](https://plugins.omarchy.org), Omarchy shell -laajennusten kauppapaikasta. Kolmannen osapuolen laajennus on pelkkä git-repo, jonka juuressa on `manifest.json`, joten lisäät sellaisen sen URL-osoitteella kohdasta _Asetukset > Laajennukset > Lisää laajennus_ tai päätteestä:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Ennen kuin se tekee mitään, se näyttää sinulle URL-osoitteen ja pyytää sinua vahvistamaan. Ota se vakavasti: laajennus on hiekkalaatikoimatonta koodia, joka toimii työpöydälläsi ja pääsee kaikkeen, mihin käyttäjätilisi pääsee. Omarchy pitää todennuspalvelunsa kolmannen osapuolen laajennusten ulottumattomissa, mutta se on ainoa muuri. Lisää vain repoja, jotka olet valmis ajamaan, ja lue ne ennen kuin otat ne käyttöön.

Laajennuksen lisääminen vain kopioi tiedostoja. Se lataa repon, tarkistaa, että se on kelvollinen laajennus, kieltäytyy, jos toinen laajennus jo käyttää samaa tunnistetta, ja siirtää sen kansioon `~/.config/omarchy/plugins/<id>/`. Se ei koskaan aja mitään laajennuksesta, ei koskaan suorita asennuskoukkua eikä koskaan pyydä sudoa. Ilman `--enable`-valitsinta se kysyy, haluatko sen päälle nyt, ja voit sanoa ei ja mennä lukemaan koodin ensin.

Kerroaksesi, mihin palkin widgetti menee, anna sille sijoittelu: `--section tray`, `--index 2` tai `--before`/`--after` toisen widgetin mukaan. Se kytkee sen päälle suoraan siinä kohdassa kysymättä.

### Päivittäminen

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilman tunnistetta se päivittää jokaisen gitistä lisäämäsi laajennuksen. Se näyttää sinulle diffin ennen sen soveltamista, kieltäytyy päivittämästä, jos sinulla on paikallisia muutoksia, joiden ohi se ei voi pikakelata, ja peruu muutoksen, jos uusi versio ei läpäise validointia.

### Poistaminen

```
omarchy plugin remove acme.weather
```

Poistaminen poistaa laajennuksen ensin käytöstä ja poistaa sen sitten, jos se tuli gitistä (repo on edelleen verkossa), tai poistaa sen linkityksen, jos se on symbolinen linkki. Käsin tehty laajennuskansio ilman git-repoa siirretään aikaleimalla varustettuun varmuuskopioon laajennuskansion sisällä sen sijaan, että se poistettaisiin suoralta kädeltä.

## Sisäänrakennetun kloonaaminen sen muokkaamiseksi

Tämä on lempiosani. Jos haluat muuttaa sisäänrakennetun widgetin toimintaa, älä muokkaa tiedostoja kohteessa `$OMARCHY_PATH`. Ne kuuluvat pakettiin ja seuraava päivitys korvaa ne. Kloonaa se sen sijaan:

```
omarchy plugin clone omarchy.clock
```

Se kopioi koko laajennuksen kansioon `~/.config/omarchy/plugins/dhh.clock` (sinun käyttäjänimesi, ei minun), nimeää sen uudelleen nimelle "Oma kello", ottaa sen käyttöön ja vaihtaa shellin sisäänrakennetusta kopioosi, säilyttäen olemassa olevan palkin widgetin sijainnin ja asetukset. Lisää `--edit` avataksesi uuden kansion `$EDITOR`-editorissasi heti, minkä valikon _Asetukset > Laajennukset > Kloonaa laajennus_ tekee puolestasi.

Käyttäjänimietuliite pitää kloonisi tunnisteen omana, joten sen jakaminen ei törmää kenenkään muun tunnisteeseen. Kaikki, mikä viittasi tunnisteeseen `omarchy.clock`, reititetään klooniisi, joten mitään muuta ei tarvitse päivittää. Ja jos sotket sen, `omarchy plugin remove dhh.clock` palauttaa sisäänrakennetun.

Tiedoston tallentaminen mihin tahansa kansiossa `~/.config/omarchy/plugins/` lataa laajennuksen uudelleen automaattisesti, joten voit jättää editorin auki ja katsella, miten muutoksesi tulevat voimaan.

## Oman laajennuksen kirjoittaminen

Laajennus on kansio, jossa on `manifest.json` ja jonkin verran QML:ää, kieltä, jolla Quickshell-käyttöliittymät kirjoitetaan. Manifesti määrittelee `schemaVersion: 1`, tunnisteen `id`, `name`, `version`, yhden tai useamman `kinds`-lajin ja `entryPoints`-objektin, joka osoittaa kunkin lajin QML-tiedostoon:

| Laji | Mitä se on |
|------|------------|
| `bar-widget` | Komponentti, jonka aktiivinen palkki voi pudottaa osioon |
| `panel` | Pysyvä tai esiin kutsuttava kelluva ikkuna |
| `overlay` | Koko näytön peittävä näkymä |
| `menu` | Esiin kutsuttava valikkonäkymä |
| `service` | Päätön singleton ilman käyttöliittymää |
| `bar` | Koko palkki, joka korvaa sisäänrakennetun |

Laajennus voi määritellä useita lajeja kerralla: medialajennus on sekä `service` että `bar-widget`. Palkin widgetit saavat ylimääräisen `barWidget`-lohkon, jossa on näyttönimi, kategoria, valinnainen `defaultSection` ja `allowMultiple`, joka kertoo, onko järkevää pitää palkissa useampi kuin yksi. Useimmat widgetit asettavat sen arvoon `false`; välikappaleet ja indikaattorit asettavat sen arvoon `true`.

Ennen kuin julkaiset mitään, tarkista se:

```
omarchy plugin validate ./my-plugin
```

Se ajaa samat tarkistukset, jotka shell tekee lataushetkellä: skeeman version, pakolliset kentät, tunnisteen, joka ei ole varattu, aloituspisteet, jotka ovat turvallisia suhteellisia polkuja ja todella olemassa, aloituspisteen jokaiselle väittämällesi lajille, eikä symbolisia linkkejä missään kansion sisällä.

Laajennuskehitystä varten katso [shell-referenssi](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [ensimmäisen osapuolen laajennusluettelo](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mitä kolmannen osapuolen laajennukset voivat ja eivät voi tehdä

- Kolmannen osapuolen laajennus saa rajapinnan, joka on rajattu sen omaan palveluun ja elinkaareen, ilman suoraa pääsyä todennuspalveluihin. Visuaaliset laajennukset jakavat silti shellin QML-näkymän, ja kaikki laajennuskoodi toimii kaikella, mihin käyttäjätilisi pääsee.
- Sisäänrakennetun klooni säilyttää vain sen kokoonpanon ja käyttöliittymäkutsut, joita sen alkuperäinen tarvitsi.
- Korvaava palkki voi näyttää asennettuja widgettejä, mutta kolmannen osapuolen widgetillä, joka riippuu omasta taustapalvelustaan, voi olla siellä rajoitettu toiminnallisuus, koska palkki ei saa pyytää toisen laajennuksen elävää palvelua. Vaihda takaisin sisäänrakennettuun `omarchy.bar`-palkkiin, jos tällainen widgetti tarvitsee kumppanipalveluaan.

### Miten käytössäolotila tallennetaan

Käytössäolotila sijaitsee tiedostossa `~/.config/omarchy/shell.json`. Kolmannen osapuolen laajennus on käytössä täsmälleen silloin, kun sen tunniste esiintyy jossain kyseisessä tiedostossa: palkin asettelumerkintänä, merkintänä kohdassa `plugins[]` tai arvona `bar.id`. Muut kuin palkin widgetit olevat sisäänrakennetut laajennukset toimivat päinvastoin: ne ovat oletuksena päällä ja kytkeytyvät pois vain, kun ne luetellaan kohdassa `disabledPlugins[]`.

## Omasi jakaminen maailman kanssa

Kun olet tehnyt jotain, josta pidät, laita se julkiseen git-repoon. Se on koko jakelumekanismi: kuka tahansa voi sitten ajaa komennon `omarchy plugin add` URL-osoitteellasi ja saada sen toimimaan sekunneissa.

Jotta ihmiset todella löytävät sen, listaa se osoitteessa [plugins.omarchy.org](https://plugins.omarchy.org). Se on myös ensimmäinen paikka, josta kannattaa katsoa, kun pohdit, onko joku jo rakentanut widgetin, jota olet aikeissa kirjoittaa. Selaa sitä ennen kuin aloitat!
