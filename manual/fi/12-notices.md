# Ilmoitukset ja huomautukset

Sovellusten ja itse Omarchyn ilmoitukset ilmestyvät tarkennetun näytön oikeaan yläkulmaan, ellei teemasi sijoita niitä muualle. Huomautukset ovat ilmoituksia, jotka pyydät pikanäppäimellä: päivämäärän ja kellonajan, akun tilan ja nykyisen sään.

## Ilmoitukset

Saman sovelluksen tai sivuston ilmoitukset pinoutuvat pakaksi, joten vilkas Slack-kanava ei työnnä koontiversiosi virhettä pois näytöltä. Vie osoitin pakan päälle, niin se levittäytyy auki; mitään uutta ei liu’u osoittimesi alle, kun olet lukemassa. Napsauta korttia, niin siirryt sinne, mistä se tuli. Hylkää se napsauttamalla hiiren oikealla painikkeella, keskipainikkeella tai painamalla ✕.

Kortit tarjoavat sen, mitä ne sisältävät: vahvistuskoodeille _Kopioi koodi_ (jätetään pois [leikepöytähistoriasta](11-unified-clipboard-history.md) ja tyhjennetään minuutin kuluttua) sekä kaikki sovelluksen tarjoamat painikkeet. Ilmoituksen tekstissä olevat linkit avautuvat, kun niitä napsautetaan.

### Ilmoitusten pikanäppäimet

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + ,` | Hylkää uusin ilmoitus, tai avaa se, mihin se osoittaa, kun se tarjoaa sen |
| `Super + Alt + ,` | Hylkää vain viimeinen |
| `Super + Shift + ,` | Hylkää ne kaikki |
| `Super + Shift + Alt + ,` | Avaa historia |
| `Super + Ctrl + ,` | Hallitse ilmoituksia näppäimistöllä |
| `Super + Ctrl + Alt + ,` | Hiljennä ilmoitukset tai lopeta niiden hiljentäminen |

`Super + Ctrl + ,` antaa sinun käyttää ilmoituksia ilman hiirtä. Uusin ilmoitus on valittuna ja sen painikkeet on numeroitu: paina numeroa käyttääksesi painiketta, `Return` napsauttaaksesi ilmoitusta, `↑` ja `↓` siirtyäksesi ilmoitusten välillä, `Delete` hylätäksesi yhden ja `Esc` palauttaaksesi näppäimistön. Se myös päästää irti itsestään muutaman käyttämättömän sekunnin kuluttua.

### Ilmoitusten hiljentäminen

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset (älä häiritse). Mikään ei ponnahda esiin, kun se on päällä, ja yliviivattu kellokuvake yläpalkissa muistuttaa sinua siitä, miksi työpöytä on hiljentynyt. Se löytyy myös Omarchy-valikosta kohdasta _Laukaisin > Vaihtokytkin_ muiden [vaihtokytkinten](16-toggles-idle-screensaver.md) kanssa.

Kolmenlaiset viestit pääsevät silti läpi: Omarchyn omat vahvistukset juuri tekemästäsi asiasta ("Teema vaihdettu", "Kuvakaappaus tallennettu"), komentoriviltä lähetetyt kriittiset hälytykset ja vahvistuskoodit. Keskustelusovellukset, jotka merkitsevät kaiken kriittiseksi pakottaakseen itsensä eteesi, eivät kelpaa.

Ilmoitukset pidätetään samalla tavalla, kun ikkuna on koko näytön tilassa kyseisellä näytöllä, joten peliä tai videota ei keskeytetä.

Mitään ei kuitenkaan menetetä. Tuo muutama viimeisin takaisin näytölle, pidätettiin ne tai ei, näppäimillä `Super + Shift + Alt + ,`. Historia säilytetään vuorokauden ajan.

## Pikanäppäinhuomautukset

### Päivämäärä ja aika

`Super + Ctrl + Alt + T`

![Huomautus, jossa näkyvät päivä, kellonaika, päivämäärä ja viikon numero](images/notice-datetime.webp)

### Sää

`Super + Ctrl + Alt + W`

![Säähuomautus, jossa näkyvät nykyinen lämpötila, tuuli, kosteus ja kolmen päivän ennuste](images/notice-weather.webp)

Sijainti tunnistetaan IP-osoitteesi perusteella, mikä on yleensä riittävän lähellä, mutta ei aina. Voit tarkentaa sen komennolla `omarchy weather location --set Malibu` tai olla täsmällinen lisäämällä koordinaatit: `omarchy weather location --set Malibu 34.0259,-118.7798`. Aja `omarchy weather location` sellaisenaan nähdäksesi, missä se luulee sinun olevan, ja `--clear` palataksesi automaattiseen tunnistukseen.

Yksiköt (°C tai °F) noudattavat kiinnitetyn paikan maata, kun sellainen on tallennettu, ja hakuehdotuksen valitseminen tallentaa sen maan puolestasi. Päätteessä anna kaksikirjaiminen maakoodi: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` pitää Melbournen °C:ssa, vaikka järjestelmäsi kieli olisi Yhdysvaltain englanti. Ilman tallennettua maata yksiköt noudattavat maata, jonka sääpalvelu ilmoittaa, ja sen jälkeen järjestelmäsi kieltä ja muotoiluja.

### Akku

`Super + Ctrl + Alt + B`

![Huomautus, jossa näkyvät akun prosenttiosuus, aika täyteen lataukseen ja virrankulutus](images/notice-battery.webp)
