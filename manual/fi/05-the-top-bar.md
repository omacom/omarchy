# Yläpalkki

Näytön yläreunassa kulkeva kaistale on Omarchy-palkki. Se ei ole kylkeen pultattu tilapalkki vaan osa Omarchy-kuorta, sitä yhtä pitkään käynnissä olevaa Quickshell-prosessia, joka piirtää myös valikon, ilmoitukset, OSD-ponnahdusikkunat ja lukitusnäytön. Siksi se teemautuu täydellisesti kaiken muun kanssa ja siksi paneeli aukeaa heti sen sijaan, että käynnistäisi uuden sovelluksen.

Se on myös se yksi työpöydän osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki nuo pienet kuviot tekevät.

## Mitä siinä on oletuksena

Palkissa on kolme osiota. Vasemmalla istuvat Omarchy-logo (valikon käynnistin) ja työtilojen ilmaisimet. Keskellä saat tilailmaisimet, kellon, Elsewhenin (maailmankello), sään ja Omarchy-päivitysmerkin. Oikealla: järjestelmälokero, näppäimistöasettelu (kun useampi kuin yksi asettelu tai syöttötapa on määritetty), agentit, bluetooth, ääni, verkko, näyttö ja virta.

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa. Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan. Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa. Oikealla istuu kaksi muutakin pienoisohjelmaa, jotka näkyvät vain, kun ne ovat ajankohtaisia: kamerapienoisohjelma, kun verkkokamerasi on käytössä, sen kuvan gammalla, kontrastilla ja kylläisyydellä, ja Shure MV7+ -pienoisohjelma, kun kyseinen mikrofoni on kytkettynä.

## Klikkailu

Lähes jokainen pienoisohjelma tekee jotain vasemmalla, oikealla ja keskimmäisellä napsautuksella, ja useampi reagoi vieritykseen. Tämä on se osa, joka ihmisiltä jää huomaamatta — oikea ja keskimmäinen painike ovat paikkoja, joihin paljon hyvää tavaraa piiloutuu.

| Pienoisohjelma | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi pääte | — |
| Työtilat | Kohdista kyseinen työtila tälle näytölle | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellopaneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tuloäänen voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Näytä/piilota akun prosentti | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttipaneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie osoitin päälle paljastaaksesi laatikon | Hallitse napsauttamalla kulmapidikettä oikealla | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa ei ole palkissasi heti käytössä. Mediapienoisohjelma (MPRIS nyt soi, vierivällä kappaleella ja esittäjällä) ja mikrofonipienoisohjelma ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä — lisää ne, jos haluat ne, kuten alla kuvataan.

## Paneelit

Palkin kuvakkeen napsauttaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimillä, luetteloilla ja näppäimistönavigoinnilla työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvioon:

| Pikanäppäin | Paneeli |
| --- | --- |
| `Super + Ctrl + A` | Ääni |
| `Super + Ctrl + N` | Verkko |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Näyttö |
| `Super + Ctrl + P` | Virta |
| `Super + Ctrl + Alt + D` | Kalenteri |
| `Super + Ctrl + Alt + E` | Maailmankello |
| `Super + Ctrl + X` | Agentit |
| `Super + Ctrl + 1-9` | Kytke oikean osion n. paneeli |

Paneelit eivät ole lukemia. Niissä itse asiassa teet asian:

- **Ääni** sisältää pää-äänenvoimakkuuden liukusäätimen, lähtölaitteen valitsimen ja sovelluskohtaisen mikserin, joten voit hiljentää sen yhden selaimen välilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, muodostaa yhteyden ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luetteloi laitteesi yhdistä/katkaise-toiminnoilla ja akkujen tasoilla.
- **Virta** näyttää akkusi varauksen, koon ja kunnon, piirtää kaavion viimeisten 24 tunnin akkutasosta ja virrassaoloajasta (vie osoitin tunnin päälle nähdäksesi, mitä se käytti) näyttö päällä -aikasi rinnalla, näyttää, kuinka paljon akkua viimeisin lepotila käytti, rajoittaa lataamista akun säästämiseksi (kertatäytöllä 100 %:iin matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan, sen kirkkaudella, tekstin koolla, skaalauksella, tarkkuudella ja virkistystaajuudella. Kun näyttöjä on useampi kuin yksi, alla oleva kartta näyttää ne kaikki suhteellisissa kooissaan: raahaa yksi toisen viereen järjestääksesi ne, napsauta yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano Laajenna- ja Peilaa-tilojen välillä. Katso syvällisempi tarina kohdasta [näytöt](33-monitors.md).
- **Kello** avaa kuukausiruudukon ISO-viikkonumeroilla ja kuukausien selaamisella.
- **Maailmankello** pitää rivin kaupunkia kohti, sen säällä ja sillä, miten sen päivä etenee. Haku löytää kaupunkeja yhtä hyvin kuin aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos ylhäällä oleva rivi nimeää väärän kaupungin, napsauta sitä ja kerro, missä olet; valitse jokin toisella aikavyöhykkeellä ja järjestelmän kello siirtyy sinne myös, mikä on kätevää matkustaessasi. Vie osoitin kaupungin päälle ja napsauta henkilö-painiketta kertoaksesi, kuka siellä asuu — tavallisia nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli ottaa vastaan näppäimistön yhtä hyvin kuin hiiren: nuolet liikkuvat, Return aktivoi, Tab siirtyy viereiseen paneeliin ja Escape sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa, ohittaen lokeron, koska sillä ei ole omaa paneelia. Numero siis vastaa kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi muuta pienoisohjelmaa ilmestyy palkkiin vasta, kun asennat vastaavan palvelun kohdasta **Asenna → Palvelu**, ja molemmat kannattaa tuntea, koska ne tekevät muutakin kuin raportoivat tilaa.

**Tailscale**-paneeli yhdistää ja katkaisee tailnetin, vaihtaa tilien välillä ja valitsee poistumissolmun (omat koneesi ja Mullvad-alueet näkyvät molemmat siinä luettelossa). Se myös selaa koneitasi — ja yhden valittuna `s` lähettää tiedostoja sille Taildropin kautta, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin napsautat. Sama asia päätteestä on `omarchy tailscale send <machine> [file...]`.

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luetteloi äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen vie sen pienoisohjelman takaisin pois palkista.

## Ilmaisimet

Keskellä oleva pieni rykelmä on ilmaisimien pienoisohjelma. Nämä ovat tilakuvioita tiloille, jotka olet kytkenyt päälle: älä häiritse, yövalo, jonoon laitettu [muistutus](09-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaisia varoituksia, kun salasanaton sudo tai [salasanaton kirjautuminen](48-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä — vie osoitin aivan niiden viereen, missä ei-aktiiviset istuisivat, kurkistaaksesi niitä. Ilmaisimen napsauttaminen kytkee kyseisen tilan päälle/pois. Yksi lisää on vain tilaa varten: etäistunto syttyy punaisena, kun joku on yhteydessä tähän koneeseen gliffin kautta.

Jos haluaisit mieluummin niiden olevan aina näkyvissä, aseta pienoisohjelmassa `alwaysShow` arvoon `true`. Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Sinulla voi olla useampi kuin yksi ilmaisimien pienoisohjelma, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin uudelleenjärjestely

Palkki määrittää itse itsensä. Sinun ei tarvitse avata määritystiedostoa siirtääksesi asioita.

Tartu palkin tyhjään kohtaan keskustan ympärillä ja raahaa se kohti toista näytön reunaa, ja palkki siirtyy sinne — vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen pienoisohjelma mukautuu (pystysuuntaiset palkit palaavat kompakteihin vain kuvakkeita sisältäviin muotoihin). Napsautus ja pitäminen käynnistää saman raahauksen. Kaksoisnapsauta vasemmalla samaa tyhjää tilaa vaihtaaksesi palkin taustaa kirkkaasta lasiseen ja läpinäkymättömään. Ja raahaa mitä tahansa pienoisohjelmaa järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon; muut pienoisohjelmat liukuvat erilleen tehdäkseen tilaa sinne, minne se laskeutuu.

Palkin keskusta on laatikko: mikä tahansa siinä on, pysyy keskitettynä yhtenä ryhmänä, ja sen kummallakin puolella olevat pienoisohjelmat roikkuvat sen reunoista. Kun raahaat pienoisohjelmaa, laatikko näkyy ääriviivana, tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa siihen tai sen viereen. Kun pudotus laskeutuisi laatikkoon, laatikko kasvaa ottaakseen pienoisohjelman sisäänsä.

Pienoisohjelma, jonka haluat olevan lähellä mutta ei aina näkymässä, voi mennä lokeron laatikkoon: raahaa se lokeron päälle, ja laatikko aukeaa ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun laatikkokin näkyy, ja pitää laatikkonsa auki, kun sen paneeli on esillä. Raahaa se takaisin ulos palkille laittaaksesi sen takaisin.

Jos valitsisit mieluummin valikosta, kohdassa **Ulkoasu → Valikkopalkki** on sijainti, ja **Palkin tausta** valitsee, miten palkki piirretään: **Läpinäkymätön palkki**, **Lasinen palkki** (läpinäkyvä, sen takana oleva sumennettuna) tai **Kirkas palkki**.

Samoilla asioilla on komennot, mikä on se, mitä haluat [dotfiles](31-dotfiles.md)-kokoonpanoon:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lisätäksesi tai poistaaksesi pienoisohjelman kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen pienoisohjelman, jonka kuori tuntee, sen tunnisteella, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle tappamatta kuorta — paneelit ja pikanäppäimet jatkavat toimintaansa, saat vain pikselit takaisin. Se on myös valikossa kohdassa **Ulkoasu → Valikkopalkki → Piilota palkki**.

## Määritystiedosto

Kaikki se tallennetaan tiedostoon `~/.config/omarchy/shell.json`, avaimen `bar` alle. Tässä on karsittu versio:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Jokainen pienoisohjelma on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset istuvat rivinsisäisesti kyseisessä merkinnässä — erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (se, mihin oikea napsautus vaihtaa) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on laatikko palkin keskellä: kaikki siinä on keskitetty näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` roikkuvat laatikon kummallakin puolella, minkä ansiosta kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi pienoisohjelma kohtaan `center`, ja ne keskitetään yhdessä; jätä se tyhjäksi, ja `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on kanoninen**. Kunnes mukautat mitään, kuori lukee Omarchyn oletustiedoston. Sillä hetkellä, kun raahaat pienoisohjelman, suoritat komennon `omarchy bar` tai muokkaat tiedostoa itse, omistat sen — syvää yhdistämistä ei ole, joten tulevien Omarchy-julkaisujen uudet oletuspienoisohjelmat eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` laittaa toimitetun asettelun takaisin aina, kun haluat puhtaan pöydän.

Samassa tiedostossa ovat myös joutenoloaikasi ylätasolla, avaimen `bar` ulkopuolella: `idle.screensaver` ja `idle.lock`, molemmat sekunteina siitä, kun menit joutenolle. Oletusnäytönsäästäjä käynnistyy siis 150 sekunnin kohdalla ja lukko 300 sekunnin kohdalla.
