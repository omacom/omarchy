# Vianmääritys

Tämä luku on tarkoitettu tilanteisiin, joissa jokin on rikki. Etsi oireesi alta. Jos kysymyksesi alkaa sanoilla "miten teen...", katso [usein kysytyt kysymykset](51-faq.md).

Jos ongelmaasi ei ole tässä, aja `omarchy debug` terminaalissa. Valitse _Upload log_ ja jaa linkki kanavalla #omarchy-help [Discordissa](https://omarchy.org/discord). Jos olet offline-tilassa, valitse _Save in current directory_ ja jaa loki, kun pääset taas verkkoon.

## Asennus ja käynnistys

### USB-tikku ei käynnisty

Sammuta **Secure Boot** UEFI-asetuksista (laiteohjelmiston asetusnäyttö, jota kutsutaan myös nimellä BIOS) ennen tikulta käynnistämistä, mutta jätä **TPM 2.0** päälle. Asentaja ei voi käynnistyä, jos Secure Boot on päällä. [Määrität Secure Bootin](49-security.md#secure-boot) uudelleen, kun Omarchy on asennettu. Katso [Omarchyn asennus](02-getting-started.md).

### En saa kirjoitettua levyn salasanaa käynnistyksessä

Olet todennäköisesti Bluetooth-näppäimistöllä. Levyn salasanaa ei voi syöttää sillä käynnistyksessä, aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSin avaamiseen PC:llä. Käytä näppäimistöä, jossa on kaapeli tai 2.4GHz-dongle. Katso [Omarchyn asennus](02-getting-started.md).

### Windows on kadonnut käynnistysvalikosta

Aja `omarchy boot backend` nähdäksesi, mikä käynnistyslataaja sinulla on. Jos käytössä on `systemd-boot`, pidä `Space` painettuna tietokoneen käynnistyessä, niin valikko tulee näkyviin, ja jos Windowsia ei ole luettelossa, valitse Windows Boot Manager sen sijaan tietokoneen omasta käynnistysvalikosta. Jos käytössä on `limine`, aja `limine-scan` lisätäksesi Windowsin. Katso [kaksoiskäynnistys](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows pyytää BitLocker-palautusavainta

Näin käy, kun BitLockeria käyttävä Windows käynnistetään Omarchyn käynnistysvalikosta. Käynnistä se sen sijaan tietokoneesi omasta käynnistysvalikosta. Katso [kaksoiskäynnistys](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Bootin määritys epäonnistuu tai antaa virheen

Katso [Secure Bootin vianmääritystaulukko](49-security.md#troubleshooting).

## Päivitykset

### Päivitys rikkoi järjestelmäni

Palaa tilannekuvaan, joka otettiin juuri ennen päivitystä: katso [järjestelmän tilannekuvat](48-system-snapshots.md). Jos se ei korjaa ongelmaa, aja `omarchy debug`, valitse _Upload log_ ja jaa linkki kanavalla #omarchy-help [Discordissa](https://omarchy.org/discord). Viimeisenä keinona `omarchy reinstall` palauttaa jokaisen oletuspaketin ja -asetuksen ja korvaa omat asetusmuutoksesi. Katso [oletusten palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

## Kirjautuminen

### Salasanani hylätään kirjautuessa tai sudoa käytettäessä

Kirjoitit sen todennäköisesti väärin kymmenen kertaa ja tilisi lukittiin. Lukitus poistuu itsestään kahden minuutin kuluttua.

Jos sinulla on toinen järjestelmänvalvojan tili, paina `Ctrl + Alt + F2` kirjautuaksesi sille tekstikonsolissa ja aja `sudo faillock --reset --user <your-username>`. Muussa tapauksessa odota, että lukitus poistuu, ennen kuin yrität uudelleen.

### Salasanani hyväksytään, mutta palaan kirjautumisnäyttöön

Rikki mennyt istunnon ympäristötiedosto voi estää työpöytää käynnistymästä, vaikka salasanasi olisi oikein. Tämä kannattaa tarkistaa erityisesti sen jälkeen, kun olet muokannut hakemistoa `~/.config/uwsm/env.d/`.

Paina `Ctrl + Alt + F2`, kirjaudu sisään normaalilla käyttäjätunnuksellasi ja salasanallasi ja tarkastele nykyisen käynnistyksen käyttäjälokia:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Etsi virhe, joka nimeää jonkin ympäristötiedostoistasi, ja siirrä kyseinen tiedosto pois hakemistosta `env.d`, ennen kuin yrität kirjautua uudelleen. Jos virhe nimeää esimerkiksi tiedoston `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Korvaavan tiedoston ajonaikana tapahtuva vakava virhe voi estää työpöytää käynnistymästä. Järjestelmän tilannekuvaan palaaminen jättää nämä tiedostot hakemistoon `/home` sellaisinaan.

Kun pääset kirjautumaan sisään, korjaa tallennettu kopio, ennen kuin siirrät sen takaisin. `bash -n` löytää syntaksivirheet ajamatta tiedostoa. Pidä toimiva terminaali auki, kun testaat muutoksia.

### Työpöytä ei käynnisty tai koneessa on liian vähän muistia sille

Tiny on Omarchy, josta on poistettu kaikki paitsi ikkunanhallinta. Saat Hyprlandin pikanäppäimineen ja oikeine ikkunoineen, pienen tilarivin, jossa on työtilat, kello ja akku, sekä pienen käynnistimen näppäinyhdistelmällä `Super + Space`, jolla avaat sovelluksia ja käynnistät koneen uudelleen tai sammutat sen. Yläpalkki, paneelit, ilmoitukset ja animaatiot pysyvät poissa päältä.

Haluat sen kahdessa tapauksessa: keinona päästä takaisin sisään, kun täysi työpöytä ei käynnisty, tai ajaaksesi konetta, jossa on hyvin vähän muistia (2 GB:n kannettava, Raspberry Pi) tai jonka pitäisi antaa kaikki muistinsa yhdelle työlle, kuten paikalliselle mallille.

Päästäksesi sisään yhden käynnistyksen ajaksi, kun työpöytä on rikki:

1. Avaa käynnistysvalikko tietokoneen käynnistyessä. Pidä systemd-bootissa `Space` painettuna. Paina Liminessä mitä tahansa näppäintä heti, kun se tulee näkyviin. (`omarchy boot backend` kertoi, kumpi sinulla on, silloin kun kaikki vielä toimi; jos et tiedä, kokeile molempia.)
2. Valitse systemd-bootissa _Tiny Omarchy_. Paina Liminessä `e` Omarchy-merkinnän kohdalla ja lisää `omarchy.tiny` ytimen komentorivin loppuun.
3. Kirjaudu sisään, avaa terminaali ja korjaa se, mikä on rikki. Seuraavalla käynnistyksellä käytössä on taas täysi työpöytä.

Pysyäksesi Tinyssä, kunnes päätät toisin:

1. Avaa System-valikko (`Super + Escape`), pidä `Ctrl` painettuna, niin _Reboot_ muuttuu muotoon _Reboot into Tiny_. Tai aja `omarchy system tiny on`.
2. Palataksesi takaisin aja `omarchy system tiny off`, joka käynnistää koneen uudelleen täyteen työpöytään.

`omarchy system tiny status` kertoo, kummassa tilassa olet ja kumpaan tilaan seuraava käynnistys tapahtuu.

Muutama asia toimii Tinyssä eri tavalla, koska niitä normaalisti hoitavat osat eivät ole käynnissä:

- Lukitseminen näppäinyhdistelmällä `Super + Ctrl + L`, kannen sulkeminen tai lepotilaan siirtyminen kirjaa sinut ulos kirjautumisnäyttöön. Mikään ei lukitu, kun kone on käyttämättömänä, mutta kannettavassa näyttö sammuu kymmenen minuutin kuluttua ilman kirjoittamista tai osoittimen liikuttamista (pelkkä vierittäminen, napsauttaminen tai koskettaminen ei riitä), ja mikä tahansa näppäin sytyttää sen uudelleen. Videot ja pelit pitävät sen päällä.
- Ilmoituksia ei ole.
- Wi-Fi ja Bluetooth määritetään terminaalista: `nmtui` Wi-Fiä varten ja `omarchy bluetooth start` Bluetoothin käynnistämiseksi, ennen kuin käytät komentoa `omarchy bluetooth`.
- Kaikki, mikä normaalisti avaisi salasanakehotteen, vaatii sen sijaan komennon `sudo` terminaalissa.
- Teemat vaihdetaan komennolla `omarchy theme set`.

## Näppäimistö ja näyttö

### Kaikki Super-pikanäppäimeni lakkasivat toimimasta

Joissakin ASUS ROG- ja TUF-kannettavissa `Fn + Super` on helposti huomaamatta jäävä näppäinyhdistelmä, joka kytkee päälle ja pois laiteohjelmiston Windows-näppäimen lukon (tarkoitettu pelaamiseen, jotta et poistu pelistä vahingossa). Mikään näytöllä ei kerro, että näin tapahtui. Kun lukko on päällä, Super ei lähetä mitään, joten jokainen Superia käyttävä Omarchy-pikanäppäin lakkaa toimimasta, ja näyttää siltä, että Hyprland meni rikki.

Paina `Fn + Super` kerran, ennen kuin alat kaivella hakemistoa `~/.config/hypr/`, ja jos se ei tuo Superia takaisin, paina sitä uudelleen, jotta et jätä lukkoa päälle. Tämä ei ole Fn-lukko, joka muuttaa vain F-näppäinrivin toimintaa.

### Jotkin sovellukset ovat valtavia näytölläni

GTK- ja X11-sovellukset piirretään aluksi 2x-näytölle. Jos käytät 1x-näyttöä, valitse sille 1x näyttöpaneelista (`Super + Ctrl + D`) ja käynnistä sitten uudelleen jokainen liian suureksi jäänyt sovellus. Katso [näytöt](34-monitors.md#when-some-apps-come-out-oversized).

Spotifyssa voit pienentää käyttöliittymää näppäinyhdistelmällä `Ctrl + Minus` (ja suurentaa sitä näppäinyhdistelmällä `Ctrl + Plus`).

## Laitteisto

### Toimiiko kaikki laitteistoni?

Aja `omarchy rollcall` terminaalissa. Se tarkistaa asiat, jotka yleensä puuttuvat uudesta tai epätavallisesta laitteistosta, ja kertoo jokaisesta, läpäisikö se, epäonnistuiko se vai ohitettiinko se, sekä syyn:

| Tarkistus | Läpäisee, kun |
| --- | --- |
| `wifi` | Wi-Fi-sovittimella on ajuri ja NetworkManager voi käyttää sitä |
| `bluetooth` | Bluetooth-ohjaimella on ajuri ja se on päällä |
| `audio-output` | Kaiuttimet tai kuulokkeet tavoittavat äänijärjestelmän |
| `audio-input` | Sisäänrakennettu mikrofoni tavoittaa myös (kannettavat) |
| `panel` | Sisäänrakennettu näyttö on yhdistetty (kannettavat) |
| `backlight` | Sisäänrakennetun näytön kirkkautta voi säätää (kannettavat) |
| `touchpad` | Sisäänrakennettu kosketuslevy havaitaan (kannettavat) |
| `graphics` | Työpöydän piirtää GPU, ei CPU |
| `battery` | Akun varauksen ja kunnon voi lukea |
| `services` | Mikään järjestelmäpalvelu ei ole epäonnistunut |

Laitteisto, jota koneessasi ei ole, ohitetaan, ja niin ohitetaan myös radio, jonka sammutit itse. Laitteisto, joka on olemassa mutta jolla ei ole toimivaa ajuria, epäonnistuu.

Nimeä tarkistukset ajaaksesi vain osan niistä, esimerkiksi `omarchy rollcall wifi bluetooth`. Se ei muuta mitään eikä vaadi salasanaa.

Raportti jättää pois kaiken henkilökohtaisen, kuten verkkojen nimet, sarjanumerot ja käyttäjätunnuksesi, joten voit liittää sen suoraan [GitHub-issueen](https://github.com/omacom/omarchy/issues) tai kanavalle #omarchy-help Discordissa.

### Wi-Fi, Bluetooth, ääni tai ohjauslevy lakkasivat juuri toimimasta

Ennen kuin käynnistät koneen uudelleen, kokeile käynnistää ongelman aiheuttava osa uudelleen yksinään. Omarchy-valikon (`Super + Space`) kohdassa _Update > Hardware_ ovat Wi-Fi, Bluetooth, Audio ja Trackpad, ja jonkin niistä lataaminen uudelleen korjaa suurimman osan "se toimi vielä viisi minuuttia sitten" -tilanteista: Bluetooth-kuulokkeet, jotka eivät yhdistä uudelleen, ohjauslevyn, joka meni mykäksi lepotilan jälkeen, ja äänen, joka katosi, kun irrotit näytön.

### Ulkoiset kaiuttimeni eivät soi

Todennäköisesti siksi, että niitä ei ole asetettu ensisijaiseksi ulostuloksi. Napsauta kaiutinkuvaketta yläpalkin oikealla puolella, niin se avaa äänenvoimakkuuspaneelin, jossa voit valita ulostulolaitteen (ja miksata myös sovelluskohtaiset äänenvoimakkuudet).

### Kannettavani kaiuttimet kuulostavat vääriltä

Joissakin kannettavissa Omarchy ottaa automaattisesti käyttöön kaiuttimien säädön, joka korjaa sisäänrakennettujen kaiuttimien taajuusvasteen. `omarchy audio tuning status` kertoo, onko sellainen käytössä koneessasi, ja `omarchy audio tuning off` sammuttaa sen, jos haluat mieluummin kuulla kaiuttimet raakana.

### Lepotila tai horrostila ei toimi luotettavasti

Kaikki laitteistot eivät nuku hyvin. Voit piilottaa lepotilan komennolla `omarchy toggle suspend` ja poistaa horrostilan komennolla `omarchy hibernation remove`. Katso [virta, lepotila ja horrostila](37-system-sleep.md).

### Intel-Macini kamera ei näy

Sen laiteohjelmisto ladataan, kun Mac on ollut verkossa. Katso [FaceTime HD -kamera](05-mac-support.md#the-facetime-hd-camera).

## Sovellukset

### 1Passwordin valtuutuskehotteet SSH-agentille tai CLI:lle eivät tule näkyviin

Mahdollisia syitä on kaksi:

1. Laitteistokiihdytys on pois päältä. Jotta monipuolinen hyväksyntäkehote tulee näkyviin, kohdan _Settings > Advanced > Use Hardware Acceleration_ on oltava päällä 1Passwordissa. Tämä vaatii uudelleenkäynnistyksen, ennen kuin se alkaa toimia.
2. Et ole käynnistänyt 1Passwordia koneen käynnistämisen jälkeen. Käynnistä se, niin kehotteet tulevat näkyviin.

![1Passwordin lisäasetukset, joissa Use Hardware Acceleration on valittuna](images/troubleshooting-1password.webp)
