# Maquinari compatible i màquines virtuals

En un PC amb un processador Intel o AMD, instal·leu Omarchy amb la ISO x86 tal com es descriu a [Instal·lació d'Omarchy](02-getting-started.md). Aquest capítol cobreix tota la resta: les màquines ARM i els Mac que admet Omarchy, com provar-lo en una màquina virtual i els projectes de la comunitat que el porten encara més lluny.

## Màquines compatibles

| Màquina | Com instal·lar-la | Notes |
| --- | --- | --- |
| Mac amb Apple Silicon (M1, M2, M3 i el MacBook Neo) | Des de macOS, al costat de macOS | Vegeu [Omarchy per a Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac amb Intel | ISO x86 | Substitueix macOS. Vegeu [Mac amb Intel](05-mac-support.md#intel-macs) |
| Portàtils NVIDIA RTX Spark | ISO ARM | Vegeu [més avall](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Vegeu [més avall](#nvidia-dgx-spark) |
| Portàtils Snapdragon | ISO Snapdragon | Vegeu [més avall](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth i pantalles de fins a 1440p |

### NVIDIA RTX Spark laptops

L'ASUS ProArt P14 i el Dell XPS 16 Creator Edition són totalment compatibles. Instal·leu-lo amb la ISO ARM, com a [Instal·lació d'Omarchy](02-getting-started.md).

Actualitzeu primer el microprogramari del portàtil: amb el microprogramari preliminar, la GPU NVIDIA no pot arrencar, i l'escriptori el dibuixa el processador.

### NVIDIA DGX Spark

El DGX Spark executa l'escriptori complet d'Omarchy, de manera que pot ser el vostre ordinador de cada dia, a més d'una màquina per a [models locals](32-ai.md#local-models). Instal·leu-lo amb la ISO ARM. La suspensió i la hibernació estan desactivades en aquesta màquina, vegeu [energia, suspensió i hibernació](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Instal·leu-lo amb la ISO Snapdragon. Omarchy instal·la el microprogramari de so, bateria i gràfics del vostre model, de manera que funciona fins i tot en una màquina que mai no ha tingut Windows instal·lat.

Les opcions insígnia són l'**ASUS Zenbook A14** i el **Zenbook A16**, amb el **Lenovo Yoga Slim 7x** just darrere. Tots els models verificats:

| Generació | Models |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) i Zenbook A16; HP OmniBook Ultra 14 i OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 i Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" i 15") i Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 i S 16, i ProArt PZ13; Dell XPS 13 9345 (inclòs el Googlebook) i Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 i OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" i 15"), Surface Pro 11 i Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" i 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Vegeu [Are We ARM Yet?](https://arewearmyet.com/) per a més informació.

### Raspberry Pi 4

El Raspberry Pi 4 Model B executa Omarchy des de la ISO ARM, amb Bluetooth i pantalles de fins a 1440p.

## Màquines virtuals

Una màquina virtual (VM) us permet provar Omarchy dins del sistema operatiu que ja executeu, sense instal·lar res al vostre disc.

| On | Com |
| --- | --- |
| Mac amb Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) executa Omarchy en una màquina virtual en qualsevol Mac amb Apple Silicon amb macOS 15 o posterior, sense haver de particionar ni instal·lar res al costat de macOS |
| VirtualBox | [També podeu executar Omarchy dins d'això](https://github.com/omacom/omarchy/discussions/176), però el rendiment probablement no serà gaire bo |
| VMware Workstation a Windows 11 | [Omarchy també s'ha configurat dins d'això](https://github.com/omacom/omarchy/discussions/572) |

També podeu provar Omarchy en un PC real sense instal·lar-lo: premeu `Space` a la pantalla de benvinguda de l'instal·lador, tal com es descriu a [Instal·lació d'Omarchy](02-getting-started.md).

## Projectes de la comunitat

Els fan membres de la comunitat, no el mateix Omarchy.

### Steam Deck

La Steam Deck funciona amb Arch, i això vol dir que podeu executar Omarchy a la vostra Steam Deck. Altynbek Orumbayev té [un script d'instal·lació complet i una explicació de com fer-ho](https://github.com/aorumbayev/deckarchy). Que bé, oi!

### NixOS

Omarchy és, en realitat, Arch + Hyprland, però Henry Sipp ha [portat l'essència de la configuració a NixOS](https://github.com/henrysipp/omarchy-nix). Així que si ja us heu deixat seduir per Nix, aquí teniu un bon punt de partida. Potser es mantindrà al dia amb els últims canvis d'Omarchy i potser no, però igualment és força genial!

## Una altra cosa!

Si esteu intentant que Omarchy funcioni en una configuració que no es cobreix aquí, uniu-vos al canal #omarchy-on-other del [Discord de la comunitat](https://discord.gg/tXFUdasqhY).
