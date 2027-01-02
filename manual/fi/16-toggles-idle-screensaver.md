# Kytkimet, joutenolo & näytönsäästäjä

Paljon siitä, mitä muutat päivittäin, ei oikeastaan ole asetus. Se on tila, jonka kytket päälle tunniksi ja sitten taas pois: yövalo, kun työskentelet myöhään, älä häiritse -tila, kun esität jotain, pysy hereillä, kun katselet jotain. Omarchy kutsuu niitä kytkimiksi, ja ne kaikki toimivat samalla tavalla: pikanäppäin, valikon kohta ja komento osuvat kaikki samaan kytkimeen.

Tässä luvussa käsitellään myös, mitä tapahtuu, kun poistut koneelta: näytönsäästäjä, joutenlukko ja lukitusnäyttö.

### Kytkinvalikko

`Super + Ctrl + O` avaa suoraan _Laukaisin > Kytkin_, tai voit kulkea sinne Omarchy-valikosta (`Super + Space`). Työpöydän ulkoasua koskevat kytkimet sijaitsevat sen vieressä kohdassa _Ulkoasu_.

Terminaalista samat kytkimet ovat `omarchy toggle <thing>`. Suorita `omarchy toggle` yksinään nähdäksesi koko ryhmän.

| Kytkin | Pikanäppäin | Komento |
| ------ | ------ | ------- |
| Yövalo | — | `omarchy toggle nightlight` |
| Ilmoitusten hiljennys | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Pysy hereillä (ei joutenlukkoa) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kaatumisten tallennus | — | `omarchy toggle crash-capture` |
| Näytönsäästäjä | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev)-teeman synkronointi | — | `omarchy toggle theme sync` |
| Yläpalkki | `Super + Shift + Space` | `omarchy toggle bar` |
| Koko näytön työpöytä (ei palkkia, ei rakoja) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaatiot, sumennus ja varjot | — | `omarchy toggle animations` |
| Kosketuslevy | `Touchpad Toggle` -näppäin | `omarchy device touchpad` |
| Kosketusnäyttö | — | `omarchy device touchscreen` |
| Lepotila | — | `omarchy toggle suspend` |
| Hybridi-GPU | — | `omarchy device gpu hybrid` |

Kosketuslevyn, kosketusnäytön ja hybridi-GPU:n kytkimet sijaitsevat kohdassa _Laukaisin > Laitteisto_ (`Super + Ctrl + H`) eivätkä kohdassa Kytkin, koska ne näkyvät vain, kun sinulla todella on kyseinen laitteisto. Pois kytketty kosketuslevy tai kosketusnäyttö pysyy pois päältä uudelleenkäynnistyksen jälkeenkin.

_Ulkoasu_ sisältää yläpalkin (kohdassa _Valikkopalkki_) ja animaatiot sekä muutamia asioita, jotka eivät ole `omarchy toggle` -komentoja mutta käyttäytyvät samalla tavalla: akun prosenttiluku yläpalkissa, työtilojen oletusasettelu sekä kohdassa _Ikkunat_ ikkunoiden raot (`Super + Shift + Backspace`) ja yhden ikkunan neliömäinen kuvasuhde (`Super + Ctrl + Backspace`).

Kun työpöydällä ei ole GPU:ta piirtämiseen ja sen on piirrettävä CPU:lla sen sijaan, kuten Maceissa, joiden GPU:ta ei vielä tueta, useimmissa virtuaalikoneissa tai kun grafiikka-ajuri ei lataudu, Omarchy kytkee animaatiot, sumennuksen ja varjot pois päältä kyseisen istunnon ajaksi ja kertoo siitä sinulle kerran ilmoituksella. _Ulkoasu > Animaatiot päällä_ tuo ne takaisin, ja Omarchy muistaa sen myös myöhempiä istuntoja varten.

Tarkistaaksesi kytkimen skriptistä käytä komentoa `omarchy toggle enabled`, joka vastaa poistumiskoodillaan:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Useimmat kytkimet ovat lipp tiedosto hakemistossa `~/.local/state/omarchy/toggles/`. Liput on nimetty pois päältä -tilan mukaan (`screensaver-off`, `suspend-off`, `bar-off`), joten niiden olemassaolo tarkoittaa, että ominaisuus on poistettu käytöstä.

### Ilmaisimet yläpalkissa

Kun tila on päällä, saat pienen kuvakkeen yläpalkin keskelle kellon viereen. Napsauta sitä kytkeäksesi tilan takaisin pois päältä. Katso kohdasta [ilmaisimet](09-the-top-bar.md#indicators), mitä kukin niistä tarkoittaa ja miten pidät ne aina näkyvissä.

### Yövalo

Yövalo lämmittää näytön 4000K:hon, ja sen kytkeminen uudelleen palauttaa sen 6500K:hon. Kytke se kytkinvalikosta (`Super + Ctrl + O`) tai komennolla `omarchy toggle nightlight`. Sitä ohjaa hyprsunset-niminen ohjelma, jonka kytkin käynnistää puolestasi, jos se ei ole jo käynnissä.

Oletuksena näyttö pysyy koskemattomana, kunnes pyydät lämpöä. Jos haluat mieluummin sen vaihtuvan kellon mukaan, avaa _Asetukset > Määritys > Hyprsunset_ ja korvaa profiili aikaprofiililla:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Käynnistä sitten hyprsunset sisäänkirjautumisen yhteydessä lisäämällä `o.launch_on_start("hyprsunset")` tiedostoon `~/.config/hypr/autostart.lua`. Kytkimen käyttämä 4000K/6500K-pari on kiinteä, joten _Asetukset > Määritys > Hyprsunset_ on myös paikka, johon menet, jos haluat eri lämpötilan.

### Älä häiritse

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset, ja yliviivattu kelloilmaisin istuu yläpalkissa niin kauan kuin se on päällä. Mitään ei menetetä: hiljennetyt ilmoitukset pidetään takana, ja `Super + Shift + Alt + ,` tuo viimeisimmät takaisin näytölle. Katso kohdasta [ilmoitusten hiljentäminen](12-notices.md#silencing-notifications), mikä pääsee silti läpi.

### Joutenolo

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

Molemmat luvut ovat sekunteja laskettuna siitä hetkestä, kun siirryit joutenoloon, eivät toisistaan. Oletuksilla lukitusnäyttö ottaa siis vallan viiden minuutin kohdalla riippumatta siitä, pyörikö näytönsäästäjä vai ei. Tallenna tiedosto, niin kuori poimii uudet ajoitukset heti.

Jos hylkäät näytönsäästäjän ennen lukituksen määräaikaa, se lasketaan aktiivisuudeksi ja odottava lukitus perutaan. Et jää lukituksi ulos siksi, että vilkaisit konettasi.

Lopettaaksesi joutenlukituksen kokonaan `Super + Ctrl + I` (tai `omarchy toggle idle`) kytkee pysy hereillä -tilan päälle, ja kahvikupin ilmaisin ilmestyy yläpalkkiin. Se on se, jota kannattaa painaa ennen pitkää esitystä tai koontia, jota haluat seurata. Paina sitä uudelleen palataksesi normaalitilaan. `omarchy toggle idle status` tulostaa nykyisen tilan JSON-muodossa, jos tarvitset sitä skriptistä.

Kyse on lukituksesta ja näytönsäästäjästä, ei virrasta. Lepotilalla ja horrostilalla on omat asetuksensa kohdassa [järjestelmän lepotila](37-system-sleep.md).

### Näytönsäästäjä

Omarchyn näytönsäästäjä on ASCII-taidetta, joka kulkee satunnaisten tekstitehosteiden läpi, yksi esiintymä näyttöä kohden. Mikä tahansa näppäinpainallus, napsautus, vieritys tai hiiren liike sulkee sen.

Voit käynnistää sen tarvittaessa kohdasta _Järjestelmä > Näytönsäästäjä_ (`Super + Esc` avaa Järjestelmä-valikon), mikä pakottaa sen näkyviin, vaikka olisit kytkenyt joutennäytönsäästäjän pois päältä. Sillä ei ole oletuksena omaa pikanäppäintä.

`omarchy toggle screensaver` kytkee joutennäytönsäästäjän pois päältä, jos haluat mieluummin siirtyä suoraan työstä lukittuun tilaan.

Sen piirtämä logo on sinun muutettavissasi kohdassa _Ulkoasu > Brändäys > Näytönsäästäjä_. Lataa png tai svg, niin Omarchy muuntaa sen ASCII-muotoon. Katso [brändäys](42-branding.md).

Tuota kutsutaan nimellä Terminal Effects, ja se on oletus, mutta se ei ole ainoa. Valitse _Medusa_ kohdassa _Ulkoasu > Näytönsäästäjä_ saadaksesi läpikuultavia meduusoja uimassa kohti valoa teemasi väreissä. Yhden valitseminen näyttää sen heti.

_Asenna_ listan alla lisää yhden git-varastosta (`omarchy screensaver install <url>`), ja _Päivitä_ ja _Poista_ ilmestyvät, kun sinulla on omiasi. Tai anna agenttisi tehdä yksi alusta alkaen: pyydä lentäviä leivänpaahtimia, tähtikenttää tai mitä tahansa muistat lämmöllä, niin omarchy-make-screensaver-taito vie sen siitä eteenpäin. Jonkun toisen tekemä näytönsäästäjä on koodia, joka pyörii koneellasi, kuten [lisäosa](46-shell-plugins.md), joten asenna vain ihmisiltä, joihin luotat. Koneella, jossa ei ole GPU:ta piirtämiseen, kuten useimmissa virtuaalikoneissa, Omarchy näyttää Terminal Effectsin riippumatta siitä, minkä valitsit.

### Lukitusnäyttö

`Super + Ctrl + L` lukitsee koneen. Se suorittaa Omarchy-kuoren lukitusnäytön, sammuttaa näytön, palauttaa näppäimistöasettelusi ensimmäiseen, jotta et kirjoita salasanaasi väärällä aakkostolla, ja lukitsee 1Passwordin matkalla ulos, jos se on sinulla käynnissä.

Lukitusnäyttö ottaa salasanan, ja se ottaa myös sormenjäljen, kun olet määrittänyt sellaisen. Se ja muut todentamistavat käsitellään kohdassa [laitteistotodennus](38-hardware-authentication.md).

`omarchy lock screen layout` valitsee, miltä se näyttää: `field` pelkälle salasanakentälle, `clock` suurelle kellolle sen päällä, `corner` pienelle kellolle nurkassa tai `splash` samalle näytölle, joka avaa asemasi lukituksen. `omarchy lock screen blur off` jättää taustakuvan teräväksi, ja `omarchy-shell lock preview` näyttää tuloksen lukitsematta. Joillakin teemoilla on oma lukitusnäyttönsä, ja omasi on takaisin, kun vaihdat seuraavaan teemaan. Jos valitset sen päälle toisen ulkoasun, `omarchy lock screen layout theme` palaa teeman omaan.
