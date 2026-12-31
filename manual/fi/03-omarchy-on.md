# Tuetut laitteet ja virtuaalikoneet

Intel- tai AMD-suorittimella varustetulle PC:lle Omarchy asennetaan x86 ISO:lla, kuten kohdassa [Omarchyn asentaminen](02-getting-started.md) kuvataan. Tämä luku kattaa kaiken muun: ARM-koneet ja Macit, joita Omarchy tukee, miten sitä kokeillaan virtuaalikoneessa, ja yhteisön projektit, jotka vievät sitä pidemmälle.

## Tuetut koneet

| Kone | Asennustapa | Huomautukset |
| --- | --- | --- |
| Apple Silicon Macit (M1, M2, M3 ja MacBook Neo) | macOS:sta, macOS:n rinnalle | Katso [Omarchy Apple Siliconille](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macit | x86 ISO | Korvaa macOS:n. Katso [Intel Macit](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark -kannettavat | ARM ISO | Katso [alla](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Katso [alla](#nvidia-dgx-spark) |
| Snapdragon-kannettavat | Snapdragon ISO | Katso [alla](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ja näytöt 1440p-tarkkuuteen asti |

### NVIDIA RTX Spark -kannettavat

ASUS ProArt P14 ja Dell XPS 16 Creator Edition ovat täysin tuettuja. Asenna ARM ISO:lla, kuten kohdassa [Omarchyn asentaminen](02-getting-started.md).

Päivitä kannettavan laiteohjelmisto ensin: esijulkaisulaiteohjelmistolla NVIDIA GPU ei käynnisty, ja työpöydän piirtää sen sijaan suoritin.

### NVIDIA DGX Spark

DGX Spark ajaa koko Omarchy-työpöytää, joten se voi olla arkitietokoneesi sekä kone [paikallisille malleille](32-ai.md#local-models). Asenna ARM ISO:lla. Keskeytystila ja horrostila on poistettu käytöstä tällä koneella, katso [virta, lepotila ja horrostila](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-kannettavat

Asenna Snapdragon ISO:lla. Omarchy asentaa mallisi ääni-, akku- ja grafiikkalaiteohjelmistot, joten se toimii myös koneella, jossa ei ole koskaan ollut Windowsia.

Parhaat valinnat ovat **ASUS Zenbook A14** ja **Zenbook A16**, ja **Lenovo Yoga Slim 7x** tulee aivan niiden perässä. Kaikki vahvistetut mallit:

| Sukupolvi | Mallit |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ja Zenbook A16; HP OmniBook Ultra 14 ja OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ja IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ja 15") ja Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ja S 16 sekä ProArt PZ13; Dell XPS 13 9345 (mukaan lukien Googlebook) ja Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ja OmniBook 3 (14-hz0 ja 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ja 15"), Surface Pro 11 ja Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ja 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Lue lisää osoitteesta [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B ajaa Omarchya ARM ISO:lla, Bluetoothilla ja näytöillä 1440p-tarkkuuteen asti.

## Virtuaalikoneet

Virtuaalikone (VM) antaa sinun kokeilla Omarchya jo käyttämäsi käyttöjärjestelmän sisällä asentamatta mitään levyllesi.

| Missä | Miten |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) ajaa Omarchya virtuaalikoneessa jokaisella Apple Silicon Macilla, jossa on macOS 15 tai uudempi, ilman että mitään tarvitsee osioida tai asentaa macOS:n rinnalle |
| VirtualBox | [Omarchyn voi ajaa myös sen sisällä](https://github.com/omacom/omarchy/discussions/176), mutta suorituskyky ei luultavasti ole häävi |
| VMware Workstation Windows 11:llä | [Omarchy on saatu toimimaan myös sen sisällä](https://github.com/omacom/omarchy/discussions/572) |

Voit kokeilla Omarchya myös oikealla PC:llä asentamatta sitä: paina `Space` asentimen tervetulonäytössä, kuten kohdassa [Omarchyn asentaminen](02-getting-started.md) kuvataan.

## Yhteisön projektit

Nämä ovat yhteisön jäsenten tekemiä, eivät Omarchyn itsensä tekemiä.

### Steam Deck

Steam Deck toimii Archilla, mikä tarkoittaa, että voit ajaa Omarchya Steam Deckilläsi. Altynbek Orumbayevilla on [koko asennusskripti ja selitys, miten se tehdään](https://github.com/aorumbayev/deckarchy). Kuinka siistiä se onkaan!

### NixOS

Omarchy on oikeasti Arch + Hyprland, mutta Henry Sipp on [siirtänyt kokoonpanon ytimen NixOS:lle](https://github.com/henrysipp/omarchy-nix). Joten jos olet nix-pilled, tässä on hyvä lähtökohta. Se saattaa pysyä tai olla pysymättä ajan tasalla uusimpien Omarchy-muutosten kanssa, mutta se on silti aika siisti!

## Jotain muuta!

Jos yrität saada Omarchyn toimimaan kokoonpanolla, jota ei käsitellä täällä, liity #omarchy-on-other-kanavalle [yhteisön Discordissa](https://discord.gg/tXFUdasqhY).
