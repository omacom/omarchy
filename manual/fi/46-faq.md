# Usein kysytyt kysymykset

### Miten vaihdan näppäimistöasettelujen välillä?

Valitse haluamasi asettelut Omarchy-valikosta kohdasta _Asetukset > Näppäimistö > Näppäimistösyötteet_, paina sitten `Super + I` siirtyäksesi niiden välillä eteenpäin ja `Super + Shift + I` siirtyäksesi taaksepäin. Palkki näyttää nykyisen asettelusi, kun sinulla on useampi kuin yksi, ja voit vaihtaa myös napsauttamalla sitä. Katso lisätietoja kohdasta [Näppäimistö, hiiri, ohjauslevy](34-keyboard-mouse-trackpad.md).

### Miten muutan kellon muodon 12-tuntiseksi?

Napsauta palkissa olevaa kelloa hiiren kakkospainikkeella siirtyäksesi yleisten muotojen välillä, mukaan lukien 12-tuntiset muodot. Voit asettaa muodon myös suoraan:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tämä näyttää sunnuntai 10:55 AM.

### Miten vaihdan aikavyöhykkeeni?

Avaa Omarchy-valikosta _Asetukset > Alue > Aikavyöhyke_ ja valitse luettelosta. Jos aikavyöhyke on oikea mutta itse kello on ajautunut väärään aikaan, _Päivitys > Aika_ käynnistää ajan synkronoinnin uudelleen puolestasi.

### Miten vaihdan DNS-asetuksiani, jaan Wi-Fi-yhteyteni tai tarkistan yhteyteni nopeuden?

Ne kaikki löytyvät [verkkoasioista](35-networking.md).

### Miten tarkistan, kuinka nopea levyni on?

_Käynnistä > Nopeustesti > Levyn nopeustesti_ mittaa levysi reaaliaikaisen luku- ja kirjoitusnopeuden, tai `omarchy disk speedtest` terminaalista.

### Miten lisään tulostimen?

Tulostus on asennettu ja käynnissä heti valmiina, ja lisäät jokaisen tulostimen itse sovelluskäynnistimen kohdasta _Tulostusasetukset_ (`Super + Alt + Space`).

Valitse _Lisää_ ja anna sille hetki etsiä: USB:n kautta kytketty tulostin ja useimmat verkkotulostimet löytyvät puolestasi. Jos omasi ei ole luettelossa, valitse _Verkkotulostin > Internet Printing Protocol (ipp)_ ja syötä sen osoite — tulostimen oma näyttö tai sen verkkosivu kertoo, mikä se on, yleensä jotain kuten `192.168.1.50`, jonka jono on `ipp/print`. _Eteenpäin_ tarjoaa sitten ajurin, jossa moderni tulostin toimii parhaiten ajurittomalla _IPP Everywhere_ -profiililla ja vanhempi haluaa mallin oman ajurin.

Napsauta tulostinta hiiren kakkospainikkeella ja valitse _Aseta oletukseksi_ valitaksesi, mitä tulostinta sovelluksesi käyttävät ensin, ja _Ominaisuudet_ asettaaksesi paperikoon, kaksipuolisuuden ja laadun.

Automaattinen haku, jossa verkon tulostimet ilmestyvät ilman, että niitä lisätään, on tilapäisesti pois käytöstä, kun sitä uudistetaan, minkä vuoksi edellä mainittu ensimmäinen vaihe on sinun tehtäväsi automaattisen sijaan. PDF-tiedostoon tulostaminen toimii ilman yhtäkään tulostinta.

### Miten vaihdan, minne kuvakaappaukset tai näyttötallenteet tallennetaan?

Tallennetut kuvakaappaukset menevät oletusarvoisesti kansioon `~/Pictures/Screenshots`. Jos haluat käyttää toista hakemistoa, lisää tämä tiedostoon hakemistossa `~/.config/uwsm/env.d/` (kuten `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Voit tehdä saman näyttötallenteille käyttämällä muuttujaa `OMARCHY_SCREENRECORD_DIR`.

Omasnap luo kuvakaappaushakemistonsa automaattisesti. Luo näyttötallenteiden hakemisto itse ja käynnistä sitten Omarchy uudelleen, jotta kumpikin ympäristömuutos tulee voimaan.

### Miten saan kaiuttimet ja verkkokameran toimimaan Apple Studio Display -näytössäni?

Luulisi, että kaiken pitäisi toimia vain kytkemällä USB C, mutta valitettavasti asia ei ole niin. Ratkaisu, jonka olen löytänyt toimivan luotettavasti, on käyttää [WJESOG DisplayPort + USB-A => USB-C -kaapelia](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sitten kaiuttimet ja verkkokamera toimivat kuin unelma.

Muista, että Omarchyssa on sisäänrakennettu kirkkaudensäätö Apple-näytöille (sekä Studio että XDR) tavallisilla näppäimistön kirkkausnäppäimillä.

### Miten pääsen eroon kaikesta ylimääräisestä ohjelmistosta?

Jos et halua ohjelmia, kuten Obsidian tai LibreOffice, tai mitään muuta esiasennettua, voit poistaa ne erittäin helposti.

Avaa _Poista > Paketti_ nähdäksesi jokaisen asennetun paketin. Sitten voit valita tab-näppäimellä minkä tahansa poistettavan paketin ja aloittaa kaikkien valitsemiesi poistamisen return-näppäimellä.

Voit myös käyttää Omarchy-valikon kohtaa _Poista > Verkkosovellus_ poistaaksesi minkä tahansa esiasennetuista verkkosovelluksista, joita et halua.

Tai avaa _Poista > Esiasennukset_ pyyhkäistäksesi kaikki esiasennetut lisät — verkkosovellukset, TUI:t ja valinnaiset sovellukset — kerralla pois. Niitä käynnistäneet pikanäppäimet katoavat niiden mukana, joten jäljelle jää puhdas pohja sidonnoille, jotka voit täyttää omillasi tiedostossa `~/.config/hypr/bindings.lua`.

---

Virheitä ja rikkinäisiä kohtia varten katso [vianmääritysosio](45-troubleshooting.md).
