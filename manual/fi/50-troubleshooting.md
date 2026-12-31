# Vianmääritys

Tämä luku on tilanteisiin, joissa jokin on rikki. Etsi oireesi alta. ”Miten teen...” -kysymyksissä katso [usein kysytyt kysymykset](51-faq.md).

Jos ongelmaasi ei ole täällä, aja terminaalissa `omarchy debug`. Valitse _Lähetä loki_ ja jaa linkki Discordin kanavalla #omarchy-help ([Discord](https://omarchy.org/discord)). Jos olet offline-tilassa, valitse _Tallenna nykyiseen hakemistoon_ ja jaa loki, kun olet taas verkossa.

## Asentaminen ja käynnistyminen

### USB-tikku ei käynnisty

Kytke **Secure Boot** pois päältä UEFI-asetuksissa (laiteohjelmiston asetusnäytössä, jota kutsutaan myös BIOSiksi) ennen tikulta käynnistämistä, mutta jätä **TPM 2.0** päälle. Asennusohjelma ei käynnisty Secure Bootin ollessa päällä. Voit [ottaa Secure Bootin käyttöön](49-security.md#secure-boot) uudelleen, kun Omarchy on asennettu. Katso [Omarchyn asentaminen](02-getting-started.md).

### En voi näppäillä levyn salasanaa käynnistyksessä

Käytät todennäköisesti Bluetooth-näppäimistöä. Levyn salasanaa ei voi syöttää sellaisella käynnistyksessä, aivan kuten Bluetooth-näppäimistöllä ei voi syöttää BIOSia PC:llä. Käytä näppäimistöä, jossa on kaapeli tai 2.4GHz-dongle. Katso [Omarchyn asentaminen](02-getting-started.md).

### Windows katosi käynnistysvalikosta

Aja `omarchy boot backend` nähdäksesi, mikä käynnistyslataaja sinulla on. Jos käytössä on `systemd-boot`, pidä `Space` pohjassa tietokoneen käynnistyessä, jotta valikko tulee näkyviin, ja jos Windowsia ei ole listassa, valitse Windows Boot Manager sen sijaan tietokoneesi omasta käynnistysvalikosta. Jos käytössä on `limine`, aja `limine-scan` lisätäksesi Windowsin. Katso [kaksoiskäynnistys](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows pyytää BitLockerin palautusavainta

Näin käy, kun BitLockerilla suojattu Windows käynnistetään Omarchyn käynnistysvalikosta. Käynnistä se sen sijaan tietokoneesi omasta käynnistysvalikosta. Katso [kaksoiskäynnistys](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Bootin käyttöönotto epäonnistuu tai ilmoittaa virheestä

Katso [Secure Bootin vianmääritystaulukko](49-security.md#troubleshooting).

## Päivitykset

### Päivitys rikkoi järjestelmäni

Palaa tilannevedokseen, joka otettiin juuri ennen päivitystä: katso [järjestelmän tilannevedokset](48-system-snapshots.md). Jos se ei korjaa tilannetta, aja `omarchy debug`, valitse _Lähetä loki_ ja jaa linkki Discordin kanavalla #omarchy-help ([Discord](https://omarchy.org/discord)). Viimeisenä keinona `omarchy reinstall` palauttaa kaikki oletuspaketit ja -asetukset ja korvaa omat asetusmuutoksesi. Katso [oletusasetusten palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

## Sisäänkirjautuminen

### Salasanani hylätään sisäänkirjautumisessa tai sudossa

Näppäilit sen todennäköisesti väärin kymmenen kertaa ja jouduit lukituksi. Lukitus poistuu itsestään kahden minuutin kuluttua.

Jos sinulla on toinen järjestelmänvalvojan tili, paina `Ctrl + Alt + F2` kirjautuaksesi siihen tekstikonsolissa ja aja `sudo faillock --reset --user <your-username>`. Muussa tapauksessa odota, että lukitus poistuu, ennen kuin yrität uudelleen.

### Salasanani hyväksytään, mutta palaan kirjautumisnäyttöön

Rikkoutunut istunnon ympäristötiedosto voi estää työpöytää käynnistymästä, vaikka salasanasi olisi oikein. Tämä kannattaa tarkistaa erityisesti sen jälkeen, kun olet muokannut hakemistoa `~/.config/uwsm/env.d/`.

Paina `Ctrl + Alt + F2`, kirjaudu sisään normaalilla käyttäjätunnuksellasi ja salasanallasi ja tarkastele nykyisen käynnistyksen käyttäjälokia:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Etsi virhettä, jossa nimetään jokin ympäristötiedostoistasi, ja siirrä kyseinen tiedosto pois hakemistosta `env.d`, ennen kuin yrität kirjautua uudelleen. Jos virheessä nimetään esimerkiksi `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kriittinen virhe ohituksen ajamisen aikana voi estää työpöytää käynnistymästä. Järjestelmän tilannevedokseen palaaminen jättää nämä tiedostot hakemistossa `/home` sellaisinaan.

Kun pääset kirjautumaan sisään, korjaa tallennettu kopio ennen kuin siirrät sen takaisin. `bash -n` löytää syntaksivirheet ajamatta tiedostoa. Pidä toimiva terminaali auki muutoksia testatessasi.

### Työpöytä ei käynnisty tai koneessa on sille liian vähän muistia

Tiny on Omarchy, josta on riisuttu kaikki muu paitsi ikkunanhallinta. Saat Hyprlandin pikanäppäimineen ja oikeine ikkunoineen, pienen tilarivin työtiloineen, kelloineen ja akkuineen sekä pienen käynnistimen näppäinyhdistelmällä `Super + Space`, joka avaa sovelluksia ja käynnistää koneen uudelleen tai sammuttaa sen. Yläpalkki, paneelit, ilmoitukset ja animaatiot pysyvät pois päältä.

Haluat sen kahdessa tapauksessa: keinona päästä takaisin sisään, kun täysi työpöytä ei nouse ylös, tai ajaaksesi konetta, jossa on hyvin vähän muistia (2 GB:n kannettava, Raspberry Pi) tai jonka pitää antaa kaikki muistinsa yhdelle työlle, kuten paikalliselle mallille.

Päästäksesi sisään yhden käynnistyksen ajaksi, kun työpöytä on rikki:

1. Avaa käynnistysvalikko tietokoneen käynnistyessä. systemd-bootissa pidä `Space` pohjassa. Liminessä paina mitä tahansa näppäintä heti, kun se tulee näkyviin. (`omarchy boot backend` kertoi, kumpi sinulla on, silloin kun kaikki vielä toimi; jos et tiedä, kokeile molempia.)
2. Valitse systemd-bootissa _Tiny Omarchy_. Liminessä paina `e` Omarchy-merkinnän kohdalla ja lisää `omarchy.tiny` ytimen komentorivin loppuun.
3. Kirjaudu sisään, avaa terminaali ja korjaa rikkinäinen kohta. Seuraava käynnistys on taas täysi työpöytä.

Pysyäksesi Tinyssä, kunnes toisin sanot:

1. Avaa Järjestelmä-valikko (`Super + Escape`), pidä `Ctrl` pohjassa, niin _Käynnistä uudelleen_ muuttuu muotoon _Käynnistä uudelleen Tinyyn_. Tai aja `omarchy system tiny on`.
2. Palataksesi aja `omarchy system tiny off`, joka käynnistää koneen uudelleen täyteen työpöytään.

`omarchy system tiny status` kertoo, kummassa olet ja kumpi seuraava käynnistys on.

Muutama asia toimii Tinyssä toisin, koska niitä normaalisti hoitavat osat eivät ole käynnissä:

- Lukitseminen näppäinyhdistelmällä `Super + Ctrl + L`, kannen sulkeminen tai lepotilaan siirtyminen kirjaa sinut ulos kirjautumisnäyttöön. Mikään ei lukitu koneen seistessä käyttämättömänä, mutta kannettavassa näyttö sammuu kymmenen minuutin kuluttua, jos et näppäile tai liikuta osoitinta (pelkkä rullaaminen, napsauttaminen tai koskettaminen ei lasketa), ja mikä tahansa näppäin sytyttää sen uudelleen. Videot ja pelit pitävät sen päällä.
- Ilmoituksia ei ole.
- Wi-Fi ja Bluetooth otetaan käyttöön terminaalista: `nmtui` Wi-Fiä varten ja `omarchy bluetooth start` Bluetoothin käynnistämiseen, ennen kuin käytät komentoa `omarchy bluetooth`.
- Kaikki, mikä normaalisti ponnauttaisi esiin salasanakyselyn, tarvitsee sen sijaan terminaalissa komennon `sudo`.
- Teemat vaihdetaan komennolla `omarchy theme set`.

## Näppäimistö ja näyttö

### Kaikki Super-pikanäppäimeni lakkasivat toimimasta

Joissakin ASUS ROG- ja TUF-kannettavissa `Fn + Super` on helposti huomaamatta jäävä yhdistelmä, joka kytkee firmware-tason Windows-näppäimen lukituksen (tarkoitettu pelaamiseen, jottet poistu pelistä vahingossa). Mikään näytöllä ei kerro, että näin kävi. Lukituksen ollessa päällä Super ei lähetä mitään, joten jokainen Superia käyttävä Omarchy-pikanäppäin vain lakkaa toimimasta ja näyttää siltä, että Hyprland meni rikki.

Paina `Fn + Super` kerran, ennen kuin alat kaivella hakemistoa `~/.config/hypr/`, ja jos se ei tuo Superia takaisin, paina sitä uudelleen, jottet jätä lukitusta päälle. Tämä ei ole Fn-lukitus, joka muuttaa vain F-näppäinrivin toimintaa.

### Jotkin sovellukset ovat liian suuria tai liian pieniä näytölläni

GTK- ja X11-sovellukset jakavat yhden skaalauksen kaikkien näyttöjen kesken. Kun näyttöjä on kytketty useita, sovellukset voivat näyttää pieniltä tiheämmällä näytöllä. Jos sovellukset ovat ylisuuria, tarkista `GDK_SCALE`-ohitus tiedostosta `~/.config/hypr/monitors.lua`. Valitse näytöllesi skaalaus näyttöpaneelista (`Super + Ctrl + D`) ja käynnistä asianomaiset sovellukset uudelleen. Katso [näytöt](34-monitors.md#when-some-apps-come-out-oversized).

Spotifyssa voit pienentää käyttöliittymää näppäinyhdistelmällä `Ctrl + Minus` (ja suurentaa sitä näppäinyhdistelmällä `Ctrl + Plus`).

## Laitteisto

### Toimiiko kaikki laitteistoni?

Aja terminaalissa `omarchy rollcall`. Se tarkistaa asiat, jotka uudesta tai epätavallisesta laitteistosta yleensä puuttuvat, ja kertoo jokaisesta, onnistuiko tarkistus, epäonnistuiko se vai ohitettiinko se, syyn kera:

| Tarkistus | Onnistuu, kun |
| --- | --- |
| `wifi` | Wi-Fi-sovittimella on ajuri ja NetworkManager voi käyttää sitä |
| `bluetooth` | Bluetooth-ohjaimella on ajuri ja se on päällä |
| `audio-output` | Kaiuttimet tai kuulokkeet tavoittavat äänijärjestelmän |
| `audio-input` | Myös sisäänrakennettu mikrofoni tavoittaa sen (kannettavat) |
| `panel` | Sisäänrakennettu näyttö on kytketty (kannettavat) |
| `backlight` | Sisäänrakennetun näytön kirkkautta voi säätää (kannettavat) |
| `touchpad` | Sisäänrakennettu ohjauslevy havaitaan (kannettavat) |
| `graphics` | Työpöydän piirtää GPU, ei CPU |
| `battery` | Akun varaus ja kunto voidaan lukea |
| `services` | Mikään järjestelmäpalvelu ei ole epäonnistunut |

Laitteisto, jota koneessasi ei ole, ohitetaan, ja samoin ohitetaan radio, jonka sammutit itse. Laitteisto, joka on olemassa mutta jolla ei ole toimivaa ajuria, on epäonnistuminen.

Nimeä ajettavat tarkistukset, jos haluat ajaa vain osan niistä, esimerkiksi `omarchy rollcall wifi bluetooth`. Se ei muuta mitään eikä tarvitse salasanaa.

Raportti jättää pois kaiken henkilökohtaisen, kuten verkkojen nimet, sarjanumerot ja käyttäjätunnuksesi, joten voit liittää sen suoraan [GitHub-ongelmaraporttiin](https://github.com/omacom/omarchy/issues) tai Discordin kanavalle #omarchy-help.

### Wi-Fi, Bluetooth, ääni tai ohjauslevy lakkasi juuri toimimasta

Ennen uudelleenkäynnistystä kokeile käynnistää ongelmakohta uudelleen erikseen. Omarchy-valikon (`Super + Space`) kohdassa _Päivitys > Laitteisto_ ovat Wi-Fi, Bluetooth, ääni ja ohjauslevy, ja yhden niistä uudelleenlataaminen selvittää suurimman osan ”toimi vielä viisi minuuttia sitten” -tilanteista: Bluetooth-kuulokkeet, jotka eivät yhdistä uudelleen, lepotilan jälkeen kuollut ohjauslevy, ääni, joka katosi, kun irrotit näytön.

### Ulkoiset kaiuttimeni eivät soi

Todennäköisesti siksi, että niitä ei ole asetettu ensisijaiseksi lähdöksi. Napsauta kaiutinkuvaketta yläpalkin oikeassa laidassa, niin se avaa äänenvoimakkuuspaneelin, jossa voit valita lähtölaitteen (ja miksata myös sovelluskohtaiset äänenvoimakkuudet).

### Kannettavani kaiuttimet kuulostavat oudoilta

Joissakin kannettavissa Omarchy ottaa automaattisesti käyttöön kaiuttimien säädön, joka korjaa sisäänrakennettujen kaiuttimien taajuusvasteen. `omarchy audio tuning status` kertoo, onko sellainen käytössä koneessasi, ja `omarchy audio tuning off` kytkee sen pois päältä, jos haluat mieluummin kuulla kaiuttimet raakana.

### Lepotila tai horrostila ei toimi luotettavasti

Kaikki laitteistot eivät nuku hyvin. Voit piilottaa lepotilan komennolla `omarchy toggle suspend` ja poistaa horrostilan komennolla `omarchy hibernation remove`. Katso [virta, lepotila ja horrostila](37-system-sleep.md).

### Intel-Macini kamera ei näy

Sen firmware ladataan, kun Mac on ollut verkossa. Katso [FaceTime HD -kamera](05-mac-support.md#the-facetime-hd-camera).

## Sovellukset

### 1Passwordin SSH-agentin tai CLI:n valtuutuspyynnöt eivät tule näkyviin

Mahdollisia syitä on kaksi:

1. Laitteistokiihdytys on pois päältä. Jotta monipuolinen hyväksyntäpyyntö tulee näkyviin, 1Passwordissa kohdan _Asetukset > Lisäasetukset > Käytä laitteistokiihdytystä_ on oltava päällä. Tämä vaatii uudelleenkäynnistyksen, jotta se alkaa toimia.
2. Et ole käynnistänyt 1Passwordia käynnistämisen jälkeen. Käynnistä se, niin pyynnöt tulevat näkyviin.

![1Passwordin Lisäasetukset, jossa Käytä laitteistokiihdytystä on valittuna](images/troubleshooting-1password.webp)
