# Kytkimet, joutenolo ja näytönsäästäjä

Suuri osa siitä, mitä päivittäin muutat, ei oikeastaan ole asetus. Se on tila, jonka kytket päälle tunniksi ja sitten taas pois: yövalo, kun työskentelet myöhään, älä häiritse -tila, kun esität jotain, ja pysy valveilla -tila, kun katsot jotain. Omarchy kutsuu niitä kytkimiksi, ja ne kaikki toimivat samalla tavalla: pikanäppäin, valikkokohta ja komento osuvat kaikki samaan kytkimeen.

Tässä luvussa käsitellään myös, mitä tapahtuu, kun poistut koneen ääreltä: näytönsäästäjä, lukitus joutenolon jälkeen ja lukitusnäyttö.

### Kytkinvalikko

`Super + Ctrl + O` avaa suoraan kohdan _Käynnistin > Kytkimet_, tai voit kulkea sinne Omarchy-valikon kautta (`Super + Space`). Työpöydän ulkonäköä koskevat kytkimet ovat sen vieressä kohdassa _Ulkoasu_.

Päätteestä samat kytkimet ovat muotoa `omarchy toggle <thing>`. Suorita pelkkä `omarchy toggle`, niin näet koko ryhmän.

| Kytkin | Pikanäppäin | Komento |
| ------ | ------ | ------- |
| Yövalo | — | `omarchy toggle nightlight` |
| Hiljennä ilmoitukset | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Pysy valveilla (ei lukitusta joutenolon jälkeen) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kaatumisten tallennus | — | `omarchy toggle crash-capture` |
| Näytönsäästäjä | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) -teeman synkronointi | — | `omarchy toggle theme sync` |
| Yläpalkki | `Super + Shift + Space` | `omarchy toggle bar` |
| Koko näytön työpöytä (ei palkkia, ei välejä) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaatiot, sumennus ja varjot | — | `omarchy toggle animations` |
| Kosketuslevy | `Touchpad Toggle` -näppäin | `omarchy device touchpad` |
| Kosketusnäyttö | — | `omarchy device touchscreen` |
| Valmiustila | — | `omarchy toggle suspend` |
| Hybridi-GPU | — | `omarchy device gpu hybrid` |

Kosketuslevyn, kosketusnäytön ja hybridi-GPU:n kytkimet ovat kohdassa _Käynnistin > Laitteisto_ (`Super + Ctrl + H`) eivätkä kohdassa Kytkimet, koska ne näkyvät vain, kun sinulla todella on kyseinen laitteisto. Pois kytketty kosketuslevy tai kosketusnäyttö pysyy pois päältä myös uudelleenkäynnistyksen jälkeen.

_Kohdassa Ulkoasu_ ovat yläpalkki (kohdassa _Valikkopalkki_) ja animaatiot sekä muutama asia, jotka eivät ole `omarchy toggle` -komentoja mutta käyttäytyvät samalla tavalla: akun prosenttiosuus yläpalkissa, työtilojen oletusasettelu sekä kohdassa _Ikkunat_ ikkunoiden välit (`Super + Shift + Backspace`) ja yhden ikkunan neliömäinen kuvasuhde (`Super + Ctrl + Backspace`).

Kun työpöydällä ei ole GPU:ta, jolla piirtää, ja sen on piirrettävä sen sijaan CPU:lla, kuten Maceissa, joiden GPU:ta ei vielä tueta, useimmissa virtuaalikoneissa tai kun grafiikka-ajurin lataus epäonnistuu, Omarchy kytkee animaatiot, sumennuksen ja varjot pois päältä kyseisen istunnon ajaksi ja kertoo siitä sinulle kerran ilmoituksella. Kohta _Ulkoasu > Animaatiot päälle_ palauttaa ne, ja Omarchy muistaa sen myös myöhempiä istuntoja varten.

Jos haluat tarkistaa kytkimen tilan skriptistä, käytä komentoa `omarchy toggle enabled`, joka vastaa poistumiskoodillaan:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Useimmat kytkimet ovat lipputiedosto hakemistossa `~/.local/state/omarchy/toggles/`. Liput on nimetty pois päältä -tilan mukaan (`screensaver-off`, `suspend-off`, `bar-off`), joten niiden olemassaolo tarkoittaa, että ominaisuus on pois käytöstä.

### Ilmaisimet yläpalkissa

Kun jokin tila on päällä, saat pienen kuvakkeen yläpalkin keskelle kellon viereen. Napsauta sitä, niin tila kytkeytyy taas pois päältä. Katso kohdasta [ilmaisimet](09-the-top-bar.md#indicators), mitä kukin niistä tarkoittaa ja miten saat ne pysymään aina näkyvissä.

### Yövalo

Yövalo lämmittää näytön arvoon 4000K, ja sen kytkeminen uudelleen palauttaa arvon 6500K:hon. Kytke se kytkinvalikosta (`Super + Ctrl + O`) tai komennolla `omarchy toggle nightlight`. Sitä ohjaa hyprsunset-niminen ohjelma, jonka kytkin käynnistää puolestasi, jos se ei ole jo käynnissä.

Oletuksena näyttö pysyy koskemattomana, kunnes pyydät lämpöä. Jos haluat mieluummin sen vaihtuvan kellon mukaan, avaa _Asetukset > Määritykset > Hyprsunset_ ja korvaa profiili aikaprofiililla:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Käynnistä sitten hyprsunset sisäänkirjautumisen yhteydessä lisäämällä `o.launch_on_start("hyprsunset")` tiedostoon `~/.config/hypr/autostart.lua`. Kytkimen käyttämä pari 4000K/6500K on kiinteä, joten _Asetukset > Määritykset > Hyprsunset_ on myös paikka, johon menet, jos haluat eri lämpötilan.

### Älä häiritse

`Super + Ctrl + Alt + ,` hiljentää ilmoitukset, ja yliviivatun kellon ilmaisin on yläpalkissa niin kauan kuin se on päällä. Mitään ei menetetä: hiljennetyt ilmoitukset pidetään takana, ja `Super + Shift + Alt + ,` tuo viimeisimmät niistä takaisin näytölle. Katso kohdasta [ilmoitusten hiljentäminen](12-notices.md#silencing-notifications), mikä pääsee silti läpi.

### Joutenolo

Kun lakkaat käyttämästä konetta, näytönsäästäjä käynnistyy kahden ja puolen minuutin kuluttua ja näyttö lukittuu viiden minuutin kuluttua. Ajastukset ovat ylätason `idle`-lohko tiedostossa `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Molemmat luvut ovat sekunteja, jotka lasketaan siitä hetkestä, kun siirryit joutenoloon, ei toisistaan. Oletuksilla lukitusnäyttö ottaa siis vallan viiden minuutin kohdalla riippumatta siitä, käynnistyikö näytönsäästäjä vai ei. Tallenna tiedosto, niin kuori ottaa uudet ajastukset käyttöön heti.

Jos suljet näytönsäästäjän ennen lukituksen määräaikaa, se lasketaan toiminnaksi ja odottava lukitus peruuntuu. Et joudu lukituksi ulos siksi, että vilkaisit konettasi.

Jos haluat lopettaa joutenolon jälkeisen lukituksen kokonaan, `Super + Ctrl + I` (tai `omarchy toggle idle`) kytkee pysy valveilla -tilan päälle, ja kahvikupin ilmaisin ilmestyy yläpalkkiin. Sitä kannattaa painaa ennen pitkää esitystä tai koontia, jota haluat seurata. Paina sitä uudelleen, niin palaat normaaliin. `omarchy toggle idle status` tulostaa nykyisen tilan JSON-muodossa, jos tarvitset sitä skriptistä.

Tämä koskee lukitusta ja näytönsäästäjää, ei virtaa. Valmiustilalla ja lepotilalla on omat asetuksensa kohdassa [järjestelmän lepotila](37-system-sleep.md).

### Näytönsäästäjä

Omarchyn näytönsäästäjä on ASCII-taidetta, joka kulkee satunnaisten tekstitehosteiden läpi, yksi esiintymä näyttöä kohden. Mikä tahansa näppäinpainallus, napsautus, vieritys tai hiiren liike sulkee sen.

Voit käynnistää sen tarvittaessa kohdasta _Järjestelmä > Näytönsäästäjä_ (`Super + Esc` avaa Järjestelmä-valikon), mikä pakottaa sen näkyviin, vaikka olisit kytkenyt joutenolon näytönsäästäjän pois päältä. Sillä ei ole oletuksena omaa pikanäppäintä.

`omarchy toggle screensaver` kytkee joutenolon näytönsäästäjän pois päältä, jos haluat mieluummin siirtyä suoraan työskentelystä lukittuun tilaan.

Sen piirtämä logo on sinun muutettavissasi kohdassa _Ulkoasu > Brändäys > Näytönsäästäjä_. Lataa png- tai svg-tiedosto, niin Omarchy muuntaa sen ASCII-muotoon. Katso [brändäys](42-branding.md).

### Lukitusnäyttö

`Super + Ctrl + L` lukitsee koneen. Se suorittaa Omarchy-kuoren lukitusnäytön, sammuttaa näytön, palauttaa näppäimistöasettelusi ensimmäiseen, jotta et kirjoita salasanaasi väärillä aakkosilla, ja, jos se on käynnissä, lukitsee 1Passwordin poistuessaan.

Lukitusnäyttö ottaa vastaan salasanan, ja se ottaa vastaan myös sormenjäljen, kun olet ottanut sellaisen käyttöön. Se ja muut todentamistavat käsitellään kohdassa [laitteistotodennus](38-hardware-authentication.md).
