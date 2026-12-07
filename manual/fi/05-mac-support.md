# Mac-tuki

Omarchy toimii molemmilla Mac-tyypeillä, mutta näillä kahdella asennuksella on vain vähän yhteistä:

- **[Apple Silicon -Macit](#omarchy-for-apple-silicon)** (M1, M2, M3 ja MacBook Neo) asennetaan macOS:stä, ja Omarchy asuu macOS:n rinnalla.
- **[Intel-Macit](#intel-macs)** asennetaan USB-tikulta kuten PC, ja Omarchy korvaa macOS:n.

Saitko ilmoituksen Omarchy Macista? Siirry kohtaan [Siirtyminen Omarchy Macista](#coming-from-omarchy-mac).

## Omarchy Apple Siliconille

Omarchy Apple Siliconille on virallinen Omacom-ratkaisu. Se asentuu macOS:n rinnalle, ja valitset näiden kahden välillä, kun Mac käynnistyy.

Se toimii näillä Maceilla:

| Mac | Piirit |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4:ää ja uudempia Maceja ei vielä tueta. M4-tuki on testissä edge-kanavalla ja tulee seuraavaksi. Asennusohjelma tarkistaa Macisi ennen kuin se muuttaa mitään.

Millä tahansa Apple Silicon -Macilla, myös M4:llä ja uudemmilla, voit ajaa Omarchya virtuaalikoneessa [Try Omarchylla](https://github.com/omacom/try-omarchy).

### Mitä tarvitset

- macOS 15 Sequoia tai uudempi ja ylläpitäjätili
- Vapaata levytilaa Omarchylle. Asennusohjelma ehdottaa kokoa ja antaa vaihtaa sen.
- Varmuuskopio Macistasi, virtaa ja internetyhteys. Asennus lataa useita gigatavuja.

### Asentaminen

Asennat macOS:stä. macOS jää levylle eikä USB-asemaa tarvita.

1. Hanki Omarchy Installer. Asenna se joko [Homebrew'lla](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Tai lataa se osoitteesta [omarchy.org](https://omarchy.org/#install) ja avaa se.

2. Aja asennusohjelma. Se tarkistaa Macisi, näyttää suunnitelman ja tekee tilaa Omarchylle pienentämällä macOS-osiota.
3. Kun ensimmäinen vaihe on valmis, viimeistele asennus macOS Recoveryssa asennusohjelman opastamana: sammuta, pidä virtapainiketta painettuna, kunnes "Loading startup options" tulee näkyviin, valitse Omarchy ja seuraa ohjeita.
4. Valitse ensimmäisellä käynnistyksellä salasana, joka salaa Omarchyn levyn. Palautusavainta ei ole: jos unohdat salasanan, Omarchy-tiedostojasi ei voi palauttaa.

### Vaihtaminen Omarchyn ja macOS:n välillä

Sammuta, pidä sitten virtapainiketta painettuna, kunnes käynnistysvaihtoehdot tulevat näkyviin, ja valitse toinen.

### Hyvä tietää

- M1- ja M2-MacBookeilla herätät koneen unesta avaamalla kannen tai painamalla virtapainiketta.
- Uudet asennukset alkavat edge-[kanavalla](47-updates.md#four-channels). Vakaa kanava on olemassa kuten kaikilla muillakin Omarchy-koneilla: vaihda se Omarchy-valikon kohdasta _Update > Channel_.
- Lepotila ja Secure Boot eivät ole käytettävissä Apple Silicon -Maceilla.
- Kysymyksiä tai ongelmia: kysy [Discordissa](https://discord.gg/tXFUdasqhY).

[Asennusohjelman README](https://github.com/omacom/omarchy-mac-installer#readme) kattaa julkaisukanavat, asennusohjelman päivittämisen ja Omarchyn poistamisen.

## Intel-Macit

Yksinkertaisessa testissä vuoden 2019 MacBook Pro sai 36 % lisää suorituskykyä pelkästään asentamalla Omarchyn.

![Sama testisarja valmistuu macOS:llä 396 sekunnissa ja Omarchylla 253 sekunnissa](images/macbook-omarchy.webp)

Intel-Macilla Omarchyn on oltava **ainoa** asennettu käyttöjärjestelmä. Asennuksen aikana asema tyhjennetään eikä macOS ole enää käynnistettävissä. Voit silti palauttaa macOS:n myöhemmin Internet Recoveryn kautta, jos haluat.

### Asentaminen Intel-Macille

Lue ensin [Omarchyn asentaminen](02-getting-started.md) ja pidä x86-ISO:n sisältävä USB-tikkusi valmiina. Sitten on kaksi Mac-kohtaista osaa: Macin salliminen käynnistyä USB:ltä ja käynnistäminen tikulta.

#### 1. Poista Secure Boot käytöstä

Applen Secure Bootin on oltava pois päältä, jotta sekä USB-tikku että Omarchy itse käynnistyvät:

1. Sammuta Macisi.
2. Käynnistä se ja paina _välittömästi_ `Cmd + R` ja pidä se painettuna, kunnes näet latausnäytön tulevan näkyviin.
3. Valitse käyttäjäsi ja anna salasanasi, jos sitä kysytään.
4. Kun olet palautusnäytössä, valitse valikkopalkista _Utilities > Startup Security Utility_.
5. Anna salasanasi kysyttäessä todentaaksesi.
6. Valitse Secure Boot -vaihtoehdoista **No Security**.
7. Valitse External Boot -vaihtoehdoista **Allow booting from external or removable media**.

#### 2. Aloita asennus

1. Laita USB-tikku kiinni.
2. Käynnistä Mac uudelleen ja paina _välittömästi_ `Option` ja pidä se painettuna, kunnes näet käynnistyslaitteiden näytön.
3. Valitse oranssi EFI Boot -laite.
4. Jatka [asennusta normaalisti](02-getting-started.md).

Asennusohjelma tunnistaa Mac-laitteiston ja ottaa tarvittavat korjaukset käyttöön automaattisesti:

- Broadcomin Wi-Fi-ajurit ja -laiteohjelmisto.
- FaceTime HD -kamera-ajuri koneilla, joissa on Broadcom 1570. Sen laiteohjelmisto ladataan Applelta, kun Mac on verkossa, koska asennusohjelma toimii offline-tilassa.
- SPI-näppäimistöajuri sitä tarvitseville MacBook-malleille ja NVMe-lepotilakorjaus samoille malleille.

### Mitkä Intel-Macit toimivat ja miten hyvin

Toimivuus riippuu lähinnä siitä, mikä Applen turvapiiri Macissa on.

| Mac | Malli | Piiri | Mitä odottaa |
| --- | --- | --- | --- |
| MacBook Pro 13-tuumainen (2016, kaksi Thunderbolt 3 -porttia) | A1706 | T1 | Touch Bar ja äänet eivät toimi |
| MacBook Pro 13-tuumainen (2016, neljä Thunderbolt 3 -porttia) | A1708 | T1 | Touch Bar ja äänet eivät toimi |
| MacBook Pro 15-tuumainen (2016) | A1707 | T1 | Touch Bar ja äänet eivät toimi |
| iMac (Retina 5K, 27-tuumainen, 2017) | A1419 | Ei mitään | Katso [alta](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Asentuu automaattisesti |
| MacBook Pro 13-tuumainen (2018, neljä Thunderbolt 3 -porttia) | A1989 | T2 | Asentuu automaattisesti |
| MacBook Pro 15-tuumainen (2018) | A1990 | T2 | Asentuu automaattisesti |
| MacBook Air (Retina, 13-tuumainen, 2018) | A1932 | T2 | Asentuu automaattisesti |
| Mac mini (2018) | A1998 | T2 | Asentuu automaattisesti |
| MacBook Pro 13-tuumainen (2019, kaksi Thunderbolt 3 -porttia) | A2159 | T2 | Asentuu automaattisesti |
| MacBook Pro 13-tuumainen (2019, neljä Thunderbolt 3 -porttia) | A2178 | T2 | Asentuu automaattisesti |
| MacBook Pro 15-tuumainen (2019) | A1990 | T2 | Asentuu automaattisesti |
| iMac (Retina 5K, 27-tuumainen, 2020) | A2115 (iMac20,1 ja iMac20,2) | T2 | Asentuu automaattisesti |
| MacBook Pro 13-tuumainen (2020, kaksi Thunderbolt 3 -porttia) | A2265 | T2 | Asentuu automaattisesti |
| MacBook Pro 15-tuumainen (2020) | A1990 | T2 | Asentuu automaattisesti |

T1-piiriä käytettiin vain ensimmäisen sukupolven Touch Barilla varustetuissa MacBook Pro -malleissa loppuvuodesta 2016 alkaen. T2-piiri seurasi vuonna 2017 ja kesti siirtymään Apple Siliconiin vuonna 2020 saakka.

T2-malleilla asennusohjelma ottaa automaattisesti käyttöön korjatun `linux-t2`-ytimen, T2-äänimäärityksen, Applen Broadcom Wi-Fi/Bluetooth-laiteohjelmiston ja tuuletinhallinnan `t2fanrd`:llä. Touch Bar toimii ytimen sisäänrakennetulla Boot Camp -tyylisellä tuella.

Yhteisö työstää jäljellä olevia puutteita jatkuvasti, joten jos jokin niistä on sinulle ongelma, liity kanavalle #omarchy-on-other [Discordissa](https://discord.gg/tXFUdasqhY) ja katso, onko siihen ajantasainen korjaus.

#### iMac Retina 5K (2017)

Vuoden 2017 27-tuumaisessa iMacissa ei ole T2-piiriä, joten asennusohjelma asentaa sen kuten muutkin Intel-Macit. Sillä on nämä tunnetut ongelmat:

- Näyttö ei toimi natiiviresoluutiollaan 5120×2880: paneeli koostuu kahdesta ruudusta, ja vakioajuri sytyttää vain toisen.
- Äänet eivät toimi.
- Kirkkaudensäädöllä ei ole vaikutusta.
- Lepotila jumittaa koneen, ja vain virtojen katkaisu palauttaa sen.

Tälle mallille tehty yhteisön paikkausohjelma korjaa näytön, äänet ja kirkkauden: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD -kamera

Kaksi asiaa Intel-Macien sisäänrakennetusta kamerasta:

**Se toimii vasta, kun Mac on ollut verkossa.** Kameran laiteohjelmisto ladataan Applelta. Lataus alkaa käynnistyksessä ja sitä yritetään uudelleen 15 minuutin välein, kun verkko on ongelmana; jos Applen tiedosto on muuttunut, se pysähtyy ja odottaa Omarchy-päivitystä. Jos kamera ei tule näkyviin:

| Komento | Mitä se tekee |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Kertoo, miksi lataus epäonnistui |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Yrittää latausta uudelleen |

Jos lataus valmistui mutta kameraa ei silti näy, käynnistä uudelleen ajurin lataamiseksi.

**Sulje kamerasovellukset ennen kuin siirrät koneen lepotilaan.** Kamera-ajuri jumittaa koneen, jos se on ladattuna, kun Mac siirtyy lepotilaan, joten Omarchy poistaa sen ensin muistista, eikä sitä voi poistaa, kun jollakin sovelluksella on kamera auki. Siinä tapauksessa lepotilaan siirtyminen perutaan ilmoituksella, jossa sovellus nimetään: sulje se ja yritä lepotilaa uudelleen. Tämä koskee myös automaattista lepotilaan siirtymistä akun ollessa kriittinen sekä suspend-then-hibernate-toimintoa, joka evätään ennen valmiustilaan siirtymistä. Tavallisen valmiustilan ajuri itse estää kameran ollessa auki, ilman ilmoitusta.

## Siirtyminen Omarchy Macista

Omarchy Mac, aiempi Omarchy Apple Silicon -Maceille, on nyt osa Omarchya Apple Siliconille, ja jokaista Macia, jolla sitä ajettiin, tuetaan. Nykyinen asennuksesi toimii edelleen ja sen järjestelmäpaketit päivittyvät yhä, mutta se ei saa enää Omarchy-päivityksiä.

Määräaikaa ei ole eikä paikalla tehtävää päivitystä ole: varmuuskopioit, poistat vanhan asennuksen, asennat puhtaalta pöydältä ja palautat. Vaiheet 2–5 tapahtuvat macOS:ssä, joten avaa tämä sivu puhelimellasi ennen uudelleenkäynnistystä.

1. **Varmuuskopioi Omarchysta, pois Macilta.** Vanhan asennuksen poistaminen tuhoaa sen, eikä macOS osaa lukea Omarchy-levyä. Kopioi kotikansiosi ulkoiselle asemalle tai toiselle tietokoneelle, mukaan lukien SSH- ja GPG-avaimet, selainprofiilit ja lähettämätön työsi. Tallenna pakettluettelosi komennolla `pacman -Qqe > ~/packages.txt`. Varmuuskopioi myös macOS, koska sekä poistaminen että asentaminen muuttavat sen levyn kokoa.
2. **Käynnistä Macisi macOS:ään.** Sammuta, pidä virtapainiketta painettuna, kunnes käynnistysvaihtoehdot tulevat näkyviin, ja valitse macOS.
3. **Asenna Omarchy Installer** kohdassa [Asentaminen](#installing) kuvatulla tavalla.
4. **Poista vanha asennus.** Avaa Omarchy Installer ja valitse _Installation > Remove Omarchy_. Se näyttää, mitä se poistaa, ja palauttaa tilan macOS:lle. Jos se ei tunnista asennustasi, se pysähtyy muuttamatta levyä. Pyydä apua [Discordissa](https://discord.gg/tXFUdasqhY) sen sijaan, että poistaisit osioita käsin, mikä voi tuhota macOS:n.
5. **Asenna Omarchy Apple Siliconille** asennusohjelmalla.
6. **Palauta tiedostosi.** Tuo asetuksesi takaisin pala kerrallaan sen sijaan, että kopioisit koko `~/.config`-kansion uusien oletusten päälle, koska vanhat asetukset voivat ohittaa ne.
