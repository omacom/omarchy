# Yläpalkki

Näytön yläreunassa kulkeva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa voit muuttaa kyseisiä asioita. Se on työpöydän ainoa osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki nuo pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy-kuorta, sitä yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja siksi paneeli aukeaa välittömästi sen sijaan, että käynnistettäisiin uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** ilmaisinalue (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: ilmaisinalue, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain kerrottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttömenetelmän.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidget ilmestyy oikealle, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja värikylläisyys.
- Shure MV7+ -widget ilmestyy oikealle, kun kyseinen mikrofoni on kytkettynä.

## Klikkaaminen

Lähes jokainen widget tekee jotain vasemmalla, oikealla ja keskiklikkauksella, ja useampi reagoi myös vierittämiseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikean ja keskimmäisen painikkeen taakse piiloutuu paljon hyvää tavaraa.

| Widget | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Kohdista kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellon paneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Koko sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tuloäänen voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Näytä/piilota akun prosentti | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttipaneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Ilmaisinalue | Vie hiiri päälle paljastaaksesi laatikon | Hallitse klikkaamalla nuolikuvaketta oikealla | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa oleva ei ole yläpalkissasi heti käytössä. Mediawidget (mikä soi parhaillaan, vierivällä kappaleella ja esittäjällä) ja mikrofoniwidget ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin järjestäminen uudelleen](#rearranging-the-bar) kuvataan.

## Paneelit

Kuvakkeen klikkaaminen yläpalkissa avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimineen, luetteloineen ja näppäimistönavigointineen työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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
| `Super + Ctrl + 1-9` | Vaihda oikean osion n:ttä paneelia |

Bluetooth, Ääni, Näyttö ja Virta löytyvät myös Omarchy-valikosta kohdasta _Asetukset > Laitteisto_, ja Wi-Fi kohdasta _Asetukset > Verkko_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä lukemia. Niissä asia todella tehdään:

- **Ääni**-paneelissa on pää-äänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selainvälilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, muodostaa yhteyden ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luettelee laitteesi sekä yhdistämis- ja yhteyden katkaisutoiminnot ja akkutasot. Uuden laitteen pariliitos käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeinen lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirrassaoloajasta (viemällä hiiren tunnin päälle näet, mitä se käytti) oman näytön päälläoloaikasi rinnalla. Se myös rajoittaa lataamista akun säästämiseksi (kertaluonteisella 100 %:iin täyteenlatauksella matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden kanssa. Jos näyttöjä on useampi, alla oleva kartta näyttää ne kaikki suhteellisissa koissaan: järjestä ne vetämällä yksi toisen viereen, käännä näyttöä klikkaamalla sitä oikealla tai vaihda koko kokoonpano tilojen Laajenna ja Peilaa välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon ISO-viikkonumeroilla ja kuukausittain siirtymisellä.
- **Maailmankello** pitää jokaiselle kaupungille oman rivinsä, jossa on sen sää ja miten sen päivä sujuu. Haku löytää kaupunkeja yhtä hyvin kuin aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, klikkaa sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, niin myös järjestelmän kello siirtyy sinne, mikä on kätevää matkustaessasi. Vie hiiri kaupungin päälle ja klikkaa henkilö-painiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli toimii myös näppäimistöllä hiiren lisäksi: nuolet liikuttavat, `Return` aktivoi, `Tab` siirtää naapuripaneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa ilmaisinalueen, koska sillä ei ole omaa paneelia. Numero vastaa siis sitä kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi muuta widgetiä ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Asenna > Palvelu_, ja molemmat tekevät muutakin kuin raportoida tilaa. Palveluista itsestään katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee yhteyden tailnetiisi (siihen yksityiseen verkkoon, jonka Tailscale muodostaa koneistasi), vaihtaa tilien välillä ja valitsee poistumissolmun, koneen, jonka kautta internet-liikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat siinä luettelossa).

Se myös selaa koneitasi. Kun yksi on valittu, `s` lähettää sille tiedostoja Taildropilla, Tailscalen tiedostonsiirrolla, joka on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos klikkaat mieluummin. Sama asia terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luettelee äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen ottaa sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat aukeavat myös yläpalkissa olevista kuvakkeistaan.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirten ja -näppäimistöjen yhdistäminen

1. Aseta laite pariliitostilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti avautuessaan. Jos Bluetooth on pois päältä, kytke se ensin päälle paneelissa.
3. Etsi laite kohdasta _SAATAVILLA_ ja paina _Pariliitä_.

Siinä se. Laite siirtyy ylös kohtaan _YHDISTETTY_, ja siitä lähtien se yhdistää itsensä uudelleen, kun se kytketään päälle lähellä. Poissa ollessaan se pysyy paneelissa kohdassa _PARILIITETTY_, jossa voit _Yhdistää_ sen käsin, _Katkaista yhteyden_ siihen tai _Unohtaa_ sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse kuulokkeet ulostuloksi Ääni-paneelissa.

### Äänen ulostulon ja sisääntulon valitseminen

Ääni-paneelissa on kolme osaa:

- _ULOSTULO_-osiossa on äänenvoimakkuus ja jokainen paikka, johon ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näyttö HDMI:n kautta, Bluetooth-kaiutin. Klikkaa yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi. Melunvaimennuksella varustetut AirPods näyttävät täällä myös akkunsa ja kolme kuuntelutilaa: _Äänetön_ sulkee maailman ulkopuolelle, _Mukautuva_ sopeutuu siihen ja _Läpinäkyvä_ päästää sen sisään.
- _SISÄÄNTULO_ tekee saman mikrofoneille.
- _LÄHTEET_ luettelee jokaisen sovelluksen, joka parhaillaan tuottaa ääntä, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selainvälilehden tai pelin koskematta muihin. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät odotetusti, ja `Alt` äänenvoimakkuuden lisäämisen tai vähentämisen kanssa liikkuu hienommilla askelilla. `Shift + Mute` hyppää seuraavaan ulostuloon, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistetty |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, joka muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Pariliitä, luota ja yhdistä laite nimen tai osoitteen perusteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan ulostuloon |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista sen mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Pieni rypäs keskellä on ilmaisimet-widget. Nämä ovat tilakuvakkeita kytkemillesi tiloille: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaiset varoitukset, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie hiiri aivan niiden viereen, missä passiiviset kuvakkeet olisivat, niin ne tulevat esiin himmennettyinä, joten voit klikata yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen klikkaaminen kytkee sen takaisin pois päältä. Yksi lisää on vain tilaa varten: etäistunto loistaa punaisena, kun joku on yhteydessä tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Jos haluat mieluummin niiden olevan aina näkyvissä, aseta `alwaysShow`-arvoksi `true` merkinnälle `omarchy.indicators` kohdassa [määritystiedosto](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Ilmaisimet-widgetejä voi olla useampi kuin yksi, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin järjestäminen uudelleen

Sinun ei tarvitse avata määritystiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja vedä sitä kohti toista näytön reunaa, niin palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna käyvät kaikki, ja jokainen widget mukautuu (pystypalkit palaavat kompakteihin vain kuvakkeet näyttäviin muotoihin). Klikkaus ja pohjassa pitäminen käynnistää saman vedon.
- **Muuta sen taustaa.** Kaksoisklikkaa vasemmalla samaa tyhjää tilaa kiertääksesi palkin taustaa kirkkaasta lasisen kautta läpinäkymättömään.
- **Siirrä widgetiä.** Vedä mitä tahansa widgetiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa sille paikalle, johon se laskeutuu.

Palkin keskiosa on laatikko: mikä tahansa siinä on, pysyy keskitettyinä yhtenä ryhmänä, ja sen molemmin puolin olevat widgetit roikkuvat sen reunoista. Kun vedät widgetiä, laatikko näkyy ääriviivana tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widget, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi mennä ilmaisinalueen laatikkoon: vedä se ilmaisinalueen päälle, niin laatikko aukeaa ottaakseen sen vastaan. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun laatikko näkyy, ja pitää laatikkonsa auki, kun sen paneeli on esillä. Vedä se takaisin ulos palkille palauttaaksesi sen.

Jos valitset mieluummin valikosta, kohdassa _Ulkoasu > Valikkopalkki_ on sijainti, ja _Tausta_ valitsee, miten palkki piirretään: _Läpinäkymätön_, _Lasinen_ (läpikuultava, takana oleva sumentuneena) tai _Kirkas_.

Samat asiat saa komentoina, mikä on se, mitä haluat [dotfiles](44-dotfiles.md)-asennukseen:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetin lisäämiseen tai poistamiseen kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen widgetin, jonka kuori tuntee, sen tunnisteella, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tehtäväpalkki tai valikkopalkki

Kolme muuta widgetiä on sisäänrakennettu ja oletuksena pois päältä palkkia varten, joka toimii kuten sen tietokoneen palkki, jolta tulit. Ne näkyvät palkissa näytön ylä- tai alareunassa.

| Widget | Mikä se on | Kytke se päälle |
| --- | --- | --- |
| Ikkunaluettelo | Työtilan ikkunat kuvakkeen ja otsikon mukaan. Klikkaa yhtä kohdistaaksesi siihen tai minimoidaksesi sen, jossa olet; keskiklikkaus sulkee sen | `omarchy plugin enable omarchy.window-list` |
| Valikkopalkki | Valikot sovellukselle, jossa olet, ja sen ikkunoille, sekä yksi järjestelmälle, kun Omarchy-valikko ei ole palkissa | `omarchy plugin enable omarchy.menu-bar` |
| Näytön otsikko | Omarchy-versio ja vapaa muisti | `omarchy plugin enable omarchy.screen-title` |

Ikkunaluettelo ja valikkopalkki tuovat myös minimoidut ikkunat takaisin. Ilman kumpaakaan pois päältä oleva telakka tulee esiin, kun ikkuna on minimoitu.

Omarchy-valikko voi pitää logonsa vieressä sanan, kuten Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois päältä ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se löytyy myös valikosta kohdasta _Ulkoasu > Valikkopalkki > Piilota_.

## Määritystiedosto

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

Jokainen widget on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat samalla rivillä kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia ole. Kellon `format`, `formatAlt` (se, mihin oikealla klikkaaminen kiertää) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on laatikko palkin keskellä: kaikki siinä oleva keskitetään näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` roikkuvat laatikon kummallakin puolella, minkä ansiosta kello pysyy täsmälleen keskellä sään ja päivitysmerkin tullessa ja mennessä. Laita `center`-kohtaan useampi kuin yksi widget, niin ne keskitetään yhdessä; jätä se tyhjäksi, niin `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka ratkaisee**. Kunnes mukautat mitään, kuori lukee Omarchyn oletustiedoston. Heti kun vedät widgetiä, suoritat `omarchy bar` -komennon tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa toimitetun asettelun aina, kun haluat puhtaan pöydän.

Samassa tiedostossa ovat myös lepotilasi ajoitukset ylätasolla, `bar`-avaimen ulkopuolella. Katso [lepotila](16-toggles-idle-screensaver.md#idle).
