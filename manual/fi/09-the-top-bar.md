# Yläpalkki

Näytön yläreunassa kulkeva kaista on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa voit muuttaa näitä asioita. Se on työpöydän ainoa osa, joka on aina näkyvissä, joten kannattaa tietää, mitä kaikki ne pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy-kuorta, sitä yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti kaikkeen muuhun ja paneeli avautuu heti sen sijaan, että käynnistyisi uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osaa:

- **Vasemmalla:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tila[ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchyn päivitysmerkki.
- **Oikealla:** järjestelmälokero (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen osa: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea osa: lokero, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidgetti ilmestyy oikealle, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja saturaatio.
- Shure MV7+ -widgetti ilmestyy oikealle, kun kyseinen mikrofoni on kytkettynä.

## Klikkailu

Lähes jokainen widgetti tekee jotain vasemmalla, oikealla ja keskiklikkauksella, ja useampi reagoi myös vieritykseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskipainike kätkevät paljon hyvää tavaraa.

| Widgetti | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Siirrä kohdistus kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda otsikon muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellopaneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tuloäänen voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Näytä/piilota akun prosentti | — |
| Media | Toista/tauko | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agentit-paneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie osoitin päälle paljastaaksesi laatikon | Oikea klikkaus chevroniin hallintaa varten | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa ei ole yläpalkissasi heti käytössä. Mediawidgetti (mitä nyt soi, vierivällä kappaleella ja artistilla) ja mikrofoniwidgetti ovat molemmat sisäänrakennettuja, mutta oletuksena poissa käytöstä. Lisää ne, jos haluat, kuten kohdassa [palkin uudelleenjärjestely](#rearranging-the-bar) kuvataan.

## Paneelit

Yläpalkin kuvakkeen klikkaaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimillä, luetteloilla ja näppäimistönavigoinnilla työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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
| `Super + Ctrl + 1-9` | Vaihda oikean osan n:nnen paneelin näkyvyyttä |

Bluetooth, Ääni, Näyttö ja Virta ovat myös Omarchy-valikossa kohdassa _Setup > Hardware_, ja Wi-Fi kohdassa _Setup > Network_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä lukemia. Niissä teet asian oikeasti:

- **Ääni** -paneelissa on päääänenvoimakkuuden liukusäädin, lähtölaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selainvälilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, yhdistää ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luetteloi laitteesi sekä yhdistä/katkaise-toiminnot ja akkutasot. Uuden parin muodostaminen on käsitelty kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirralla oloajasta (vie osoitin tunnin päälle nähdäksesi, mitä se käytti) näytön päälläoloajan rinnalla. Se myös rajoittaa latausta akun säästämiseksi (kertatäytöllä 100 %:iin matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC-virralle).
- **Näyttö** näyttää yhden näytön kerrallaan sen kirkkaudella, tekstikoolla, skaalauksella, resoluutiolla ja virkistystaajuudella. Kun näyttöjä on enemmän kuin yksi, alla oleva kartta näyttää ne kaikki suhteellisissa koissaan: raahaa yksi toisen viereen järjestääksesi ne, klikkaa yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano Extend- ja Mirror-tilojen välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon ISO-viikkonumeroilla ja kuukausien selaamisella.
- **Maailmankello** pitää rivin kutakin kaupunkia kohden sen säällä ja sillä, miten sen päivä sujuu. Haku löytää paikkakuntia sekä aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos ylärivi nimeää väärän kaupungin, klikkaa sitä ja kerro, missä olet. Valitse paikka toiselta aikavyöhykkeeltä, niin järjestelmän kellokin siirtyy sinne, mikä on kätevää matkustaessa. Vie osoitin kaupungin päälle ja klikkaa henkilö-painiketta kertoaksesi, kuka siellä asuu: tavallisia nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsakin mukaan.

Jokainen paneeli tottelee myös näppäimistöä hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osassa, ohittaen lokeron, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgettiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Install > Service_, ja molemmat tekevät muutakin kuin raportoivat tilan. Itse palveluista katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee tailnetisi (sen yksityisverkon, jonka Tailscale muodostaa koneistasi), vaihtaa tilien välillä ja valitsee exit node -solmun, koneen, jonka kautta internetliikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat tuossa luettelossa).

Se myös selaa koneitasi. Kun yksi on valittu, `s` lähettää siihen tiedostoja Taildropilla, Tailscalen tiedostonsiirrolla, joka on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin klikkaat. Sama asia terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luetteloi äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen vie sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat avautuvat myös niiden kuvakkeista yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirien ja -näppäimistöjen yhdistäminen

1. Aseta laite parinmuodostustilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti avautuessaan. Jos Bluetooth on pois päältä, laita se ensin päälle paneelissa.
3. Etsi laite kohdasta _AVAILABLE_ ja paina _Pair_.

Siinä kaikki. Laite siirtyy ylös kohtaan _CONNECTED_, ja siitä lähtien se yhdistää itsensä uudelleen, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdassa _PAIRED_, kun se on poissa, jossa voit _Connect_-toiminnolla yhdistää sen käsin, _Disconnect_-toiminnolla katkaista sen tai _Forget_-toiminnolla unohtaa sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi Ääni-paneelissa.

### Äänen lähtö- ja tulolaitteen valitseminen

Ääni-paneelissa on kolme osaa:

- _OUTPUT_ -kohdassa on äänenvoimakkuus ja jokainen paikka, johon ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näyttö HDMI:n kautta, Bluetooth-kaiutin. Klikkaa yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi. Melunvaimennuksella varustetut AirPods näyttävät täällä myös akkunsa ja kolme kuuntelutilaa: _Noiseless_ sulkee maailman ulkopuolelle, _Adaptive_ mukautuu siihen ja _Transparent_ päästää sen sisään.
- _INPUT_ tekee saman mikrofoneille.
- _SOURCES_ luetteloi jokaisen sovelluksen, joka tuottaa ääntä juuri nyt, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selainvälilehden tai pelin koskematta muihin. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odottaisit, ja `Alt` yhdessä äänenvoimakkuuden noston tai laskun kanssa liikkuu hienommilla askelilla. `Shift + Mute` hyppää seuraavaan lähtöön, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mitä on yhdistetty |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Muodosta pari, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan lähtöön |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Keskellä oleva pieni ryväs on ilmaisimet-widgetti. Nämä ovat tilakuvakkeita tiloille, jotka olet kytkenyt päälle: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaisia varoituksia, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie osoitin aivan niiden viereen, kohtaan, jossa ei-aktiiviset olisivat, niin ne häivytetään näkyviin himmeinä, joten voit klikata yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen klikkaaminen kytkee sen takaisin pois. Yksi lisää on vain tilaa varten: etäistunto syttyy punaisena, kun joku on yhdistetty tähän koneeseen gliffin kautta. Itse tilat on käsitelty kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Jos haluaisit mieluummin niiden olevan aina näkyvissä, aseta `alwaysShow` arvoon `true` merkinnälle `omarchy.indicators` kohdassa [määritystiedosto](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Sinulla voi olla useampi kuin yksi ilmaisimet-widgetti, joten eri osat voivat näyttää eri osajoukkoja.

## Palkin uudelleenjärjestely

Sinun ei tarvitse avata määritystiedostoa asioiden siirtämiseen. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja raahaa sitä kohti toista näytön reunaa, niin palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen widgetti mukautuu (pystypalkit palaavat kompakteihin vain kuvakkeet näyttäviin muotoihin). Klikkaus ja pitäminen painettuna käynnistää saman raahauksen.
- **Vaihda sen taustaa.** Kaksois-klikkaa vasemmalla samaa tyhjää tilaa selataksesi palkin taustaa läpinäkyvästä lasiseen ja läpinäkymättömään.
- **Siirrä widgettiä.** Raahaa mitä tahansa widgettiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osaan. Muut widgetit liukuvat erilleen tehdäkseen tilaa kohtaan, johon se laskeutuu.

Palkin keskikohta on laatikko: mikä tahansa siinä on, pysyy keskitettynä yhtenä ryhmänä, ja sen kummallakin puolella olevat widgetit roikkuvat sen reunoista. Kun raahaat widgettiä, laatikko näkyy ääriviivana, tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa siihen tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widgetti, jonka haluat olevan saatavilla mutta ei aina näkyvissä, voi mennä lokeron laatikkoon: raahaa se lokeron päälle, niin laatikko avautuu ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina kun laatikkokin näkyy, ja pitää laatikkonsa auki, kun sen paneeli on esillä. Raahaa se takaisin ulos palkille palauttaaksesi sen.

Jos valitset mieluummin valikosta, _Appearance > Menu Bar_ -kohdassa on sijainti, ja _Background_ valitsee, miten palkki piirretään: _Opaque_, _Glassy_ (läpinäkyvä, sen takana oleva sumentuneena) tai _Clear_.

Samoille asioille on komennot, mitä haluat [dotfiles](44-dotfiles.md)-asetelmaa varten:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetin lisäämiseen tai poistamiseen kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen widgetin, jonka kuori tuntee, sen id:llä, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tehtäväpalkki tai valikkopalkki

Kolme widgettiä lisää on sisäänrakennettu ja oletuksena pois käytöstä palkkia varten, joka toimii kuten sen tietokoneen palkki, jolta tulit. Ne näkyvät palkissa ylhäällä tai alhaalla.

| Widgetti | Mikä se on | Kytke se päälle |
| --- | --- | --- |
| Ikkunaluettelo | Työtilan ikkunat kuvakkeen ja otsikon mukaan. Klikkaa yhtä kohdistaaksesi siihen tai minimoidaksesi sen, jossa olet; keskiklikkaus sulkee sen | `omarchy plugin enable omarchy.window-list` |
| Valikkopalkki | Valikot sovellukselle, jossa olet, ja sen ikkunoille, sekä yksi järjestelmälle, kun Omarchy-valikko ei ole palkissa | `omarchy plugin enable omarchy.menu-bar` |
| Näytön otsikko | Omarchy-versio ja vapaa muisti | `omarchy plugin enable omarchy.screen-title` |

Ikkunaluettelo ja valikkopalkki tuovat myös minimoidut ikkunat takaisin, joten kumman tahansa ollessa päällä voit kytkeä telakan pois ja silti minimoida.

Omarchy-valikossa voi olla sana logonsa vieressä, kuten Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Appearance > Menu Bar > Hide_.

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

Jokainen widgetti on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat samalla rivillä kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (mihin oikea klikkaus selaa) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä oleva on keskitetty näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` roikkuvat laatikon kummaltakin puolelta, minkä ansiosta kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita `center`-kohtaan useampi kuin yksi widgetti, niin ne keskitetään yhdessä; jätä se tyhjäksi, niin `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka ratkaisee**. Kunnes mukautat mitään, kuori lukee Omarchyn oletustiedoston. Sillä hetkellä, kun raahaat widgettiä, suoritat `omarchy bar` -komennon tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa mukana toimitetun asettelun aina, kun haluat puhtaan pöydän.

Sama tiedosto pitää myös joutoajoituksesi ylätasolla, `bar`-avaimen ulkopuolella. Katso [jouto](16-toggles-idle-screensaver.md#idle).
