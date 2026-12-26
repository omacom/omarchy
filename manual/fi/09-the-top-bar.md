# Yläpalkki

Näytön yläreunassa kulkeva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa muutat kyseisiä asioita. Se on työpöydän ainoa osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki nuo pienet merkit tekevät.

Yläpalkki on osa Omarchy shelliä, sitä yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja siksi paneeli aukeaa heti sen sijaan, että käynnistyisi uusi sovellus.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** ilmaisinalue (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: ilmaisinalue, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutamat niistä näkyvät vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidget ilmestyy oikealle, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja kylläisyys.
- Shure MV7+ -widget ilmestyy oikealle, kun kyseinen mikrofoni on kytkettynä.

## Klikkailu

Lähes jokainen widget tekee jotakin vasemmalla, oikealla ja keskiklikkauksella, ja useampi reagoi vieritykseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskimmäinen painike ovat paikkoja, joihin paljon hyvää tavaraa piiloutuu.

| Widget | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi pääte | — |
| Työtilat | Siirry kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Kierrä tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellon paneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Koko sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Näytä/piilota akun prosentti | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttipaneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Ilmaisinalue | Paljasta laatikko viemällä hiiri päälle | Klikkaa kulmamerkkiä oikealla hallitaksesi | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa oleva ei ole yläpalkissasi heti käytössä. Mediawidget (mikä soi parhaillaan, vierivä kappale ja artisti mukanaan) ja mikrofoniwidget ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin järjestäminen uudelleen](#rearranging-the-bar) kerrotaan.

## Paneelit

Yläpalkin kuvakkeen klikkaaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimineen, luetteloineen ja näppäimistönavigointineen työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin merkkiin:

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

- **Ääni** -paneelissa on pää-äänenvoimakkuuden liukusäädin, ulostulolaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selaimen välilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, yhdistää ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luetteloi laitteesi yhdistämis- ja yhteydenkatkaisutoimintoineen ja akkutasoineen. Uuden parittamista käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirrassa oloajasta (vie hiiri tunnin päälle nähdäksesi, mitä se käytti) näyttösi päälläoloajan rinnalla. Se myös rajoittaa latausta akun säästämiseksi (kertaluonteisella 100 %:iin latauksella matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden kanssa. Kun näyttöjä on useampi kuin yksi, alla oleva kartta näyttää ne kaikki suhteellisissa koissaan: raahaa yksi toisen viereen järjestääksesi ne, klikkaa yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano tilojen Extend ja Mirror välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon, jossa on ISO-viikkonumerot ja kuukausittain siirtyminen.
- **Maailmankello** pitää jokaiselle kaupungille oman rivinsä, jossa on sen sää ja miten sen päivä sujuu. Haku löytää kaupunkeja aikavyöhykkeiden lisäksi myös, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, klikkaa sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, ja järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessasi. Vie hiiri kaupungin päälle ja klikkaa henkilöpainiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli ottaa vastaan myös näppäimistön hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ilmaisinalueen yli hypäten, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgettiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Asenna > Palvelu_, ja molemmat tekevät muutakin kuin raportoivat tilaa. Palveluista itsestään katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee yhteyden tailnetiisi (yksityiseen verkkoon, jonka Tailscale tekee koneistasi), vaihtaa tilien välillä ja valitsee exit noden, koneen, jonka kautta internetliikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat kyseisessä luettelossa).

Se myös selaa koneitasi. Kun yksi on valittuna, `s` lähettää tiedostoja sille Taildropin, Tailscalen tiedostonsiirron, kautta, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos klikkaat mieluummin. Sama asia päätteestä on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luetteloi äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen vie sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat avautuvat myös kuvakkeistaan yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirien ja -näppäimistöjen yhdistäminen

1. Aseta laite paritustilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti auetessaan. Jos Bluetooth on pois päältä, laita se ensin päälle paneelissa.
3. Etsi laite kohdan _SAATAVILLA_ alta ja paina _Parita_.

Siinä se. Laite siirtyy ylös kohtaan _YHDISTETTY_, ja siitä eteenpäin se yhdistää itsensä uudelleen, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdassa _PARITETTU_, kun se on poissa, missä voit _Yhdistää_ sen käsin, _Katkaista yhteyden_ siihen tai _Unohtaa_ sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne ulostuloksi Ääni-paneelissa.

### Sen valitseminen, mistä ääni tulee ulos ja minne se menee sisään

Ääni-paneelissa on kolme osaa:

- Kohdassa _ULOSTULO_ on äänenvoimakkuus ja jokainen paikka, johon ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näyttö HDMI:n kautta, Bluetooth-kaiutin. Klikkaa yhtä lähettääksesi kaiken sinne, mukaan lukien sen, mikä jo soi. Vastamelulla varustetut AirPods näyttävät täällä myös akkunsa ja kolme kuuntelutilaansa: _Äänetön_ sulkee maailman ulos, _Mukautuva_ sopeutuu siihen ja _Läpinäkyvä_ päästää sen sisään.
- Kohta _SISÄÄNTULO_ tekee saman mikrofoneille.
- Kohta _LÄHTEET_ luetteloi jokaisen sovelluksen, joka tuottaa parhaillaan ääntä, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selaimen välilehden tai pelin koskematta muuhun. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odottaisitkin, ja `Alt` äänenvoimakkuuden nosto- tai laskunäppäimen kanssa liikkuu hienommilla askelilla. `Shift + Mute` hyppää seuraavaan ulostuloon, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Päätteestä

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistettynä |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, joka muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Parita, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan ulostuloon |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista sen mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Keskellä oleva pieni ryhmä on ilmaisimet-widget. Nämä ovat tilamerkkejä päälle laittamillesi tiloille: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaiset varoitukset, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie hiiri aivan niiden viereen, kohtaan, jossa ei-aktiiviset olisivat, ja ne tulevat näkyviin himmennettyinä, joten voit klikata yhtä laittaaksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen klikkaaminen sammuttaa sen takaisin. Yksi lisää on pelkkää tilaa: etäistunto loistaa punaisena, kun joku on yhteydessä tähän koneeseen gliffin kautta. Itse tiloja käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Jos haluat niiden olevan mieluummin aina näkyvissä, aseta `alwaysShow` arvoon `true` `omarchy.indicators`-merkinnässä [asetustiedostossa](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Ilmaisimet-widgettejä voi olla useampi kuin yksi, joten eri osiot voivat näyttää erilaisia osajoukkoja.

## Palkin järjestäminen uudelleen

Sinun ei tarvitse avata asetustiedostoa asioiden siirtämiseen. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja raahaa se kohti toista näytön reunaa, niin palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen widget mukautuu (pystysuuntaiset palkit siirtyvät kompakteihin vain kuvakkeet näyttäviin muotoihin). Klikkaus ja pohjassa pitäminen aloittaa saman raahauksen.
- **Vaihda sen taustaa.** Kaksoisklikkaa vasemmalla samaa tyhjää tilaa kierrättääksesi palkin taustan läpinäkyvästä lasiseen ja läpinäkymättömään.
- **Siirrä widgettiä.** Raahaa mitä tahansa widgettiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa kohtaan, johon se laskeutuu.

Palkin keskikohta on laatikko: mikä tahansa siinä on, pysyy keskitettyinä yhtenä ryhmänä, ja sen molemmin puolin olevat widgetit roikkuvat sen reunoilla. Kun raahaat widgettiä, laatikko näkyy ääriviivana tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widget, jonka haluat olevan saatavilla mutta ei aina näkyvissä, voi mennä ilmaisinalueen laatikkoon: raahaa se ilmaisinalueen päälle, ja laatikko avautuu ottaakseen sen vastaan. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina laatikon näkyessä ja pitää laatikkonsa auki paneelinsa ollessa esillä. Raahaa se takaisin ulos palkille palauttaaksesi sen.

Jos valitset mieluummin valikosta, kohdassa _Ulkoasu > Valikkopalkki_ on sijainti, ja _Tausta_ valitsee, miten palkki piirretään: _Läpinäkymätön_, _Lasinen_ (läpinäkyvä, sen takana oleva sumentuneena) tai _Läpinäkyvä_.

Samoille asioille on komennot, mitä haluat [dotfiles](44-dotfiles.md)-kokoonpanoon:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetin lisäämiseen tai poistamiseen kokonaan käytä plugin-komentoja. `omarchy plugin list` tulostaa jokaisen shellin tunteman widgetin sen id:llä, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois päältä ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Ulkoasu > Valikkopalkki > Piilota_.

## Asetustiedosto

Kaikki se on tallennettu tiedostoon `~/.config/omarchy/shell.json` avaimen `bar` alle. Tässä on karsittu versio:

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

Jokainen widget on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat suoraan kyseisessä merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (mihin oikea klikkaus kierrättää) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä oleva on keskitetty näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` roikkuvat laatikon molemmin puolin, minkä ansiosta kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widget kohtaan `center`, niin ne keskittyvät yhdessä; jätä se tyhjäksi, niin `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka merkitsee**. Kunnes mukautat mitään, shell lukee Omarchyn oletustiedoston. Heti kun raahaat widgettiä, suoritat `omarchy bar` -komennon tai muokkaat tiedostoa itse, se on sinun. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa toimitetun asettelun aina, kun haluat puhtaan pöydän.

Samassa tiedostossa ovat myös joutoaikasi ylätasolla, `bar`-avaimen ulkopuolella. Katso [joutoaika](16-toggles-idle-screensaver.md#idle).
