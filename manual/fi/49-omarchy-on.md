# Omarchy laitteessa...

### Apple Silicon -Macit

Omarchy for Apple Silicon toimii M1-, M2- ja M3-Maceilla ja MacBook Neolla, ja se asennetaan macOS:n rinnalle. Katso [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) Mac-tukea käsittelevästä luvusta.

### Kokeile Omarchya Macilla

[Kokeile Omarchya](https://github.com/omacom/try-omarchy) ajaa Omarchya virtuaalikoneessa millä tahansa Apple Silicon -Macilla, jossa on macOS 15 tai uudempi, ilman että mitään tarvitsee osioida tai asentaa macOS:n rinnalle.

### NVIDIA RTX Spark -kannettavat

ASUS ProArt P14 ja Dell XPS 16 Creator Edition ovat täysin tuettuja. Asenna ARM ISO:lla, kuten kohdassa [Aloittaminen](02-getting-started.md). Päivitä kannettavan firmware ensin: esijulkaisu-firmwarella NVIDIA GPU ei pysty käynnistymään, ja työpöytä piirretään sen sijaan prosessorilla.

### NVIDIA DGX Spark

DGX Spark ajaa koko Omarchy-työpöytää, joten se voi olla arkinen tietokoneesi sekä boksi [paikallisille malleille](17-ai.md#local-models). Asenna ARM ISO:lla.

### Snapdragon-kannettavat

Asenna Snapdragon ISO:lla. ASUS Zenbook A14 ja Zenbook A16 ovat parhaiten tuettuja, ja Lenovo Yoga Slim 7x tulee heti perässä. Nämäkin toimivat: ASUS Zenbook 14, Vivobook S 15 ja S 16 sekä ProArt PZ13; Lenovo IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ja Surface Pro 11; HP OmniBook X 14 ja OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; ja Anduril BlueChip. Katso lisää sivustolta [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy asentaa mallisi ääni-, akku- ja grafiikka-firmwaren, joten se toimii myös koneessa, jossa ei ole koskaan ollut Windowsia.

### Raspberry Pi 4

Raspberry Pi 4 Model B ajaa Omarchya ARM ISO:lta, Bluetoothilla ja näytöillä aina 1440p:hen asti.

### VirtualBox

VirtualBox on suosittu VM-ohjelma. [Voit ajaa Omarchya myös sen sisällä](https://github.com/omacom/omarchy/discussions/176). Mutta suorituskyky ei todennäköisesti ole kovin hyvä.

### VMware Workstation Windows 11:ssä

Toinen suosittu VM-ohjelma Windowsille. [Omarchy on saatu asennettua myös sen sisälle](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck toimii Archilla, mikä tarkoittaa, että voit ajaa Omarchya Steam Deckilläsi. Altynbek Orumbayevilla on [koko asennusskripti ja selitys sen tekemiseen](https://github.com/aorumbayev/deckarchy). Kuinka siistiä se onkaan!

### NixOS

Omarchy on oikeasti Arch + Hyprland, mutta Henry Sipp on [siirtänyt kokoonpanon ytimen NixOS:lle](https://github.com/henrysipp/omarchy-nix). Joten jos olet ottanut nix-pillerin, tässä on hyvä lähtökohta. Se saattaa pysyä tai olla pysymättä ajan tasalla Omarchyn uusimpien muutosten kanssa, mutta se on silti aika siistiä!

### Jotain muuta!

Jos yrität saada Omarchyn toimimaan kokoonpanolla, joka ei ole oletus, sinun kannattaa liittyä #omarchy-on-other-kanavalle [yhteisömme Discordissa](https://discord.gg/tXFUdasqhY).
