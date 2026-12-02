# Mac-tuki

## Omarchy Apple Siliconille

Omarchy Apple Siliconille on virallinen Omacom-ratkaisu, joka julkaistiin ensimmäisen kerran Omarchy 4.5:n yhteydessä. Se asentuu macOS:n rinnalle, ja valitset niiden välillä Macin käynnistyessä.

Saitko ilmoituksen Omarchy Macista? Siirry kohtaan [Tuletko Omarchy Macista](#coming-from-omarchy-mac).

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

M4:ää ja uudempia Maceja ei tueta vielä. M4-tuki on testissä edge-kanavalla ja tulee seuraavaksi. Asennusohjelma tarkistaa Macisi ennen kuin se muuttaa mitään.

Millä tahansa Apple Silicon Macilla, myös M4:llä ja uudemmilla, voit ajaa Omarchyä virtuaalikoneessa [Try Omarchy](https://github.com/omacom/try-omarchy) -sovelluksella.

### Mitä tarvitset

- macOS 15 Sequoia tai uudempi sekä järjestelmänvalvojan tili
- Vapaata levytilaa Omarchylle. Asennusohjelma ehdottaa kokoa ja antaa muuttaa sitä.
- Varmuuskopio Macistasi, virtaa ja internetyhteys. Asennus lataa useita gigatavuja.

### Asentaminen

Asennat macOS:sta käsin. Asenna Omarchy Installer [Homebrew](https://brew.sh) -ohjelmalla:

```sh
brew install omacom/mac/omarchy
```

Tai lataa Omarchy Installer osoitteesta [omarchy.org](https://omarchy.org/#install) ja avaa se.

Asennusohjelma tarkistaa Macisi, näyttää sinulle suunnitelman ja tekee tilaa Omarchylle pienentämällä macOS-osiota. macOS jää levylle eikä USB-asemaa tarvita. Kun ensimmäinen vaihe on valmis, se opastaa sinut viimeistelemään asennuksen macOS Recoveryssä: sammuta, pidä virtapainiketta painettuna, kunnes näkyviin tulee ”Loading startup options”, valitse Omarchy ja seuraa ohjeita.

Ensimmäisellä käynnistyksellä Omarchy pyytää salasanaa, joka salaa sen levyn. Palautusavainta ei ole: jos unohdat salasanan, Omarchy-tiedostojasi ei voi palauttaa.

Vaihtaaksesi Omarchyn ja macOS:n välillä myöhemmin, sammuta, pidä sitten virtapainiketta painettuna, kunnes käynnistysvaihtoehdot tulevat näkyviin, ja valitse toinen.

### Tuletko Omarchy Macista

Omarchy Mac on nyt osa Omarchy Apple Siliconille -ratkaisua, ja jokainen Mac, jolla se toimi, on tuettu. Nykyinen asennuksesi toimii edelleen ja sen järjestelmäpaketit päivittyvät yhä, mutta se ei saa enää Omarchy-päivityksiä. Määräaikaa ei ole eikä päivittäminen paikallaan onnistu: varmuuskopioit, poistat vanhan asennuksen, asennat puhtaalta pöydältä ja palautat. Vaiheet 2–5 tapahtuvat macOS:ssa, joten avaa tämä sivu puhelimellasi ennen kuin käynnistät uudelleen.

1. **Varmuuskopioi Omarchystä, pois Macilta.** Vanhan asennuksen poistaminen pyyhkii sen, eikä macOS osaa lukea Omarchy-levyä. Kopioi kotikansiosi ulkoiselle asemalle tai toiselle tietokoneelle, mukaan lukien SSH- ja GPG-avaimet, selainten profiilit ja työntämätön työ. Tallenna pakettluettelosi komennolla `pacman -Qqe > ~/packages.txt`. Varmuuskopioi myös macOS, koska sekä poistaminen että asentaminen muuttavat sen levyn kokoa.
2. **Käynnistä Macisi macOS:ään.** Sammuta, pidä virtapainiketta painettuna, kunnes käynnistysvaihtoehdot tulevat näkyviin, ja valitse macOS.
3. **Asenna Omarchy Installer** kohdan [Asentaminen](#installing) mukaisesti.
4. **Poista vanha asennus.** Avaa Omarchy Installer ja valitse Installation > Remove Omarchy. Se näyttää, mitä se poistaa, ja palauttaa tilan macOS:lle. Jos se ei tunnista asennustasi, se pysähtyy muuttamatta levyä. Pyydä apua [Discord](https://discord.gg/tXFUdasqhY) -palvelussa sen sijaan, että poistaisit osioita käsin, mikä voi pyyhkiä macOS:n.
5. **Asenna Omarchy Apple Siliconille** asennusohjelmalla.
6. **Palauta tiedostosi.** Tuo asetuksesi takaisin osa kerrallaan sen sijaan, että kopioisit koko `~/.config`-kansion uusien oletusten päälle, sillä vanhat asetukset voivat ohittaa ne.

### Hyvä tietää

- M1- ja M2-MacBookeilla herätä lepotilasta avaamalla kansi tai painamalla virtapainiketta.
- Kysymyksiä tai ongelmia: kysy [Discord](https://discord.gg/tXFUdasqhY) -palvelussamme.

[Asennusohjelman README](https://github.com/omacom/omarchy-mac-installer#readme) käsittelee julkaisukanavia, asennusohjelman päivittämistä ja Omarchyn poistamista.

## Intel-Macit

Yksinkertaisessa testissä saimme vuoden 2019 MacBook Prolla 36 %:n suorituskykyparannuksen pelkästään asentamalla Omarchyn.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchyn asentaminen Macille

Omarchy tukee tällä hetkellä vain olemista **ainoana** asennettuna käyttöjärjestelmänä. Asennuksen aikana asema pyyhitään, eikä MacOS ole enää käynnistettävissä.

Voit silti palauttaa sen myöhemmin Internet Recoveryllä, jos haluat.

Tässä osassa oletamme, että olet jo tutustunut kohtaan [Aloittaminen](02-getting-started.md) ja USB-asemasi on valmiina. Jos et ole, tee se nyt.

#### Poista Secure Boot käytöstä

Applen Secure Boot on poistettava käytöstä, jotta voit käynnistää käynnistettävältä USB:ltä sekä käyttöjärjestelmän. Poista se käytöstä seuraavasti:

1. Sammuta Macisi
2. Käynnistä se ja paina _välittömästi_ pohjaan Command-R, kunnes näet latausnäytön tulevan näkyviin
3. Valitse käyttäjäsi ja anna salasanasi, jos sitä pyydetään
4. Kun olet palautusnäytössä, valitse valikkopalkista **Utilities > Startup Security Utility**
5. Anna salasanasi, kun sinua pyydetään todentamaan
6. Valitse Secure Boot -vaihtoehdoista ”No Security”
7. Valitse External Boot -vaihtoehdoista ”Allow booting from external or removable media”

#### Aloita asennus

1. Aseta USB-asema paikalleen
2. Käynnistä Macisi uudelleen ja paina _välittömästi_ pohjaan Option, kunnes näet käynnistyslaitteiden näytön
3. Valitse oranssi EFI Boot -laite
4. Jatka [asennusta tavalliseen tapaan](02-getting-started.md)

Asennusohjelma tunnistaa Mac-laitteiston ja ottaa tarvittavat korjaukset käyttöön automaattisesti: Broadcom Wi-Fi -ajurit ja -laiteohjelmiston, FaceTime HD -kameran ajurin koneissa, joissa on Broadcom 1570 (sen laiteohjelmisto ladataan Applelta, kun Mac on verkossa, koska asennusohjelma toimii offline-tilassa), SPI-näppäimistöajurin sitä tarvitsevissa MacBook-malleissa sekä NVMe:n lepotilakorjauksen samoille malleille.

### Tunnetut rajoitukset

Yhteisön jäsenet työskentelevät jatkuvasti ratkaisujen parissa näihin haasteisiin, joten jos nämä ovat sinulle ongelmallisia, liity kanavalle #omarchy-on-other [Discord](https://discord.gg/tXFUdasqhY) -palvelussamme ja katso, onko niiden ratkaisemiseen ajantasaisia menetelmiä.

#### FaceTime HD -kamera

Kameran ajuri jumittaa koneen, jos se on ladattuna Macin siirtyessä horrostilaan, joten se poistetaan käytöstä ensin. Sitä ei voi poistaa käytöstä, kun sovelluksella on kamera avoinna, joten horrostila peruutetaan ilmoituksella, jossa nimetään sovellus: sulje se ja siirry horrostilaan uudelleen. Tämä koskee myös automaattista horrostilaa kriittisen akun yhteydessä sekä suspend-then-hibernate-toimintoa, joka estetään ennen kuin se keskeyttää toiminnan. Tavallisen keskeytystilan ajuri itse estää kameran ollessa avoinna, ilman ilmoitusta.

Kameran laiteohjelmisto ladataan Applelta, joten kamera toimii vasta, kun Mac on ollut verkossa. Lataus alkaa käynnistyksessä ja sitä yritetään uudelleen 15 minuutin välein, kun ongelmana on verkko; jos Applen tiedosto on muuttunut, se pysähtyy ja odottaa Omarchy-päivitystä. Jos kamera ei tule näkyviin, `journalctl -u facetimehd-firmware-fetcher` kertoo syyn, `sudo systemctl restart facetimehd-firmware-fetcher` yrittää uudelleen, ja uudelleenkäynnistys lataa ajurin, jos lataus valmistui mutta kamera ei silti ole siellä.

#### Laitteet, joissa on T1-siru

Apple T1 -siru esiteltiin loppuvuodesta 2016, ja sitä käytettiin yksinomaan ensimmäisen sukupolven MacBook Pro -malleissa, joissa on Touch Bar.
- MacBook Pro, 13-tuumainen (2016, kaksi Thunderbolt 3 -porttia) – Malli: A1706
- MacBook Pro, 13-tuumainen (2016, neljä Thunderbolt 3 -porttia) – Malli: A1708
- MacBook Pro, 15-tuumainen (2016) – Malli: A1707

#### Tunnetut ongelmat

- Touch Bar ei toimi
- Ääni ei toimi

#### Laitteet, joissa on T2-siru

Apple T2 Security Chip esiteltiin vuonna 2017. T2-sirun käyttö lopetettiin siirryttäessä Apple siliconiin (M-sarjan sirut) vuodesta 2020 alkaen.

- iMac Pro (2017) – Malli: A1862
- MacBook Pro, 13-tuumainen (2018, neljä Thunderbolt 3 -porttia) – Malli: A1989
- MacBook Pro, 15-tuumainen (2018) – Malli: A1990
- MacBook Air (Retina, 13-tuumainen, 2018) – Malli: A1932
- Mac mini (2018) – Malli: A1998
- MacBook Pro, 13-tuumainen (2019, kaksi Thunderbolt 3 -porttia) – Malli: A2159
- MacBook Pro, 13-tuumainen (2019, neljä Thunderbolt 3 -porttia) – Malli: A2178
- MacBook Pro, 15-tuumainen (2019) – Malli: A1990
- iMac (Retina 5K, 27-tuumainen, 2020) – Malli: A2115 (iMac20,1 ja iMac20,2)
- MacBook Pro, 13-tuumainen (2020, kaksi Thunderbolt 3 -porttia) – Malli: A2265
- MacBook Pro, 15-tuumainen (2020) – Malli: A1990

Näissä malleissa asennusohjelma ottaa automaattisesti käyttöön paikattu `linux-t2`-ytimen, T2-äänimäärityksen, Applen Broadcom Wi-Fi/Bluetooth-laiteohjelmiston ja tuulettimen ohjauksen `t2fanrd`-työkalulla. Touch Bar toimii ytimen sisäänrakennetulla Boot Camp -tyylisellä tuella.

#### iMac Retina 5K (2017)

Vuoden 2017 27-tuumaisessa iMacissa ei ole T2-sirua, joten asennusohjelma määrittää sen kuten muut Intel-Macit.

- iMac (Retina 5K, 27-tuumainen, 2017) – Malli: A1419

#### Tunnetut ongelmat

- Näyttö ei toimi sen natiivilla 5120×2880-tarkkuudella: paneeli koostuu kahdesta osasta, ja vakioajuri sytyttää vain toisen
- Ääni ei toimi
- Kirkkauden säätö ei vaikuta
- Lepotila jumittaa koneen; vain virran katkaiseminen ja kytkeminen uudelleen palauttaa sen

Yhteisön tekemä korjaustyökalu tälle mallille korjaa näytön, äänen ja kirkkauden: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
