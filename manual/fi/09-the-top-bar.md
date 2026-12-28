# Yläpalkki

Näytön yläreunassa kulkeva nauha on yläpalkki. Se näyttää työtilasi, kellon ja äänen, verkon, akun ja kaiken muun tilan, ja jokainen sen kuvake avaa paneelin, jossa muutat noita asioita. Se on ainoa työpöydän osa, joka on aina näytöllä, joten kannattaa tietää, mitä kaikki nuo pienet kuvakkeet tekevät.

Yläpalkki on osa Omarchy-kuorta, sitä yhtä ohjelmaa, joka piirtää myös valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Siksi se saa teemansa täydellisesti kaiken muun kanssa ja siksi paneeli aukeaa heti sen sijaan, että käynnistäisi uuden sovelluksen.

## Mitä siinä on oletuksena

Yläpalkissa on kolme osaa:

- **Vasen:** Omarchy-logo (joka avaa Omarchy-valikon) ja työtilojen ilmaisimet.
- **Keskellä:** [tilailmaisimet](#indicators), kello, Elsewhen (maailmankello), sää ja Omarchy-päivitysmerkki.
- **Oikea:** ilmaisinalue (käynnissä olevien sovellusten kuvakkeet), näppäimistöasettelu, agentit, bluetooth, ääni, verkko, näyttö ja virta.

![Yläpalkin vasen puoli: Omarchy-logo ja työtilojen numerot](images/top-bar-left.webp)
![Yläpalkin keskiosa: tilailmaisimet, kello, maailmankello ja sää](images/top-bar-center.webp)

![Yläpalkin oikea puoli: ilmaisinalue, sitten agentit, bluetooth, ääni, näyttö, verkko ja virta](images/top-bar-right.webp)

Muutama niistä näkyy vain, kun niillä on jotain sanottavaa:

- Näppäimistöasettelu näkyy vain, jos olet määrittänyt useamman kuin yhden asettelun tai syöttötavan.
- Päivitysmerkki näkyy vain, kun Omarchy-päivitys odottaa.
- Kamerakuvake näkyy oikealla, kun verkkokamerasi on käytössä, ja siinä on sen kuvan gamma, kontrasti ja kylläisyys.
- Shure MV7+ -kuvake näkyy oikealla, kun kyseinen mikrofoni on kytkettynä.

## Klikkaaminen

Lähes jokainen kuvake tekee jotain vasemmalla, oikealla ja keskiklikkauksella, ja useampi reagoi vieritykseen. Tämän osan ihmiset ohittavat: oikea ja keskipainike ovat paikkoja, joihin paljon hyvää tavaraa piiloutuu.

| Kuvake | Vasen | Oikea | Keski / vieritys |
| --- | --- | --- | --- |
| Valikko | Omarchy-valikko | Uusi pääte | — |
| Työtilat | Siirry kyseiseen työtilaan tällä näytöllä | — | Vieritys: seuraava/edellinen työtila |
| Kello | Kalenterin ponnahdusikkuna | Vaihda tunnisteen muotoa | Keski: aikavyöhykkeen valitsin |
| Maailmankello | Maailmankellon paneeli | Päivitä | Keski: päivitä |
| Sää | Sääennusteen ponnahdusikkuna | Täysi sää ilmoituksena | Keski: päivitä |
| Ääni | Äänipaneeli | Mykistä | Keski: paneeli · vieritys: äänenvoimakkuus |
| Mikrofoni | Mykistä mikrofoni | — | Keski: äänipaneeli · vieritys: tulon äänenvoimakkuus |
| Verkko | Verkkopaneeli | — | — |
| Bluetooth | Bluetooth-paneeli | Kytke radio päälle/pois | — |
| Näyttö | Näyttöpaneeli | — | Vieritys: kirkkaus |
| Virta | Virtapaneeli | Vaihda akun prosenttiluvun näyttämistä | — |
| Media | Toista/keskeytä | Kansikuvan ponnahdusikkuna | Keski: seuraava · vieritys: edellinen/seuraava |
| Agentit | Agenttipaneeli | Käynnistä agenttisi | Keski: päivitä käyttö |
| Ilmaisinalue | Vie hiiri päälle paljastaaksesi lokeron | Hallitse klikkaamalla nuolta oikealla | — |
| Omarchy-päivitys | Suorita päivitys | — | — |

Kaikki tuon taulukon asiat eivät ole yläpalkissasi heti alkuun. Mediakuvake (mitä nyt soi, vierivällä kappaleella ja esittäjällä) ja mikrofonikuvake ovat molemmat sisäänrakennettuja, mutta oletuksena pois päältä. Lisää ne, jos haluat, kuten kohdassa [palkin järjestäminen uudelleen](#rearranging-the-bar) kuvataan.

## Paneelit

Yläpalkin kuvakkeen klikkaaminen avaa paneelin, joka on kunnollinen ponnahdusikkuna liukusäätimillä, luetteloilla ja näppäimistönavigoinnilla vihjetekstin sijaan. Jokaisella on myös pikanäppäin, joten sinun ei koskaan tarvitse tähdätä 16 pikselin kuvakkeeseen:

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

Bluetooth, Ääni, Näyttö ja Virta ovat myös Omarchy-valikossa kohdassa _Asetukset > Laitteisto_, ja Wi-Fi kohdassa _Asetukset > Verkko_, kukin niin kauan kuin sen kuvake on palkissa.

Paneelit eivät ole pelkkiä lukemia. Niissä teet asian oikeasti:

- **Ääni**-paneelissa on pää-äänenvoimakkuuden liukusäädin, ulostulolaitteen valitsin ja sovelluskohtainen mikseri, joten voit hiljentää sen yhden selaimen välilehden koskematta kaikkeen muuhun.
- **Verkko** etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden, muodostaa yhteyden ja antaa valita DNS-palveluntarjoajan.
- **Bluetooth** luettelee laitteesi yhdistä/katkaise-painikkeilla ja akun tasoilla. Uuden parin muodostaminen käsitellään kohdassa [ääni ja Bluetooth](#sound-and-bluetooth).
- **Virta** näyttää akkusi varauksen, koon ja kunnon sekä sen, kuinka paljon akkua edellinen lepotila käytti. Se piirtää kaavion akun tason viimeisestä 24 tunnista ja verkkovirrassa olosta (vie hiiri tunnin päälle nähdäksesi, mitä se käytti) näytön päälläoloaikasi lisäksi. Se myös rajoittaa lataamista akun säästämiseksi (kertaluonteisella 100 %:iin täydennyksellä matkustamista varten) ja vaihtaa virtaprofiileja (se muistaa erillisen valinnan akulle ja AC:lle).
- **Näyttö** näyttää yhden näytön kerrallaan, sen kirkkauden, tekstin koon, mittakaavan, tarkkuuden ja virkistystaajuuden. Kun näyttöjä on useampi kuin yksi, alla oleva kartta näyttää ne kaikki niiden suhteellisissa kooissa: raahaa yksi toisen viereen järjestääksesi ne, klikkaa yhtä oikealla kääntääksesi sitä tai vaihda koko kokoonpano Laajenna- ja Peilaa-tilojen välillä. Katso lisätietoja kohdasta [näytöt](34-monitors.md).
- **Kello** avaa kuukausiruudukon, jossa on ISO-viikkonumerot ja kuukausittainen siirtyminen.
- **Maailmankello** pitää rivin kutakin kaupunkia kohti, sen sään ja sen, miten sen päivä sujuu. Haku löytää kaupunkeja sekä aikavyöhykkeitä, joten Fort Lauderdale on Fort Lauderdale eikä New York. Jos yläreunan rivi nimeää väärän kaupungin, klikkaa sitä ja kerro, missä olet. Valitse jokin toisella aikavyöhykkeellä, ja järjestelmän kello siirtyy myös sinne, mikä on kätevää matkustaessasi. Vie hiiri kaupungin päälle ja klikkaa henkilöpainiketta kertoaksesi, kuka siellä asuu: pelkkiä nimiä tai `@` GitHub-tunnuksia tuodaksesi heidän kasvonsa mukana.

Jokainen paneeli ottaa vastaan myös näppäimistön hiiren lisäksi: nuolet liikkuvat, `Return` aktivoi, `Tab` siirtyy viereiseen paneeliin ja `Esc` sulkee.

`Super + Ctrl + 1-9` laskee paneelit vasemmalta oikealle oikeassa osassa, ohittaen ilmaisinalueen, koska sillä ei ole omaa paneelia. Numero vastaa siis kuvaketta, jota osoittaisit.

### Tailscale ja Dropbox

Kaksi muuta kuvaketta näkyy yläpalkissa vain, kun asennat vastaavan palvelun kohdasta _Asenna > Palvelu_, ja molemmat tekevät muutakin kuin raportoivat tilaa. Katso palveluista itsestään kohta [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).

**Tailscale**-paneeli yhdistää ja katkaisee tailnetisi (sen yksityisen verkon, jonka Tailscale tekee koneistasi), vaihtaa tilien välillä ja valitsee poistumissolmun, koneen, jonka kautta internet-liikenteesi poistuu (omat koneesi ja Mullvad-alueet näkyvät molemmat tuossa luettelossa).

Se myös selaa koneitasi. Kun yksi on valittu, `s` lähettää sille tiedostoja Taildropin kautta, Tailscalen tiedostonsiirrolla, mikä on nopein tapa siirtää tiedosto puhelimeesi tai toiseen kannettavaan. `c` kopioi koneen IP:n, `n` sen nimen ja `d` sen täyden DNS-nimen. Jokaisella konerivillä on myös lähetyspainike, jos klikkaat mieluummin. Sama asia päätteestä on `omarchy tailscale send <machine> [file...]`. Katso lisätietoja kohdasta [verkko](36-networking.md).

**Dropbox**-paneeli hoitaa kirjautumisen, näyttää, kuinka paljon tallennustilaa olet käyttänyt, ja luettelee äskettäin synkronoidut tiedostot.

Kumman tahansa palvelun poistaminen vie sen kuvakkeen takaisin pois yläpalkista.

## Ääni ja Bluetooth

Kaksi paneelia kattaa kaiken siitä, mitä kuulet ja mikä kuulee sinut: Ääni näppäimillä `Super + Ctrl + A` ja Bluetooth näppäimillä `Super + Ctrl + B`. Molemmat aukeavat myös kuvakkeistaan yläpalkissa.

### Bluetooth-kuulokkeiden, -kaiuttimien, -hiirten ja -näppäimistöjen yhdistäminen

1. Aseta laite parinmuodostustilaan. Se on yleensä pitkä painallus sen virta- tai Bluetooth-painiketta, kunnes valo vilkkuu.
2. Avaa Bluetooth-paneeli näppäimillä `Super + Ctrl + B`. Se etsii heti avautuessaan. Jos Bluetooth on pois päältä, kytke se ensin päälle paneelissa.
3. Etsi laite kohdan _SAATAVILLA_ alta ja paina _Muodosta pari_.

Siinä kaikki. Laite siirtyy ylös kohtaan _YHDISTETTY_, ja siitä lähtien se yhdistää uudelleen itse, kun se kytketään päälle lähellä. Se pysyy paneelissa kohdassa _PARITETTU_, kun se on poissa, missä voit _Yhdistää_ sen käsin, _Katkaista_ sen tai _Unohtaa_ sen aloittaaksesi alusta.

Jos ääni tulee edelleen kannettavasta kuulokkeiden yhdistämisen jälkeen, valitse ne ulostuloksi Äänipaneelissa.

### Äänen ulostulon ja sisääntulon valitseminen

Äänipaneelissa on kolme osaa:

- _ULOSTULO_-kohdassa on äänenvoimakkuus ja jokainen paikka, johon ääni voi mennä: kannettavan kaiuttimet, kuulokkeet, näyttö HDMI:n kautta, Bluetooth-kaiutin. Klikkaa yhtä lähettääksesi kaiken sinne, myös sen, mikä jo soi. Melunvaimennuksella varustetut AirPodsit näyttävät myös akkunsa ja kolme kuuntelutilaansa täällä: _Meluton_ sulkee maailman ulkopuolelle, _Mukautuva_ sopeutuu siihen ja _Läpinäkyvä_ päästää sen sisään.
- _SISÄÄNTULO_ tekee saman mikrofoneille.
- _LÄHTEET_ luettelee jokaisen sovelluksen, joka tuottaa ääntä juuri nyt, omalla äänenvoimakkuudellaan, joten voit hiljentää yhden selaimen välilehden tai pelin koskematta muuhun. Se näkyy vain, kun jotain soi.

Näppäimistöllä äänenvoimakkuus- ja mykistysnäppäimet tekevät sen, mitä odotat, ja `Alt` äänenvoimakkuuden lisäämisen tai vähentämisen kanssa liikkuu hienommissa askelissa. `Shift + Mute` siirtyy seuraavaan ulostuloon, mikä on nopea tapa vaihtaa kaiuttimien ja kuulokkeiden välillä. Mikrofonin mykistysnäppäin mykistää mikrofonin.

### Päätteestä

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy bluetooth status` | Onko Bluetooth päällä ja mikä on yhdistetty |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radio, muistetaan uudelleenkäynnistysten yli |
| `omarchy bluetooth scan` | Etsi lähellä olevia laitteita |
| `omarchy bluetooth pair "AirPods Pro"` | Muodosta pari, luota ja yhdistä laite nimellä tai osoitteella |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama kuin paneelin painikkeet |
| `omarchy audio output switch` | Siirry seuraavaan ulostuloon |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Äänenvoimakkuus, tai `+1` ja `-1` hienoille askelille |
| `omarchy audio input mute` | Mykistä mikrofoni tai poista mykistys |

Jos ääni tai Bluetooth lakkaa toimimasta kokonaan, katso [vianmääritys](50-troubleshooting.md).

## Ilmaisimet

Keskellä oleva pieni rypäs on ilmaisinkuvake. Nämä ovat tilakuvakkeita kytkemillesi tiloille: älä häiritse, yövalo, jonoon asetettu [muistutus](13-reminders.md), aktiivinen näytön tallennus ja pysy hereillä, sekä varoitukset, useimmissa teemoissa punaisina, kun salasanaton sudo tai [salasanaton kirjautuminen](49-security.md#passwordless-login) on päällä. Ne syttyvät, kun tila on aktiivinen, ja pysyvät muuten poissa tieltä. Vie hiiri juuri niiden viereen, missä ei-aktiiviset istuisivat, ja ne häivyttävät itsensä himmeinä näkyviin, joten voit klikata yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen klikkaaminen kytkee sen takaisin pois. Yksi lisää on vain tilaa varten: etäistunto syttyy punaisena, kun joku on yhdistetty tähän koneeseen gliffin kautta. Itse tilat käsitellään kohdassa [kytkimet](16-toggles-idle-screensaver.md).

Kun [Omarchy Dictation](15-text-extraction-dictation.md) kuuntelee, palkkiin ilmestyy mikrofoni. Klikkaa sitä lopettaaksesi tallennuksen ja liittääksesi tekstin.

Jos haluat niiden mieluummin olevan aina näkyvissä, aseta `alwaysShow` arvoon `true` `omarchy.indicators`-merkinnälle [asetustiedostossa](#the-config-file). Ja jos välität vain joistakin niistä, luettele haluamasi kohdassa `items`: `["Dnd", "Reminder", "NightLight"]`. Sinulla voi olla useampi kuin yksi ilmaisinkuvake, joten eri osat voivat näyttää eri osajoukkoja.

## Palkin järjestäminen uudelleen

Sinun ei tarvitse avata asetustiedostoa siirtääksesi asioita. Teet sen hiirellä:

- **Siirrä palkkia.** Tartu tyhjään kohtaan palkissa keskustan ympärillä ja raahaa se kohti toista näytön reunaa, ja palkki siirtyy sinne. Vasen, oikea, ylä- tai alareuna toimivat kaikki, ja jokainen kuvake mukautuu (pystypalkit palaavat kompakteihin vain kuvakkeita sisältäviin muotoihin). Klikkaus ja pito käynnistää saman raahauksen.
- **Muuta sen taustaa.** Kaksoisklikkaa vasemmalla samaa tyhjää tilaa kierrättääksesi palkin taustaa kirkkaasta lasiseen ja läpinäkymättömään.
- **Siirrä kuvaketta.** Raahaa mitä tahansa kuvaketta järjestääksesi sen uudelleen tai heittääksesi sen toiseen osaan. Muut kuvakkeet liukuvat erilleen tehdäkseen tilaa sille, mihin se laskeutuu.

Palkin keskiosa on laatikko: mikä tahansa siinä pysyy keskitettyinä yhtenä ryhmänä, ja sen kummallakin puolella olevat kuvakkeet riippuvat sen reunoista. Kun raahaat kuvaketta, laatikko näkyy ääriviivana, tai viivana palkin poikki, kun se on tyhjä, ja voit pudottaa siihen tai sen viereen. Kun pudotus osuisi laatikkoon, laatikko kasvaa ottaakseen kuvakkeen sisään.

Kuvake, jonka haluat olevan lähellä mutta ei aina näkyvissä, voi mennä ilmaisinalueen lokeroon: raahaa se ilmaisinalueelle, ja lokero aukeaa ottaakseen sen. Se istuu siellä sovelluskuvakkeiden jälkeen, näkyy aina, kun lokero näkyy, ja pitää lokeronsa auki, kun sen paneeli on auki. Raahaa se takaisin palkille palauttaaksesi sen.

Jos valitset mieluummin valikosta, kohdassa _Ulkoasu > Valikkopalkki_ on sijainti, ja _Tausta_ valitsee, miten palkki piirretään: _Läpinäkymätön_, _Lasinen_ (läpinäkyvä, sen takana oleva sumentuneena) tai _Kirkas_.

Samoilla asioilla on komennot, mitä haluat [dotfiles](44-dotfiles.md)-kokoonpanoa varten:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Kuvakkeen lisäämiseen tai poistamiseen kokonaan käytä lisäosakomentoja. `omarchy plugin list` tulostaa jokaisen kuvakkeen, jonka kuori tuntee, sen id:llä, ja sitten:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tehtäväpalkki tai valikkopalkki

Kolme muuta kuvaketta on sisäänrakennettu ja oletuksena pois päältä palkkia varten, joka toimii kuten sen tietokoneen palkki, jolta tulit. Ne näkyvät palkissa näytön ylä- tai alareunassa.

| Kuvake | Mitä se on | Kytke se päälle |
| --- | --- | --- |
| Ikkunaluettelo | Työtilan ikkunat kuvakkeen ja otsikon mukaan. Klikkaa yhtä tarkentaaksesi sen tai pienentääksesi sen, jossa olet; keskiklikkaus sulkee sen | `omarchy plugin enable omarchy.window-list` |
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

Kaikki se tallennetaan tiedostoon `~/.config/omarchy/shell.json` `bar`-avaimen alle. Tässä on karsittu versio:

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

Jokainen kuvake on yksi merkintä yhdessä viidestä asettelutaulukosta, ja sen asetukset ovat samassa merkinnässä. Erillistä asetustiedostoa ei ole eikä `config`-aliobjektia. Kellon `format`, `formatAlt` (mihin oikea klikkaus vaihtaa) ja `verticalFormat` elävät kaikki juuri siinä kohdassa `{ "id": "omarchy.clock" }`.

`center` on laatikko palkin keskellä: kaikki siinä on keskitetty näytölle yhtenä ryhmänä. `centerBegin` ja `centerEnd` riippuvat laatikon kummaltakin puolelta, minkä ansiosta kello pysyy täsmälleen keskellä, kun sää ja päivitysmerkki tulevat ja menevät. Laita useampi kuin yksi kuvake kohtaan `center`, ja ne keskitetään yhdessä; jätä se tyhjäksi, ja `centerBegin` ja `centerEnd` kohtaavat palkin keskellä.

Yksi sääntö, joka kannattaa sisäistää: **kun sinulla on oma `shell.json`, se on se, joka ratkaisee**. Kunnes mukautat mitään, kuori lukee Omarchyn oletustiedoston. Sillä hetkellä, kun raahaat kuvaketta, suoritat `omarchy bar` tai muokkaat tiedostoa itse, omistat sen. Omarchy ei yhdistä oletuksiaan tiedostoosi, joten tulevien Omarchy-julkaisujen uudet oletuskuvakkeet eivät ilmesty palkkiisi automaattisesti. `omarchy bar defaults` palauttaa mukana toimitetun asettelun aina, kun haluat puhtaan pöydän.

Sama tiedosto sisältää myös lepotila-aikakatkaisusi ylätasolla, `bar`-avaimen ulkopuolella. Katso [lepotila](16-toggles-idle-screensaver.md#idle).
