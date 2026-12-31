# Hardware compatível e máquinas virtuais

Em um PC com processador Intel ou AMD, você instala o Omarchy com a ISO x86, como descrito em [Instalando o Omarchy](02-getting-started.md). Este capítulo cobre todo o resto: as máquinas ARM e os Macs compatíveis com o Omarchy, como testá-lo em uma máquina virtual e os projetos da comunidade que o levam ainda mais longe.

## Máquinas compatíveis

| Máquina | Como instalar | Observações |
| --- | --- | --- |
| Macs com Apple Silicon (M1, M2, M3 e o MacBook Neo) | A partir do macOS, ao lado do macOS | Consulte [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs com Intel | ISO x86 | Substitui o macOS. Consulte [Macs com Intel](05-mac-support.md#intel-macs) |
| Laptops NVIDIA RTX Spark | ISO ARM | Consulte [abaixo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Consulte [abaixo](#nvidia-dgx-spark) |
| Laptops Snapdragon | ISO Snapdragon | Consulte [abaixo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth e telas de até 1440p |

### Laptops NVIDIA RTX Spark

O ASUS ProArt P14 e o Dell XPS 16 Creator Edition são totalmente compatíveis. Instale com a ISO ARM, como em [Instalando o Omarchy](02-getting-started.md).

Atualize primeiro o firmware do laptop: com o firmware de pré-lançamento, a GPU NVIDIA não consegue iniciar, e a área de trabalho é desenhada pelo processador.

### NVIDIA DGX Spark

O DGX Spark roda a área de trabalho completa do Omarchy, então ele pode ser seu computador de todos os dias, além de uma máquina para [modelos locais](32-ai.md#local-models). Instale com a ISO ARM. A suspensão e a hibernação ficam desativadas nesta máquina; consulte [energia, suspensão e hibernação](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptops Snapdragon

Instale com a ISO Snapdragon. O Omarchy instala o firmware de som, bateria e gráficos do seu modelo, então ele funciona mesmo em uma máquina que nunca teve Windows.

As principais escolhas são o **ASUS Zenbook A14** e o **Zenbook A16**, com o **Lenovo Yoga Slim 7x** logo atrás. Todos os modelos verificados:

| Geração | Modelos |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) e Zenbook A16; HP OmniBook Ultra 14 e OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) e IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" e 15") e Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 e S 16, e ProArt PZ13; Dell XPS 13 9345 (incluindo o Googlebook) e Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 e OmniBook 3 (14-hz0 e 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" e 15"), Surface Pro 11 e Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" e 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Consulte [Are We ARM Yet?](https://arewearmyet.com/) para saber mais.

### Raspberry Pi 4

O Raspberry Pi 4 Model B roda o Omarchy a partir da ISO ARM, com Bluetooth e telas de até 1440p.

## Máquinas virtuais

Uma máquina virtual (VM) permite testar o Omarchy dentro do sistema operacional que você já usa, sem instalar nada no seu disco.

| Onde | Como |
| --- | --- |
| Mac com Apple Silicon | O [Try Omarchy](https://github.com/omacom/try-omarchy) roda o Omarchy em uma máquina virtual em qualquer Mac com Apple Silicon com macOS 15 ou mais recente, sem nada para particionar ou instalar ao lado do macOS |
| VirtualBox | [Você também pode rodar o Omarchy dentro dele](https://github.com/omacom/omarchy/discussions/176), mas o desempenho provavelmente não vai ser ótimo |
| VMware Workstation no Windows 11 | [O Omarchy também já foi configurado dentro dele](https://github.com/omacom/omarchy/discussions/572) |

Você também pode testar o Omarchy em um PC real sem instalá-lo: pressione `Space` na tela de boas-vindas do instalador, como descrito em [Instalando o Omarchy](02-getting-started.md).

## Projetos da comunidade

Eles são feitos por membros da comunidade, não pelo próprio Omarchy.

### Steam Deck

O Steam Deck roda Arch, o que significa que você pode rodar o Omarchy no seu Steam Deck. Altynbek Orumbayev tem [um script de configuração completo e uma explicação de como fazer isso](https://github.com/aorumbayev/deckarchy). Olha que legal!

### NixOS

O Omarchy é, na verdade, Arch + Hyprland, mas Henry Sipp [portou a essência da configuração para o NixOS](https://github.com/henrysipp/omarchy-nix). Então, se você entrou de cabeça no Nix, aqui está um bom ponto de partida. Ele pode ou não se manter atualizado com as mudanças mais recentes do Omarchy, mas é bem legal mesmo assim!

## Outra coisa!

Se você está tentando fazer o Omarchy rodar em uma configuração que não está coberta aqui, entre no canal #omarchy-on-other no [Discord da comunidade](https://discord.gg/tXFUdasqhY).
