# Kytkimet, joutokäynti & näytönsäästäjä

Suuri osa siitä, mitä muutat päivittäin, ei oikeastaan ole asetus. Se on tila, jonka kytket päälle tunniksi ja sitten taas pois päältä: yövalo, kun työskentelet myöhään, älä häiritse, kun esität, pysy hereillä, kun katselet jotain. Omarchy kutsuu niitä kytkimiksi, ja ne kaikki toimivat samalla tavalla: pikanäppäin, valikkokohta ja komento, jotka kaikki osuvat samaan kytkimeen.

Tämä luku käsittelee myös sitä, mitä tapahtuu, kun poistut koneelta: näytönsäästäjää, joutokäynnin lukitusta ja lukitusnäyttöä.

### Kytkinvalikko

`Super + Ctrl + O` avaa kohdan _Trigger > Toggle_ suoraan, tai voit kulkea sinne Omarchy-valikosta (`Super + Space`). Työpöydän ulkoasun kytkimet ovat sen vieressä kohdassa _Appearance_.

Terminaalista samat kytkimet ovat `omarchy toggle <thing>`. Aja pelkkä `omarchy toggle` nähdäksesi koko ryhmän.

| Kytkin | Pikanäppäin | Komento |
| ------ | ------ | ------- |
| Yövalo | — | `omarchy toggle nightlight` |
| Hiljennä ilmoitukset | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Pysy hereillä (ei joutokäynnin lukitusta) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kaatumisten tallennus | — | `omarchy toggle crash-capture` |
| Näytönsäästäjä | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) teeman synkronointi | — | `omarchy toggle theme sync` |
| Yläpalkki | `Super + Shift + Space` | `omarchy toggle bar` |
| Koko näytön työpöytä (ei palkkia, ei välejä) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaatiot, sumennus ja varjot | — | `omarchy toggle animations` |
| Kosketuslevy | `Touchpad Toggle` -näppäin | `omarchy device touchpad` |
| Kosketusnäyttö | — | `omarchy device touchscreen` |
| Valmiustila | — | `omarchy toggle suspend` |
| Hybridi-GPU | — | `omarchy device gpu hybrid` |

Kosketuslevyn, kosketusnäytön ja hybridi-GPU:n kytkimet sijaitsevat kohdassa _Trigger > Hardware_ (`Super + Ctrl + H`) eivätkä kohdassa Toggle, koska ne näkyvät vain, kun sinulla todella on kyseinen laitteisto. Pois päältä kytketty kosketuslevy tai kosketusnäyttö pysyy pois päältä myös uudelleenkäynnistyksen jälkeen.

_Appearance_ sisältää yläpalkin (kohdassa _Menu Bar_) ja animaatiot sekä muutaman asian, jotka eivät ole `omarchy toggle` -komentoja mutta käyttäytyvät samalla tavalla: akun prosenttiosuuden yläpalkissa, työtilojen oletusasettelun sekä kohdassa _Windows_ ikkunoiden välit (`Super + Shift + Backspace`) ja yhden ikkunan neliömäisen kuvasuhteen (`Super + Ctrl + Backspace`).

Kun työpöydällä ei ole GPU:ta piirtämiseen ja sen on piirrettävä sen sijaan CPU:lla, kuten Maceissa, joiden GPU:ta ei vielä tueta, useimmissa virtuaalikoneissa tai kun grafiikka-ajurin lataaminen epäonnistuu, Omarchy kytkee animaatiot, sumennuksen ja varjot pois päältä kyseisen istunnon ajaksi ja kertoo siitä sinulle kerran ilmoituksella. _Appearance > Animations On_ tuo ne takaisin, ja Omarchy muistaa sen myös myöhempiä istuntoja varten.

Jos haluat tarkistaa kytkimen tilan skriptistä, käytä komentoa `omarchy toggle enabled`, joka vastaa poistumiskoodillaan:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Useimmat kytkimet ovat lipp tiedosto hakemistossa `~/.local/state/omarchy/toggles/`. Liput on nimetty pois päältä -tilan mukaan (`screensaver-off`, `suspend-off`, `bar-off`), joten niiden olemassaolo tarkoittaa, että ominaisuus on poistettu käytöstä.

### Ilmaisimet yläpalkissa

Kun tila on päällä, saat pienen kuvakkeen yläpalkin keskelle kellon viereen. Napsauta sitä kytkeäksesi tilan takaisin pois päältä. Katso kohdasta [ilmaisimet](09-the-top-bar.md#indicators), mitä kukin niistä tarkoittaa ja miten ne pidetään aina näkyvissä.

### Yövalo

Yövalo lämmittää näytön 4000K:iin, ja sen kytkeminen uudelleen palauttaa sen 6500K:iin. Kytke se kytkinvalikosta (`Super + Ctrl + O`) tai komennolla `omarchy toggle nightlight`. Sitä ohjaa ohjelma nimeltä hyprsunset, jonka kytkin käynnistää puolestasi, jos se ei ole jo käynnissä.

Oletuksena näyttö pysyy koskemattomana, kunnes pyydät lämpöä. Jos haluat mieluummin sen vaihtuvan kellon mukaan, avaa _Setup > Config > Hyprsunset_ ja korvaa profiili aikaprofiililla:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Käynnistä sitten hyprsunset kirjautuessasi lisäämällä `o.launch_on_start("hyprsunset")` tiedostoon `~/.config/hypr/autostart.lua`. Kytkimen käyttämä 4000K/6500K-pari on kiinteä, joten _Setup > Config > Hyprsunset_ on myös paikka, johon menet, jos haluat eri lämpötilan.

### Älä häiritse

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset, ja yliviivatun kellon ilmaisin pysyy yläpalkissa, kun tila on päällä. Mitään ei menetetä: hiljennetyt ilmoitukset pidetään takana, ja `Super + Shift + Alt + ,` tuo viimeisimmät niistä takaisin näytölle. Katso kohdasta [ilmoitusten hiljentäminen](12-notices.md#silencing-notifications), mitkä ilmoitukset pääsevät silti läpi.

### Joutokäynti

Kun lopetat koneen käytön, näytönsäästäjä käynnistyy kahden ja puolen minuutin kuluttua ja näyttö lukittuu viiden minuutin kuluttua. Ajoitukset ovat ylimmän tason `idle`-lohko tiedostossa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Molemmat luvut ovat sekunteja, jotka lasketaan siitä hetkestä, kun siirryit joutokäynnille, eivätkä toisistaan. Oletuksilla lukitusnäyttö ottaa siis vallan viiden minuutin kohdalla riippumatta siitä, käynnistyikö näytönsäästäjä vai ei. Tallenna tiedosto, niin kuori ottaa uudet ajoitukset käyttöön heti.

Jos hylkäät näytönsäästäjän ennen lukituksen määräaikaa, se lasketaan toiminnaksi ja odottava lukitus peruutetaan. Et joudu lukituksi ulos siitä, että vilkaiset konettasi.

Jos haluat lopettaa joutokäynnin lukituksen kokonaan, `Super + Ctrl + I` (tai `omarchy toggle idle`) kytkee pysy hereillä -tilan päälle, ja kahvikupin ilmaisin ilmestyy yläpalkkiin. Se on se, jota kannattaa painaa ennen pitkää esitystä tai buildia, jota haluat seurata. Paina sitä uudelleen palataksesi normaalitilaan. `omarchy toggle idle status` tulostaa nykyisen tilan JSON-muodossa, jos tarvitset sitä skriptistä.

Tämä koskee lukitusta ja näytönsäästäjää, ei virtaa. Valmiustilalla ja horrostilalla on oma määrityksensä kohdassa [järjestelmän uni](37-system-sleep.md).

### Näytönsäästäjä

Omarchyn näytönsäästäjä on ASCII-taidetta, joka käy läpi satunnaisia tekstitehosteita, yksi esiintymä näyttöä kohden. Mikä tahansa näppäin, napsautus, vieritys tai hiiren liike sulkee sen.

Voit käynnistää sen tarvittaessa kohdasta _System > Screensaver_ (`Super + Esc` avaa System-valikon), mikä pakottaa sen näkyviin, vaikka olisit kytkenyt joutokäynnin näytönsäästäjän pois päältä. Sillä ei oletuksena ole omaa pikanäppäintä.

`omarchy toggle screensaver` kytkee joutokäynnin näytönsäästäjän pois päältä, jos haluat mieluummin siirtyä suoraan työskentelystä lukittuun tilaan.

Sen piirtämä logo on sinun muutettavissasi kohdassa _Appearance > Branding > Screensaver_. Lataa png tai svg, niin Omarchy muuntaa sen ASCII:ksi. Katso [brändäys](42-branding.md).

Sen nimi on Terminal Effects, ja se on oletus, mutta se ei ole ainoa vaihtoehto. Valitse _Medusa_ kohdassa _Appearance > Screensaver_, jos haluat läpikuultavia meduusoja uimassa kohti valoa teemasi väreissä. Vaihtoehdon valitseminen näyttää sen heti.

Listan alapuolella oleva _Install_ lisää näytönsäästäjän git-säilöstä (`omarchy screensaver install <url>`), ja _Update_ ja _Remove_ tulevat näkyviin, kun sinulla on omiasi. Tai anna agenttisi tehdä sellainen alusta alkaen: pyydä lentäviä leivänpaahtimia, tähtikenttää tai mitä tahansa muistat lämmöllä, niin omarchy-make-screensaver-taito hoitaa loput. Jonkun toisen tekemä näytönsäästäjä on koneellasi ajettavaa koodia, kuten [lisäosa](46-shell-plugins.md), joten asenna vain luotettavilta ihmisiltä. Koneessa, jossa ei ole GPU:ta piirtämiseen, kuten useimmissa virtuaalikoneissa, Omarchy näyttää Terminal Effectsin riippumatta siitä, minkä valitsit.

### Lukitusnäyttö

`Super + Ctrl + L` lukitsee koneen. Se ajaa Omarchy-kuoren lukitusnäytön, sammuttaa näytön, palauttaa näppäimistöasettelun ensimmäiseen, jotta et kirjoita salasanaasi väärällä aakkostolla, ja lukitsee 1Passwordin lähtiessäsi, jos se on käynnissä.

Lukitusnäyttö ottaa salasanan, ja se ottaa myös sormenjäljen, kun olet määrittänyt sellaisen. Se ja muut todentamistavat käsitellään kohdassa [laitteistotodennus](38-hardware-authentication.md).
