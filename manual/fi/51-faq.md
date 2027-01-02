# UKK

Lyhyet vastaukset kysymyksiin, joita ihmiset kysyvät ensimmäisten viikkojen aikana, ja linkki lukuun, jossa on koko tarina. Jos jokin on rikki eikä vain tuntematon, katso [Vianmääritys](50-troubleshooting.md).

## Ensimmäinen päivä

### Miten avaan valikon tai käynnistän sovelluksen?

Paina `Super + Space`. Se avaa Omarchy-valikon, joka toimii myös sovellusten käynnistimenä: ala kirjoittaa sovelluksen nimeä ja paina `Enter`. `Super + Alt + Space` näyttää kaikki sovellukset ruudukkona. Katso [ikkunat ja työtilat](08-navigation.md).

### Miten suljen ikkunan?

`Super + W`. Katso [ikkunat ja työtilat](08-navigation.md) siirtämistä, koon muuttamista ja muuta varten.

### Miten näen kaikki pikanäppäimet?

`Super + K` näyttää kaikki tärkeimmät näytöllä. Katso [pikanäppäimet](10-hotkeys.md) saadaksesi täyden luettelon.

### Miten asennan sovelluksen?

Valitse Omarchy-valikosta _Install > Package_ ja kirjoita sen nimi. Jos sitä ei ole siellä, kokeile _Install > AUR_. Katso [ohjelmistojen asentaminen ja poistaminen](17-other-packages.md).

### Miten pääsen eroon kaikista ylimääräisistä ohjelmistoista?

Jos et halua ohjelmia kuten Obsidian tai LibreOffice tai mitään muuta esiasennettua, voit poistaa ne todella helposti:

- **Yksi paketti kerrallaan:** aja _Remove > Package_ nähdäksesi kaikki asennetut paketit. Valitse poistettavat painamalla `Tab`, ja poista sitten kaikki valitsemasi painamalla `Return`.
- **Verkkosovellukset:** käytä _Remove > Web App_ poistaaksesi esiasennetut verkkosovellukset, joita et halua.
- **Kaikki kerralla:** aja _Remove > Preinstalls_ lakaistaksesi kaikki esiasennetut lisät (verkkosovellukset, TUI:t ja valinnaiset sovellukset) pois yhdellä kertaa. Pikanäppäimet, jotka käynnistivät ne, katoavat niiden mukana, joten jäljelle jää puhdas pöytä sidoksia, jotka voit täyttää omillasi kohdassa _Setup > Keyboard > Keybindings_.

### Miten kumoan päivityksen, joka meni pieleen?

Käynnistä takaisin tilannekuvaan, jonka Omarchy otti ennen päivitystä. Katso [järjestelmän tilannekuvat](48-system-snapshots.md).

### Miten vaihdan salasanani?

Omarchy-valikon _Update > Password_ vaihtaa kirjautumissalasanasi ja levyn salasanan yhdessä. Katso [tietoturva](49-security.md#changing-your-passwords).

### Miten käytän Omarchya Windowsin rinnalla?

Katso [kaksoiskäynnistys Windowsin kanssa](04-dual-boot-install.md). Jos haluat sen sijaan käyttää Windowsia Omarchyn sisällä, katso [Windows VM](24-windows-vm.md).

## Näppäimistö, kello ja alue

### Miten vaihdan näppäimistöasettelujen välillä?

Valitse haluamasi asettelut Omarchy-valikosta kohdasta _Setup > Keyboard > Layouts_, ja vaihda niiden välillä painamalla `Super + I`, ja palaa takaisin painamalla `Super + Shift + I`. Yläpalkki näyttää nykyisen asettelusi, kun niitä on enemmän kuin yksi, ja voit vaihtaa myös napsauttamalla sitä. Katso [Näppäimistö, hiiri, kosketuslevy](35-keyboard-mouse-trackpad.md).

### Miten vaihdan kellon muodon 12-tuntiseksi?

Napsauta kelloa yläpalkissa hiiren oikealla painikkeella selataksesi yleisiä muotoja, mukaan lukien 12-tuntiset. Voit myös asettaa muodon suoraan:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tämä näyttää muodon sunnuntai 10:55 AM.

### Miten vaihdan aikavyöhykkeeni?

Aja Omarchy-valikosta _Setup > Region > Timezone_ ja valitse luettelosta. Kun matkustat, Omarchy huomaa, että paikallinen aika on eri, ja tarjoaa vaihtoa. Jos aikavyöhyke on oikea mutta kello itse on ajautunut, _Update > Time_ käynnistää ajan synkronoinnin uudelleen puolestasi.

## Verkko ja levyt

### Miten vaihdan DNS:ni, jaan Wi-Fi-yhteyteni tai tarkistan yhteysnopeuteni?

DNS löytyy kohdasta _Setup > Network > DNS_, _Setup > Network > QR Code_ näyttää koodin, jonka puhelin voi skannata liittyäkseen Wi-Fi-verkkoosi, ja _Trigger > Speed Test > Network_ mittaa yhteytesi. Katso [verkko](36-networking.md).

### Miten tarkistan, kuinka nopea levyni on?

_Trigger > Speed Test > Disk_ mittaa asemasi reaaliaikaisen luku- ja kirjoitusnopeuden, tai `omarchy disk speedtest` päätteestä.

## Tulostimet ja näytöt

### Miten lisään tulostimen?

Tulostus on asennettu ja käynnissä suoraan alusta alkaen, mutta verkon tulostimet eivät ilmesty itsestään, joten lisäät jokaisen itse:

1. Avaa _Print Settings_ sovellusruudukosta (`Super + Alt + Space`).
2. Valitse _Add_ ja anna sille hetki etsiä. USB:llä kytketty tulostin ja useimmat verkkotulostimet löytyvät puolestasi.
3. Jos omasi ei ole luettelossa, valitse _Network Printer > Internet Printing Protocol (ipp)_ ja syötä sen osoite. Tulostimen oma näyttö tai sen verkkosivu kertoo, mikä se on, yleensä jotain kuten `192.168.1.50` ja jono `ipp/print`.
4. Valitse _Forward_ ja valitse ajuri. Moderni tulostin toimii parhaiten ajurittomalla _IPP Everywhere_ -profiililla, ja vanhempi haluaa mallin oman ajurin.

Napsauta tulostinta hiiren oikealla painikkeella ja valitse _Set as Default_ valitaksesi, mitä tulostinta sovellukset käyttävät ensin, ja _Properties_ asettaaksesi paperikoon, kaksipuolisuuden ja laadun.

Tulostaminen PDF-tiedostoon toimii ilman mitään tulostinta.

### Miten saan kaiuttimet + verkkokameran toimimaan Apple Studio Displayssäni?

Luulisi, että kaikki toimisi vain kytkemällä USB-C, mutta valitettavasti näin ei ole. Ratkaisu, jonka olen löytänyt saadakseni sen toimimaan luotettavasti, on käyttää [WJESOG DisplayPort + USB-A => USB-C -kaapelia](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sitten kaiuttimet ja verkkokamera toimivat kuin unelma.

Kirkkauden säätö Apple-näytöille (sekä Studio että XDR) on sisäänrakennettu, tavallisissa näppäimistön kirkkausnäppäimissä. Katso [näytöt](34-monitors.md#apple-displays).

## Tiedostot

### Miten vaihdan, minne kuvakaappaukset tai näytön tallenteet tallennetaan?

Tallennetut kuvakaappaukset menevät oletuksena kansioon `~/Pictures/Screenshots`. Käyttääksesi toista hakemistoa, lisää tämä tiedostoon kohdassa `~/.config/uwsm/env.d/` (kuten `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Voit tehdä saman näytön tallenteille käyttämällä `OMARCHY_SCREENRECORD_DIR`.

Omasnap, kuvakaappaustyökalu, luo kuvakaappaushakemistonsa automaattisesti. Luo näytön tallenteiden hakemisto itse, ja käynnistä sitten Omarchy uudelleen, jotta jompikumpi muutos tulee voimaan.
