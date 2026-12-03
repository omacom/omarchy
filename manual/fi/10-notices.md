# Ilmoitukset

Ilmoitukset ilmestyvät tarkennetun näytön oikeaan yläkulmaan. Pikanäppäinilmoituksilla pääset myös nopeasti käsiksi päivämäärään ja aikaan, akun tilaan sekä tämänhetkiseen säähän.

## Ilmoitukset

Saman sovelluksen tai sivuston ilmoitukset pinoutuvat pakaksi, joten vilkaskaan Slack-kanava ei työnnä koontivirhettäsi pois näytöltä. Vie hiiri pakan päälle, niin se levittäytyy auki; mikään uusi ei liu'u osoittimesi alle kesken lukemisen. Napsauta korttia hypätäksesi sinne, mistä se tuli; hylkää se napsauttamalla hiiren oikealla tai keskimmäisellä painikkeella tai painamalla ✕-merkkiä.

Kortit tarjoavat sen, mitä ne kantavat: _Kopioi koodi_ vahvistuskoodeille (jotka pidetään poissa [leikepöydän historiasta](08-unified-clipboard-history.md) ja tyhjennetään minuutin kuluttua) sekä kaikki sovelluksen tarjoamat painikkeet. Ilmoituksen tekstissä olevat linkit avautuvat napsautettaessa.

`Super + ,` hylkää uusimman ilmoituksen tai avaa sen, mihin se osoittaa, kun se tarjoaa sellaisen, `Super + Alt + ,` hylkää vain viimeisimmän, `Super + Shift + ,` hylkää ne kaikki ja `Super + Shift + Alt + ,` avaa historian. Kun haluat käyttää niitä ilman hiirtä, paina `Super + Ctrl + ,`. Uusin ilmoitus on valittuna ja sen painikkeet on numeroitu: paina numeroa käyttääksesi jotakin niistä, `Enter` napsauttaaksesi ilmoitusta, `↑` ja `↓` liikkuaksesi ilmoitusten välillä, `Delete` hylätäksesi yhden ja `Esc` palauttaaksesi näppäimistön. Se päästää myös itsestään irti muutaman käyttämättömän sekunnin jälkeen.

Ilmoitusten hiljentäminen pidättelee niitä, paitsi Omarchyn omia vahvistuksia, hätähälytyksiä ja vahvistuskoodeja, joita pyysit hetki sitten. Tuo viimeisimmät takaisin näytölle, pidäteltiin niitä tai ei, näppäimillä `Super + Shift + Alt + ,`. Historia säilytetään päivän ajan.

## Pikanäppäinilmoitukset

### Päivämäärä ja aika

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Sää

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Sijainti tunnistetaan IP-osoitteesi perusteella, mikä on yleensä tarpeeksi lähellä, muttei aina. Voit kiinnittää sen komennolla `omarchy weather location --set Malibu`, tai olla sen suhteen tarkka lisäämällä koordinaatit: `omarchy weather location --set Malibu 34.0259,-118.7798`. Aja pelkkä `omarchy weather location` nähdäksesi, missä se luulee sinun olevan, ja `--clear` palataksesi automaattiseen tunnistukseen.

Yksiköt seuraavat kiinnitetyn paikan maata, kun sellainen on tallennettu, ja hakuehdotuksen valitseminen tallentaa sen maan puolestasi. Anna CLI:stä kaksikirjaiminen koodi: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` pitää Melbournen °C:ssa `en_US`-istunnossa myös silloin, kun wttr.in ei ole käytettävissä. Ilman tallennettua maata yksiköt seuraavat wttr.in:n ilmoittamaa maata ja sen jälkeen istunnon alueasetusta.

### Akku

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
