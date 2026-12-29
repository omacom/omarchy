# Omarchy em...

### Macs com Apple Silicon

O Omarchy para Apple Silicon roda em Macs M1, M2 e M3 e no MacBook Neo, e é instalado ao lado do macOS. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) no capítulo de suporte a Mac.

### Experimente o Omarchy em um Mac

[Experimente o Omarchy](https://github.com/omacom/try-omarchy) executa o Omarchy em uma máquina virtual em qualquer Mac com Apple Silicon com macOS 15 ou mais recente, sem nada para particionar ou instalar ao lado do macOS.

### Laptops NVIDIA RTX Spark

O ASUS ProArt P14 e o Dell XPS 16 Creator Edition têm suporte completo. Instale com a ISO ARM, como em [Primeiros passos](02-getting-started.md). Atualize primeiro o firmware do laptop: com firmware de pré-lançamento, a GPU NVIDIA não consegue iniciar, e a área de trabalho é desenhada pelo processador.

### NVIDIA DGX Spark

O DGX Spark executa a área de trabalho completa do Omarchy, então pode ser seu computador do dia a dia, além de uma máquina para [modelos locais](17-ai.md#local-models). Instale com a ISO ARM.

### Laptops Snapdragon

Instale com a ISO Snapdragon. O ASUS Zenbook A14 e o Zenbook A16 são os que têm o melhor suporte, com o Lenovo Yoga Slim 7x logo atrás. Estes também funcionam: o ASUS Zenbook 14, o Vivobook S 15 e o S 16, e o ProArt PZ13; o Lenovo IdeaPad Slim 5x e o IdeaCentre Mini; o Microsoft Surface Laptop 7, o Surface Laptop 8 e o Surface Pro 11; o HP OmniBook X 14 e o OmniBook 3; o Acer Aspire 16 AI; o Samsung Galaxy Book4 Edge 14; e o Anduril BlueChip. Consulte [Are We ARM Yet?](https://arewearmyet.com/) para saber mais.

O Omarchy instala o firmware de som, bateria e gráficos do seu modelo, então ele funciona até mesmo em uma máquina que nunca teve o Windows instalado.

### Raspberry Pi 4

O Raspberry Pi 4 Model B executa o Omarchy a partir da ISO ARM, com Bluetooth e telas de até 1440p.

### VirtualBox

O VirtualBox é um executor de VM popular. [Você também pode executar o Omarchy dentro dele](https://github.com/omacom/omarchy/discussions/176). Mas o desempenho provavelmente não será dos melhores.

### VMware Workstation no Windows 11

Outro executor de VM popular para Windows. [O Omarchy também já foi configurado dentro dele](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

O Steam Deck roda Arch, o que significa que você pode executar o Omarchy no seu Steam Deck. Altynbek Orumbayev tem [um script de instalação completo e uma explicação de como fazer isso](https://github.com/aorumbayev/deckarchy). Olha que legal!

### NixOS

O Omarchy é, na verdade, Arch + Hyprland, mas Henry Sipp [portou a essência da configuração para o NixOS](https://github.com/henrysipp/omarchy-nix). Então, se você tomou a pílula do Nix, aqui está um bom ponto de partida. Pode ser que ele se mantenha atualizado com as mudanças mais recentes do Omarchy, pode ser que não, mas é bem legal mesmo assim!

### Outra coisa!

Se você está tentando fazer o Omarchy rodar em uma configuração que não é a padrão, entre no canal #omarchy-on-other no [Discord da nossa comunidade](https://discord.gg/tXFUdasqhY).
