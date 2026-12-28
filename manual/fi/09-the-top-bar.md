# Yläpalkki

Näytön yläreunassa kulkeva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa voit muuttaa kyseisiä asioita. Se on ainoa työpöydän osa, joka on aina näytössä, joten kannattaa tietää, mitä kaikki nuo pienet merkit tekevät.

Yläpalkki on osa Omarchy shelliä, yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja siksi paneeli aukeaa välittömästi sen sijaan, että käynnistäisi uuden sovelluksen.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** järjestelmälokero (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen osa: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilan ilmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea osa: lokero, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttömenetelmän.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Oikealla näkyy kamerawidgetti, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja saturaatio.
- Oikealla näkyy Shure MV7+ -widgetti, kun kyseinen mikrofoni on kytkettynä.

## Klikkaaminen

Lähes jokainen widgetti tekee jotain vasemmalla, oikealla ja keskimmäisellä klikkauksella, ja useampi reagoi vierittämiseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskimmäinen painike ovat paikkoja, joihin paljon hyvää tavaraa piiloutuu.

| Widgetti | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Tarkenna kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellon paneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon äänenvoimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Kytke akun prosentti päälle/pois | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttien paneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie hiiri päälle paljastaaksesi laatikon | Napsauta nuolta oikealla hallitaksesi | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa oleva ei ole yläpalkissasi heti käytössä. Mediawidgetti (mitä nyt soi, vierivällä kappaleella ja artistilla) ja mikrofoniwidgetti ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä. Lisää ne, jos haluat ne, kuten kohdassa [palkin järjestäminen uudelleen](#rearranging-the-bar) kuvataan.

## Paneelit

Kuvakkeen klikkaaminen yläpalkissa avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimillä, luetteloilla ja näppäimistönavigoinnilla työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin merkkiin:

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
| `Super + Ctrl + 1-9` | Kytke oikean osion n:s paneeli päälle/pois |

Bluetooth, Ääni, Näyttö ja Virta ovat myös Omarchy-valikossa kohdassa _Määritys > Laitteisto_, ja Wi-Fi kohdassa _Määritys > Verkko_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä lukemia. Niissä teet asian oikeasti:

- **Äänessä** on pää-äänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selaimen välilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, yhdistää ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luettelee laitteesi yhdistä/katkaise-yhteys-toiminnoilla ja akkutasolla. Uuden pariliitos käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirralla oloajasta (vie hiiri tunnin päälle nähdäksesi, mitä se käytti) näyttö päällä -aikasi rinnalla. Se myös rajoittaa latausta säästääkseen akkua (kertatäytöllä 100 %:iin matkustamista varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan sen kirkkaudella, tekstikoolla, skaalauksella, resoluutiolla ja virkistystaajuudella. Kun näyttöjä on useampi kuin yksi, alla oleva kartta näyttää ne kaikki suhteellisissa koissaan: raahaa yksi toisen viereen järjestääksesi ne, napsauta yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano Extend- ja Mirror-tilojen välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon ISO-viikkonumeroilla ja kuukausivaihdolla.
- **Maailmankello** pitää rivin kaupunkia kohti, sen säällä ja sillä, miten sen päivä sujuu. Haku löytää kaupunkeja aikavyöhykkeiden lisäksi, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, napsauta sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, ja järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessasi. Vie hiiri kaupungin päälle ja napsauta henkilö-painiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli ottaa vastaan myös näppäimistön hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa, ohittaen lokeron, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgettiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Asenna > Palvelu_, ja molemmat tekevät enemmän kuin raportoivat tilan. Katso palveluista itsestään kohdasta [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee tailnetisi (yksityisen verkon, jonka Tailscale tekee koneistasi), vaihtaa tilien välillä ja valitsee exit noden, koneen, jonka kautta internet-liikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat tuossa luettelossa).

Se selaa myös koneitasi. Kun yksi on valittu, `s` lähettää sille tiedostoja Taildropilla, Tailscalen tiedostonsiirrolla, joka on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin klikkaat. Sama asia terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luettelee äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen ottaa sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimellä `Super + Ctrl + A` ja Bluetooth näppäimellä `Super + Ctrl + B`. Molemmat aukeavat myös kuvakkeistaan yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirien ja -näppäimistöjen yhdistäminen

1. Laita laite pariliitostilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se skannaa heti auetessaan. Jos Bluetooth on pois päältä, kytke se ensin päälle paneelissa.
3. Etsi laite kohdasta _SAATAVILLA_ ja paina _Pariliitä_.

Siinä kaikki. Laite siirtyy ylös kohtaan _YHDISTETTY_, ja siitä lähtien se yhdistää uudelleen itse, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdassa _PARILIITETTY_, kun se on poissa, missä voit _Yhdistää_ sen käsin, _Katkaista_ sen yhteyden tai _Unohtaa_ sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi Ääni-paneelissa.

### Äänen tulon ja lähdön valitseminen

Ääni-paneelissa on kolme osaa:

- _LÄHTÖ_ sisältää äänenvoimakkuuden ja jokaisen paikan, johon ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näytön HDMI:n kautta, Bluetooth-kaiuttimen. Napsauta yhtä lähettääksesi kaiken sinne, mukaan lukien sen, mikä jo soi. Melunvaimennuksella varustetut AirPodsit näyttävät myös akkunsa ja kolme kuuntelutilaansa täällä: _Äänetön_ sulkee maailman pois, _Mukautuva_ sopeutuu siihen ja _Läpinäkyvä_ päästää sen sisään.
- _TULO_ tekee saman mikrofoneille.
- _LÄHTEET_ luettelee jokaisen sovelluksen, joka parhaillaan tuottaa ääntä, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selaimen välilehden tai pelin koskematta muihin. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odottaisit, ja `Alt` äänenvoimakkuus ylös- tai alas-näppäimen kanssa liikkuu hienommissa askelissa. `Shift + Mute` hyppää seuraavaan lähtöön, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistetty |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistettuna uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Pariliitä, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan lähtöön |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista sen mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Pieni rypäs keskellä on ilmaisimet-widgetti. Nämä ovat tilamerkkejä päälle kytkemillesi tiloille: älä häiritse, yövalo, jonoon laitettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaiset varoitukset, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie hiiri aivan niiden viereen, missä ei-aktiiviset olisivat, ja ne häivyttäytyvät näkyviin himmennettyinä, joten voit napsauttaa yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen napsauttaminen kytkee sen takaisin pois. Yksi lisää on vain tila: etäistunto syttyy punaisena, kun joku on yhteydessä tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Kun [Omarchy Dictation](15-text-extraction-dictation.md) kuuntelee, palkkiin ilmestyy mikrofoni. Napsauta sitä lopettaaksesi tallennuksen ja liittääksesi tekstin.

Jos haluat mieluummin niiden olevan aina näkyvissä, aseta `alwaysShow` arvoon `true` merkinnässä `omarchy.indicators` [asetustiedostossa](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Sinulla voi olla useampi kuin yksi ilmaisimet-widgetti, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin järjestäminen uudelleen

Sinun ei tarvitse avata asetustiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskiosan ympärillä ja raahaa se kohti toista näytön reunaa, ja palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen widgetti mukautuu (pystypalkit palaavat kompakteihin vain-kuvake-muotoihin). Klikkaus ja pidä aloittaa saman raahauksen.
- **Vaihda sen taustaa.** Kaksoisnapsauta vasemmalla samaa tyhjää tilaa vaihtaaksesi palkin taustan kirkkaasta lasimaiseen ja läpinäkymättömään.
- **Siirrä widgettiä.** Raahaa mitä tahansa widgettiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa sille, mihin se laskeutuu.

Palkin keskiosa on laatikko: mikä tahansa siinä on, pysyy keskitettyinä yhtenä ryhmänä, ja sen molemmin puolin olevat widgetit riippuvat sen reunoista. Kun raahaat widgettiä, laatikko näkyy ääriviivana tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widgetin, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi laittaa lokeron laatikkoon: raahaa se lokeron päälle, ja laatikko aukeaa ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun laatikko näkyy, ja pitää laatikkonsa auki, kun sen paneeli on ylhäällä. Raahaa se takaisin ulos palkille laittaaksesi sen takaisin.

Jos valitset mieluummin valikosta, _Ulkoasu > Valikkopalkki_ sisältää sijainnin, ja _Tausta_ valitsee, miten palkki piirretään: _Läpinäkymätön_, _Lasimainen_ (läpinäkyvä, sen takana oleva sumentuneena) tai _Kirkas_.

Samoilla asioilla on komennot, mikä on se, mitä haluat [dotfiles](44-dotfiles.md)-kokoonpanoon:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lisätäksesi tai poistaaksesi widgetin kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen widgetin, jonka shell tuntee, sen id:llä, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tehtäväpalkki tai valikkopalkki

Kolme widgettiä lisää on sisäänrakennettu ja oletuksena pois päältä palkille, joka toimii kuten sen tietokoneen palkki, jolta tulit. Ne näkyvät palkissa ylä- tai alareunassa.

| Widgetti | Mikä se on | Ota se käyttöön |
| --- | --- | --- |
| Ikkunaluettelo | Työtilan ikkunat kuvakkeella ja otsikolla. Napsauta yhtä tarkentaaksesi siihen tai pienentääksesi sen, jossa olet; keskinapsautus sulkee sen | `omarchy plugin enable omarchy.window-list` |
| Valikkopalkki | Valikot käyttämällesi sovellukselle ja sen ikkunoille sekä yksi järjestelmälle, kun Omarchy-valikko ei ole palkissa | `omarchy plugin enable omarchy.menu-bar` |
| Näytön otsikko | Omarchy-versio ja vapaa muisti | `omarchy plugin enable omarchy.screen-title` |

Ikkunaluettelo ja valikkopalkki tuovat myös pienennetyt ikkunat takaisin. Ilman kumpaakaan pois päältä oleva dock tulee esiin, kun ikkuna on pienennetty.

Omarchy-valikko voi kantaa sanaa logonsa vieressä, kuten Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Ulkoasu > Valikkopalkki > Piilota_.

## Asetustiedosto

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

Jokainen widgetti on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat suoraan kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia ole. Kellon `format`, `formatAlt` (mihin oikea napsautus vaihtaa) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on laatikko palkin keskellä: kaikki siinä on keskitetty näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` riippuvat laatikon kummallakin puolella, mikä on tapa, jolla kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widgetti kohtaan `center`, ja ne keskitetään yhdessä; jätä se tyhjäksi, ja `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö, joka kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka ratkaisee**. Kunnes mukautat mitään, shell lukee Omarchyn oletustiedoston. Heti kun raahaat widgetin, suoritat `omarchy bar` -komennon tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten uudet oletuswidgetit tulevissa Omarchy-julkaisuissa eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` laittaa toimitetun asettelun takaisin aina, kun haluat puhtaan pöydän.

Sama tiedosto sisältää myös lepotilan ajoituksesi ylätasolla, avaimen `bar` ulkopuolella. Katso [lepotila](16-toggles-idle-screensaver.md#idle).
