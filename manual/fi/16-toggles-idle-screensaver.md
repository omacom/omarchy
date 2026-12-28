# Vaihtokytkimet, joutokäynti ja näytönsäästäjä

Paljon siitä, mitä muutat päivittäin, ei oikeastaan ole asetus. Se on tila, jonka kytket päälle tunniksi ja sitten taas pois: yövalo, kun työskentelet myöhään, älä häiritse, kun esität jotain, pysy hereillä, kun katsot jotain. Omarchy kutsuu niitä vaihtokytkimiksi, ja ne kaikki toimivat samalla tavalla: pikanäppäin, valikon kohta ja komento osuvat kaikki samaan kytkimeen.

Tämä luku käsittelee myös sitä, mitä tapahtuu, kun poistut koneen äärestä: näytönsäästäjää, joutokäynnin lukitusta ja lukitusnäyttöä.

### Vaihtokytkinvalikko

`Super + Ctrl + O` avaa suoraan kohdan _Trigger > Toggle_, tai pääset sinne Omarchy-valikon kautta (`Super + Space`). Kytkimet sille, miltä työpöytä näyttää, ovat sen vieressä kohdassa _Appearance_.

Terminaalista samat kytkimet ovat `omarchy toggle <thing>`. Suorita pelkkä `omarchy toggle`, niin näet koko ryhmän.

| Kytkin | Pikanäppäin | Komento |
| ------ | ------ | ------- |
| Yövalo | — | `omarchy toggle nightlight` |
| Hiljennä ilmoitukset | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Pysy hereillä (ei joutokäynnin lukitusta) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kaatumisten tallennus | — | `omarchy toggle crash-capture` |
| Näytönsäästäjä | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) -teeman synkronointi | — | `omarchy toggle theme sync` |
| Yläpalkki | `Super + Shift + Space` | `omarchy toggle bar` |
| Koko näytön työpöytä (ei palkkia, ei rakoja) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaatiot, sumennus ja varjot | — | `omarchy toggle animations` |
| Kosketuslevy | `Touchpad Toggle` -näppäin | `omarchy device touchpad` |
| Kosketusnäyttö | — | `omarchy device touchscreen` |
| Valmiustila | — | `omarchy toggle suspend` |
| Hybridi-GPU | — | `omarchy device gpu hybrid` |

Kosketuslevyn, kosketusnäytön ja hybridi-GPU:n kytkimet ovat kohdassa _Trigger > Hardware_ (`Super + Ctrl + H`) eivätkä kohdassa Toggle, koska ne näkyvät vain, kun sinulla todella on kyseinen laitteisto. Pois kytketty kosketuslevy tai kosketusnäyttö pysyy pois päältä myös uudelleenkäynnistyksen jälkeen.

_Appearance_ sisältää yläpalkin (kohdassa _Menu Bar_) ja animaatiot sekä muutaman asian, jotka eivät ole `omarchy toggle` -komentoja mutta käyttäytyvät samalla tavalla: akun prosenttiosuuden yläpalkissa, työtilojen oletusasettelun ja kohdassa _Windows_ ikkunoiden raot (`Super + Shift + Backspace`) ja 1-ikkunan neliömuotoisen kuvasuhteen (`Super + Ctrl + Backspace`).

Kun työpöydällä ei ole GPU:ta, jolla piirtää, ja sen on piirrettävä CPU:lla, kuten Maceissa, joiden GPU:ta ei vielä tueta, useimmissa virtuaalikoneissa tai kun näytönohjaimen ajuri ei lataudu, Omarchy kytkee animaatiot, sumennuksen ja varjot pois päältä kyseiseksi istunnoksi ja kertoo siitä sinulle kerran ilmoituksella. _Appearance > Animations On_ tuo ne takaisin, ja Omarchy muistaa sen myös myöhempiä istuntoja varten.

Kytkimen tilan voi tarkistaa skriptistä komennolla `omarchy toggle enabled`, joka vastaa poistumiskoodillaan:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Useimmat vaihtokytkimet ovat lippujen tiedostoja kansiossa `~/.local/state/omarchy/toggles/`. Liput on nimetty pois-tilan mukaan (`screensaver-off`, `suspend-off`, `bar-off`), joten niiden olemassaolo tarkoittaa, että ominaisuus on pois käytöstä.

### Indikaattorit yläpalkissa

Kun jokin tila on päällä, saat pienen kuvakkeen yläpalkin keskelle kellon viereen. Napsauta sitä, niin tila kytkeytyy taas pois päältä. Katso kohdasta [indikaattorit](09-the-top-bar.md#indicators), mitä kukin niistä tarkoittaa ja miten ne saa pysymään aina näkyvissä.

### Yövalo

Yövalo lämmittää näytön 4000K:iin, ja uudelleen kytkeminen palauttaa sen 6500K:iin. Kytke se vaihtokytkinvalikosta (`Super + Ctrl + O`) tai komennolla `omarchy toggle nightlight`. Sitä ajaa hyprsunset-niminen ohjelma, jonka vaihtokytkin käynnistää puolestasi, jos se ei ole jo käynnissä.

Oletuksena näyttö pysyy koskemattomana, kunnes pyydät lämpöä. Jos haluat sen mieluummin vaihtuvan kellon mukaan, avaa _Setup > Config > Hyprsunset_ ja korvaa profiili aikaprofiililla:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Käynnistä sitten hyprsunset kirjautumisen yhteydessä lisäämällä `o.launch_on_start("hyprsunset")` tiedostoon `~/.config/hypr/autostart.lua`. Vaihtokytkimen käyttämä 4000K/6500K-pari on kiinteä, joten _Setup > Config > Hyprsunset_ on myös paikka, johon menet, jos haluat eri lämpötilan.

### Älä häiritse

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset, ja yliviivatun kellon indikaattori näkyy yläpalkissa niin kauan kuin se on päällä. Mitään ei menetetä: hiljennetyt ilmoitukset pidetään tallessa, ja `Super + Shift + Alt + ,` tuo viimeisimmät niistä takaisin näytölle. Katso kohdasta [ilmoitusten hiljentäminen](12-notices.md#silencing-notifications), mitkä ilmoitukset pääsevät silti läpi.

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

Molemmat luvut ovat sekunteja, jotka lasketaan siitä hetkestä, kun siirryit joutokäynnille, ei toisistaan. Oletuksilla lukitusnäyttö ottaa siis vallan viiden minuutin kohdalla riippumatta siitä, käynnistyikö näytönsäästäjä vai ei. Tallenna tiedosto, niin kuori ottaa uudet ajoitukset käyttöön heti.

Jos hylkäät näytönsäästäjän ennen lukituksen määräaikaa, se lasketaan toiminnaksi ja odottava lukitus perutaan. Et joudu lukituksi ulos siitä, että vilkaiset konettasi.

Jos haluat lopettaa joutokäynnin lukituksen kokonaan, `Super + Ctrl + I` (tai `omarchy toggle idle`) kytkee pysy hereillä -tilan päälle, ja kahvikupin indikaattori ilmestyy yläpalkkiin. Se kannattaa painaa ennen pitkää esitystä tai koontia, jota haluat seurata. Paina sitä uudelleen, niin palaat normaaliin. `omarchy toggle idle status` tulostaa nykyisen tilan JSON-muodossa, jos tarvitset sitä skriptistä.

Tämä koskee lukitusta ja näytönsäästäjää, ei virtaa. Valmiustilalla ja horrostilalla on oma määrityksensä kohdassa [järjestelmän lepotila](37-system-sleep.md).

### Näytönsäästäjä

Omarchyn näytönsäästäjä on ASCII-taidetta, joka kulkee satunnaisten tekstitehosteiden läpi, yksi ilmentymä näyttöä kohden. Mikä tahansa näppäin, napsautus, vieritys tai hiiren liike sulkee sen.

Voit käynnistää sen tarvittaessa kohdasta _System > Screensaver_ (`Super + Esc` avaa System-valikon), mikä pakottaa sen näkyviin, vaikka olisit kytkenyt joutokäynnin näytönsäästäjän pois päältä. Sillä ei ole oletuksena omaa pikanäppäintä.

`omarchy toggle screensaver` kytkee joutokäynnin näytönsäästäjän pois päältä, jos haluat mieluummin siirtyä suoraan työskentelystä lukittuun tilaan.

Sen piirtämä logo on vaihdettavissa kohdassa _Appearance > Branding > Screensaver_. Lataa png tai svg, niin Omarchy muuntaa sen ASCII:ksi. Katso [brändäys](42-branding.md).

Tuota kutsutaan nimellä Terminal Effects, ja se on oletus, mutta se ei ole ainoa. Valitse _Medusa_ kohdassa _Appearance > Screensaver_, niin saat läpikuultavia meduusoja uimassa kohti valoa teemasi väreissä. Valitseminen näyttää sen heti.

Listan alapuolella oleva _Install_ lisää näytönsäästäjän git-varastosta (`omarchy screensaver install <url>`), ja _Update_ ja _Remove_ ilmestyvät, kun sinulla on omia näytönsäästäjiä. Tai anna agenttisi tehdä sellainen tyhjästä: pyydä lentäviä leivänpaahtimia, tähtikenttää tai mitä tahansa, mitä muistelet lämmöllä, niin omarchy-make-screensaver-taito hoitaa loput. Jonkun toisen tekemä näytönsäästäjä on koneellasi ajettavaa koodia, kuten [lisäosa](46-shell-plugins.md), joten asenna vain luotettavilta ihmisiltä. Koneessa, jossa ei ole GPU:ta, jolla piirtää, kuten useimmissa virtuaalikoneissa, Omarchy näyttää Terminal Effectsin riippumatta siitä, minkä valitsit.

### Lukitusnäyttö

`Super + Ctrl + L` lukitsee koneen. Se ajaa Omarchyn kuoren lukitusnäytön, sammuttaa näytön, palauttaa näppäimistöasettelun ensimmäiseen, jotta et kirjoita salasanaasi väärillä aakkosilla, ja lukitsee matkalla 1Passwordin, jos sinulla on se käynnissä.

Lukitusnäyttö ottaa salasanan, ja se ottaa myös sormenjäljen, kun olet määrittänyt sellaisen. Se ja muut todentamistavat käsitellään kohdassa [laitteistotodennus](38-hardware-authentication.md).

`omarchy lock screen layout` valitsee, miltä se näyttää: `field` pelkälle salasanakentälle, `clock` suurelle kellolle sen päällä, `corner` pienelle kellolle nurkassa tai `splash` samalle näytölle, joka avaa asemasi lukituksen. `omarchy lock screen blur off` jättää taustakuvan teräväksi, ja `omarchy-shell lock preview` näyttää tuloksen lukitsematta. Joissakin teemoissa on oma lukitusnäyttönsä, ja omasi palaa takaisin, kun vaihdat seuraavaan teemaan.
