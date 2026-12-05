# Vianmääritys

Tämä luku on tarkoitettu tilanteisiin, joissa jokin on rikki. Etsi oireesi alta. Kysymyksiin, jotka alkavat sanoilla "miten teen...", katso [UKK](51-faq.md).

Jos ongelmaasi ei ole täällä, suorita `omarchy debug` päätteessä. Valitse _Lähetä loki_ ja jaa linkki kanavalla #omarchy-help [Discordissa](https://omarchy.org/discord). Jos olet offline-tilassa, valitse _Tallenna nykyiseen hakemistoon_ ja jaa loki, kun olet taas verkossa.

## Asennus ja käynnistys

### USB-tikku ei käynnisty

Poista **Secure Boot** käytöstä UEFI-asetuksissasi (laiteohjelmiston asetusnäyttö, jota kutsutaan myös BIOSiksi) ennen tikun käynnistämistä, mutta jätä **TPM 2.0** päälle. Asennusohjelma ei voi käynnistyä, kun Secure Boot on päällä. Määrität [Secure Bootin uudelleen käyttöön](49-security.md#secure-boot), kun Omarchy on asennettu. Katso [Omarchyn asentaminen](02-getting-started.md).

### En voi kirjoittaa levyn salasanaa käynnistyksessä

Käytät todennäköisesti Bluetooth-näppäimistöä. Levyn salasanaa ei voi syöttää sillä käynnistyksessä, aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSin avaamiseen PC:llä. Käytä näppäimistöä, jossa on kaapeli tai 2.4GHz dongle. Katso [Omarchyn asentaminen](02-getting-started.md).

### Windows on kadonnut käynnistysvalikosta

Suorita `omarchy boot backend` nähdäksesi, mikä käynnistyslataaja sinulla on. Jos käytössä on `systemd-boot`, pidä `Space` pohjassa tietokoneen käynnistyessä, jotta valikko tulee näkyviin, ja jos Windowsia ei ole luettelossa, valitse Windows Boot Manager sen sijaan tietokoneesi omasta käynnistysvalikosta. Jos käytössä on `limine`, suorita `limine-scan` Windowsin lisäämiseksi. Katso [kaksoiskäynnistys](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows pyytää BitLocker-palautusavainta

Näin tapahtuu, kun Windows, jossa on BitLocker, käynnistetään Omarchyn käynnistysvalikosta. Käynnistä se sen sijaan tietokoneesi omasta käynnistysvalikosta. Katso [kaksoiskäynnistys](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot -määritys epäonnistuu tai antaa virheen

Katso [Secure Boot -vianmääritystaulukko](49-security.md#troubleshooting).

## Päivitykset

### Päivitys rikkoi järjestelmäni

Palaa tilannekuvaan, joka otettiin juuri ennen päivitystä: katso [järjestelmän tilannekuvat](48-system-snapshots.md). Jos se ei korjaa ongelmaa, suorita `omarchy debug`, valitse _Lähetä loki_ ja jaa linkki kanavalla #omarchy-help [Discordissa](https://omarchy.org/discord). Viimeisenä keinona `omarchy reinstall` palauttaa jokaisen oletuspaketin ja -määrityksen ja korvaa omat määritysmuutoksesi. Katso [oletusasetusten palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

## Kirjautuminen

### Salasanani hylätään kirjautuessa tai sudon yhteydessä

Kirjoitit sen todennäköisesti väärin kymmenen kertaa ja jouduit lukituksi. Lukitus poistuu itsestään kahden minuutin kuluttua.

Jos sinulla on toinen järjestelmänvalvojan tili, paina `Ctrl + Alt + F2` kirjautuaksesi siihen tekstikonsolissa ja suorita `sudo faillock --reset --user <your-username>`. Muussa tapauksessa odota, että lukitus poistuu, ennen kuin yrität uudelleen.

### Salasanani hyväksytään, mutta palaan kirjautumisnäyttöön

Rikkinäinen istunnon ympäristötiedosto voi estää työpöytää käynnistymästä, vaikka salasanasi olisi oikein. Tämä kannattaa tarkistaa erityisesti sen jälkeen, kun olet muokannut hakemistoa `~/.config/uwsm/env.d/`.

Paina `Ctrl + Alt + F2`, kirjaudu sisään normaalilla käyttäjätunnuksellasi ja salasanallasi ja tarkista nykyisen käynnistyksen käyttäjäjournal:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Etsi virhe, joka nimeää jonkin ympäristötiedostoistasi, kuten `bad substitution`, juuri ennen viestiä siitä, että env-tulosteen merkkiä ei löytynyt. Siirrä tiedosto pois `env.d`-hakemistosta ennen kuin yrität kirjautua uudelleen. Jos virhe esimerkiksi nimeää tiedoston `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, istunnonhallinta, joka käynnistää työpöydän, ohittaa tiedoston, jossa on syntaksivirhe, mutta kohtalokas virhe, joka tulee esiin vasta tiedoston suorituksen aikana, kuten `bad substitution`, voi silti estää työpöytää käynnistymästä. Järjestelmän tilannekuvaan palaaminen ei korjaa näitä tiedostoja, koska hakemistoa `/home` ei palauteta.

Kun pääset kirjautumaan sisään, korjaa tallennettu kopio ennen sen siirtämistä takaisin. `sh -n` havaitsee syntaksivirheet suorittamatta tiedostoa, mutta ei havaitse kaikkia virheitä, jotka tapahtuvat, kun tiedosto sisällytetään lähteenä. Pidä toimiva pääte auki, kun testaat muutoksia.

### Työpöytä ei käynnisty, tai koneessa on sille liian vähän muistia

Tiny on Omarchy, josta on poistettu kaikki paitsi ikkunanhallinta. Saat Hyprlandin pikanäppäimineen ja oikeine ikkunoineen, pienen tilarivin, jossa ovat työtilat, kello ja akku, sekä pienen käynnistysohjelman näppäinyhdistelmällä `Super + Space`, joka avaa sovelluksia ja käynnistää koneen uudelleen tai sammuttaa sen. Yläpalkki, paneelit, ilmoitukset ja animaatiot pysyvät pois päältä.

Haluaisit sen kahdessa tapauksessa: keinona päästä takaisin sisään, kun täysi työpöytä ei käynnisty, tai koneen käyttämiseen, jossa on hyvin vähän muistia (2 GB kannettava, Raspberry Pi) tai jonka pitäisi antaa kaikki muistinsa yhteen työhön, kuten paikalliselle mallille.

Päästäksesi sisään yhden käynnistyksen ajaksi, kun työpöytä on rikki:

1. Avaa käynnistysvalikko tietokoneen käynnistyessä. systemd-bootissa pidä `Space` pohjassa. Liminessä paina mitä tahansa näppäintä heti, kun se ilmestyy. (`omarchy boot backend` kertoi, kumpi sinulla on, silloin kun kaikki vielä toimi; jos et tiedä, kokeile molempia.)
2. systemd-bootissa valitse _Tiny Omarchy_. Liminessä paina `e` Omarchy-merkinnän kohdalla ja lisää `omarchy.tiny` ytimen komentorivin loppuun.
3. Kirjaudu sisään, avaa pääte ja korjaa rikki oleva asia. Seuraavalla käynnistyksellä käytössä on taas täysi työpöytä.

Pysyäksesi Tinyssä, kunnes toisin sanot:

1. Avaa Järjestelmä-valikko (`Super + Escape`), pidä `Ctrl` pohjassa, ja _Käynnistä uudelleen_ muuttuu muotoon _Käynnistä uudelleen Tinyyn_. Tai suorita `omarchy system tiny on`.
2. Palataksesi suorita `omarchy system tiny off`, joka käynnistää uudelleen täyteen työpöytään.

`omarchy system tiny status` kertoo, kummassa olet ja kumpi on käytössä seuraavalla käynnistyksellä.

Muutama asia toimii Tinyssä eri tavalla, koska niitä normaalisti hoitavat osat eivät ole käynnissä:

- Lukitseminen näppäinyhdistelmällä `Super + Ctrl + L`, kannen sulkeminen tai lepotilaan siirtyminen kirjaa sinut ulos kirjautumisnäyttöön. Mikään ei lukitse konetta, kun se on käyttämättömänä.
- Ilmoituksia ei ole.
- Wi-Fi ja Bluetooth määritetään päätteestä: `nmtui` Wi-Fille ja `omarchy bluetooth start` Bluetoothin käynnistämiseksi ennen `omarchy bluetooth` -komennon käyttöä.
- Kaikki, mikä normaalisti näyttäisi salasanakyselyn, tarvitsee sen sijaan `sudo`-komennon päätteessä.
- Teemat vaihdetaan komennolla `omarchy theme set`.

## Näppäimistö ja näyttö

### Kaikki Super-pikanäppäimeni lakkasivat toimimasta

Joissakin ASUS ROG- ja TUF-kannettavissa `Fn + Super` on helposti huomaamatta jäävä yhdistelmä, joka vaihtaa laiteohjelmiston Windows-näppäimen lukkoa (tarkoitettu pelaamiseen, jotta et poistu pelistä vahingossa). Mikään näytöllä ei kerro, että näin tapahtui. Kun lukko on päällä, Super ei lähetä mitään lainkaan, joten jokainen Superia käyttävä Omarchy-pikanäppäin lakkaa toimimasta, ja näyttää siltä, että Hyprland meni rikki.

Paina `Fn + Super` kerran, ennen kuin alat penkoa hakemistoa `~/.config/hypr/`, ja jos se ei palauta Superia, paina sitä uudelleen, jotta et jätä lukkoa päälle. Tämä ei ole Fn-lukko, joka muuttaa vain F-näppäinrivin toimintaa.

### Jotkin sovellukset ovat valtavia näytölläni

GTK- ja X11-sovellukset piirretään aluksi 2x-näytölle. Jos käytät 1x-näyttöä, valitse sille 1x näyttöpaneelista (`Super + Ctrl + D`) ja käynnistä sitten uudelleen kaikki liian suuret sovellukset. Katso [näytöt](34-monitors.md#when-some-apps-come-out-oversized).

Spotifyssa voit pienentää käyttöliittymää näppäinyhdistelmällä `Ctrl + Minus` (ja suurentaa sitä näppäinyhdistelmällä `Ctrl + Plus`).

## Laitteisto

### Toimivatko kaikki laitteeni?

Suorita `omarchy rollcall` päätteessä. Se tarkistaa asiat, jotka uusilla tai epätavallisilla laitteilla yleensä puuttuvat, ja kertoo jokaisen kohdalla tuloksen pass, fail tai skip sekä syyn:

| Tarkistus | Läpäisee, kun |
| --- | --- |
| `wifi` | Wi-Fi-sovittimella on ajuri ja NetworkManager voi käyttää sitä |
| `bluetooth` | Bluetooth-ohjaimella on ajuri ja se on päällä |
| `audio-output` | Kaiuttimet tai kuulokkeet tavoittavat äänijärjestelmän |
| `audio-input` | Myös sisäänrakennettu mikrofoni tavoittaa sen (kannettavat) |
| `panel` | Sisäänrakennettu näyttö on yhdistetty (kannettavat) |
| `backlight` | Sisäänrakennetun näytön kirkkautta voi säätää (kannettavat) |
| `touchpad` | Sisäänrakennettu kosketuslevy havaitaan (kannettavat) |
| `graphics` | Työpöydän piirtää GPU, ei CPU |
| `battery` | Akun varauksen ja kunnon voi lukea |
| `services` | Mikään järjestelmäpalvelu ei ole epäonnistunut |

Laitteet, joita koneessasi ei ole, ohitetaan, samoin radio, jonka olet itse sammuttanut. Laitteet, jotka ovat olemassa mutta joilla ei ole toimivaa ajuria, epäonnistuvat.

Nimeä tarkistukset, jos haluat suorittaa vain osan niistä, esimerkiksi `omarchy rollcall wifi bluetooth`. Se ei muuta mitään eikä tarvitse salasanaa.

Raportti jättää pois kaiken henkilökohtaisen, kuten verkkojen nimet, sarjanumerot ja käyttäjätunnuksesi, joten voit liittää sen suoraan [GitHub-issueen](https://github.com/omacom/omarchy/issues) tai kanavalle #omarchy-help Discordissa.

### Wi-Fi, Bluetooth, ääni tai kosketuslevy lakkasi juuri toimimasta

Ennen uudelleenkäynnistystä yritä käynnistää viallinen osa uudelleen erikseen. Omarchy-valikon (`Super + Space`) kohdassa _Päivitys > Laitteisto_ ovat Wi-Fi, Bluetooth, Audio ja Trackpad, ja yhden niistä lataaminen uudelleen selvittää suurimman osan "toimi vielä viisi minuuttia sitten" -tilanteista: Bluetooth-kuulokkeet, jotka eivät yhdistä uudelleen, kosketuslevy, joka lakkasi toimimasta lepotilan jälkeen, ääni, joka katosi, kun irrotit näytön.

### Ulkoiset kaiuttimeni eivät soi

Todennäköisesti siksi, että niitä ei ole asetettu ensisijaiseksi ulostuloksi. Napsauta kaiutinkuvaketta yläpalkin oikealla puolella, jolloin avautuu äänenvoimakkuuspaneeli, jossa voit valita ulostulolaitteen (ja säätää myös sovelluskohtaisia äänenvoimakkuuksia).

### Kannettavani kaiuttimet kuulostavat vääriltä

Joissakin kannettavissa Omarchy käyttää automaattisesti kaiuttimien säätöä, joka korjaa sisäänrakennettujen kaiuttimien taajuusvastetta. `omarchy audio tuning status` kertoo, onko sellainen käytössä koneessasi, ja `omarchy audio tuning off` poistaa sen käytöstä, jos haluat mieluummin kuulla kaiuttimet raakana.

### Lepotila tai horrostila ei toimi luotettavasti

Kaikki laitteet eivät nuku hyvin. Voit piilottaa lepotilan komennolla `omarchy toggle suspend` ja poistaa horrostilan komennolla `omarchy hibernation remove`. Katso [virta, lepotila ja horrostila](37-system-sleep.md).

### Intel Macini kamera ei näy

Sen laiteohjelmisto ladataan, kun Mac on ollut verkossa. Katso [FaceTime HD -kamera](05-mac-support.md#the-facetime-hd-camera).

## Sovellukset

### 1Passwordin SSH-agentin tai CLI:n valtuutuskehotteet eivät tule näkyviin

Tähän on kaksi mahdollista syytä:

1. Laitteistokiihdytys on pois päältä. Jotta monipuolinen hyväksyntäkehote tulee näkyviin, kohdan _Asetukset > Lisäasetukset > Käytä laitteistokiihdytystä_ on oltava päällä 1Passwordissa. Tämä vaatii uudelleenkäynnistyksen alkaakseen toimia.
2. Et ole käynnistänyt 1Passwordia koneen käynnistämisen jälkeen. Käynnistä se, niin kehotteet tulevat näkyviin.

![1Passwordin Lisäasetukset, joissa Käytä laitteistokiihdytystä on valittuna](images/troubleshooting-1password.webp)
