# Maquinari compatible i màquines virtuals

En un PC amb un processador Intel o AMD, instal·leu Omarchy amb la ISO x86 tal com es descriu a [Instal·lació d'Omarchy](02-getting-started.md). Aquest capítol cobreix tota la resta: les màquines ARM i els Mac compatibles amb Omarchy, com provar-lo en una màquina virtual i els projectes de la comunitat que el porten més enllà.

## Màquines compatibles

| Màquina | Com s'instal·la | Notes |
| --- | --- | --- |
| Macs amb Apple Silicon (M1, M2, M3 i el MacBook Neo) | Des de macOS, al costat de macOS | Vegeu [Omarchy per a Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs amb Intel | ISO x86 | Substitueix macOS. Vegeu [Macs amb Intel](05-mac-support.md#intel-macs) |
| Portàtils NVIDIA RTX Spark | ISO ARM | Vegeu [més avall](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Vegeu [més avall](#nvidia-dgx-spark) |
| Portàtils Snapdragon | ISO Snapdragon | Vegeu [més avall](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth i pantalles de fins a 1440p |

### Portàtils NVIDIA RTX Spark

L'ASUS ProArt P14 i el Dell XPS 16 Creator Edition són totalment compatibles. Instal·leu-lo amb la ISO ARM, com a [Instal·lació d'Omarchy](02-getting-started.md).

Actualitzeu primer el microprogramari del portàtil: amb el microprogramari preliminar, la GPU NVIDIA no pot arrencar i l'escriptori el dibuixa el processador.

### NVIDIA DGX Spark

El DGX Spark executa l'escriptori complet d'Omarchy, de manera que pot ser el vostre ordinador de cada dia i també una màquina per als [models locals](32-ai.md#local-models). Instal·leu-lo amb la ISO ARM. La suspensió i la hibernació estan desactivades en aquesta màquina; vegeu [energia, suspensió i hibernació](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Portàtils Snapdragon

Instal·leu-lo amb la ISO Snapdragon. Omarchy instal·la el microprogramari de so, bateria i gràfics per al vostre model, de manera que funciona fins i tot en una màquina que mai no ha tingut Windows.

| Quin grau de compatibilitat | Models |
| --- | --- |
| Amb millor suport | ASUS Zenbook A14 i Zenbook A16 |
| Just al darrere | Lenovo Yoga Slim 7x |
| També funcionen | ASUS Zenbook 14, Vivobook S 15 i S 16, i ProArt PZ13; Lenovo IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 i Surface Pro 11; HP OmniBook X 14 i OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Vegeu [Are We ARM Yet?](https://arewearmyet.com/) per a més informació.

### Raspberry Pi 4

El Raspberry Pi 4 Model B executa Omarchy des de la ISO ARM, amb Bluetooth i pantalles de fins a 1440p.

## Màquines virtuals

Una màquina virtual (VM) us permet provar Omarchy dins del sistema operatiu que ja feu servir, sense instal·lar res al disc.

| On | Com |
| --- | --- |
| Mac amb Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) executa Omarchy en una màquina virtual en qualsevol Mac amb Apple Silicon amb macOS 15 o posterior, sense haver de fer particions ni instal·lar res al costat de macOS |
| VirtualBox | [També podeu executar Omarchy dins d'això](https://github.com/omacom/omarchy/discussions/176), però probablement el rendiment no serà gaire bo |
| VMware Workstation a Windows 11 | [Omarchy també s'ha configurat dins d'això](https://github.com/omacom/omarchy/discussions/572) |

També podeu provar Omarchy en un PC real sense instal·lar-lo: premeu `Space` a la pantalla de benvinguda de l'instal·lador, tal com es descriu a [Instal·lació d'Omarchy](02-getting-started.md).

## Projectes de la comunitat

Aquests els fan membres de la comunitat, no el mateix Omarchy.

### Steam Deck

La Steam Deck funciona amb Arch, cosa que significa que podeu executar Omarchy a la vostra Steam Deck. Altynbek Orumbayev té [un script de configuració complet i una explicació de com fer-ho](https://github.com/aorumbayev/deckarchy). Que guai, oi!

### NixOS

Omarchy és en realitat Arch + Hyprland, però Henry Sipp ha [portat l'essència de la configuració a NixOS](https://github.com/henrysipp/omarchy-nix). Així que, si esteu «nix-pilled», aquí teniu un bon punt de partida. Pot ser que es mantingui actualitzat amb els canvis més recents d'Omarchy o pot ser que no, però és bastant guai igualment!

## Una altra cosa!

Si intenteu fer funcionar Omarchy en una configuració que no es cobreix aquí, uniu-vos al canal #omarchy-on-other del [Discord de la comunitat](https://discord.gg/tXFUdasqhY).
