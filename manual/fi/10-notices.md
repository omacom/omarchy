# Ilmoitukset

Ilmoitukset saapuvat kohdistetun näytön oikeaan yläkulmaan. Pääset myös nopeasti käsiksi päivämäärään ja aikaan, akun tilaan ja nykyiseen säähän pikanäppäinilmoituksilla.

## Ilmoitukset

Saman sovelluksen tai sivuston ilmoitukset pinoutuvat pakaksi, joten puhelias Slack-kanava ei työnnä koontisi epäonnistumista pois näytöltä. Vie osoitin pakan päälle levittääksesi sen; mitään uutta ei liu'u osoittimesi alle, kun olet lukemassa. Napsauta korttia hypätäksesi sinne, mistä se tuli, hylkää se napsauttamalla hiiren oikealla tai keskipainikkeella tai painamalla ✕.

Kortit tarjoavat sen, mitä ne kantavat: _Kopioi koodi_ vahvistuskoodeille (jotka pidetään poissa [leikepöydän historiasta](08-unified-clipboard-history.md) ja tyhjennetään minuutin kuluttua) sekä kaikki sovelluksen tarjoamat painikkeet. Ilmoituksen tekstissä olevat linkit aukeavat napsautettaessa.

`Super + ,` hylkää uusimman ilmoituksen tai avaa sen, mihin se osoittaa, kun se tarjoaa sen, `Super + Alt + ,` hylkää vain viimeisimmän, `Super + Shift + ,` hylkää ne kaikki ja `Super + Shift + Alt + ,` avaa historian. Käytä niitä ilman hiirtä painamalla `Super + Ctrl + ,`. Uusin ilmoitus on valittuna ja sen painikkeet on numeroitu: paina numeroa käyttääksesi jotakin niistä, `Enter` napsauttaaksesi ilmoitusta, `↑` ja `↓` siirtyäksesi ilmoitusten välillä, `Delete` hylätäksesi yhden ja `Esc` antaaksesi näppäimistön takaisin. Se päästää myös itsestään irti muutaman käyttämättömän sekunnin jälkeen.

Ilmoitusten hiljentäminen pidättää ne, paitsi Omarchyn omat vahvistukset, hätähälytykset ja vahvistuskoodit, joita pyysit hetki sitten. Ilmoitukset pidätetään samalla tavalla, kun ikkuna on koko näytön tilassa sillä näytöllä, joten peli tai video ei keskeydy. Tuo viimeisimmät takaisin näytölle, pidätettiin ne tai ei, painamalla `Super + Shift + Alt + ,`. Historia säilytetään päivän ajan.

## Pikanäppäinilmoitukset

### Päivämäärä ja aika

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Sää

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Sijainti tunnistetaan IP-osoitteestasi, mikä on yleensä tarpeeksi lähellä, mutta ei aina. Voit tarkentaa sen komennolla `omarchy weather location --set Malibu` tai olla täsmällinen lisäämällä koordinaatit: `omarchy weather location --set Malibu 34.0259,-118.7798`. Aja pelkkä `omarchy weather location` nähdäksesi, missä se luulee sinun olevan, ja `--clear` palataksesi automaattiseen tunnistukseen.

Yksiköt seuraavat kiinnitetyn paikan maata, kun sellainen on tallennettu, ja hakuehdotuksen valitseminen tallentaa sen maan puolestasi. Anna komentoriviltä kaksikirjaiminen koodi: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` pitää Melbournen °C:ssa `en_US`-istunnossa silloinkin, kun wttr.in ei ole käytettävissä. Ilman tallennettua maata yksiköt seuraavat wttr.in:n ilmoittamaa maata ja sitten istunnon alueasetusta.

### Akku

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
