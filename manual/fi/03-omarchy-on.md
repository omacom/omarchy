# Tuetut laitteet ja virtuaalikoneet

PC:llä, jossa on Intel- tai AMD-suoritin, asennat Omarchyn x86 ISO:lla, kuten on kuvattu kohdassa [Omarchyn asentaminen](02-getting-started.md). Tämä luku kattaa kaiken muun: ARM-koneet ja Macit, joita Omarchy tukee, miten sitä voi kokeilla virtuaalikoneessa, ja yhteisöprojektit, jotka vievät sitä pidemmälle.

## Tuetut koneet

| Kone | Miten asennetaan | Huomautukset |
| --- | --- | --- |
| Apple Silicon -Macit (M1, M2, M3 ja MacBook Neo) | macOS:stä, macOS:n rinnalle | Katso [Omarchy Apple Siliconille](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macit | x86 ISO | Korvaa macOS:n. Katso [Intel-Macit](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark -kannettavat | ARM ISO | Katso [alla](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Katso [alla](#nvidia-dgx-spark) |
| Snapdragon-kannettavat | Snapdragon ISO | Katso [alla](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ja näytöt aina 1440p:hen asti |

### NVIDIA RTX Spark -kannettavat

ASUS ProArt P14 ja Dell XPS 16 Creator Edition ovat täysin tuettuja. Asenna ARM ISO:lla, kuten kohdassa [Omarchyn asentaminen](02-getting-started.md).

Päivitä kannettavan laiteohjelmisto ensin: esijulkaisun laiteohjelmistolla NVIDIA GPU ei voi käynnistyä, ja työpöydän piirtää sen sijaan suoritin.

### NVIDIA DGX Spark

DGX Spark pyörittää täyttä Omarchy-työpöytää, joten se voi olla arkitietokoneesi sekä kone [paikallisille malleille](32-ai.md#local-models). Asenna ARM ISO:lla. Valmiustila ja horrostila on poistettu käytöstä tällä koneella, katso [virta, lepo ja horrostila](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-kannettavat

Asenna Snapdragon ISO:lla. Omarchy asentaa mallillesi ääni-, akku- ja grafiikkalaiteohjelmiston, joten se toimii myös koneella, jossa ei ole koskaan ollut Windowsia.

| Kuinka hyvin | Mallit |
| --- | --- |
| Parhaiten tuetut | ASUS Zenbook A14 ja Zenbook A16 |
| Heti perässä | Lenovo Yoga Slim 7x |
| Toimivat myös | ASUS Zenbook 14, Vivobook S 15 ja S 16 sekä ProArt PZ13; Lenovo IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ja Surface Pro 11; HP OmniBook X 14 ja OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Katso lisää sivustolta [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B pyörittää Omarchya ARM ISO:lta, Bluetoothilla ja näytöillä aina 1440p:hen asti.

## Virtuaalikoneet

Virtuaalikone (VM) antaa sinun kokeilla Omarchya jo käyttämäsi käyttöjärjestelmän sisällä ilman, että asennat mitään levyllesi.

| Missä | Miten |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) pyörittää Omarchya virtuaalikoneessa millä tahansa Apple Silicon Macilla, jossa on macOS 15 tai uudempi, eikä mitään tarvitse osioida tai asentaa macOS:n rinnalle |
| VirtualBox | [Voit pyörittää Omarchya myös sen sisällä](https://github.com/omacom/omarchy/discussions/176), mutta suorituskyky ei luultavasti ole kovin hyvä |
| VMware Workstation Windows 11:llä | [Omarchy on saatu asennettua myös sen sisälle](https://github.com/omacom/omarchy/discussions/572) |

Voit myös kokeilla Omarchya oikealla PC:llä asentamatta sitä: paina `Space` asentimen tervetulonäytöllä, kuten on kuvattu kohdassa [Omarchyn asentaminen](02-getting-started.md).

## Yhteisöprojektit

Nämä ovat yhteisön jäsenten tekemiä, eivät Omarchyn itsensä.

### Steam Deck

Steam Deck pyörii Archilla, mikä tarkoittaa, että voit pyörittää Omarchya Steam Deckilläsi. Altynbek Orumbayevilla on [täysi asennusskripti ja selitys siitä, miten se tehdään](https://github.com/aorumbayev/deckarchy). Kuinka siistiä se onkaan!

### NixOS

Omarchy on oikeasti Arch + Hyprland, mutta Henry Sipp on [siirtänyt asetelman ytimen NixOS:lle](https://github.com/henrysipp/omarchy-nix). Joten jos olet nix-pilled, tässä on hyvä lähtökohta. Se saattaa pysyä tai olla pysymättä ajan tasalla uusimpien Omarchy-muutosten kanssa, mutta se on siitä huolimatta aika siistiä!

## Jotain muuta!

Jos yrität saada Omarchyn toimimaan kokoonpanolla, jota ei käsitellä täällä, liity #omarchy-on-other-kanavalle [yhteisön Discordissa](https://discord.gg/tXFUdasqhY).
