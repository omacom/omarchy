# Hardware Suportado e Máquinas Virtuais

Em um PC com processador Intel ou AMD, você instala o Omarchy com a ISO x86, como descrito em [Instalando o Omarchy](02-getting-started.md). Este capítulo cobre todo o resto: as máquinas ARM e os Macs que o Omarchy suporta, como experimentá-lo em uma máquina virtual e os projetos da comunidade que vão além.

## Máquinas suportadas

| Máquina | Como instalar | Observações |
| --- | --- | --- |
| Macs com Apple Silicon (M1, M2, M3 e o MacBook Neo) | A partir do macOS, ao lado do macOS | Veja [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs Intel | ISO x86 | Substitui o macOS. Veja [Macs Intel](05-mac-support.md#intel-macs) |
| Laptops NVIDIA RTX Spark | ISO ARM | Veja [abaixo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Veja [abaixo](#nvidia-dgx-spark) |
| Laptops Snapdragon | ISO Snapdragon | Veja [abaixo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth e telas de até 1440p |

### Laptops NVIDIA RTX Spark

O ASUS ProArt P14 e o Dell XPS 16 Creator Edition são totalmente suportados. Instale com a ISO ARM, como em [Instalando o Omarchy](02-getting-started.md).

Atualize o firmware do laptop primeiro: no firmware de pré-lançamento, a GPU NVIDIA não consegue iniciar, e a área de trabalho é desenhada pelo processador.

### NVIDIA DGX Spark

O DGX Spark executa a área de trabalho completa do Omarchy, então pode ser seu computador do dia a dia, além de uma máquina para [modelos locais](32-ai.md#local-models). Instale com a ISO ARM. A suspensão e a hibernação estão desativadas nesta máquina, veja [energia, suspensão e hibernação](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptops Snapdragon

Instale com a ISO Snapdragon. O Omarchy instala o firmware de som, bateria e gráficos para o seu modelo, então funciona mesmo em uma máquina que nunca teve Windows.

| Quão bem | Modelos |
| --- | --- |
| Melhor suporte | ASUS Zenbook A14 e Zenbook A16 |
| Logo atrás | Lenovo Yoga Slim 7x |
| Também funcionam | ASUS Zenbook 14, Vivobook S 15 e S 16, e ProArt PZ13; Lenovo IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 e Surface Pro 11; HP OmniBook X 14 e OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Veja [Are We ARM Yet?](https://arewearmyet.com/) para saber mais.

### Raspberry Pi 4

O Raspberry Pi 4 Model B executa o Omarchy a partir da ISO ARM, com Bluetooth e telas de até 1440p.

## Máquinas virtuais

Uma máquina virtual (VM) permite experimentar o Omarchy dentro do sistema operacional que você já usa, sem instalar nada no seu disco.

| Onde | Como |
| --- | --- |
| Mac com Apple Silicon | O [Try Omarchy](https://github.com/omacom/try-omarchy) executa o Omarchy em uma máquina virtual em qualquer Mac com Apple Silicon com macOS 15 ou mais recente, sem nada para particionar ou instalar ao lado do macOS |
| VirtualBox | [Você também pode executar o Omarchy dentro dele](https://github.com/omacom/omarchy/discussions/176), mas o desempenho provavelmente não será ótimo |
| VMware Workstation no Windows 11 | [O Omarchy também já foi configurado dentro dele](https://github.com/omacom/omarchy/discussions/572) |

Você também pode experimentar o Omarchy em um PC real sem instalá-lo: pressione `Space` na tela de boas-vindas do instalador, como descrito em [Instalando o Omarchy](02-getting-started.md).

## Projetos da comunidade

Eles são feitos por membros da comunidade, não pelo próprio Omarchy.

### Steam Deck

O Steam Deck roda Arch, o que significa que você pode executar o Omarchy no seu Steam Deck. Altynbek Orumbayev tem [um script de configuração completo e uma explicação de como fazer isso](https://github.com/aorumbayev/deckarchy). Que legal é isso!

### NixOS

O Omarchy é, na verdade, Arch + Hyprland, mas Henry Sipp [portou a essência da configuração para o NixOS](https://github.com/henrysipp/omarchy-nix). Então, se você entrou na onda do Nix, aqui está um bom ponto de partida. Pode ser que ele se mantenha atualizado com as mudanças mais recentes do Omarchy, ou não, mas é bem legal mesmo assim!

## Outra coisa!

Se você está tentando fazer o Omarchy funcionar em uma configuração que não é coberta aqui, entre no canal #omarchy-on-other no [Discord da comunidade](https://discord.gg/tXFUdasqhY).
