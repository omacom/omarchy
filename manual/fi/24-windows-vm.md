# Windows VM

Kun on olemassa Windows-ohjelma, joka sinun on aivan pakko saada, kuten Microsoft Office, voit ajaa Windows 11:tä virtuaalikoneessa (VM) suoraan Omarchy-työpöydälläsi. Se on tarkoitettu tavallisille sovelluksille: GPU:n läpivientiä ei ole, joten se ei sovellu pelaamiseen tai videonmuokkaukseen. Se on saatavilla x86_64- ja aarch64-koneille (Windows 11 on Arm asennettuna aarch64:lle, mukaan lukien Apple Silicon -Macit, joilla käytetään Omarchya).

## Asennus

Tarkista ennen aloittamista kaksi asiaa:

- **Virtualisointi.** Koneesi tarvitsee KVM:n, Linuxiin sisäänrakennetun virtualisoinnin, jota useimmat koneet tukevat. x86_64:llä se on joskus kytketty pois päältä BIOSissa; aarch64:llä Linuxin on käynnistyttävä niin, että sillä on pääsy hypervisor-tilaan (EL2). Asennusohjelma kertoo sinulle, jos KVM ei ole käytettävissä.
- **Levytila.** Tarvitset sen verran kuin annat Windowsille, plus noin 10GB itse levykuvalle.

Sitten:

1. Valitse _Asenna > Windows_ Omarchy-valikosta (`Super + Space`).
2. Vastaa, kuinka paljon RAM-muistia, kuinka monta CPU-ydintä ja kuinka paljon levytilaa annat sille (64GB tai enemmän on järkevä alaraja).
3. Valitse Windows-käyttäjänimi ja -salasana. Jätä ne tyhjiksi, niin saat `docker` / `admin`.
4. Odota latausta. 10-15 minuuttia on normaalia, ja voit seurata edistymistä selaimessa osoitteessa `http://127.0.0.1:8006`. Selain kysyy samaa käyttäjänimeä ja salasanaa ennen konsolin avaamista.

![Windows-työpöytä Outlook avoinna, käynnissä ikkunassa Omarchylla](images/windows-vm.webp)

## Käyttö

Kun se on asennettu, käynnistä _Windows_ Omarchy-valikosta (`Super + Space`). Se käynnistää VM:n, jos se ei ole jo käynnissä, ja yhdistää sinut siihen koko näytöllä RDP:n, Windowsin oman etätyöpöytäprotokollan, kautta. Anna sille 15-30 sekuntia kylmäkäynnistyksessä.

Istunto välittää äänen, mikrofonisi ja jaetun leikepöydän, joten tekstin kopioiminen Linuxin ja Windowsin välillä vain toimii. Resoluutio seuraa ikkunaasi, ja Omarchy välittää näyttösi skaalauksen läpi, joten se ei ole sumea sotku HiDPI-näytöllä.

Kun suljet ikkunan, VM sammuu automaattisesti. Jos haluat mieluummin jättää sen käyntiin, vaikkapa jos sinulla on siellä jotain pyörimässä, käynnistä se komennolla `omarchy windows vm launch --keep-alive`.

Loput ohjaukset ovat samalla komennolla:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Tiedostojen jakaminen

Kotihakemistossasi oleva hakemisto `~/Windows` jaetaan automaattisesti VM:n kanssa. Laita tiedostot sinne, jos haluat niiden olevan Windowsin käytettävissä. VM:n oma virtuaalilevy sijaitsee hakemistossa `~/.windows`.

Windows ei pääse mihinkään muuhun tiedostojärjestelmässäsi, joten olet turvassa kaikilta Windowsin puolen ikävyyksiltä. Mikään verkossasi ei myöskään pääse Windowsiin: sen portit vastaavat vain localhostissa, ja portissa 8006 oleva verkkokonsoli kysyy Windows-käyttäjänimeä ja salasanaa, joten toinen paikallinen tili ei voi ohjata VM:ää.

Molemmat kansiot voivat olla symbolisia linkkejä omistamiisi hakemistoihin, mikä on kätevää, kun haluat virtuaalilevyn isommalle asemalle. Asennusohjelma mittaa vapaan tilan tiedostojärjestelmältä, jolla `~/.windows` tosiasiassa sijaitsee. Pidä nämä kaksi erillisinä hakemistoina äläkä laita toista toisen sisään: poistaminen tyhjentää levyhakehakemiston ja säilyttää jaetun hakemiston, ja Omarchy kieltäytyy poistamasta mitään, jos se ei pysty erottamaan näitä kahta toisistaan.

## Lisensointi

Asennettava versio on Windows 11 Pro, aktivoimaton. Tarvitset oman lisenssiavaimesi käyttääksesi lisenssiä vaativia ominaisuuksia.

Jos tämä tietokone toimitettiin Windowsin mukana, OEM-avain on edelleen laiteohjelmistossa, vaikka Omarchy on asennettu. Tulosta se komennolla `omarchy windows key`. Tämä avain on sidottu tähän koneeseen. Se aktivoi tälle laitteistolle uudelleen asennetun Windowsin, mutta se ei yleensä aktivoi VM:ää.

## Muuttaminen tai poistaminen

Jos haluat muuttaa resurssien varausta myöhemmin, aja `omarchy windows vm install` päätteessä, jolloin VM:n kokoonpano kirjoitetaan uudelleen vastaustesi perusteella.

VM:n Docker Compose -tiedosto sijaitsee polussa `/var/lib/omarchy/windows/docker-compose.yml`, ja sen omistaa root, joten käyttäjänäsi ajettava prosessi ei voi kirjoittaa sitä uudelleen. Jos sinun täytyy muokata sitä käsin (esimerkiksi USB-laitteen liittämistä varten), muokkaa sitä `sudo`-komennolla ja katso kaikki vaihtoehdot [Dockur Windows -projektista](https://github.com/dockur/windows).

Jos haluat päästä eroon koko jutusta, käytä Omarchy-valikosta kohtaa _Poista > Windows_. Se poistaa VM:n levyn hakemistosta `~/.windows` ja kaiken Windowsin sisälle asennetun, joten kopioi kaikki tarvitsemasi pois VM:stä ensin. Jaettu `~/Windows`-kansiosi jätetään rauhaan.
