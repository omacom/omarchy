# Tuetut laitteistot ja virtuaalikoneet

Intel- tai AMD-suorittimella varustetulle PC:lle asennat Omarchyn x86 ISO:lla, kuten on kuvattu kohdassa [Omarchyn asentaminen](02-getting-started.md). Tämä luku kattaa kaiken muun: Omarchyn tukemat ARM-koneet ja Macit sekä sen, miten sitä kokeillaan virtuaalikoneessa.

## Tuetut koneet

| Kone | Asennustapa | Huomautukset |
| --- | --- | --- |
| Apple Silicon Macit (M1, M2, M3 ja MacBook Neo) | macOS:sta, macOS:n rinnalle | Katso [Omarchy Apple Siliconille](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macit | x86 ISO | Korvaa macOS:n. Katso [Intel Macit](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark -kannettavat | ARM ISO | Katso [alla](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Katso [alla](#nvidia-dgx-spark) |
| Snapdragon-kannettavat | Snapdragon ISO | Katso [alla](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ja näytöt 1440p:hen asti |

### NVIDIA RTX Spark -kannettavat

ASUS ProArt P14 ja Dell XPS 16 Creator Edition ovat täysin tuettuja. Asenna ARM ISO:lla, kuten kohdassa [Omarchyn asentaminen](02-getting-started.md). Teemme parhaillaan töitä saadaksemme myös MSI:n, Lenovon ja HP:n RTX Spark -koneet sertifioitua pian.

Päivitä kannettavan firmware ensin: esijulkaisun firmwarella NVIDIA GPU ei käynnisty, ja työpöydän piirtää sen sijaan suoritin.

### NVIDIA DGX Spark

DGX Spark ajaa koko Omarchy-työpöytää, joten se voi olla arkitietokoneesi ja myös kone [paikallisille malleille](32-ai.md#local-models). Asenna ARM ISO:lla. Lepotila ja horrostila ovat pois käytöstä tällä koneella, katso [virta, lepotila ja horrostila](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-kannettavat

Asenna Snapdragon ISO:lla. Omarchy asentaa mallisi ääni-, akku- ja grafiikkafirmwaren, joten se toimii jopa koneessa, jossa ei ole koskaan ollut Windowsia.

Lippulaivavalinnat ovat **ASUS Zenbook A14** ja **Zenbook A16** sekä **Lenovo Yoga Slim 7x**. Kaikki vahvistetut mallit:

| Sukupolvi | Mallit |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ja Zenbook A16; HP OmniBook Ultra 14 ja OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ja IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ja 15") ja Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ja S 16 sekä ProArt PZ13; Dell XPS 13 9345 (mukaan lukien Googlebook) ja Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ja OmniBook 3 (14-hz0 ja 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ja 15"), Surface Pro 11 ja Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ja 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Katso lisätietoja kohdasta [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B ajaa Omarchya ARM ISO:lta, Bluetoothilla ja näytöillä 1440p:hen asti.

## Virtuaalikoneet

Virtuaalikone (VM) antaa sinun kokeilla Omarchya nykyisen käyttöjärjestelmäsi sisällä asentamatta mitään levyllesi.

| Missä | Miten |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) ajaa Omarchya virtuaalikoneessa millä tahansa Apple Silicon Macilla, jossa on macOS 15 tai uudempi, ilman että mitään tarvitsee osioida tai asentaa macOS:n rinnalle |
| VirtualBox | [Voit ajaa Omarchya myös siinä](https://github.com/omacom/omarchy/discussions/176), mutta suorituskyky ei todennäköisesti ole häävi |
| VMware Workstation Windows 11:ssä | [Omarchy on saatu toimimaan myös siinä](https://github.com/omacom/omarchy/discussions/572) |

Käytätkö jo Omarchya? Omamox ajaa sen sisällä lisää Omarchy-koneita, mikä on kätevää jonkin kokeilemiseen tai oman tietokoneen antamiseen agentille. Asenna se komennolla `omarchy pkg add omamox` ja aja sitten `omarchy vm open`.

Voit kokeilla Omarchya myös oikealla PC:llä asentamatta sitä: paina `Space` asennusohjelman tervetulonäytöllä, kuten on kuvattu kohdassa [Omarchyn asentaminen](02-getting-started.md).

## Jotain muuta!

Jos yrität saada Omarchyn toimimaan kokoonpanossa, jota ei käsitellä täällä, liity #omarchy-on-other-kanavalle [yhteisön Discordissa](https://discord.gg/tXFUdasqhY).
