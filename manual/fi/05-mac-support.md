# Mac-tuki

Omarchy toimii molemmissa Mac-tyypeissä, mutta kahdella asennuksella on vähän yhteistä:

- **[Apple Silicon -Macit](#omarchy-for-apple-silicon)** (M1, M2, M3 ja MacBook Neo) asennetaan macOS:stä, ja Omarchy asuu macOS:n rinnalla.
- **[Intel-Macit](#intel-macs)** asennetaan USB-tikulta kuten PC, ja Omarchy korvaa macOS:n.

Saitko ilmoituksen Omarchy Macista? Siirry kohtaan [Siirtyminen Omarchy Macista](#coming-from-omarchy-mac).

## Omarchy for Apple Silicon

Omarchy for Apple Silicon on virallinen Omacom-ratkaisu. Se asentuu macOS:n rinnalle, ja valitset näiden kahden välillä, kun Mac käynnistyy.

Se toimii näillä Maceilla:

| Mac | Sirut |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4:ää ja uudempia Maceja ei vielä tueta. M4-tuki on testattavana edge-kanavalla ja tulee seuraavaksi. Asennusohjelma tarkistaa Macisi ennen kuin se muuttaa mitään.

Millä tahansa Apple Silicon -Macilla, myös M4:llä ja uudemmilla, voit ajaa Omarchya virtuaalikoneessa [Try Omarchylla](https://github.com/omacom/try-omarchy).

### Mitä tarvitset

- macOS 15 Sequoia tai uudempi ja järjestelmänvalvojan tili
- Vapaata levytilaa Omarchylle. Asennusohjelma ehdottaa kokoa ja antaa vaihtaa sen.
- Varmuuskopion Macistasi, virtaa ja internetyhteyden. Asennus lataa useita gigatavuja.

### Asentaminen

Asennat macOS:stä. macOS jää levylle eikä USB-asemaa tarvita.

1. Hanki Omarchy Installer. Asenna se joko [Homebrew'lla](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Tai lataa se osoitteesta [omarchy.org](https://omarchy.org/#install) ja avaa se.

2. Aja asennusohjelma. Se tarkistaa Macisi, näyttää suunnitelman ja tekee tilaa Omarchylle pienentämällä macOS-osiota.
3. Kun ensimmäinen vaihe on valmis, viimeistele asennus macOS Recoveryssa asennusohjelman opastamana: sammuta, pidä virtapainiketta painettuna, kunnes "Loading startup options" ilmestyy, valitse Omarchy ja seuraa vaiheita.
4. Valitse ensimmäisellä käynnistyksellä salasana, joka salaa Omarchyn levyn. Palautusavainta ei ole: jos unohdat salasanan, Omarchy-tiedostojasi ei voi palauttaa.

### Vaihtaminen Omarchyn ja macOS:n välillä

Sammuta, pidä sitten virtapainiketta painettuna, kunnes käynnistysvaihtoehdot ilmestyvät, ja valitse yksi.

### Hyvä tietää

- M1- ja M2-MacBookeissa herätys lepotilasta tapahtuu avaamalla kansi tai painamalla virtapainiketta.
- Uudet asennukset alkavat edge-[kanavalla](47-updates.md#four-channels). Vakaa kanava on olemassa kuten jokaisella muullakin Omarchy-koneella: vaihda Omarchy-valikossa kohdassa _Update > Channel_.
- Horrostila ja Secure Boot eivät ole käytettävissä Apple Silicon -Maceilla.
- Kysymyksiä tai ongelmia: kysy [Discordissa](https://discord.gg/tXFUdasqhY).

[Asennusohjelman README](https://github.com/omacom/omarchy-mac-installer#readme) kattaa julkaisukanavat, asennusohjelman päivittämisen ja Omarchyn poistamisen.

## Intel-Macit

Yksinkertaisessa testissä vuoden 2019 MacBook Pro sai 36 % lisää suorituskykyä pelkästään asentamalla Omarchyn.

![Sama testisarja valmistuu 396 sekunnissa macOS:ssä ja 253 sekunnissa Omarchyssa](images/macbook-omarchy.webp)

Intel-Macilla Omarchyn on oltava **ainoa** asennettu käyttöjärjestelmä. Asennuksen aikana asema tyhjennetään eikä macOS ole enää käynnistettävissä. Voit silti palauttaa macOS:n myöhemmin Internet Recoveryn kautta, jos haluat.

### Asentaminen Intel-Macille

Lue ensin [Omarchyn asentaminen](02-getting-started.md) ja pidä USB-tikkusi x86-ISO:lla valmiina. Sitten on kaksi Mac-kohtaista osaa: Macin salliminen käynnistyä USB:ltä ja käynnistäminen tikulta.

#### 1. Poista Secure Boot käytöstä

Appllen Secure Bootin on oltava pois päältä, jotta sekä USB-tikku että Omarchy itse käynnistyvät:

1. Sammuta Macisi.
2. Käynnistä se ja paina _heti_ `Cmd + R` ja pidä painettuna, kunnes näet latausnäytön ilmestyvän.
3. Valitse käyttäjäsi ja syötä salasanasi pyydettäessä.
4. Kun olet palautusnäytössä, valitse valikkoriviltä _Utilities > Startup Security Utility_.
5. Syötä salasanasi pyydettäessä todentaaksesi.
6. Valitse Secure Boot -vaihtoehdoista **No Security**.
7. Valitse External Boot -vaihtoehdoista **Allow booting from external or removable media**.

#### 2. Aloita asennus

1. Aseta USB-tikku paikalleen.
2. Käynnistä Macisi uudelleen ja paina _heti_ `Option` ja pidä painettuna, kunnes näet käynnistyslaitteiden näytön.
3. Valitse oranssi EFI Boot -laite.
4. Jatka [asennusta normaalisti](02-getting-started.md).

Asennusohjelma tunnistaa Mac-laitteiston ja ottaa tarvittavat korjaukset käyttöön automaattisesti:

- Broadcom Wi-Fi -ajurit ja firmware.
- FaceTime HD -kamera-ajuri koneissa, joissa on Broadcom 1570. Sen firmware ladataan Applelta, kun Mac on verkossa, koska asennusohjelma toimii offline-tilassa.
- SPI-näppäimistöajuri sitä tarvitsevissa MacBook-malleissa ja NVMe-lepotilakorjaus samoille malleille.

### Mitkä Intel-Macit toimivat ja kuinka hyvin

Toimivuus riippuu enimmäkseen siitä, mikä Applen turvasiru Macissa on.

| Mac | Malli | Siru | Mitä on odotettavissa |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Ei mitään | Määritetään automaattisesti |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar ja ääni eivät toimi |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar ja ääni eivät toimi |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar ja ääni eivät toimi |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Ei mitään | Katso [alla](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Määritetään automaattisesti |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Määritetään automaattisesti |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Määritetään automaattisesti |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Määritetään automaattisesti |
| Mac mini (2018) | A1998 | T2 | Määritetään automaattisesti |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Määritetään automaattisesti |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Määritetään automaattisesti |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Määritetään automaattisesti |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Määritetään automaattisesti |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Määritetään automaattisesti |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Määritetään automaattisesti |

T1-sirua käytettiin vain ensimmäisen sukupolven Touch Barilla varustetuissa MacBook Pro -malleissa loppuvuodesta 2016. T2-siru seurasi vuonna 2017 ja kesti siirtymään Apple Siliconiin vuonna 2020.

T2-malleissa asennusohjelma määrittää automaattisesti paikatun `linux-t2`-ytimen, T2-äänimäärityksen, Applen Broadcom Wi-Fi/Bluetooth -firmwaren ja tuuletinhallinnan `t2fanrd`:llä. Touch Bar toimii ytimen sisäänrakennetulla Boot Camp -tyylisellä tuella.

Yhteisö työstää jatkuvasti jäljellä olevia puutteita, joten jos jokin niistä on sinulle ongelma, liity #omarchy-on-other-kanavalle [Discordissa](https://discord.gg/tXFUdasqhY) ja katso, onko ajantasaista korjausta olemassa.

#### iMac Retina 5K (2017)

Vuoden 2017 27-tuumaisessa iMacissa ei ole T2-sirua, joten asennusohjelma määrittää sen kuten muut Intel-Macit. Siinä on nämä tunnetut ongelmat:

- Näyttö ei toimi natiivilla 5120×2880-tarkkuudellaan: paneeli on kaksi ruutua, ja vakiototeutuksen ajuri sytyttää vain yhden.
- Ääni ei toimi.
- Kirkkaudensäädöllä ei ole vaikutusta.
- Lepotila jumittaa koneen, ja vain virran katkaisu palauttaa sen.

Tälle mallille tarkoitettu yhteisön patcher korjaa näytön, äänen ja kirkkauden: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD -kamera

Kaksi asiaa Intel-Macien sisäänrakennetusta kamerasta:

**Se toimii vasta, kun Mac on ollut verkossa.** Kameran firmware ladataan Applelta. Lataus alkaa käynnistyksessä ja sitä yritetään uudelleen 15 minuutin välein, kun verkko on ongelma; jos Applen tiedosto on muuttunut, se pysähtyy ja odottaa Omarchy-päivitystä. Jos kamera ei ilmesty:

| Komento | Mitä se tekee |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Kertoo, miksi lataus epäonnistui |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Yrittää latausta uudelleen |

Jos lataus valmistui mutta kamera ei silti ole siellä, käynnistä uudelleen ladataksesi ajurin.

**Sulje kamerasovellukset ennen horrostilaa.** Kamera-ajuri jumittaa koneen, jos se on ladattuna Macin mennessä horrostilaan, joten Omarchy poistaa sen ensin käytöstä, eikä sitä voi poistaa käytöstä, kun sovelluksella on kamera auki. Siinä tapauksessa horrostila peruutetaan ilmoituksella, joka nimeää sovelluksen: sulje se ja mene horrostilaan uudelleen. Tämä koskee myös automaattista horrostilaa kriittisellä akulla ja suspend-then-hibernatea, joka evätään ennen lepotilaan siirtymistä. Tavallisen lepotilan ajuri itse estää, kun kamera on auki, ilman ilmoitusta.

## Siirtyminen Omarchy Macista

Omarchy Mac, aiempi Omarchy Apple Silicon -Maceille, on nyt osa Omarchy for Apple Siliconia, ja jokainen Mac, joka ajoi sitä, on tuettu. Nykyinen asennuksesi toimii edelleen ja sen järjestelmäpaketit päivittyvät edelleen, mutta se ei saa enää Omarchy-päivityksiä.

Määräaikaa ei ole eikä paikalla tehtävää päivitystä ole: varmuuskopioit, poistat vanhan asennuksen, asennat puhtaalta pöydältä ja palautat. Vaiheet 2–5 tapahtuvat macOS:ssä, joten avaa tämä sivu puhelimellasi ennen uudelleenkäynnistystä.

1. **Varmuuskopioi Omarchysta, pois Macilta.** Vanhan asennuksen poistaminen pyyhkii sen, eikä macOS osaa lukea Omarchy-levyä. Kopioi kotikansiosi ulkoiselle asemalle tai toiselle tietokoneelle, mukaan lukien SSH- ja GPG-avaimet, selainprofiilit ja puskematon työ. Tallenna pakettluettelosi komennolla `pacman -Qqe > ~/packages.txt`. Varmuuskopioi myös macOS, koska sekä poistaminen että asentaminen muuttavat sen levyn kokoa.
2. **Käynnistä Macisi macOS:ssä.** Sammuta, pidä virtapainiketta painettuna, kunnes käynnistysvaihtoehdot ilmestyvät, ja valitse macOS.
3. **Asenna Omarchy Installer** kuten kohdassa [Asentaminen](#installing) näytetään.
4. **Poista vanha asennus.** Avaa Omarchy Installer ja valitse _Installation > Remove Omarchy_. Se näyttää, mitä se poistaa, ja palauttaa tilan macOS:lle. Jos se ei tunnista asennustasi, se pysähtyy muuttamatta levyä. Pyydä apua [Discordissa](https://discord.gg/tXFUdasqhY) sen sijaan, että poistaisit osioita käsin, mikä voi pyyhkiä macOS:n.
5. **Asenna Omarchy for Apple Silicon** asennusohjelmalla.
6. **Palauta tiedostosi.** Tuo asetuksesi takaisin pala kerrallaan sen sijaan, että kopioisit koko `~/.config`:n uusien oletusten päälle, koska vanhat asetukset voivat ohittaa ne.
