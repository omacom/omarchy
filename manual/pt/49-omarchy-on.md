# Omarchy em...

### Macs com Apple Silicon

O Omarchy para Apple Silicon funciona em Macs M1, M2 e M3 e no MacBook Neo, e instala-se ao lado do macOS. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) no capítulo de suporte para Mac.

### Experimente o Omarchy num Mac

O [Try Omarchy](https://github.com/omacom/try-omarchy) executa o Omarchy numa máquina virtual em qualquer Mac com Apple Silicon com macOS 15 ou posterior, sem nada para particionar ou instalar ao lado do macOS.

### Portáteis NVIDIA RTX Spark

O ASUS ProArt P14 e o Dell XPS 16 Creator Edition são totalmente suportados. Instale com a ISO ARM, como em [Introdução](02-getting-started.md). Atualize primeiro o firmware do portátil: com firmware de pré-lançamento, a GPU NVIDIA não consegue arrancar, e o ambiente de trabalho é desenhado pelo processador.

### NVIDIA DGX Spark

O DGX Spark executa o ambiente de trabalho Omarchy completo, por isso pode ser o seu computador do dia a dia, bem como uma máquina para [modelos locais](17-ai.md#local-models). Instale com a ISO ARM.

### Portáteis Snapdragon

Instale com a ISO Snapdragon. O ASUS Zenbook A14 e o Zenbook A16 são os mais bem suportados, com o Lenovo Yoga Slim 7x logo atrás. Estes também funcionam: o ASUS Zenbook 14, o Vivobook S 15 e S 16, e o ProArt PZ13; o Lenovo IdeaPad Slim 5x e o IdeaCentre Mini; o Microsoft Surface Laptop 7, o Surface Laptop 8 e o Surface Pro 11; o HP OmniBook X 14 e o OmniBook 3; o Acer Aspire 16 AI; o Samsung Galaxy Book4 Edge 14; e o Anduril BlueChip. Consulte [Are We ARM Yet?](https://arewearmyet.com/) para mais informações.

O Omarchy instala o firmware de som, bateria e gráficos para o seu modelo, por isso funciona mesmo numa máquina que nunca teve o Windows instalado.

### Raspberry Pi 4

O Raspberry Pi 4 Model B executa o Omarchy a partir da ISO ARM, com Bluetooth e ecrãs até 1440p.

### VirtualBox

O VirtualBox é um programa popular para executar VMs. [Também pode executar o Omarchy dentro dele](https://github.com/omacom/omarchy/discussions/176). Mas o desempenho provavelmente não será grande coisa.

### VMware Workstation no Windows 11

Outro programa popular para executar VMs no Windows. [O Omarchy também já foi configurado dentro dele](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

A Steam Deck funciona com Arch, o que significa que pode executar o Omarchy na sua Steam Deck. Altynbek Orumbayev tem [um script de instalação completo e uma explicação sobre como o fazer](https://github.com/aorumbayev/deckarchy). Que fixe é isso!

### NixOS

O Omarchy é, na verdade, Arch + Hyprland, mas Henry Sipp [portou a essência da configuração para NixOS](https://github.com/henrysipp/omarchy-nix). Por isso, se já entrou no mundo do Nix, aqui está um bom ponto de partida. Pode ou não manter-se atualizado com as alterações mais recentes do Omarchy, mas mesmo assim é bastante fixe!

### Outra coisa qualquer!

Se está a tentar pôr o Omarchy a funcionar numa configuração que não é a predefinida, deve juntar-se ao canal #omarchy-on-other no [Discord da nossa comunidade](https://discord.gg/tXFUdasqhY).
