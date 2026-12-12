# Vianmääritys

Tämä luku on tilanteisiin, joissa jokin on rikki. Etsi oireesi alta. "Miten teen..." -kysymyksiin katso [UKK](51-faq.md).

Jos ongelmaasi ei ole täällä, aja `omarchy debug` terminaalissa. Valitse _Upload log_ ja jaa linkki kanavalla #omarchy-help [Discordissa](https://omarchy.org/discord). Jos olet offline-tilassa, valitse _Save in current directory_ ja jaa loki, kun olet taas verkossa.

## Asennus ja käynnistys

### USB-tikku ei käynnisty

Kytke **Secure Boot** pois päältä UEFI-asetuksissa (firmwaren asetusnäkymä, jota kutsutaan myös BIOSiksi) ennen tikulta käynnistämistä, mutta jätä **TPM 2.0** päälle. Asennusohjelma ei voi käynnistyä, jos Secure Boot on päällä. [Otät Secure Bootin käyttöön](49-security.md#secure-boot) uudelleen, kun Omarchy on asennettu. Katso [Omarchyn asentaminen](02-getting-started.md).

### En voi kirjoittaa levyn salasanaa käynnistyksessä

Käytät todennäköisesti Bluetooth-näppäimistöä. Levyn salasanaa ei voi syöttää sillä käynnistyksessä, aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSiin siirtymiseen PC:llä. Käytä näppäimistöä johdolla tai 2.4GHz-donglella. Katso [Omarchyn asentaminen](02-getting-started.md).

### Windows on kadonnut käynnistysvalikosta

Aja `omarchy boot backend` nähdäksesi, mikä käynnistyslataaja sinulla on. Jos käytössä on `systemd-boot`, pidä `Space` pohjassa tietokoneen käynnistyessä, jotta valikko tulee näkyviin, ja jos Windowsia ei ole listalla, valitse sen sijaan Windows Boot Manager tietokoneesi omasta käynnistysvalikosta. Jos käytössä on `limine`, aja `limine-scan` lisätäksesi Windowsin. Katso [kaksoiskäynnistys](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows pyytää BitLocker-palautusavainta

Näin käy, kun BitLockeria käyttävä Windows käynnistetään Omarchyn käynnistysvalikosta. Käynnistä se sen sijaan tietokoneesi omasta käynnistysvalikosta. Katso [kaksoiskäynnistys](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Bootin käyttöönotto epäonnistuu tai antaa virheen

Katso [Secure Bootin vianmääritystaulukko](49-security.md#troubleshooting).

## Päivitykset

### Päivitys rikkoi järjestelmäni

Palaa tilannekuvaan, joka otettiin juuri ennen päivitystä: katso [järjestelmän tilannekuvat](48-system-snapshots.md). Jos se ei korjaa tilannetta, aja `omarchy debug`, valitse _Upload log_ ja jaa linkki kanavalla #omarchy-help [Discordissa](https://omarchy.org/discord). Viimeisenä keinona `omarchy reinstall` palauttaa kaikki oletuspaketit ja -asetukset ja ylikirjoittaa omat asetusmuutoksesi. Katso [oletusarvoihin palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

## Kirjautuminen

### Salasanani hylätään kirjautuessa tai sudossa

Kirjoitit sen todennäköisesti väärin kymmenen kertaa ja tulit lukituksi ulos. Lukitus poistuu itsestään kahden minuutin kuluttua.

Jos sinulla on toinen järjestelmänvalvojan tili, paina `Ctrl + Alt + F2` kirjautuaksesi siihen tekstikonsolissa ja aja `sudo faillock --reset --user <your-username>`. Muussa tapauksessa odota, että lukitus poistuu, ennen kuin yrität uudelleen.

### Salasanani hyväksytään, mutta palaan kirjautumisnäkymään

Rikkoutunut istunnon ympäristötiedosto voi estää työpöytää käynnistymästä, vaikka salasanasi olisi oikein. Tämä kannattaa tarkistaa erityisesti sen jälkeen, kun olet muokannut hakemistoa `~/.config/uwsm/env.d/`.

Paina `Ctrl + Alt + F2`, kirjaudu normaalilla käyttäjätunnuksellasi ja salasanallasi ja tarkastele nykyisen käynnistyksen käyttäjäjournalia:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Etsi virhettä, joka nimeää jonkin ympäristötiedostoistasi, kuten `bad substitution`, juuri ennen viestiä siitä, ettei env-tulosteen merkkiä löytynyt. Siirrä kyseinen tiedosto pois hakemistosta `env.d` ennen kuin yrität kirjautua uudelleen. Jos virhe esimerkiksi nimeää tiedoston `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, istunnonhallinta, joka käynnistää työpöydän, ohittaa tiedoston, jossa on syntaksivirhe, mutta kohtalokas virhe, joka ilmenee vasta tiedoston suorituksen aikana, kuten `bad substitution`, voi silti estää työpöytää käynnistymästä. Järjestelmän tilannekuvaan palaaminen ei korjaa näitä tiedostoja, koska `/home` ei palaudu siinä.

Kun pääset kirjautumaan sisään, korjaa tallennettu kopio ennen kuin siirrät sen takaisin. `sh -n` löytää syntaksivirheet suorittamatta tiedostoa, mutta ei löydä jokaista virhettä, joka tapahtuu, kun tiedosto luetaan sisään. Pidä toimiva terminaali auki muutoksia testatessasi.

### Työpöytä ei käynnisty tai koneessa on sille liian vähän muistia

Tiny on Omarchy, josta on poistettu kaikki paitsi ikkunanhallinta. Saat Hyprlandin pikanäppäimineen ja oikeine ikkunoineen, pienen tilarivin, jossa on työtilat, kello ja akku, sekä pienen käynnistimen näppäinyhdistelmällä `Super + Space`, joka avaa sovelluksia ja käynnistää uudelleen tai sammuttaa. Yläpalkki, paneelit, ilmoitukset ja animaatiot pysyvät pois päältä.

Haluat sen kahdessa tapauksessa: päästäksesi takaisin sisään, kun täysi työpöytä ei käynnisty, tai käyttääksesi konetta, jossa on hyvin vähän muistia (2 GB:n kannettava, Raspberry Pi), tai konetta, jonka pitäisi antaa kaikki muistinsa yhteen työhön, kuten paikalliselle mallille.

Päästäksesi sisään yhden käynnistyksen ajaksi, kun työpöytä on rikki:

1. Avaa käynnistysvalikko tietokoneen käynnistyessä. systemd-bootissa pidä `Space` pohjassa. Liminessä paina mitä tahansa näppäintä heti, kun se tulee näkyviin. (`omarchy boot backend` kertoi, kumpi sinulla on, silloin kun kaikki vielä toimi; jos et tiedä, kokeile molempia.)
2. Valitse systemd-bootissa _Tiny Omarchy_. Liminessä paina `e` Omarchy-merkinnän kohdalla ja lisää `omarchy.tiny` ytimen komentorivin loppuun.
3. Kirjaudu sisään, avaa terminaali ja korjaa se, mikä on rikki. Seuraava käynnistys on taas täysi työpöytä.

Pysyäksesi Tinyssä, kunnes toisin sanot:

1. Avaa Järjestelmä-valikko (`Super + Escape`), pidä `Ctrl` pohjassa, ja _Reboot_ muuttuu muotoon _Reboot into Tiny_. Tai aja `omarchy system tiny on`.
2. Palataksesi aja `omarchy system tiny off`, joka käynnistää uudelleen täyteen työpöytään.

`omarchy system tiny status` kertoo, kummassa olet ja kumpaan seuraava käynnistys tapahtuu.

Muutama asia toimii Tinyssä eri tavalla, koska niitä normaalisti hoitavat osat eivät ole käynnissä:

- Lukitseminen näppäimillä `Super + Ctrl + L`, kannen sulkeminen tai lepotilaan siirtyminen kirjaa sinut ulos kirjautumisnäkymään. Mikään ei lukitu, kun kone seisoo käyttämättömänä, mutta kannettavassa näyttö sammuu kymmenen minuutin kuluttua ilman kirjoittamista tai osoittimen liikuttamista (pelkkä vierittäminen, klikkaaminen tai koskettaminen ei riitä), ja mikä tahansa näppäin sytyttää sen uudelleen. Videot ja pelit pitävät sen päällä.
- Ilmoituksia ei ole.
- Wi-Fi ja Bluetooth määritetään terminaalista: `nmtui` Wi-Fille ja `omarchy bluetooth start` Bluetoothin kytkemiseksi päälle ennen kuin käytät komentoa `omarchy bluetooth`.
- Kaikki, mikä normaalisti ponnauttaisi salasanakehotteen, tarvitsee sen sijaan `sudo`-komennon terminaalissa.
- Teemat vaihdetaan komennolla `omarchy theme set`.

## Näppäimistö ja näyttö

### Kaikki Super-pikanäppäimeni lakkasivat toimimasta

Joissakin ASUS ROG- ja TUF-kannettavissa `Fn + Super` on helposti huomaamatta jäävä yhdistelmä, joka kytkee firmwaren Windows-näppäinlukon päälle ja pois (tarkoitettu pelaamiseen, jottet poistuisi pelistä vahingossa). Mikään näytöllä ei kerro, että näin kävi. Kun lukko on päällä, Super ei lähetä mitään, joten jokainen Superia käyttävä Omarchy-pikanäppäin vain lakkaa toimimasta, ja näyttää siltä kuin Hyprland olisi hajonnut.

Paina `Fn + Super` kerran ennen kuin alat kaivella hakemistoa `~/.config/hypr/`, ja jos se ei tuo Superia takaisin, paina sitä uudelleen, jottet jätä lukkoa päälle. Tämä ei ole Fn-lock, joka muuttaa vain sitä, mitä F-näppäinrivi tekee.

### Jotkin sovellukset ovat valtavia näytölläni

GTK- ja X11-sovellukset piirretään aluksi 2x-näytölle. Jos käytät 1x-näyttöä, valitse sille 1x näyttöpaneelista (`Super + Ctrl + D`) ja käynnistä sitten uudelleen jokainen liian suureksi jäänyt sovellus. Katso [näytöt](34-monitors.md#when-some-apps-come-out-oversized).

Spotifyssa voit käyttää näppäimiä `Ctrl + Minus` käyttöliittymän pienentämiseen (ja `Ctrl + Plus` sen suurentamiseen).

## Laitteisto

### Toimiiko kaikki laitteistoni?

Aja `omarchy rollcall` terminaalissa. Se tarkistaa asiat, jotka uudesta tai epätavallisesta laitteistosta yleensä puuttuvat, ja kertoo jokaiselle läpäissyt, epäonnistunut tai ohitettu sekä syyn:

| Tarkistus | Läpäisee, kun |
| --- | --- |
| `wifi` | Wi-Fi-sovittimella on ajuri ja NetworkManager voi käyttää sitä |
| `bluetooth` | Bluetooth-ohjaimella on ajuri ja se on päällä |
| `audio-output` | Kaiuttimet tai kuulokkeet tavoittavat äänijärjestelmän |
| `audio-input` | Myös sisäänrakennettu mikrofoni tavoittaa äänijärjestelmän (kannettavat) |
| `panel` | Sisäänrakennettu näyttö on kytketty (kannettavat) |
| `backlight` | Sisäänrakennetun näytön kirkkautta voi säätää (kannettavat) |
| `touchpad` | Sisäänrakennettu kosketusalusta havaitaan (kannettavat) |
| `graphics` | Työpöydän piirtää GPU, ei CPU |
| `battery` | Akun varaus ja kunto voidaan lukea |
| `services` | Yksikään järjestelmäpalvelu ei ole epäonnistunut |

Laitteisto, jota koneessasi ei ole, ohitetaan, samoin radio, jonka olet itse kytkenyt pois päältä. Laitteisto, joka on olemassa mutta jolla ei ole toimivaa ajuria, on epäonnistuminen.

Nimeä tarkistukset ajaaksesi vain osan niistä, esimerkiksi `omarchy rollcall wifi bluetooth`. Se ei muuta mitään eikä tarvitse salasanaa.

Raportista jää pois kaikki henkilökohtainen, kuten verkkojen nimet, sarjanumerot ja käyttäjätunnuksesi, joten voit liittää sen suoraan [GitHub-issueen](https://github.com/omacom/omarchy/issues) tai kanavalle #omarchy-help Discordissa.

### Wi-Fi, Bluetooth, ääni tai kosketusalusta vain lakkasi toimimasta

Ennen kuin käynnistät uudelleen, kokeile käynnistää ongelmallinen osa uudelleen yksinään. Omarchy-valikon (`Super + Space`) kohdassa _Update > Hardware_ ovat Wi-Fi, Bluetooth, Audio ja Trackpad, ja yhden niistä lataaminen uudelleen selvittää valtaosan "toimi vielä viisi minuuttia sitten" -tilanteista: Bluetooth-kuulokkeet, jotka eivät yhdistä uudelleen, kosketusalusta, joka kuoli lepotilan jälkeen, ääni, joka katosi, kun irrotit näytön.

### Ulkoiset kaiuttimeni eivät soi

Todennäköisesti siksi, ettei niitä ole asetettu ensisijaiseksi ulostuloksi. Klikkaa kaiutinkuvaketta yläpalkin oikealla puolella, niin se avaa äänenvoimakkuuspaneelin, jossa voit valita ulostulolaitteen (ja miksata myös sovelluskohtaisia äänenvoimakkuuksia).

### Kannettavani kaiuttimet kuulostavat väärältä

Joissakin kannettavissa Omarchy käyttää automaattisesti kaiutinsäätöä, joka korjaa sisäänrakennettujen kaiuttimien taajuusvasteen. `omarchy audio tuning status` kertoo, onko sellainen käytössä koneessasi, ja `omarchy audio tuning off` kytkee sen pois päältä, jos haluat mieluummin kuulla kaiuttimet raakoina.

### Lepotila tai horrostila ei toimi luotettavasti

Kaikki laitteistot eivät nuku hyvin. Voit piilottaa lepotilan komennolla `omarchy toggle suspend` ja poistaa horrostilan komennolla `omarchy hibernation remove`. Katso [virta, lepotila ja horrostila](37-system-sleep.md).

### Intel Macini kamera ei näy

Sen firmware ladataan, kun Mac on ollut verkossa. Katso [FaceTime HD -kamera](05-mac-support.md#the-facetime-hd-camera).

## Sovellukset

### 1Passwordin SSH-agentin tai CLI:n valtuutuskehotteet eivät tule näkyviin

Mahdollisia syitä on kaksi:

1. Laitteistokiihdytys on pois päältä. Jotta monipuolinen hyväksyntäkehote tulisi näkyviin, 1Passwordissa on oltava päällä _Settings > Advanced > Use Hardware Acceleration_. Tämä vaatii uudelleenkäynnistyksen alkaakseen toimia.
2. Et ole käynnistänyt 1Passwordia käynnistyksen jälkeen. Käynnistä se, niin kehotteet tulevat näkyviin.

![1Passwordin lisäasetukset, joissa Use Hardware Acceleration on valittuna](images/troubleshooting-1password.webp)
