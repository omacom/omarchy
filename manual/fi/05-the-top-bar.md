# Yläpalkki

Näytön yläreunassa kulkeva kaistale on Omarchy-palkki. Se ei ole päälle liimattu tilapalkki, vaan osa Omarchy-kuorta, sitä yhtä pitkään käynnissä olevaa Quickshell-prosessia, joka piirtää myös valikon, ilmoitukset, OSD-ponnahdusikkunat ja lukitusnäytön. Siksi sen teema sopii täydellisesti kaikkeen muuhun ja siksi paneeli aukeaa heti sen sijaan, että käynnistäisi uuden sovelluksen.

Se on myös ainoa työpöydän osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki nuo pienet kuviot tekevät.

## Mikä siinä on oletuksena

Palkissa on kolme osiota. Vasemmalla ovat Omarchy-logo (valikon käynnistin) ja työtilojen ilmaisimet. Keskellä ovat tilailmaisimet, kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki. Oikealla: järjestelmälokero, näppäimistöasettelu (kun asetteluja tai syöttötapoja on määritetty useampi kuin yksi), agentit, Bluetooth, verkko, ääni, näyttö ja virta.

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa. Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan. Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.

## Klikkailu

Lähes jokainen widgetti tekee jotain vasemmalla, oikealla ja keskimmäisellä napsautuksella, ja useampi reagoi myös vierittämiseen. Tämä on se osa, joka ihmisiltä jää huomaamatta — oikea ja keskimmäinen painike ovat paikkoja, joihin paljon hyvää tavaraa piiloutuu.

| Widgetti | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi pääte | — |
| Työtilat | Kohdista kyseinen työtila tähän näyttöön | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenteriponnahdusikkuna | Vaihda tunnisteen muotoa kierrättäen | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellopaneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon äänenvoimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Vaihda akun prosenttiluku päälle/pois | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agentit-paneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie osoitin päälle paljastaaksesi laatikon | Napsauta nuolta oikealla painikkeella hallitaksesi | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa oleva ei ole palkissasi heti käytössä. Mediawidgetti (MPRIS nyt soi, vierivällä kappaleella ja esittäjällä) ja mikrofoniwidgetti ovat molemmat sisäänrakennettuja, mutta oletuksena pois päältä — lisää ne, jos haluat ne, kuten alla kuvataan.

## Paneelit

Palkin kuvakkeen napsauttaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimineen, luetteloineen ja näppäimistönavigointineen pelkän työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvioon:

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
| `Super + Ctrl + 1-9` | Vaihda oikean osion n. paneeli |

Paneelit eivät ole lukemia. Ne ovat paikkoja, joissa oikeasti teet asian:

- **Ääni**: siinä on pää-äänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selainvälilehden koskematta kaikkeen muuhun.
- **Verkko** skannaa Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, muodostaa yhteyden ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luettelee laitteesi sekä yhdistä/katkaise-yhteys-toiminnot ja akkutasot.
- **Virta** näyttää akkutilastot, piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirrassaoloajasta (vie osoitin tunnin päälle nähdäksesi, mitä se käytti) näyttösi päälläoloajan rinnalla, rajoittaa latausta akun säästämiseksi, vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja verkkovirralle) ja tulostaa joitain järjestelmätietoja.
- **Näyttö**: siinä on kirkkauden liukusäädin, tekstin koko, näytön skaalauksen esiasetukset ja — kun näyttöjä on useampi kuin yksi — näyttökohtaiset säätimet. Katso [näytöt](33-monitors.md) saadaksesi syvemmän tarinan.
- **Kello** avaa kuukausiruudukon, jossa on ISO-viikkonumerot ja kuukausien selaus.
- **Maailmankello** pitää rivin jokaista kaupunkia kohden, sen sään ja sen päivän kulun kera. Haku löytää kaupunkeja yhtä hyvin kuin aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, napsauta sitä ja kerro, missä olet; valitse jokin toisella aikavyöhykkeellä, niin järjestelmän kellokin siirtyy sinne, mikä on kätevää matkustaessasi. Vie osoitin kaupungin päälle ja napsauta henkilö-painiketta kertoaksesi, kuka siellä asuu — pelkkiä nimiä, tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli ottaa vastaan näppäimistön yhtä hyvin kuin hiiren: nuolet liikuttavat, Return aktivoi, Tab siirtyy viereiseen paneeliin ja Escape sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa lokeron, koska sillä ei ole omaa paneeliaan. Joten numero täsmää kuvakkeeseen, jota osoittaisit.

### Tailscale and Dropbox

Kaksi widgettiä lisää ilmestyy palkkiin vasta, kun asennat vastaavan palvelun kohdasta **Asenna → Palvelu**, ja molemmat kannattaa tuntea, koska ne tekevät muutakin kuin raportoivat tilasta.

**Tailscale**-paneeli yhdistää tailnetiin ja katkaisee yhteyden siihen, vaihtaa tilien välillä ja valitsee poistumissolmun (omat koneesi ja Mullvad-alueet näkyvät molemmat siinä luettelossa). Se selaa myös koneitasi — ja kun yksi on valittuna, `s` lähettää sille tiedostoja Taildropin kautta, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin napsautat. Sama asia päätteestä on `omarchy tailscale send <machine> [file...]`.

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luettelee äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen ottaa sen widgetin takaisin pois palkista.

## Ilmaisimet

Keskellä oleva pieni rypäs on ilmaisimet-widgetti. Nämä ovat tilakuvioita päälle kytkemillesi tiloille: älä häiritse, yövalo, jonoon laitettu [muistutus](09-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä varoitukset, kun salasanaton sudo on päällä tai joku on yhdistetty etäistuntoon. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä — vie osoitin aivan niiden viereen, kohtaan, jossa ei-aktiiviset istuisivat, kurkistaaksesi niihin. Ilmaisimen napsauttaminen vaihtaa kyseisen tilan päälle tai pois. Yksi lisää on pelkkä tila: etäistunto syttyy punaisena, kun joku on yhdistetty tähän koneeseen gliffin kautta.

Jos mieluummin haluaisit niiden olevan aina näkyvissä, aseta widgetissä `alwaysShow` arvoon `true`. Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Ilmaisimet-widgettejä voi olla useampi kuin yksi, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin järjestäminen uudelleen

Palkki määrittää itsensä. Sinun ei tarvitse avata asetustiedostoa siirtääksesi asioita.

Tartu tyhjään kohtaan palkissa keskustan ympärillä ja vedä sitä kohti toista näytön reunaa, niin palkki siirtyy sinne — vasen, oikea, ylä- tai alareuna käyvät kaikki, ja jokainen widgetti mukautuu (pystysuuntaiset palkit palaavat kompakteihin pelkän kuvakkeen muotoihin). Napsautus ja pitäminen käynnistää saman vedon. Kaksoisnapsauta vasemmalla painikkeella samaa tyhjää tilaa vaihtaaksesi palkin taustaa kierrättäen kirkkaasta lasimaiseen ja läpinäkymättömään. Ja vedä mitä tahansa widgettiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon; muut widgetit liukuvat erilleen tehdäkseen tilaa kohtaan, johon se laskeutuu.

Palkin keskikohta on laatikko: mikä tahansa siinä on, pysyy keskitettynä yhtenä ryhmänä, ja sen kummallakin puolella olevat widgetit riippuvat sen reunoista. Kun vedät widgettiä, laatikko näkyy ääriviivana tai palkin poikki kulkevana viivana, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widgetti, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi mennä lokeron laatikkoon: vedä se lokeron päälle, niin laatikko aukeaa ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, ilmestyy aina, kun laatikko ilmestyy, ja pitää laatikkonsa auki, kun sen paneeli on ylhäällä. Vedä se takaisin ulos palkkiin laittaaksesi sen takaisin.

Jos mieluummin valitset valikosta, kohdassa **Ulkoasu → Valikkopalkki** on sijainti, ja **Palkin tausta** valitsee, kuinka palkki piirretään: **Läpinäkymätön palkki**, **Lasimainen palkki** (läpinäkyvä, takana oleva sumentuneena) tai **Kirkas palkki**.

Samoille asioille on komennot, mikä on mitä haluat [dotfiles](31-dotfiles.md)-asetukselle:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetin lisääminen tai poistaminen kokonaan tapahtuu laajennuskomennoilla. `omarchy plugin list` tulostaa jokaisen widgetin, jonka kuori tuntee, sen tunnisteen kera, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois päältä ja takaisin päälle tappamatta kuorta — paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa **Ulkoasu → Valikkopalkki → Piilota palkki**.

## Asetustiedosto

Kaikki se on tallennettu tiedostoon `~/.config/omarchy/shell.json`, avaimen `bar` alle. Tässä on karsittu versio:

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

Jokainen widgetti on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset istuvat samassa merkinnässä — erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (se, johon oikean napsautuksen kierrätys vaihtaa) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä oleva on keskitetty näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` riippuvat laatikon kummaltakin puolelta, mikä on tapa, jolla kello pysyy tismalleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widgetti kohtaan `center`, niin ne keskittyvät yhdessä; jätä se tyhjäksi, niin `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on kanoninen**. Kunnes mukautat mitään, kuori lukee Omarchyn oletustiedoston. Heti kun vedät widgettiä, suoritat `omarchy bar` tai muokkaat tiedostoa itse, omistat sen — syvää yhdistämistä ei ole, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` laittaa mukana toimitetun asettelun takaisin aina, kun haluat puhtaan pöydän.

Sama tiedosto pitää sisällään myös käyttämättömyysaikasi ylimmällä tasolla, avaimen `bar` ulkopuolella: `idle.screensaver` ja `idle.lock`, molemmat sekunteina siitä, kun menit käyttämättömäksi. Joten oletusnäytönsäästäjä käynnistyy 150 sekunnissa ja lukko 300:ssa.
