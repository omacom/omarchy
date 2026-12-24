# Yläpalkki

Näyttösi yläreunassa oleva kaistale on yläpalkki. Se näyttää työtilasi, kellon sekä äänen, verkon, akun ja muiden tilan, ja jokainen sen kuvake avaa paneelin, jossa voit muuttaa näitä asioita. Se on ainoa työpöydän osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki nuo pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy shell -ohjelmaa, sitä yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi sen teema sopii täydellisesti yhteen kaiken muun kanssa ja siksi paneeli avautuu heti sen sijaan, että käynnistäisi uuden sovelluksen.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osiota:

- **Vasemmalla:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** tilan [ilmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikealla:** järjestelmälokero (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: lokero, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttömenetelmän.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerawidget näkyy oikealla, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja värikylläisyys.
- Shure MV7+ -widget näkyy oikealla, kun kyseinen mikrofoni on kytkettynä.

## Klikkaukset

Lähes jokainen widget tekee jotain vasemmalla, oikealla ja keskimmäisellä napsautuksella, ja useampi reagoi myös vieritykseen. Tämä on se osa, joka ihmisiltä jää huomaamatta: oikea ja keskimmäinen painike ovat paikkoja, joihin moni hyvä asia piiloutuu.

| Widget | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi terminaali | — |
| Työtilat | Tarkenna kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda otsikon muotoa kierrättämällä | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellon paneeli | Päivitä | Keski: päivitä |
| Sää | Ennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tuloäänen voimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Näytä/piilota akun prosenttiosuus | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agentit-paneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Lokero | Vie osoitin päälle, niin laatikko paljastuu | Hallitse napsauttamalla nuolikuvaketta oikealla painikkeella | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuossa taulukossa oleva ei ole yläpalkissasi heti käytössä. Mediawidget (mikä soi parhaillaan, vierivä kappale ja artisti) ja mikrofoniwidget ovat molemmat sisäänrakennettuja mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin järjesteleminen](#rearranging-the-bar) kuvataan.

## Paneelit

Yläpalkin kuvakkeen napsauttaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimineen, luetteloineen ja näppäimistönavigointineen työkaluvihjeen sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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
| `Super + Ctrl + 1-9` | Näytä/piilota oikean osion n. paneeli |

Paneelit eivät ole pelkkiä lukemia. Niissä itse asiassa teet asian:

- **Ääni** sisältää päävoimakkuuden liukusäätimen, lähtölaitteen valitsimen ja sovelluskohtaisen mikserin, joten voit hiljentää sen yhden selainvälilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, yhdistää ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** listaa laitteesi yhdistämis-/yhteyden katkaisu -toimintoineen ja akkutasoineen. Uuden laitteen parinmuodostus käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua viimeisin lepotila käytti. Se piirtää kaavion viimeisten 24 tunnin akkutasosta ja verkkovirrassaoloajasta (vie osoitin tunnin päälle nähdäksesi, mitä se käytti) näytön päälläoloaikasi rinnalla. Se myös rajoittaa latausta akun säästämiseksi (kertaluonteisella 100 %:iin latauksella matkoja varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan, sen kirkkauden, tekstin koon, skaalauksen, resoluution ja virkistystaajuuden. Kun näyttöjä on useampi kuin yksi, alla oleva kartta näyttää ne kaikki suhteellisissa kooissaan: vedä yksi toisen viereen järjestääksesi ne, napsauta yhtä oikealla painikkeella kiertääksesi sitä tai vaihda koko kokoonpano Extend- ja Mirror-tilojen välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon, jossa on ISO-viikkonumerot ja kuukausien selaus.
- **Maailmankello** pitää rivin jokaista kaupunkia kohden, sen sään ja sen, miten sen päivä etenee. Haku löytää kaupunkeja aikavyöhykkeiden lisäksi, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, napsauta sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, niin järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessasi. Vie osoitin kaupungin päälle ja napsauta henkilöpainiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli toimii näppäimistöllä hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osiossa ja ohittaa lokeron, koska sillä ei ole omaa paneelia. Näin numero vastaa kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi widgetiä lisää ilmestyy yläpalkkiin vasta, kun asennat vastaavan palvelun kohdasta _Asenna > Palvelu_, ja molemmat tekevät enemmän kuin raportoivat tilaa. Itse palveluista katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee tailnet-yhteytesi (sen yksityisen verkon, jonka Tailscale tekee koneistasi), vaihtaa tilien välillä ja valitsee poistumissolmun, koneen, jonka kautta internet-liikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat kyseisessä luettelossa).

Se myös selaa koneitasi. Kun yksi on valittuna, `s` lähettää sille tiedostoja Taildropilla, Tailscalen tiedostonsiirrolla, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiselle kannettavalle. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos mieluummin napsautat. Sama asia terminaalista on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja listaa äskettäin synkronoidut tiedostot.

Kummankin palvelun poistaminen ottaa sen widgetin takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat avautuvat myös yläpalkin kuvakkeistaan.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirten ja -näppäimistöjen yhdistäminen

1. Aseta laite parinmuodostustilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painikkeesta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti avautuessaan. Jos Bluetooth on pois päältä, kytke se ensin päälle paneelissa.
3. Etsi laite kohdan _SAATAVILLA_ alta ja paina _Muodosta pari_.

Siinä kaikki. Laite siirtyy ylös kohtaan _YHDISTETTY_, ja siitä lähtien se yhdistyy uudelleen itse, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdan _PARITETTU_ alla poissa ollessaan, missä voit _Yhdistää_ sen käsin, _Katkaista yhteyden_ siihen tai _Unohtaa_ sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne lähdöksi Ääni-paneelissa.

### Sen valitseminen, mistä ääni tulee ulos ja minne se menee sisään

Ääni-paneelissa on kolme osaa:

- _ULOSTULO_ sisältää äänenvoimakkuuden ja jokaisen paikan, minne ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, HDMI:n yli kytketyn näytön ja Bluetooth-kaiuttimen. Napsauta yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi.
- _SISÄÄNTULO_ tekee saman mikrofoneille.
- _LÄHTEET_ listaa jokaisen sovelluksen, joka parhaillaan tuottaa ääntä, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selainvälilehden tai pelin koskematta muuhun. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odotat, ja `Alt` äänenvoimakkuuden lisäämisen tai vähentämisen kanssa liikkuu hienommilla askelilla. `Shift + Mute` hyppää seuraavaan ulostuloon, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Terminaalista

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistettynä |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Muodosta pari, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Hyppää seuraavaan ulostuloon |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista sen mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Pieni rypäs keskellä on ilmaisimet-widget. Nämä ovat tilakuvakkeita käyttöön ottamillesi tiloille: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä punaiset varoitukset, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie osoitin juuri niiden viereen, missä passiiviset olisivat, niin ne häivyttäytyvät näkyviin himmennettyinä, joten voit napsauttaa yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen napsauttaminen kytkee sen takaisin pois. Yksi lisää on vain tilaa varten: etäistunto syttyy punaisena, kun joku on yhdistettynä tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Jos haluaisit niiden olevan mieluummin aina näkyvissä, aseta `alwaysShow` arvoon `true` kohdassa `omarchy.indicators` [asetustiedostossa](#the-config-file). Ja jos välität vain joistakin niistä, listaa haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Voit käyttää useampaa kuin yhtä ilmaisimet-widgetiä, joten eri osiot voivat näyttää eri osajoukkoja.

## Palkin järjesteleminen uudelleen

Sinun ei tarvitse avata asetustiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja vedä sitä kohti toista näytön reunaa, niin palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen widget mukautuu (pystysuorat palkit palaavat kompakteihin vain kuvakkeita käyttäviin muotoihin). Napsautus ja pitäminen aloittaa saman vedon.
- **Muuta sen taustaa.** Kaksoisnapsauta vasemmalla painikkeella samaa tyhjää tilaa kierrättääksesi palkin taustaa kirkkaasta lasimaiseen ja läpinäkymättömään.
- **Siirrä widgetiä.** Vedä mitä tahansa widgetiä järjestääksesi sen uudelleen tai heittääksesi sen toiseen osioon. Muut widgetit liukuvat erilleen tehdäkseen tilaa sille kohdassa, johon se laskeutuu.

Palkin keskiosa on laatikko: mikä tahansa siinä pysyy keskitettyinä yhtenä ryhmänä, ja sen kummallakin puolella olevat widgetit riippuvat sen reunoista. Kun vedät widgetiä, laatikko näkyy ääriviivana tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa sen sisään tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen widgetin sisäänsä.

Widgetin, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi laittaa lokeron laatikkoon: vedä se lokeron päälle, niin laatikko avautuu ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun laatikko näkyy, ja pitää laatikkonsa auki, kun sen paneeli on esillä. Vedä se takaisin ulos palkille laittaaksesi sen takaisin.

Jos valitset mieluummin valikosta, kohdassa _Ulkoasu > Valikkopalkki_ on sijainti, ja _Tausta_ valitsee, miten palkki piirretään: _Läpinäkymätön_, _Lasimainen_ (läpinäkyvä, sen takana oleva sumentuneena) tai _Kirkas_.

Samat asiat saa komentoina, mikä on se, mitä haluat [dotfiles](44-dotfiles.md) -kokoonpanoa varten:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Lisätäksesi tai poistaaksesi widgetin kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen shellin tunteman widgetin sen id:llä, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Palkin piilottaminen

`Super + Shift + Space` kytkee palkin pois ja takaisin päälle. Paneelit ja pikanäppäimet toimivat edelleen, saat vain pikselit takaisin. Se on myös valikossa kohdassa _Ulkoasu > Valikkopalkki > Piilota_.

## Asetustiedosto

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

Jokainen widget on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat samassa merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (mihin oikea napsautus kierrättää) ja `verticalFormat` sijaitsevat kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on palkin keskellä oleva laatikko: kaikki siinä keskittyy näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` riippuvat laatikon kummaltakin puolelta, minkä ansiosta kello pysyy täsmälleen keskellä, vaikka sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi widget kohtaan `center`, niin ne keskitetään yhdessä; jätä se tyhjäksi, niin `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sisäistämisen arvoinen sääntö: **kun sinulla on oma `shell.json`, se on se, jolla on merkitystä**. Kunnes mukautat mitään, shell lukee Omarchyn oletustiedoston. Heti kun vedät widgetiä, suoritat `omarchy bar` -komennon tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuswidgetit eivät ilmesty palkillesi automaattisesti. `omarchy bar defaults` palauttaa toimitetun asettelun aina, kun haluat puhtaan pöydän.

Sama tiedosto sisältää myös lepotilan ajoituksesi ylätasolla, `bar`-avaimen ulkopuolella. Katso [lepotila](16-toggles-idle-screensaver.md#idle).
