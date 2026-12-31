# Hardware Suportado e Máquinas Virtuais

Num PC com um processador Intel ou AMD, instalas o Omarchy com o ISO x86, como descrito em [Instalar o Omarchy](02-getting-started.md). Este capítulo abrange tudo o resto: as máquinas ARM e os Macs que o Omarchy suporta, como experimentá-lo numa máquina virtual e os projetos da comunidade que o levam mais longe.

## Máquinas suportadas

| Máquina | Como instalar | Notas |
| --- | --- | --- |
| Macs com Apple Silicon (M1, M2, M3 e o MacBook Neo) | A partir do macOS, ao lado do macOS | Ver [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs com Intel | ISO x86 | Substitui o macOS. Ver [Macs com Intel](05-mac-support.md#intel-macs) |
| Portáteis NVIDIA RTX Spark | ISO ARM | Ver [abaixo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Ver [abaixo](#nvidia-dgx-spark) |
| Portáteis Snapdragon | ISO Snapdragon | Ver [abaixo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth e ecrãs até 1440p |

### NVIDIA RTX Spark laptops

O ASUS ProArt P14 e o Dell XPS 16 Creator Edition são totalmente suportados. Instala com o ISO ARM, como em [Instalar o Omarchy](02-getting-started.md).

Atualiza primeiro o firmware do portátil: com firmware de pré-lançamento, a GPU NVIDIA não consegue arrancar, e o ambiente de trabalho é desenhado pelo processador.

### NVIDIA DGX Spark

O DGX Spark executa o ambiente de trabalho Omarchy completo, por isso pode ser o teu computador do dia a dia, bem como uma máquina para [modelos locais](32-ai.md#local-models). Instala com o ISO ARM. A suspensão e a hibernação estão desativadas nesta máquina, ver [energia, suspensão e hibernação](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Instala com o ISO Snapdragon. O Omarchy instala o firmware de som, bateria e gráficos para o teu modelo, por isso funciona mesmo numa máquina que nunca teve o Windows instalado.

As escolhas de topo são o **ASUS Zenbook A14** e o **Zenbook A16**, com o **Lenovo Yoga Slim 7x** logo atrás. Todos os modelos verificados:

| Geração | Modelos |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) e Zenbook A16; HP OmniBook Ultra 14 e OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) e IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" e 15") e Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 e S 16, e ProArt PZ13; Dell XPS 13 9345 (incluindo Googlebook) e Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 e OmniBook 3 (14-hz0 e 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" e 15"), Surface Pro 11 e Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" e 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Ver [Are We ARM Yet?](https://arewearmyet.com/) para saberes mais.

### Raspberry Pi 4

O Raspberry Pi 4 Model B executa o Omarchy a partir do ISO ARM, com Bluetooth e ecrãs até 1440p.

## Máquinas virtuais

Uma máquina virtual (VM) permite-te experimentar o Omarchy dentro do sistema operativo que já utilizas, sem instalares nada no disco.

| Onde | Como |
| --- | --- |
| Mac com Apple Silicon | O [Try Omarchy](https://github.com/omacom/try-omarchy) executa o Omarchy numa máquina virtual em qualquer Mac com Apple Silicon com macOS 15 ou mais recente, sem nada para particionar nem instalar ao lado do macOS |
| VirtualBox | [Também podes executar o Omarchy dentro disso](https://github.com/omacom/omarchy/discussions/176), mas o desempenho provavelmente não será grande coisa |
| VMware Workstation no Windows 11 | [O Omarchy também já foi configurado dentro disso](https://github.com/omacom/omarchy/discussions/572) |

Também podes experimentar o Omarchy num PC real sem o instalares: prime `Space` no ecrã de boas-vindas do instalador, como descrito em [Instalar o Omarchy](02-getting-started.md).

## Projetos da comunidade

Estes são feitos por membros da comunidade, não pelo próprio Omarchy.

### Steam Deck

A Steam Deck corre Arch, o que significa que podes executar o Omarchy na tua Steam Deck. O Altynbek Orumbayev tem [um script de configuração completo e uma explicação de como o fazer](https://github.com/aorumbayev/deckarchy). Que fixe!

### NixOS

O Omarchy é, na verdade, Arch + Hyprland, mas o Henry Sipp [portou a essência da configuração para NixOS](https://github.com/henrysipp/omarchy-nix). Por isso, se já foste nix-pilled, aqui tens um bom ponto de partida. Pode ou não manter-se atualizado com as alterações mais recentes do Omarchy, mas, mesmo assim, é bem fixe!

## Outra coisa qualquer!

Se estás a tentar pôr o Omarchy a funcionar numa configuração que não está abrangida aqui, entra no canal #omarchy-on-other no [Discord da comunidade](https://discord.gg/tXFUdasqhY).
