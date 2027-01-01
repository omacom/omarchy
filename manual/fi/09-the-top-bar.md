# Yläpalkki

Näytön yläreunassa oleva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja kaiken muun tilan, ja jokainen sen kuvake avaa paneelin, jossa muutat niitä asioita. Se on ainoa työpöydän osa, joka on aina näkyvissä, joten kannattaa tietää, mitä kaikki ne pienet glyfit tekevät.

Yläpalkki on osa Omarchy-kuorta, sitä samaa ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti kaikkeen muuhun ja paneeli aukeaa heti sen sijaan, että käynnistettäisiin uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilaindikaattorit.
- **Keskellä:** tila[indikaattorit](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** ilmaisinalue (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta. Kun useampi ihminen [jakaa tietokoneen](49-security.md#sharing-a-computer), lopussa on kuvake heidän välillään vaihtamiseen.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilaindikaattorit, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: ilmaisinalue, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain silloin, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidget ilmestyy oikealle, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja värikylläisyys.
- Shure MV7+ -widget ilmestyy oikealle, kun kyseinen mikrofoni on kytkettynä.

## Klikkaaminen

Lähes jokainen widget tekee jotain vasemmalla, oikealla ja keskimmäisellä napsautuksella, ja useampi reagoi myös vieritykseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskimmäinen painike ovat ne paikat, joihin paljon hyvää tavaraa piiloutuu.

| Widget | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Kohdista kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda nimikkeen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellon paneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Näytä/piilota akun prosentti | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttien paneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Ilmaisinalue | Vie hiiri päälle, niin laatikko paljastuu | Hallitse napsauttamalla chevron-kuvaketta oikealla | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa oleva ei ole yläpalkissasi heti käytössä. Mediawidget (mikä nyt soi, vierivällä kappaleella ja esittäjällä) ja mikrofoniwidget ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä. Lisää ne, jos haluat ne, kuten kohdassa [palkin järjesteleminen](#rearranging-the-bar) kuvataan.

## Paneelit

Kuvakkeen napsauttaminen yläpalkissa avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimillä, luetteloilla ja näppäimistönavigoinnilla työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin glyfiin:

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
| `Super + Ctrl + 1-9` | Näytä/piilota n:s paneeli oikeassa osiossa |

Bluetooth, Audio, Display ja Power ovat myös Omarchy-valikossa kohdassa _Setup > Hardware_, ja Wi-Fi kohdassa _Setup > Network_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä lukemia. Niissä teet asian oikeasti:

- **Äänessä** on pää-äänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selainvälilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, yhdistää ja antaa sinun valita DNS-palveluntarjoajan.
- **Bluetooth** luettelee laitteesi yhdistä/katkaise-yhteys-painikkeilla ja akkutasojen kanssa. Uuden parin muodostaminen käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja virrassa oloajasta (vie hiiri tunnin päälle nähdäksesi, mitä se käytti) näyttösi päälläoloajan rinnalla. Se myös rajoittaa lataamista akun säästämiseksi (kertatäytöllä 100 %:iin matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden kanssa. Kun näyttöjä on useampi kuin yksi, alla oleva kartta näyttää ne kaikki niiden suhteellisissa kooissa: raahaa yksi toisen viereen järjestääksesi ne, napsauta yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano Extend- ja Mirror-tilojen välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon ISO-viikkonumeroilla ja kuukausittain siirtymisellä.
- **Maailmankello** pitää rivin kaupunkia kohden sen sään ja sen päivän kulun kanssa. Haku löytää kaupunkeja yhtä hyvin kuin aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, napsauta sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, ja järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessasi. Vie hiiri kaupungin päälle ja napsauta henkilöpainiketta kertoaksesi, kuka siellä asuu: pelkät nimet tai `@` GitHub-tunnukset tuodaksesi heidän kasvonsa mukaan.

Jokainen paneeli ottaa vastaan myös näppäimistön hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa ilmaisinalueen, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgetiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Install > Service_, ja molemmat tekevät muutakin kuin raportoivat tilasta. Itse palvelut ovat kohdassa [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää tailnetiisi (Tailscalen koneistasi tekemään yksityisverkkoon) ja katkaisee yhteyden siihen, vaihtaa tilien välillä ja valitsee poistumissolmun, koneen, jonka kautta internet-liikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat tuossa luettelossa).

Se myös selaa koneitasi. Kun yksi on valittuna, `s` lähettää tiedostoja sille Taildropilla, Tailscalen tiedostonsiirrolla, joka on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin napsautat. Sama asia terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luettelee äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen vie sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Audio näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat aukeavat myös niiden kuvakkeista yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirten ja -näppäimistöjen yhdistäminen

1. Aseta laite parinmuodostustilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeeseen, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti auetessaan. Jos Bluetooth on pois päältä, kytke se ensin päälle paneelissa.
3. Etsi laite kohdan _AVAILABLE_ alta ja paina _Pair_.

Siinä kaikki. Laite siirtyy ylös kohtaan _CONNECTED_, ja siitä lähtien se yhdistyy uudelleen itse, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdassa _PAIRED_, kun se on poissa, missä voit _Connect_ sen käsin, _Disconnect_ sen tai _Forget_ sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi Ääni-paneelissa.

### Äänen ulostulon ja sisääntulon valitseminen

Ääni-paneelissa on kolme osaa:

- _OUTPUT_ sisältää äänenvoimakkuuden ja jokaisen paikan, johon ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näyttö HDMI:n kautta, Bluetooth-kaiutin. Napsauta yhtä lähettääksesi kaiken sinne, mukaan lukien sen, mikä jo soi. Melunvaimennuksella varustetut AirPods-tuotteet näyttävät myös akkunsa ja kolme kuuntelutilaansa täällä: _Noiseless_ sulkee maailman ulos, _Adaptive_ mukautuu siihen ja _Transparent_ päästää sen sisään.
- _INPUT_ tekee saman mikrofoneille.
- _SOURCES_ luettelee jokaisen sovelluksen, joka juuri nyt tuottaa ääntä, oman äänenvoimakkuutensa kanssa, joten voit hiljentää yhden selainvälilehden tai pelin koskematta muuhun. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sitä, mitä odottaisitkin, ja `Alt` äänenvoimakkuuden noston tai laskun kanssa liikkuu hienommilla askelilla. `Shift + Mute` hyppää seuraavaan lähtöön, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistettynä |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistettuna uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Muodosta pari, luota ja yhdistä laite nimen tai osoitteen perusteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan lähtöön |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Indikaattorit

Pieni rypäs keskellä on indikaattorit-widget. Nämä ovat tilaglyfejä kytkemillesi tiloille: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä varoitukset, useimmissa teemoissa punaisina, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie hiiri aivan niiden viereen, siihen missä inaktiiviset olisivat, ja ne haalistuvat näkyviin himmeinä, joten voit napsauttaa yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen napsauttaminen kytkee sen takaisin pois. Yksi lisää on pelkkä tila: etäistunto syttyy punaisena, kun joku on yhdistettynä tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Kun [Omarchy Dictation](15-text-extraction-dictation.md) kuuntelee, palkkiin ilmestyy mikrofoni. Napsauta sitä lopettaaksesi tallennuksen ja liittääksesi tekstin.

Jos haluat mieluummin niiden olevan aina näkyvissä, aseta `alwaysShow` arvoon `true` kohteen `omarchy.indicators` kohdalla [määritystiedostossa](#the-config-file). Ja jos välität vain joistain niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Sinulla voi olla useampi kuin yksi indikaattorit-widget, joten eri osiot voivat näyttää eri alijoukkoja.

## Palkin järjesteleminen

Sinun ei tarvitse avata määritystiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja raahaa sitä kohti toista näytön reunaa, ja palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna käyvät kaikki, ja jokainen widget mukautuu (pystypalkit palaavat kompakteihin pelkän kuvakkeen muotoihin). Napsautus ja pitäminen aloittaa saman raahauksen.
- **Muuta sen taustaa.** Kaksoisnapsauta vasemmalla samaa tyhjää tilaa selataksesi palkin taustan kirkkaasta lasiseen ja läpinäkymättömään.
- **Siirrä widgetiä.** Raahaa mitä tahansa widgetiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa siihen, mihin se laskeutuu.

Palkin keskikohta on laatikko: mikä tahansa siinä on, pysyy keskitettyinä yhtenä ryhmänä, ja sen molemmin puolin olevat widgetit roikkuvat sen reunoista. Kun raahaat widgetiä, laatikko näkyy ääriviivana, tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widgetin, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi laittaa ilmaisinalueen laatikkoon: raahaa se ilmaisinalueelle, ja laatikko aukeaa ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun laatikko näkyy, ja pitää laatikkonsa auki, kun sen paneeli on ylhäällä. Raahaa se takaisin ulos palkille laittaaksesi sen takaisin.

Jos valitset mieluummin valikosta, _Appearance > Menu Bar_ sisältää sijainnin, ja _Background_ valitsee, miten palkki piirretään: _Opaque_, _Glassy_ (läpinäkyvä, sen takana oleva sumentuneena) tai _Clear_.

Samoilla asioilla on komennot, mikä on se, mitä haluat [dotfiles](44-dotfiles.md)-kokoonpanoon:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lisätäksesi tai poistaaksesi widgetin kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen widgetin, jonka kuori tuntee, sen id:n kanssa, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tehtäväpalkki tai valikkopalkki

Kolme widgetiä lisää on sisäänrakennettuja ja oletuksena pois päältä palkille, joka toimii kuten sen tietokoneen palkki, jolta tulit. Ne näkyvät palkissa ylä- tai alareunassa.

| Widget | Mikä se on | Ota se käyttöön |
| --- | --- | --- |
| Window list | Työtilan ikkunat kuvakkeen ja otsikon mukaan. Napsauta yhtä kohdistaaksesi siihen tai pienentääksesi sen, jossa olet; keskinapsautus sulkee sen | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Valikot käyttämällesi sovellukselle ja sen ikkunoille sekä yksi järjestelmälle, kun Omarchy-valikko ei ole palkissa | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Omarchy-versio ja vapaana oleva muisti | `omarchy plugin enable omarchy.screen-title` |

Window list ja Menu bar tuovat myös pienennetyt ikkunat takaisin. Ilman kumpaakaan pois päältä oleva dock tulee esiin, kun ikkuna on pienennettynä.

Omarchy-valikko voi kantaa sanaa logonsa vieressä, kuten Start:

```bash
omarchy bar set omarchy.menu label Start
```

Valikko aukeaa näytön keskelle. Saadaksesi sen aukeamaan sen painiketta vasten sen sijaan, kuten käynnistysvalikko tekee:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Appearance > Menu Bar > Hide_.

## Määritystiedosto

Kaikki se tallennetaan tiedostoon `~/.config/omarchy/shell.json` avaimen `bar` alle. Tässä on karsittu versio:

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

Jokainen widget on yksi merkintä yhdessä viidestä layout-taulukosta, ja sen asetukset ovat samalla rivillä kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia ole. Kellon `format`, `formatAlt` (mihin oikea napsautus selaa) ja `verticalFormat` ovat kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on laatikko palkin keskellä: kaikki siinä oleva keskitetään näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` roikkuvat laatikon molemmin puolin, minkä ansiosta kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widget kohtaan `center`, ja ne keskitetään yhdessä; jätä se tyhjäksi, ja `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö, joka kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, jolla on merkitystä**. Kunnes mukautat mitään, kuori lukee Omarchyn oletustiedoston. Sillä hetkellä kun raahaat widgetiä, suoritat `omarchy bar` tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa mukana toimitetun asettelun, milloin tahansa haluat puhtaan pöydän.

Sama tiedosto sisältää myös joutokäyntiajoituksesi ylimmällä tasolla avaimen `bar` ulkopuolella. Katso [joutokäynti](16-toggles-idle-screensaver.md#idle).
