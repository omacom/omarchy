# Yläpalkki

Näytön yläreunassa kulkeva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa voit muuttaa kyseisiä asioita. Se on ainoa työpöydän osa, joka on aina näkyvissä, joten kannattaa tietää, mitä kaikki pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy shell -ohjelmaa, sitä yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja paneeli aukeaa heti sen sijaan, että käynnistettäisiin uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keski:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** järjestelmälokero (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: lokero, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidget ilmestyy oikealle, kun web-kamerasi on käytössä, ja siinä on sen kuvalle gamma, kontrasti ja värikylläisyys.
- Shure MV7+ -widget ilmestyy oikealle, kun kyseinen mikrofoni on kytkettynä.

## Klikkailu

Lähes jokainen widget tekee jotain vasemmalla, oikealla ja keskiklikkauksella, ja useampi reagoi myös vieritykseen. Tämän ihmiset missaavat: oikea ja keskimmäinen painike ovat ne, joiden taakse paljon hyvää piiloutuu.

| Widget | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Tarkenna kyseinen työtila tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellopaneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tuloäänen voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Vaihda akun prosenttiluvun näkyvyys | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttipaneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie kursori päälle paljastaaksesi laatikon | Klikkaa nuolta oikealla painikkeella hallitaksesi | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa ei ole yläpalkissasi heti käytössä. Mediawidget (mitä nyt soi, vierivällä kappaleella ja esittäjällä) ja mikrofoniwidget ovat molemmat sisäänrakennettuja, mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin järjesteleminen](#rearranging-the-bar) kuvataan.

## Paneelit

Kuvakkeen klikkaaminen yläpalkissa avaa paneelin, joka on kunnon ponnahdusikkuna liukusäätimillä, luetteloilla ja näppäimistönavigoinnilla pelkän työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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

Paneelit eivät ole pelkkiä lukemia. Niissä itse asia tehdään:

- **Ääni** -kohdassa on pää-äänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selaimen välilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, yhdistää ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luetteloi laitteesi yhdistä/katkaise-toiminnoilla ja akkutasolla. Uuden parittaminen käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirralla olosta (vie kursori tunnin päälle nähdäksesi, mitä se käytti) ruudun päälläoloajan rinnalla. Se myös rajoittaa latausta akun säästämiseksi (kertatäytöllä 100 %:iin matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan, sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden. Useammalla näytöllä alla oleva kartta näyttää ne kaikki suhteellisissa kooissaan: järjestä ne vetämällä yksi toisen viereen, käännä yhtä klikkaamalla sitä oikealla tai vaihda koko kokoonpano tilojen Extend ja Mirror välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon ISO-viikkonumeroilla ja kuukausien selaamisella.
- **Maailmankello** pitää jokaiselle kaupungille oman rivin, jossa on sen sää ja miten sen päivä sujuu. Haku löytää kaupunkeja aikavyöhykkeiden lisäksi, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, klikkaa sitä ja kerro, missä olet. Valitse paikka toiselta aikavyöhykkeeltä, ja järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessa. Vie kursori kaupungin päälle ja klikkaa henkilö-painiketta kertoaksesi, kuka siellä asuu: tavalliset nimet, tai `@` GitHub-tunnukset tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli toimii näppäimistöllä hiiren lisäksi: nuolet liikuttavat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa lokeron, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgetiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Install > Service_, ja molemmat tekevät enemmän kuin raportoivat tilaa. Palvelut itse käsitellään kohdassa [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee tailnetisi (sen yksityisen verkon, jonka Tailscale tekee koneistasi), vaihtaa tilien välillä ja valitsee exit node -solmun, koneen, jonka kautta internet-liikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat kyseisessä luettelossa).

Se myös selaa koneitasi. Kun yksi on valittu, `s` lähettää sille tiedostoja Taildropin, Tailscalen tiedostonsiirron, kautta, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin klikkaat. Sama terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkot](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luetteloi äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen vie sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat aukeavat myös kuvakkeistaan yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirien ja -näppäimistöjen yhdistäminen

1. Laita laite paritustilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti avautuessaan. Jos Bluetooth on pois päältä, laita se ensin päälle paneelissa.
3. Etsi laite kohdasta _AVAILABLE_ ja paina _Pair_.

Siinä kaikki. Laite siirtyy ylös kohtaan _CONNECTED_, ja siitä lähtien se yhdistyy uudelleen itse, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdassa _PAIRED_, kun se on poissa, missä voit yhdistää sen käsin _Connect_-painikkeella, katkaista sen _Disconnect_-painikkeella tai unohtaa sen _Forget_-painikkeella aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi Ääni-paneelissa.

### Sen valitseminen, mistä ääni tulee ja minne se menee

Ääni-paneelissa on kolme osaa:

- _OUTPUT_-kohdassa on äänenvoimakkuus ja jokainen paikka, minne ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näyttö HDMI:n kautta, Bluetooth-kaiutin. Klikkaa yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi.
- _INPUT_ tekee saman mikrofoneille.
- _SOURCES_ luetteloi jokaisen sovelluksen, joka tuottaa juuri nyt ääntä, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selaimen välilehden tai pelin koskematta muihin. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odottaisit, ja `Alt` äänenvoimakkuuden noston tai laskun kanssa liikkuu hienommilla askelilla. `Shift + Mute` hyppää seuraavaan lähtöön, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mitä on yhdistetty |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Parita, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan lähtöön |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista sen mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Keskellä oleva pieni rypäs on ilmaisimet-widget. Nämä ovat tilakuvakkeita päälle laittamillesi tiloille: älä häiritse, yövalo, jonoon laitettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaiset varoitukset, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie kursori aivan niiden viereen, missä epäaktiiviset olisivat, ja ne häivyttäytyvät näkyviin himmennettyinä, joten voit klikata yhtä laittaaksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen klikkaaminen sammuttaa sen taas. Yksi lisää on vain tilaa varten: etäistunto syttyy punaisena, kun joku on yhdistetty tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Jos haluat mieluummin niiden olevan aina näkyvissä, aseta `alwaysShow` arvoon `true` kohdan `omarchy.indicators` merkinnässä [asetustiedostossa](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Ilmaisimet-widgetejä voi olla useampi kuin yksi, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin järjesteleminen

Sinun ei tarvitse avata asetustiedostoa asioiden siirtämiseen. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja vedä sitä kohti toista näytön reunaa, ja palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna käyvät kaikki, ja jokainen widget mukautuu (pystypalkit siirtyvät kompakteihin vain-kuvake-muotoihin). Klikkaus ja pohjassa pitäminen käynnistää saman vedon.
- **Vaihda sen taustaa.** Kaksoisklikkaa samaa tyhjää tilaa vasemmalla painikkeella selataksesi palkin taustaa läpinäkyvästä lasimaiseen ja läpinäkymättömään.
- **Siirrä widgetiä.** Vedä mitä tahansa widgetiä järjestelläksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa sille, minne se laskeutuu.

Palkin keskikohta on laatikko: mikä tahansa siinä on, pysyy keskitettyinä yhtenä ryhmänä, ja sen kummallakin puolella olevat widgetit riippuvat sen reunoista. Kun vedät widgetiä, laatikko näkyy ääriviivana, tai viivana palkin poikki kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widget, jonka haluat olevan saatavilla mutta ei aina näkyvissä, voi mennä lokeron laatikkoon: vedä se lokeron päälle, ja laatikko aukeaa ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, ilmestyy aina kun laatikkokin ilmestyy, ja pitää laatikkonsa auki, kun sen paneeli on ylhäällä. Vedä se takaisin ulos palkille laittaaksesi sen takaisin.

Jos valitset mieluummin valikosta, kohdassa _Appearance > Menu Bar_ on sijainti, ja _Bar Background_ valitsee, miten palkki piirretään: _Opaque Bar_, _Glassy Bar_ (läpikuultava, takana oleva sumennettuna) tai _Clear Bar_.

Samoille asioille on komennot, mitä haluat [dotfiles](44-dotfiles.md)-asennusta varten:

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

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Appearance > Menu Bar > Hide Bar_.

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

Jokainen widget on yksi merkintä yhdessä viidestä layout-taulukosta, ja sen asetukset ovat samalla rivillä kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (mihin oikea klikkaus selaa) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä oleva keskitetään näytöllä yhtenä ryhmänä. `centerBegin` ja `centerEnd` riippuvat laatikon kummaltakin puolelta, minkä ansiosta kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widget kohtaan `center`, ja ne keskitetään yhdessä; jätä se tyhjäksi, ja `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka ratkaisee**. Kunnes mukautat mitään, shell lukee Omarchyn oletustiedoston. Sillä hetkellä kun vedät widgetiä, ajat komennon `omarchy bar` tai muokkaat tiedostoa itse, se on sinun. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa toimitetun asettelun aina, kun haluat puhtaan pöydän.

Sama tiedosto pitää myös idle-ajoituksesi ylätasolla, avaimen `bar` ulkopuolella. Katso [idle](16-toggles-idle-screensaver.md#idle).
