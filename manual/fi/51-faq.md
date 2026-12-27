# Usein kysytyt kysymykset

Lyhyet vastaukset kysymyksiin, joita ihmiset kysyvät ensimmäisten viikkojen aikana, ja linkki lukuun, jossa on koko tarina. Jos jokin on rikki eikä vain tuntematon, katso [Vianmääritys](50-troubleshooting.md).

## Ensimmäinen päivä

### Miten avaan valikon tai käynnistän sovelluksen?

Paina `Super + Space`. Se avaa Omarchy-valikon, joka toimii myös sovellusten käynnistimenä: ala kirjoittaa sovelluksen nimeä ja paina `Enter`. `Super + Alt + Space` näyttää kaikki sovellukset ruudukkona. Katso [ikkunat ja työtilat](08-navigation.md).

### Miten suljen ikkunan?

`Super + W`. Katso siirtämisestä, koon muuttamisesta ja muusta lisää kohdasta [ikkunat ja työtilat](08-navigation.md).

### Miten näen kaikki pikanäppäimet?

`Super + K` näyttää kaikki tärkeimmät näytöllä. Katso koko viite kohdasta [pikanäppäimet](10-hotkeys.md).

### Miten asennan sovelluksen?

Valitse Omarchy-valikosta _Asenna > Paketti_ ja kirjoita sen nimi. Jos sitä ei ole siellä, kokeile _Asenna > AUR_. Katso [ohjelmistojen asentaminen ja poistaminen](17-other-packages.md).

### Miten pääsen eroon kaikista ylimääräisistä ohjelmistoista?

Jos et halua ohjelmia kuten Obsidian tai LibreOffice tai mitään muuta esiasennettua tavaraa, voit poistaa ne todella helposti:

- **Yksi paketti kerrallaan:** aja _Poista > Paketti_ nähdäksesi jokaisen asennetun paketin. Valitse `Tab`-näppäimellä kaikki, jotka haluat poistaa, ja poista sitten kaikki valitsemasi `Return`-näppäimellä.
- **Verkkosovellukset:** käytä _Poista > Verkkosovellus_ poistaaksesi kaikki esiasennetut verkkosovellukset, joita et halua.
- **Kaikki kerralla:** aja _Poista > Esiasennetut_ siivotaksesi kaikki esiasennetut lisät (verkkosovellukset, TUI:t ja valinnaiset sovellukset) pois yhdellä kertaa. Niitä käynnistäneet pikanäppäimet katoavat niiden mukana, joten jäljelle jää puhdas pohja omilla sidonnoillasi täytettäväksi kohdassa _Asetukset > Näppäimistö > Näppäinsidonnat_.

### Miten kumoon päivityksen, joka meni pieleen?

Käynnistä takaisin tilannevedokseen, jonka Omarchy otti ennen päivitystä. Katso [järjestelmän tilannevedokset](48-system-snapshots.md).

### Miten vaihdan salasanani?

Omarchy-valikon _Päivitä > Salasana_ vaihtaa kirjautumissalasanasi ja levyn salasanan yhdessä. Katso [tietoturva](49-security.md#changing-your-passwords).

### Miten käytän Omarchya Windowsin rinnalla?

Katso [kaksoiskäynnistys Windowsin kanssa](04-dual-boot-install.md). Jos haluat sen sijaan käyttää Windowsia Omarchyn sisällä, katso [Windows VM](24-windows-vm.md).

## Näppäimistö, kello ja alue

### Miten vaihdan näppäimistöasettelujen välillä?

Valitse haluamasi asettelut Omarchy-valikosta kohdasta _Asetukset > Näppäimistö > Asettelut_, paina sitten `Super + I` selataksesi niitä eteenpäin ja `Super + Shift + I` palataksesi takaisin. Yläpalkki näyttää nykyisen asettelusi, kun sinulla on useampi kuin yksi, ja voit vaihtaa myös napsauttamalla sitä. Katso [Näppäimistö, hiiri, kosketuslevy](35-keyboard-mouse-trackpad.md).

### Miten vaihdan kellon muodon 12-tuntiseksi?

Napsauta kelloa yläpalkissa hiiren oikealla painikkeella selataksesi yleisiä muotoja, mukaan lukien 12-tuntiset. Voit myös asettaa muodon suoraan:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tämä näyttää muodossa sunnuntai 10:55 AM.

### Miten vaihdan aikavyöhykkeeni?

Aja Omarchy-valikosta _Asetukset > Alue > Aikavyöhyke_ ja valitse listasta. Jos aikavyöhyke on oikein, mutta kello itse on jätättänyt, _Päivitä > Aika_ käynnistää ajan synkronoinnin uudelleen puolestasi.

## Verkko ja levyt

### Miten vaihdan DNS:ääni, jaan Wi-Fi-yhteyteni tai tarkistan yhteyteni nopeuden?

DNS löytyy kohdasta _Asetukset > Verkko > DNS_, _Asetukset > Verkko > QR Code_ näyttää koodin, jonka puhelin voi skannata liittyäkseen Wi-Fi-verkkoosi, ja _Käynnistä > Nopeustesti > Verkko_ mittaa yhteytesi. Katso [verkko](36-networking.md).

### Miten tarkistan, kuinka nopea levyni on?

_Käynnistä > Nopeustesti > Levy_ mittaa asemasi luku- ja kirjoitusnopeutta reaaliajassa, tai `omarchy disk speedtest` terminaalista.

## Tulostimet ja näytöt

### Miten lisään tulostimen?

Tulostus on määritetty ja käynnissä heti valmiina, mutta verkossa olevat tulostimet eivät ilmesty itsestään, joten lisäät jokaisen itse:

1. Avaa _Tulostusasetukset_ sovellusruudukosta (`Super + Alt + Space`).
2. Valitse _Lisää_ ja anna sille hetki etsiä. USB:llä kytketty tulostin ja useimmat verkkotulostimet löytyvät puolestasi.
3. Jos omaasi ei ole listassa, valitse _Verkkotulostin > Internet Printing Protocol (ipp)_ ja syötä sen osoite. Tulostimen oma näyttö tai sen verkkosivu kertoo, mikä se on, yleensä jotain kuten `192.168.1.50` ja jono `ipp/print`.
4. Valitse _Eteenpäin_ ja valitse ajuri. Nykyaikainen tulostin toimii parhaiten ajurittomalla _IPP Everywhere_ -profiililla, ja vanhempi haluaa mallin oman ajurin.

Napsauta tulostinta hiiren oikealla painikkeella ja valitse _Aseta oletukseksi_ valitaksesi, mitä tulostinta sovelluksesi käyttävät ensin, ja _Ominaisuudet_ asettaaksesi paperikoon, kaksipuoleisuuden ja laadun.

PDF-tiedostoon tulostaminen toimii ilman mitään tulostinta.

### Miten saan kaiuttimet + verkkokameran toimimaan Apple Studio Display -näytössäni?

Luulisi, että kaiken pitäisi toimia vain kytkemällä USB-C, mutta valitettavasti näin ei ole. Ratkaisu, jonka olen löytänyt saadakseni sen toimimaan luotettavasti, on käyttää [WJESOG DisplayPort + USB-A => USB-C -kaapelia](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sitten kaiuttimet ja verkkokamera toimivat kuin unelma.

Kirkkauden säätö Apple-näytöille (sekä Studio että XDR) on sisäänrakennettu, tavallisilla näppäimistön kirkkausnäppäimillä. Katso [näytöt](34-monitors.md#apple-displays).

## Tiedostot

### Miten vaihdan, mihin kuvakaappaukset tai näytön tallenteet tallennetaan?

Tallennetut kuvakaappaukset menevät oletuksena kansioon `~/Pictures/Screenshots`. Jos haluat käyttää toista hakemistoa, lisää tämä tiedostoon kansion `~/.config/uwsm/env.d/` alle (kuten `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Voit tehdä saman näytön tallenteille käyttämällä `OMARCHY_SCREENRECORD_DIR`.

Omasnap, kuvakaappaustyökalu, luo kuvakaappaushakemistonsa automaattisesti. Luo näytön tallenteiden hakemisto itse ja käynnistä sitten Omarchy uudelleen, jotta jompikumpi muutos tulee voimaan.
