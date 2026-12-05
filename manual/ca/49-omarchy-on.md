# Omarchy a...

### Macs amb Apple Silicon

Omarchy per a Apple Silicon funciona en Macs M1, M2 i M3 i en el MacBook Neo, i s'instal·la al costat de macOS. Vegeu [Omarchy per a Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) al capítol de suport per a Mac.

### Proveu Omarchy en un Mac

[Proveu Omarchy](https://github.com/omacom/try-omarchy) executa Omarchy en una màquina virtual en qualsevol Mac amb Apple Silicon amb macOS 15 o posterior, sense haver de fer particions ni instal·lar res al costat de macOS.

### Portàtils NVIDIA RTX Spark

L'ASUS ProArt P14 i el Dell XPS 16 Creator Edition són totalment compatibles. Instal·leu-lo amb la ISO ARM, com a [Primers passos](02-getting-started.md). Actualitzeu primer el microprogramari del portàtil: amb el microprogramari preliminar, la GPU NVIDIA no pot arrencar i l'escriptori el dibuixa el processador.

### NVIDIA DGX Spark

El DGX Spark executa l'escriptori complet d'Omarchy, de manera que pot ser el vostre ordinador de cada dia a més d'una màquina per a [models locals](17-ai.md#local-models). Instal·leu-lo amb la ISO ARM.

### Portàtils Snapdragon

Instal·leu-lo amb la ISO Snapdragon. L'ASUS Zenbook A14 i el Zenbook A16 són els que tenen millor suport, amb el Lenovo Yoga Slim 7x just al darrere. Aquests també funcionen: l'ASUS Zenbook 14, el Vivobook S 15 i l'S 16, i el ProArt PZ13; el Lenovo IdeaPad Slim 5x i l'IdeaCentre Mini; el Microsoft Surface Laptop 7, el Surface Laptop 8 i el Surface Pro 11; l'HP OmniBook X 14 i l'OmniBook 3; l'Acer Aspire 16 AI; el Samsung Galaxy Book4 Edge 14; i l'Anduril BlueChip. Vegeu [Are We ARM Yet?](https://arewearmyet.com/) per a més informació.

Omarchy instal·la el microprogramari de so, de bateria i de gràfics per al vostre model, de manera que funciona fins i tot en una màquina que mai no ha tingut Windows.

### Raspberry Pi 4

El Raspberry Pi 4 Model B executa Omarchy des de la ISO ARM, amb Bluetooth i pantalles de fins a 1440p.

### VirtualBox

VirtualBox és un executor de VM popular. [També podeu executar Omarchy a dins](https://github.com/omacom/omarchy/discussions/176). Però el rendiment probablement no serà gaire bo.

### VMware Workstation a Windows 11

Un altre executor de VM popular per a Windows. [Omarchy també s'ha configurat a dins d'aquest](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

La Steam Deck funciona amb Arch, cosa que vol dir que podeu executar Omarchy a la vostra Steam Deck. Altynbek Orumbayev té [un script de configuració complet i una explicació de com fer-ho](https://github.com/aorumbayev/deckarchy). Que bé, oi!

### NixOS

Omarchy és realment Arch + Hyprland, però Henry Sipp ha [portat l'essència de la configuració a NixOS](https://github.com/henrysipp/omarchy-nix). Així que si ja heu caigut a Nix, aquest és un bon punt de partida. Pot ser que es mantingui actualitzat amb els últims canvis d'Omarchy o pot ser que no, però tot i així és molt guai!

### Una altra cosa!

Si esteu intentant que Omarchy funcioni en una configuració que no és la per defecte, hauríeu d'unir-vos al canal #omarchy-on-other del [Discord de la nostra comunitat](https://discord.gg/tXFUdasqhY).
