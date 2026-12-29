# Yläpalkki

Näytön yläreunassa kulkeva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa muutat kyseisiä asioita. Se on ainoa työpöydän osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy shell -ohjelmaa, sitä ainoaa ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja paneeli avautuu heti sen sijaan, että käynnistyisi uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** ilmaisinalue (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: lokero, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutamat näistä näkyvät vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Oikealle ilmestyy kamerawidgetti, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja värikylläisyys.
- Oikealle ilmestyy Shure MV7+ -widgetti, kun kyseinen mikrofoni on liitettynä.

## Klikkailu

Lähes jokainen widgetti tekee jotain vasemmalla, oikealla ja keskimmäisellä napsautuksella, ja useampi reagoi vierittämiseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskimmäinen painike ovat paikkoja, joihin paljon hyviä asioita piiloutuu.

| Widgetti | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi pääte | — |
| Työtilat | Kohdista kyseinen työtila tähän näyttöön | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellopaneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon äänenvoimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Vaihda radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Vaihda akun prosentti päälle/pois | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttipaneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Paljasta laatikko viemällä osoitin sen päälle | Hallitse napsauttamalla chevron-kuvaketta oikealla | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuon taulukon asiat eivät ole yläpalkissasi heti käytössä. Mediawidgetti (mitä nyt soi, vierivällä kappaleella ja artistilla) ja mikrofoniwidgetti ovat molemmat sisäänrakennettuja, mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin uudelleenjärjestely](#rearranging-the-bar) kuvataan.

## Paneelit

Yläpalkin kuvakkeen napsauttaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimineen, luetteloineen ja näppäimistönavigointeineen työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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
| `Super + Ctrl + 1-9` | Vaihda oikean osion n:s paneeli päälle/pois |

Bluetooth, ääni, näyttö ja virta löytyvät myös Omarchy-valikosta kohdasta _Setup > Hardware_, ja Wi-Fi kohdasta _Setup > Network_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä lukemia. Niissä teet asian oikeasti:

- **Ääni:** siinä on pää-äänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selainvälilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, muodostaa yhteyden ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luetteloi laitteesi yhteyden muodostus- ja katkaisutoiminnoilla sekä akkutasoilla. Uuden pariliitos käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirrassa vietetystä ajasta (vie osoitin tunnin päälle nähdäksesi, mitä se käytti) näyttösi päälläoloajan rinnalla. Se myös rajoittaa latausta säästääkseen akkua (kertaluonteisella täyteen 100 %:iin latauksella matkoja varten) ja vaihtaa virrankäyttöprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan: sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden. Useammalla kuin yhdellä näytöllä alla oleva kartta näyttää ne kaikki niiden suhteellisissa koissa: raahaa yksi toisen viereen järjestääksesi ne, napsauta yhtä oikealla kääntääksesi sitä, tai vaihda koko kokoonpano Extend- ja Mirror-tilojen välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon, jossa on ISO-viikkonumerot ja kuukausittain siirtyminen.
- **Maailmankello** pitää rivin kutakin kaupunkia kohti, sen sään ja sen, miten sen päivä sujuu. Haku löytää kaupunkeja aikavyöhykkeiden lisäksi, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, napsauta sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, ja järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessa. Vie osoitin kaupungin päälle ja napsauta henkilöpainiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli ottaa vastaan myös näppäimistön hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa lokeron, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgettiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Install > Service_, ja molemmat tekevät muutakin kuin raportoivat tilaa. Itse palveluista katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee tailnetisi (sen yksityisen verkon, jonka Tailscale tekee koneistasi), vaihtaa tilien välillä ja valitsee poistumissolmun, koneen, jonka kautta internetliikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat siinä luettelossa).

Se myös selaa koneitasi. Kun yksi on valittu, `s` lähettää tiedostoja sille Taildropin kautta, Tailscalen tiedostonsiirrolla, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin napsautat. Sama asia päätteestä on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa sisäänkirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luetteloi äskettäin synkronoidut tiedostot.

Jommankumman palvelun poistaminen vie sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimellä `Super + Ctrl + A` ja Bluetooth näppäimellä `Super + Ctrl + B`. Molemmat avautuvat myös kuvakkeistaan yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirten ja -näppäimistöjen yhdistäminen

1. Aseta laite pariliitostilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimellä `Super + Ctrl + B`. Se etsii heti avautuessaan. Jos Bluetooth on pois päältä, kytke se ensin päälle paneelissa.
3. Etsi laite kohdan _AVAILABLE_ alta ja paina _Pair_.

Siinä kaikki. Laite siirtyy ylös kohtaan _CONNECTED_, ja siitä lähtien se yhdistää uudelleen itsestään, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdan _PAIRED_ alla ollessaan poissa, jossa voit _Connect_-yhdistää sen käsin, _Disconnect_-katkaista sen tai _Forget_-unohtaa sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi äänipaneelissa.

### Sen valitseminen, mistä ääni tulee ja minne se menee

Äänipaneelissa on kolme osaa:

- _OUTPUT_ sisältää äänenvoimakkuuden ja jokaisen paikan, minne ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, HDMI:n kautta yhdistetyn näytön, Bluetooth-kaiuttimen. Napsauta yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi. Melunvaimennuksella varustetut AirPodsit näyttävät täällä myös akkunsa ja kolme kuuntelutilaa: _Noiseless_ sulkee maailman ulkopuolelle, _Adaptive_ mukautuu siihen ja _Transparent_ päästää sen sisään.
- _INPUT_ tekee saman mikrofoneille.
- _SOURCES_ luetteloi jokaisen sovelluksen, joka juuri nyt tuottaa ääntä, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selainvälilehden tai pelin koskematta muuhun. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odottaisit, ja `Alt` äänenvoimakkuuden lisäyksen tai vähennyksen kanssa liikkuu hienommilla askelilla. `Shift + Mute` siirtyy seuraavaan lähtöön, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Päätteestä

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistettynä |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Pariliitä, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Siirry seuraavaan lähtöön |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista sen mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Keskellä oleva pieni rypäs on ilmaisimien widgetti. Nämä ovat tilakuvakkeita käynnistämillesi tiloille: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä varoitukset, useimmissa teemoissa punaisina, kun salasanaton sudo tai [salasanaton sisäänkirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie osoitin aivan niiden viereen, kohtaan, jossa inaktiiviset olisivat, ja ne häivyttäytyvät näkyviin himmennettyinä, joten voit napsauttaa yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen napsauttaminen kytkee sen takaisin pois. Yksi lisää on vain tilaa varten: etäistunto syttyy punaisena, kun joku on yhdistettynä tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Kun [Omarchy Dictation](15-text-extraction-dictation.md) kuuntelee, palkkiin ilmestyy mikrofoni. Napsauta sitä lopettaaksesi tallennuksen ja liittääksesi tekstin.

Jos haluaisit niiden olevan aina näkyvissä, aseta `alwaysShow` arvoon `true` merkinnälle `omarchy.indicators` [määritystiedostossa](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Sinulla voi olla useampi kuin yksi ilmaisimien widgetti, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin uudelleenjärjestely

Sinun ei tarvitse avata määritystiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskiosan ympärillä ja raahaa sitä kohti toista näytön reunaa, ja palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen widgetti mukautuu (pystypalkit palaavat kompakteihin vain kuvakkeita käyttäviin muotoihin). Napsautus ja pitäminen aloittaa saman raahauksen.
- **Vaihda sen taustaa.** Kaksoisnapsauta vasemmalla samaa tyhjää tilaa vaihtaaksesi palkin taustaa kirkkaasta lasimaiseen ja läpinäkymättömään.
- **Siirrä widgettiä.** Raahaa mitä tahansa widgettiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa kohtaan, mihin se laskeutuu.

Palkin keskiosa on laatikko: mikä tahansa siinä pysyy keskitettynä yhtenä ryhmänä, ja sen kummallakin puolella olevat widgetit roikkuvat sen reunoista. Kun raahaat widgettiä, laatikko näkyy ääriviivana, tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widgetin, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi laittaa lokeron laatikkoon: raahaa se lokeron päälle, ja laatikko avautuu ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun laatikko näkyy, ja pitää laatikkonsa auki, kun sen paneeli on ylhäällä. Raahaa se takaisin ulos palkille laittaaksesi sen takaisin.

Jos valitset mieluummin valikosta, kohdassa _Appearance > Menu Bar_ on sijainti, ja _Background_ valitsee, miten palkki piirretään: _Opaque_, _Glassy_ (läpinäkyvä, sen takana oleva sumeana) tai _Clear_.

Samoilla asioilla on komennot, mikä on sitä, mitä haluat [dotfiles](44-dotfiles.md)-kokoonpanoa varten:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetin lisäämiseen tai poistamiseen kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen widgetin, jonka shell tuntee, sen id:llä, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tehtäväpalkki tai valikkopalkki

Kolme widgettiä lisää on sisäänrakennettuja ja oletuksena pois päältä palkille, joka toimii kuin sen tietokoneen palkki, jolta tulit. Ne näkyvät palkissa ylä- tai alareunassa.

| Widgetti | Mikä se on | Kytke se päälle |
| --- | --- | --- |
| Ikkunaluettelo | Nykyisen työtilan ikkunat kuvakkeella ja otsikolla. Napsauta yhtä kohdistaaksesi sen tai minimoidaksesi sen, jossa olet; keskinapsautus sulkee sen | `omarchy plugin enable omarchy.window-list` |
| Valikkopalkki | Valikot käyttämällesi sovellukselle ja sen ikkunoille sekä yksi järjestelmälle, kun Omarchy-valikko ei ole palkissa | `omarchy plugin enable omarchy.menu-bar` |
| Näytön otsikko | Omarchy-versio ja vapaa muisti | `omarchy plugin enable omarchy.screen-title` |

Ikkunaluettelo ja valikkopalkki tuovat myös minimoidut ikkunat takaisin. Ilman kumpaakaan pois päältä oleva dock tulee esiin, kun ikkuna on minimoitu.

Omarchy-valikko voi kantaa sanaa logonsa vieressä, kuten Start:

```bash
omarchy bar set omarchy.menu label Start
```

Valikko avautuu näytön keskelle. Jos haluat sen avautuvan painikettaan vasten, kuten käynnistysvalikko tekee:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Palkin piilottaminen

`Super + Shift + Space` vaihtaa palkin pois päältä ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Appearance > Menu Bar > Hide_.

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

Jokainen widgetti on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat suoraan kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (mihin oikea napsautus vaihtaa) ja `verticalFormat` elävät kaikki juuri siinä, kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä keskitetään näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` roikkuvat laatikon kummallakin puolella, minkä ansiosta kello pysyy täsmälleen keskellä, kun sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widgetti kohtaan `center`, ja ne keskitetään yhdessä; jätä se tyhjäksi, ja `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö, joka kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka merkitsee**. Kunnes mukautat mitään, shell lukee Omarchyn oletustiedoston. Sillä hetkellä, kun raahaat widgettiä, suoritat `omarchy bar` -komennon tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa mukana toimitetun asettelun aina, kun haluat puhtaan alun.

Sama tiedosto sisältää myös joutoaikasi ylimmällä tasolla, avaimen `bar` ulkopuolella. Katso [joutoaika](16-toggles-idle-screensaver.md#idle).
