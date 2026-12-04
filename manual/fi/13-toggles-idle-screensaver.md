# Kytkimet, joutokäynti ja näytönsäästäjä

Suuri osa siitä, mitä muutat päivittäin, ei oikeastaan ole asetus. Se on tila, jonka kytket päälle tunniksi ja sitten taas pois: yövalo, kun työskentelet myöhään, älä häiritse, kun esität, pysy hereillä, kun katsot jotain. Omarchy kutsuu niitä kytkimiksi, ja ne kaikki toimivat samalla tavalla — pikanäppäin, valikkokohta ja komento, kaikki osuvat samaan kytkimeen.

### Kytkinvalikko

`Super + Ctrl + O` avaa suoraan _Trigger > Toggle_ -valikon, tai sinne pääsee Omarchy-valikon kautta (`Super + Space`). Kaikki listan kohdat ovat kytkimiä, joita voit napsauttaa miettimättä, missä tila säilyy. Työpöydän ulkoasua koskevat kytkimet ovat sen vieressä, kohdassa _Appearance_.

Komentoriviltä samat kytkimet ovat `omarchy toggle <thing>`. Aja `omarchy toggle` sellaisenaan, niin näet koko ryhmän.

| Kytkin | Pikanäppäin | Komento |
| ------ | ------ | ------- |
| Yövalo | — | `omarchy toggle nightlight` |
| Hiljennä ilmoitukset | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Pysy hereillä (ei lukitusta joutokäynnillä) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kaatumisten tallennus | — | `omarchy toggle crash-capture` |
| Näytönsäästäjä | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) -teeman synkronointi | — | `omarchy toggle theme sync` |
| Valikkopalkki | `Super + Shift + Space` | `omarchy toggle bar` |
| Koko näytön työpöytä (ei palkkia, ei välejä) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaatiot, sumennus ja varjot | — | `omarchy toggle animations` |
| Kosketuslevy | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Kosketusnäyttö | — | `omarchy device touchscreen` |
| Valmiustila | — | `omarchy toggle suspend` |
| Hybridi-GPU | — | `omarchy device gpu hybrid` |

Kosketuslevyn, kosketusnäytön ja hybridi-GPU:n kytkimet ovat kohdassa _Trigger > Hardware_ (`Super + Ctrl + H`) eivätkä kohdassa Toggle, koska ne näkyvät vain, kun sinulla todella on kyseinen laitteisto. Kosketuslevyn ja kosketusnäytön kytkimet säilyvät Hyprlandin uudelleenlatauksen yli — käytöstä poistetun laitteen nimi tallennetaan pieneen tilatiedostoon, jonka Hyprland lukee käynnistyksessä poistaakseen sen uudelleen käytöstä.

_Appearance_ sisältää valikkopalkin ja animaatiot sekä muutaman asian, jotka eivät ole `omarchy toggle` -komentoja mutta käyttäytyvät samalla tavalla: akun prosenttiosuuden palkissa, työtilojen oletusasettelun sekä kohdassa _Windows_ ikkunoiden välit (`Super + Shift + Backspace`) ja yhden ikkunan neliönmuotoisen kuvasuhteen (`Super + Ctrl + Backspace`).

Kun Hyprlandilla ei ole GPU:ta piirtämiseen ja se renderöi sen sijaan CPU:lla (llvmpipe), kuten Maceissa, joiden GPU:ta ei vielä tueta, useimmissa virtuaalikoneissa tai kun grafiikka-ajuri ei lataudu, Omarchy poistaa animaatiot, sumennuksen ja varjot käytöstä kyseiseksi istunnoksi ja kertoo siitä kerran ilmoituksella. _Appearance > Animations On_ palauttaa ne, ja Omarchy muistaa sen myös myöhempiä istuntoja varten.

Useimmat näistä ovat vain lipputiedosto polussa `~/.local/state/omarchy/toggles/`. Jos haluat haarautua sen perusteella skriptissä, `omarchy-toggle-enabled` antaa sinulle poistumiskoodin sen sijaan, että joutuisit etsimään sitä itse:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Liput on nimetty pois päältä -tilan mukaan — `screensaver-off`, `suspend-off`, `bar-off` — joten niiden läsnäolo tarkoittaa, että ominaisuus on poistettu käytöstä.

### Ilmaisimet palkissa

Kun tila on päällä, saat pienen kuvakkeen yläpalkin keskelle kellon viereen. Se on ilmaisimet-widget, ja se näyttää näytön tallennuksen, odottavat muistutukset, yövalon, älä häiritse -tilan ja pysy hereillä -tilan sekä varoitukset, kun salasanaton sudo tai salasanaton kirjautuminen on päällä tai joku on yhdistetty etäistuntoon.

Ei-aktiiviset ilmaisimet ovat piilossa. Vie hiiri aivan aktiivisten viereen, kohtaan jossa piilossa olevat olisivat, niin ne ilmestyvät himmennettyinä, joten voit napsauttaa yhtä kytkeäksesi sen päälle tuntematta sen pikanäppäintä. Aktiivisen napsauttaminen kytkee sen takaisin pois. Jos haluat mieluummin nähdä ne kaikki koko ajan, aseta `alwaysShow` arvoon `true` kohdassa `omarchy.indicators` tiedostossa `~/.config/omarchy/shell.json` — katso [yläpalkki](05-the-top-bar.md), miten palkin widgetit määritetään.

### Yövalo

Yövalo lämmittää näytön 4000K:hon, ja sen kytkeminen uudelleen palauttaa sen 6500K:hon. Napsauta se päälle kytkinvalikosta (`Super + Ctrl + O`) tai komennolla `omarchy toggle nightlight`. Sitä ohjaa hyprsunset, jonka kytkin käynnistää puolestasi, jos se ei ole jo käynnissä.

Oletuksena hyprsunset ei tee näytöllesi yhtään mitään. `~/.config/hypr/hyprsunset.conf` toimitetaan identity-profiililla juuri siksi, että näyttö pysyy koskemattomana, kunnes pyydät lämpöä. Jos haluat mieluummin sen vaihtavan kellon mukaan, korvaa se aikaprofiililla:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Käynnistä sitten hyprsunset kirjautumisen yhteydessä lisäämällä `o.launch_on_start("hyprsunset")` tiedostoon `~/.config/hypr/autostart.lua`. Kytkimen käyttämä 4000K/6500K-pari on kiinteä, joten määritystiedosto on paikka, jonne menet, jos haluat eri lämpötilan.

### Älä häiritse

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset. Mitään ponnahdusilmoituksia ei ilmesty, kun se on päällä, ja yliviivattu kelloilmaisin istuu palkissa muistuttamassa, miksi työpöytä on hiljentynyt.

Mitään ei kuitenkaan menetetä. Hiljennetyt ilmoitukset pidetään tallessa: tuo viimeisimmät takaisin näytölle näppäimillä `Super + Shift + Alt + ,`. Katso loput kohdasta [ilmoitukset](10-notices.md).

Kolme viestityyppiä pääsee silti läpi: Omarchyn omat vahvistusilmoitukset jostain, mitä juuri teit ("Teema vaihdettu", "Kuvakaappaus tallennettu"), komentoriviltä lähetetyt kriittiset hälytykset ja vahvistuskoodit. Keskustelusovellukset, jotka merkitsevät kaiken kriittiseksi pakottaakseen itsensä eteesi, eivät kelpaa.

### Joutokäynti

Omarchyn kuori omistaa joutokäyntikäyttäytymisen, ja ajoitukset ovat ylimmän tason `idle`-lohko tiedostossa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Molemmat luvut ovat sekunteja, jotka lasketaan siitä hetkestä, kun siirryit joutokäynnille — ei toisistaan. Oletuksilla näytönsäästäjä tulee siis esiin kahden ja puolen minuutin kuluttua ja lukitusnäyttö ottaa vallan viiden minuutin kuluttua, riippumatta siitä, käynnistyikö näytönsäästäjä. Tallenna tiedosto, niin kuori ottaa uudet ajoitukset käyttöön heti.

Jos hylkäät näytönsäästäjän ennen lukituksen määräaikaa, se lasketaan toiminnaksi ja odottava lukitus peruutetaan. Et joudu lukituksi ulos siksi, että vilkaisit konettasi.

Lukituksen estämiseksi joutokäynnillä kokonaan `Super + Ctrl + I` — tai `omarchy toggle idle` — kytkee pysy hereillä -tilan päälle, ja kahvikupin ilmaisin ilmestyy palkkiin. Se on se, jota kannattaa painaa ennen pitkää esitystä tai koontia, jota haluat seurata. Paina sitä uudelleen palataksesi normaaliin. `omarchy toggle idle status` tulostaa nykyisen tilan JSON-muodossa, jos tarvitset sitä skriptistä.

Tämä koskee lukitusta ja näytönsäästäjää, ei virtaa. Valmiustilalla ja horrostilalla on oma määrityksensä kohdassa [järjestelmän lepotila](36-system-sleep.md).

### Näytönsäästäjä

Omarchyn näytönsäästäjä on ASCII-taidetta, joka käy läpi satunnaisia tekstitehosteita, yksi instanssi näyttöä kohti. Mikä tahansa näppäinpainallus tai hiiren liike lopettaa sen.

Voit käynnistää sen tarvittaessa kohdasta _System > Screensaver_ (`Super + Esc`), mikä pakottaa sen esiin, vaikka olisit poistanut joutokäynnin näytönsäästäjän käytöstä. Sille ei ole oletuksena sidottu pikanäppäintä.

`omarchy toggle screensaver` poistaa joutokäynnin näytönsäästäjän käytöstä, jos haluat mieluummin siirtyä suoraan työskentelystä lukittuun tilaan. Mikä tahansa näppäin, napsautus, vieritys tai hiiren liike sulkee sen.

Sen piirtämä logo on vaihdettavissasi kohdassa _Appearance > Branding > Screensaver_. Lataa png tai svg, niin Omarchy muuntaa sen ASCII-muotoon. Katso [brändäys](41-branding.md).

### Lukitusnäyttö

`Super + Ctrl + L` lukitsee koneen. Se ajaa Omarchyn kuoren lukitusnäytön, sammuttaa näytön, palauttaa näppäimistöasettelusi ensimmäiseen, jotta et kirjoita salasanaasi väärillä aakkosilla, ja — jos se on käynnissä — lukitsee 1Passwordin poistuessaan.

Lukitusnäyttö ottaa salasanan, ja se ottaa myös sormenjäljen, kun olet määrittänyt sellaisen. Se ja muut todentamistavat käsitellään kohdassa [laitteistotodennus](37-hardware-authentication.md).
