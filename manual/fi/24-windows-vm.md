# Windows VM

Kun on olemassa Windows-ohjelma, joka sinun on aivan pakko saada, kuten Microsoft Office, voit ajaa Windows 11:tä virtuaalikoneessa (VM) suoraan Omarchy-työpöydälläsi. Se on tarkoitettu tavallisiin sovelluksiin: GPU-läpivientiä ei ole, joten se ei sovi pelaamiseen tai videoeditointiin. Se on saatavilla vain x86_64-koneille.

## Asentaminen

Tarkista kaksi asiaa ennen kuin aloitat:

- **Virtualisointi.** Koneesi tarvitsee KVM:n, Linuxiin sisäänrakennetun virtualisoinnin, jota useimmat koneet tukevat. Se on joskus kytketty pois päältä BIOSissa, ja asennusohjelma kertoo sinulle, jos näin on.
- **Levytila.** Tarvitset sen verran, mitä annat Windowsille, plus noin 10GB itse levykuvaa varten.

Toimi sitten näin:

1. Valitse _Asenna > Windows_ Omarchy-valikosta (`Super + Space`).
2. Vastaa, kuinka paljon RAM-muistia, kuinka monta CPU-ydintä ja kuinka paljon levytilaa sille annetaan (64GB tai enemmän on järkevä alaraja).
3. Valitse Windows-käyttäjänimi ja salasana. Jätä ne tyhjiksi, niin saat `docker` / `admin`.
4. Odota latausta. 10-15 minuuttia on normaalia, ja voit seurata edistymistä selaimessa osoitteessa `http://127.0.0.1:8006`. Selain kysyy samaa käyttäjänimeä ja salasanaa ennen konsolin avaamista.

![Windows-työpöytä, jossa Outlook on auki ja joka pyörii ikkunassa Omarchyssa](images/windows-vm.webp)

## Käyttäminen

Kun se on asennettu, käynnistä _Windows_ Omarchy-valikosta (`Super + Space`). Se käynnistää virtuaalikoneen, jos se ei ole jo käynnissä, ja yhdistää sinut siihen koko näytöllä RDP:n kautta, joka on Windowsin oma etätyöpöytäprotokolla. Anna sille 15-30 sekuntia kylmäkäynnistyksessä.

Istunto välittää äänen, mikrofonisi ja jaetun leikepöydän, joten tekstin kopioiminen Linuxin ja Windowsin välillä vain toimii. Tarkkuus seuraa ikkunaasi, ja Omarchy välittää näytön skaalauksen läpi, joten se ei ole sumea sotku HiDPI-näytöllä.

Kun suljet ikkunan, virtuaalikone sammuu automaattisesti. Jos haluat mieluummin jättää sen käyntiin, vaikka sinulla on siellä jotain tekemässä töitään, käynnistä se sen sijaan komennolla `omarchy windows vm launch --keep-alive`.

Loput komennot ovat samalla komennolla:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Tiedostojen jakaminen

Kotihakemistossasi oleva hakemisto `~/Windows` jaetaan automaattisesti virtuaalikoneen kanssa. Laita sinne tiedostot, jos haluat niiden olevan Windowsin käytettävissä. Virtuaalikoneen oma virtuaalilevy sijaitsee hakemistossa `~/.windows`.

Windows ei pääse käsiksi mihinkään muuhun tiedostojärjestelmässäsi, joten olet turvassa kaikilta Windows-puolen ikävyyksiltä. Verkostasi mikään ei pääse Windowsiin myöskään: sen portit vastaavat vain localhostissa, ja portissa 8006 oleva verkkokonsoli kysyy Windows-käyttäjänimeä ja salasanaa, joten toinen paikallinen tili ei voi ohjata virtuaalikonetta.

Molemmat kansiot voivat olla symbolisia linkkejä omistamiisi hakemistoihin, mikä on kätevää, kun haluat virtuaalilevyn isommalle asemalle. Asennusohjelma mittaa vapaan tilan tiedostojärjestelmästä, jossa `~/.windows` todella sijaitsee. Pidä ne kahtena erillisenä hakemistona äläkä laita toista toisen sisään: poistaminen tyhjentää levyn hakemiston ja säilyttää jaetun hakemiston, ja Omarchy kieltäytyy poistamasta mitään, jos se ei pysty erottamaan niitä toisistaan.

## Lisensointi

Asennettu versio on Windows 11 Pro, aktivoimaton. Tarvitset oman lisenssiavaimesi portitettujen ominaisuuksien käyttämiseen.

Jos tämä tietokone toimitettiin Windowsin kanssa, OEM-avain on edelleen laiteohjelmistossa myös Omarchyn asentamisen jälkeen. Tulosta se komennolla `omarchy windows key`. Avain on sidottu tähän koneeseen. Se aktivoi tälle laitteistolle uudelleen asennetun Windowsin, mutta se ei yleensä aktivoi virtuaalikonetta.

## Muuttaminen tai poistaminen

Jos haluat muuttaa resurssien jakoa myöhemmin, aja `omarchy windows vm install` päätteessä, niin se kirjoittaa virtuaalikoneen määrityksen uudelleen vastaustesi perusteella.

Virtuaalikoneen Docker Compose -tiedosto sijaitsee polussa `/var/lib/omarchy/windows/docker-compose.yml` ja sen omistaa root, joten sinun oikeuksillasi ajettava prosessi ei voi kirjoittaa sitä uudelleen. Jos sinun täytyy muokata sitä käsin (esimerkiksi USB-laitteen liittämiseksi), muokkaa sitä `sudo`lla ja katso kaikki vaihtoehdot [Dockur Windows -projektista](https://github.com/dockur/windows).

Päästäksesi eroon koko asiasta käytä _Poista > Windows_ Omarchy-valikosta. Se poistaa virtuaalikoneen levyn hakemistosta `~/.windows` ja kaiken Windowsin sisään asennetun, joten kopioi kaikki tarvitsemasi pois virtuaalikoneesta ensin. Jaettu `~/Windows`-kansiosi jätetään rauhaan.
