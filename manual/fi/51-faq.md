# Usein kysytyt kysymykset

Lyhyitä vastauksia kysymyksiin, joita ihmiset kysyvät ensimmäisten viikkojensa aikana, ja linkki lukuun, jossa on koko tarina. Jos jokin on rikki eikä vain tuntematonta, katso [Vianmääritys](50-troubleshooting.md).

## Ensimmäinen päivä

### Miten avaan valikon tai käynnistän sovelluksen?

Paina `Super + Space`. Se avaa Omarchy-valikon, joka toimii myös sovelluskäynnistimenä: ala kirjoittaa sovelluksen nimeä ja paina `Enter`. `Super + Alt + Space` näyttää kaikki sovellukset ruudukkona. Katso [ikkunat ja työtilat](08-navigation.md).

### Miten suljen ikkunan?

`Super + W`. Katso [ikkunat ja työtilat](08-navigation.md) siirtämisestä, koon muuttamisesta ja muusta.

### Miten näen kaikki pikanäppäimet?

`Super + K` näyttää kaikki tärkeimmät näytöllä. Katso [pikanäppäimet](10-hotkeys.md) koko luettelosta.

### Miten asennan sovelluksen?

Valitse Omarchy-valikosta _Asenna > Paketti_ ja kirjoita sen nimi. Jos sitä ei ole siellä, kokeile _Asenna > AUR_. Katso [ohjelmistojen asentaminen ja poistaminen](17-other-packages.md).

### Miten pääsen eroon kaikesta ylimääräisestä ohjelmistosta?

Jos et halua ohjelmia kuten Obsidian tai LibreOffice tai mitään muuta esiasennettua, voit poistaa ne hyvin helposti:

- **Yksi paketti kerrallaan:** aja _Poista > Paketti_ nähdäksesi kaikki asennetut paketit. Valitse kaikki poistettavat `Tab`-näppäimellä ja poista sitten kaikki valitsemasi `Return`-näppäimellä.
- **Verkkosovellukset:** käytä _Poista > Verkkosovellus_ poistaaksesi kaikki esiasennetut verkkosovellukset, joita et halua.
- **Kaikki kerralla:** aja _Poista > Esiasennetut_ poistaaksesi kaikki esiasennetut lisäohjelmat (verkkosovellukset, TUI:t ja valinnaiset sovellukset) yhdellä kertaa. Niitä käynnistäneet pikanäppäimet katoavat niiden mukana, joten jäljelle jää puhdas pöytä sidoksia, jotka voit täyttää omillasi kohdassa _Asetukset > Näppäimistö > Näppäinsidokset_.

### Miten perun pieleen menneen päivityksen?

Käynnistä takaisin tilannevedokseen, jonka Omarchy otti ennen päivitystä. Katso [järjestelmän tilannevedokset](48-system-snapshots.md).

### Miten vaihdan salasanani?

_Päivitä > Salasana_ Omarchy-valikossa vaihtaa kirjautumissalasanasi ja levyn salasanan yhdessä. Katso [tietoturva](49-security.md#changing-your-passwords).

### Miten käytän Omarchya Windowsin rinnalla?

Katso [kaksoiskäynnistys Windowsin kanssa](04-dual-boot-install.md). Jos haluat sen sijaan käyttää Windowsia Omarchyn sisällä, katso [Windows VM](24-windows-vm.md).

## Näppäimistö, kello ja alue

### Miten vaihdan näppäimistöasettelujen välillä?

Valitse haluamasi asettelut Omarchy-valikosta kohdasta _Asetukset > Näppäimistö > Näppäimistösyötteet_, paina sitten `Super + I` selataksesi niitä eteenpäin ja `Super + Shift + I` siirtyäksesi taaksepäin. Yläpalkki näyttää nykyisen asettelusi, kun niitä on useampi kuin yksi, ja voit vaihtaa myös napsauttamalla sitä. Katso [Näppäimistö, hiiri, kosketuslevy](35-keyboard-mouse-trackpad.md).

### Miten vaihdan kellon muodon 12-tuntiseksi?

Napsauta yläpalkin kelloa hiiren oikealla painikkeella selataksesi yleisiä muotoja, mukaan lukien 12-tuntiset. Voit myös asettaa muodon suoraan:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tämä näyttää muodon Sunnuntai 10:55 AM.

### Miten vaihdan aikavyöhykkeeni?

Aja Omarchy-valikossa _Asetukset > Alue > Aikavyöhyke_ ja valitse luettelosta. Jos aikavyöhyke on oikea mutta kello itse on ajautunut, _Päivitä > Aika_ käynnistää ajansynkronoinnin uudelleen puolestasi.

## Verkko ja levyt

### Miten vaihdan DNS:n, jaan Wi-Fi-verkkoni tai tarkistan yhteysnopeuteni?

DNS on kohdassa _Asetukset > Verkko > DNS_, _Asetukset > Verkko > QR-koodi_ näyttää koodin, jonka puhelin voi skannata liittyäkseen Wi-Fi-verkkoosi, ja _Käynnistä > Nopeustesti > Verkon nopeustesti_ mittaa yhteytesi. Katso [verkko](36-networking.md).

### Miten tarkistan, kuinka nopea levyni on?

_Käynnistä > Nopeustesti > Levyn nopeustesti_ mittaa levysi reaaliaikaisen luku- ja kirjoitusnopeuden, tai `omarchy disk speedtest` terminaalista.

## Tulostimet ja näytöt

### Miten lisään tulostimen?

Tulostus on asennettu ja käynnissä suoraan paketista, mutta verkossa olevat tulostimet eivät ilmesty itsestään, joten lisäät jokaisen itse:

1. Avaa _Tulostusasetukset_ sovellusruudukosta (`Super + Alt + Space`).
2. Valitse _Lisää_ ja anna sille hetki aikaa etsiä. USB:llä kytketty tulostin ja useimmat verkkotulostimet löytyvät puolestasi.
3. Jos omasi ei ole luettelossa, valitse _Verkkotulostin > Internet Printing Protocol (ipp)_ ja syötä sen osoite. Tulostimen oma näyttö tai sen verkkosivu kertoo, mikä se on, yleensä jotakin kuten `192.168.1.50` ja jono `ipp/print`.
4. Valitse _Eteenpäin_ ja valitse ajuri. Nykyaikainen tulostin toimii parhaiten ajurittomalla _IPP Everywhere_ -profiililla, ja vanhempi haluaa mallin oman ajurin.

Napsauta tulostinta hiiren oikealla painikkeella ja valitse _Aseta oletukseksi_ valitaksesi, mihin sovelluksesi tarttuvat ensimmäisenä, ja _Ominaisuudet_ asettaaksesi paperikoon, kaksipuoleisuuden ja laadun.

Tulostaminen PDF-tiedostoon toimii ilman tulostintakaan.

### Miten saan kaiuttimet + verkkokameran toimimaan Apple Studio Display -näytössäni?

Luulisi, että kaiken pitäisi toimia vain kytkemällä USB-C, mutta valitettavasti näin ei ole. Ratkaisu, jonka olen löytänyt saadakseni sen toimimaan luotettavasti, on käyttää [WJESOG DisplayPort + USB-A => USB-C -kaapelia](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sitten kaiuttimet ja verkkokamera toimivat kuin unelma.

Kirkkauden säätö Apple-näytöille (sekä Studio että XDR) on sisäänrakennettu tavallisille näppäimistön kirkkausnäppäimille. Katso [näytöt](34-monitors.md#apple-displays).

## Tiedostot

### Miten vaihdan, mihin kuvakaappaukset tai näytön tallenteet tallennetaan?

Tallennetut kuvakaappaukset menevät oletuksena kansioon `~/Pictures/Screenshots`. Jos haluat käyttää toista hakemistoa, lisää tämä tiedostoon kohdassa `~/.config/uwsm/env.d/` (kuten `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Voit tehdä saman näytön tallenteille käyttämällä `OMARCHY_SCREENRECORD_DIR`.

Omasnap, kuvakaappaustyökalu, luo kuvakaappaushakemistonsa automaattisesti. Luo näytön tallenteiden hakemisto itse ja käynnistä sitten Omarchy uudelleen, jotta jompikumpi muutos tulee voimaan.
