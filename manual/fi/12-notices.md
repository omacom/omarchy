# Ilmoitukset ja tiedotteet

Sovellusten ja Omarchyn itsensä ilmoitukset ilmestyvät tarkennetun näytön oikeaan yläkulmaan. Tiedotteet ovat ilmoituksia, jotka kutsut esiin pikanäppäimellä: päivämäärä ja kellonaika, akun tila ja senhetkinen sää.

## Ilmoitukset

Saman sovelluksen tai sivuston ilmoitukset pinoutuvat pakaksi, joten puhelias Slack-kanava ei työnnä koontivirhettäsi pois näytöltä. Levittele pakka auki viemällä osoitin sen päälle; mikään uusi ei liu'u osoittimesi alle lukiessasi. Napsauta korttia hypätäksesi sinne, mistä se tuli. Hylkää se napsauttamalla hiiren oikealla tai keskimmäisellä painikkeella tai painamalla ✕.

Kortit tarjoavat sen, mitä ne kantavat: _Kopioi koodi_ vahvistuskoodeille (pidetään poissa [leikepöydän historiasta](11-unified-clipboard-history.md) ja tyhjennetään minuutin kuluttua) sekä kaikki sovelluksen tarjoamat painikkeet. Ilmoituksen tekstissä olevat linkit avautuvat napsautettaessa.

### Ilmoitusten pikanäppäimet

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + ,` | Hylkää uusin ilmoitus tai avaa se, mihin se osoittaa, kun se tarjoaa sen mahdollisuuden |
| `Super + Alt + ,` | Hylkää vain viimeinen |
| `Super + Shift + ,` | Hylkää ne kaikki |
| `Super + Shift + Alt + ,` | Avaa historia |
| `Super + Ctrl + ,` | Ohjaa ilmoituksia näppäimistöllä |
| `Super + Ctrl + Alt + ,` | Hiljennä ilmoitukset tai lopeta niiden hiljentäminen |

`Super + Ctrl + ,` antaa sinun käyttää ilmoituksia ilman hiirtä. Uusin ilmoitus on valittuna ja sen painikkeet on numeroitu: paina numeroa käyttääksesi jotakin niistä, `Return` napsauttaaksesi ilmoitusta, `↑` ja `↓` siirtyäksesi ilmoitusten välillä, `Delete` hylätäksesi yhden ja `Esc` antaaksesi näppäimistön takaisin. Se myös päästää irti itsestään muutaman käyttämättömän sekunnin jälkeen.

### Ilmoitusten hiljentäminen

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset (älä häiritse). Mikään ei ponnahda esiin sen ollessa päällä, ja yliviivattu kellokuvake istuu yläpalkissa muistuttamassa, miksi työpöytä on hiljentynyt. Se löytyy myös Omarchy-valikon kohdasta _Trigger > Toggle_ muiden [kytkinten](16-toggles-idle-screensaver.md) kanssa.

Kolmenlaiset viestit pääsevät silti läpi: Omarchyn omat vahvistukset jostakin, mitä juuri teit ("Teema vaihdettu", "Kuvakaappaus tallennettu"), komentoriviltä lähetetyt kriittiset hälytykset ja vahvistuskoodit. Keskustelusovellukset, jotka merkitsevät kaiken kriittiseksi pakottaakseen itsensä eteesi, eivät kelpaa.

Ilmoituksia pidätellään samalla tavalla, kun ikkuna on koko näytön tilassa kyseisellä näytöllä, joten peli tai video ei keskeydy.

Mitään ei kuitenkaan menetetä. Tuot muutaman viimeisen takaisin näytölle, pidäteltiin niitä tai ei, näppäimillä `Super + Shift + Alt + ,`. Historiaa säilytetään päivän ajan.

## Pikanäppäintiedotteet

### Päivämäärä ja aika

`Super + Ctrl + Alt + T`

![Tiedote, jossa näkyvät päivä, kellonaika, päivämäärä ja viikon numero](images/notice-datetime.webp)

### Sää

`Super + Ctrl + Alt + W`

![Säätiedote, jossa näkyvät senhetkinen lämpötila, tuuli, kosteus ja kolmen päivän ennuste](images/notice-weather.webp)

Sijainti tunnistetaan IP-osoitteestasi, mikä on yleensä tarpeeksi lähellä, mutta ei aina. Voit tarkentaa sen komennolla `omarchy weather location --set Malibu` tai olla tarkka lisäämällä koordinaatit: `omarchy weather location --set Malibu 34.0259,-118.7798`. Suorita `omarchy weather location` sellaisenaan nähdäksesi, missä se luulee sinun olevan, ja `--clear` palataksesi automaattiseen tunnistukseen.

Yksiköt (°C tai °F) noudattavat kiinnitetyn paikan maata, kun sellainen on tallennettu, ja hakuehdotuksen valitseminen tallentaa sen maan puolestasi. Päätteestä anna kaksikirjaiminen maakoodi: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` pitää Melbournen °C:ssa silloinkin, kun järjestelmäsi kieli on Yhdysvaltain englanti. Ilman tallennettua maata yksiköt noudattavat maata, jonka sääpalvelu ilmoittaa, ja sen jälkeen järjestelmäsi kieltä ja muotoja.

### Akku

`Super + Ctrl + Alt + B`

![Tiedote, jossa näkyvät akun prosenttiosuus, aika täyteen lataukseen ja virrankulutus](images/notice-battery.webp)
