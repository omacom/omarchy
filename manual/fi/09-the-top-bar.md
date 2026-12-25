# Yläpalkki

Näytön yläreunassa oleva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muun tilan, ja jokainen sen kuvake avaa paneelin, jossa muutat niitä asioita. Se on ainoa työpöydän osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki ne pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy shell -ohjelmaa, sitä samaa ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja paneeli avautuu heti sen sijaan, että käynnistyisi uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** järjestelmälokero (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen osa: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea osa: lokero, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttömenetelmän.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidget ilmestyy oikealle, kun verkkokamera on käytössä, ja siinä ovat sen kuvan gamma-, kontrasti- ja kylläisyyssäädöt.
- Shure MV7+ -widget ilmestyy oikealle, kun kyseinen mikrofoni on kytketty.

## Klikkailu

Lähes jokainen widget tekee jotain vasemmalla, oikealla ja keskiklikkauksella, ja useat reagoivat myös vieritykseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskimmäinen painike ovat paikkoja, joissa paljon hyvää tavaraa piilee.

| Widget | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Kohdista kyseinen työtila tälle näytölle | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Kierrä otsikon muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellopaneeli | Päivitä | Keski: päivitä |
| Sää | Sääennusteen ponnahdusikkuna | Koko sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon äänenvoimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Vaihda akun prosenttiluvun näyttämistä | — |
| Media | Toista/tauko | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agentit-paneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie osoitin päälle paljastaaksesi vetolaatikon | Oikea klikkaus chevron-kuvakkeeseen hallintaa varten | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa ei ole yläpalkissasi valmiina. Mediawidget (mitä parhaillaan soi, vierivän kappaleen ja esittäjän kanssa) ja mikrofoniwidget ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin järjesteleminen uudelleen](#rearranging-the-bar) kuvataan.

## Paneelit

Kuvakkeen klikkaaminen yläpalkissa avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimineen, luetteloineen ja näppäimistönavigointeineen eikä pelkkä työkaluvihje. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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
| `Super + Ctrl + 1-9` | Vaihda oikean osion n:nnen paneelin näkyvyyttä |

Bluetooth, Audio, Display ja Power ovat myös Omarchy-valikossa kohdassa _Setup > Hardware_ ja Wi-Fi kohdassa _Setup > Network_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä näyttöjä. Niissä teet asian oikeasti:

- **Ääni** sisältää päääänenvoimakkuuden liukusäätimen, lähtölaitteen valitsimen ja sovelluskohtaisen mikserin, joten voit vaimentaa sen yhden selainvälilehden koskematta muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, muodostaa yhteyden ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luettelee laitteesi sekä niiden yhdistämis- ja yhteyden katkaisupainikkeet ja akun varaustasot. Uuden laitteen pariliitos käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirralla vietetystä ajasta (vie osoitin tunnin päälle nähdäksesi, mitä se käytti) näytön päälläoloaikasi rinnalla. Se myös rajoittaa lataamista akun säästämiseksi (kertaluonteisella latauksella 100 %:iin matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akku- ja AC-käytölle).
- **Näyttö** näyttää yhden näytön kerrallaan sekä sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden. Kun näyttöjä on useampi, alla oleva kartta näyttää ne kaikki suhteellisissa ko'oissaan: raahaa yksi toisen viereen järjestelläksesi ne, napsauta yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano Extend- ja Mirror-tilojen välillä. Katso lisää kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon, jossa on ISO-viikkonumerot ja kuukauden vaihto.
- **Maailmankello** pitää yhden rivin kutakin kaupunkia kohti sekä näyttää sen sään ja kuinka sen päivä etenee. Haku löytää kaupunkeja yhtä hyvin kuin aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos ylärivi mainitsee väärän kaupungin, napsauta sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä oleva paikka, niin järjestelmän kellokin siirtyy sinne, mikä on kätevää matkustaessa. Vie osoitin kaupungin päälle ja napsauta henkilöpainiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia, joilla saat myös heidän kasvonsa mukaan.

Jokainen paneeli toimii myös näppäimistöllä hiiren lisäksi: nuolet liikuttavat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa järjestelmälokeron, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgetiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Install > Service_, ja molemmat tekevät muutakin kuin näyttävät tilaa. Katso itse palveluista [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää tailnet-verkkosi (sen yksityisen verkon, jonka Tailscale koneistasi muodostaa) ja katkaisee sen, vaihtaa tilien välillä ja valitsee poistumissolmun eli koneen, jonka kautta internet-liikenteesi lähtee ulos (omat koneesi ja Mullvad-alueet näkyvät molemmat siinä luettelossa).

Se myös selaa koneitasi. Kun yksi on valittuna, `s` lähettää sille tiedostoja Taildropilla, Tailscalen tiedostosiirrolla, joka on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP-osoitteen, `n` sen nimen ja `d` sen koko DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos napsautat mieluummin. Sama terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisää kohdasta [verkottuminen](36-networking.md).

**Dropbox**-paneeli hoitaa sisäänkirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luettelee viimeksi synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen ottaa sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Audio näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat avautuvat myös niiden kuvakkeista yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirien ja -näppäimistöjen yhdistäminen

1. Aseta laite pariliitostilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se aloittaa haun heti avauduttuaan. Jos Bluetooth on pois päältä, kytke se ensin paneelista päälle.
3. Etsi laite _AVAILABLE_-otsikon alta ja paina _Pair_.

Siinä kaikki. Laite siirtyy ylös _CONNECTED_-otsikon alle ja yhdistää tästä lähtien automaattisesti uudelleen, kun se kytketään päälle lähistöllä. Poissa ollessaan se pysyy paneelissa _PAIRED_-otsikon alla, jossa voit yhdistää sen käsin painikkeella _Connect_, katkaista sen yhteyden painikkeella _Disconnect_ tai unohtaa sen painikkeella _Forget_ ja aloittaa alusta.

Jos ääni kuuluu edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi Audio-paneelissa.

### Sen valitseminen, mistä ääni tulee ulos ja minne se menee sisään

Audio-paneelissa on kolme osaa:

- _OUTPUT_ sisältää äänenvoimakkuuden ja jokaisen paikan, jonne ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, HDMI:n kautta kytketyn näytön, Bluetooth-kaiuttimen. Napsauta yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi.
- _INPUT_ tekee saman mikrofoneille.
- _SOURCES_ luettelee jokaisen sovelluksen, joka parhaillaan tekee ääntä, omalla äänenvoimakkuudellaan, joten voit vaimentaa yhtä selainvälilehteä tai peliä koskematta muihin. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odotatkin, ja `Alt` äänenvoimakkuutta nostettaessa tai laskettaessa liikkuu hienojakoisemmin. `Shift + Mute` siirtyy seuraavaan lähtöön, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mitä on yhdistetty |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, joka muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Pariliitä, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeilla |
| `omarchy audio output switch` | Siirry seuraavaan lähtöön |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienojakoisempiin askeliin |
| `omarchy audio input mute` | Mykistä tai poista mikrofonin mykistys |

Jos ääni tai Bluetooth lakkaa kokonaan toimimasta, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Keskellä oleva pieni rypäs on ilmaisimet-widget. Nämä ovat tilakuvakkeita käyttöön ottamillesi tiloille: Älä häiritse, yövalo, jonossa oleva [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä -tila, sekä punaiset varoitukset, kun salasanaton sudo tai [salasanaton sisäänkirjautuminen](49-security.md#passwordless-login) on käytössä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie osoitin aivan niiden viereen, kohtaan jossa ei-aktiiviset olisivat, niin ne haalistuvat näkyviin himmeinä, joten voit napsauttaa yhtä ja kytkeä sen päälle tuntematta sen pikanäppäintä. Aktiivisen napsauttaminen kytkee sen takaisin pois. Yksi on vielä pelkästään tilalle: etäistunto syttyy punaiseksi, kun joku on yhteydessä tähän koneeseen gliffin kautta. Itse ominaisuudet käsitellään kohdassa [kytkimet, lepotila ja näytönsäästäjä](16-toggles-idle-screensaver.md).

Jos haluat niiden näkyvän sen sijaan aina, aseta `alwaysShow` arvoksi `true` `omarchy.indicators`-merkinnässä [asetustiedostossa](#the-config-file). Ja jos välität vain osasta niistä, luettele haluamasi `items`-kohdassa: `["Dnd", "Reminder", "NightLight"]`. Ilmaisimet-widgetejä voi olla useampi kuin yksi, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin järjesteleminen uudelleen

Sinun ei tarvitse avata asetustiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa, keskikohdan ympärillä, ja raahaa sitä kohti toisen näytön reunaa, niin palkki siirtyy sinne. Vasen, oikea, ylä- ja alareuna toimivat kaikki, ja jokainen widget mukautuu (pystypalkit siirtyvät kompakteihin, pelkkiä kuvakkeita käyttäviin muotoihin). Napsautus ja pohjassa pitäminen käynnistää saman raahauksen.
- **Muuta sen taustaa.** Kaksoisnapsauta vasemmalla samaa tyhjää kohtaa kierrättääksesi palkin taustan kirkkaasta lasimaiseen ja läpinäkymättömään.
- **Siirrä widgetiä.** Raahaa mitä tahansa widgetiä järjestääksesi sitä tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat sivuille tehdäkseen tilaa sille kohdalle, johon se laskeutuu.

Palkin keskiosa on laatikko: mikä tahansa siinä on, pysyy keskitettynä yhtenä ryhmänä, ja sen kummallakin puolella olevat widgetit kiinnittyvät sen reunoihin. Kun raahaat widgetiä, laatikko näkyy ääriviivana tai viivana palkin halki, kun se on tyhjä, ja voit pudottaa widgetin sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisälleen.

Widgetin, jonka haluat pitää lähellä mutta et aina näkyvissä, voi laittaa järjestelmälokeron vetolaatikkoon: raahaa se järjestelmälokeron päälle, niin vetolaatikko avautuu ottaakseen sen vastaan. Se pysyy siellä sovelluskuvakkeiden jälkeen, näkyy aina vetolaatikon näkyessä ja pitää vetolaatikkonsa auki, kun sen paneeli on esillä. Raahaa se takaisin palkille palauttaaksesi sen.

Jos valitset mieluummin valikosta, _Appearance > Menu Bar_ sisältää sijainnin ja _Background_ valitsee, miten palkki piirretään: _Opaque_, _Glassy_ (läpinäkyvä, tausta sumennettuna) tai _Clear_.

Samat asiat onnistuvat komennoilla, mikä on sitä, mitä haluat [dotfiles](44-dotfiles.md) -asetuksissa:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Jos haluat lisätä tai poistaa widgetin kokonaan, käytä laajennuskomentoja. `omarchy plugin list` tulostaa jokaisen shellin tunteman widgetin sen tunnisteen kanssa, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen; saat vain pikselit takaisin. Se on myös valikossa kohdassa _Appearance > Menu Bar > Hide_.

## Asetustiedosto

Kaikki tallennetaan tiedostoon `~/.config/omarchy/shell.json` `bar`-avaimen alle. Tässä on typistetty versio:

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

Jokainen widget on yksi merkintä yhdessä viidestä järjestelytaulukosta, ja sen asetukset ovat samassa merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia ole. Kellon `format`, `formatAlt` (se, mihin oikea napsautus kierrättää) ja `verticalFormat` ovat kaikki juuri siinä, kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä oleva keskitetään näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` kiinnittyvät laatikon kummallekin puolelle, ja siksi kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widget `center`-kohtaan, niin ne keskitetään yhdessä; jätä se tyhjäksi, niin `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, juuri se ratkaisee**. Ennen kuin mukautat mitään, shell lukee Omarchyn oletustiedostoa. Sillä hetkellä, kun raahaat widgetiä, ajat `omarchy bar` -komennon tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa mukana toimitetun järjestelyn aina, kun haluat puhtaan pöydän.

Sama tiedosto sisältää myös lepotilan ajoituksesi ylätasolla, `bar`-avaimen ulkopuolella. Katso [lepotila](16-toggles-idle-screensaver.md#idle).
