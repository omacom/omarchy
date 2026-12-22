# Hardware Suportado & Máquinas Virtuais

Num PC com um processador Intel ou AMD, instala o Omarchy com o ISO x86, como descrito em [Instalar o Omarchy](02-getting-started.md). Este capítulo abrange tudo o resto: as máquinas ARM e os Mac que o Omarchy suporta, como experimentá-lo numa máquina virtual e os projetos da comunidade que o levam mais longe.

## Máquinas suportadas

| Máquina | Como instalar | Notas |
| --- | --- | --- |
| Macs com Apple Silicon (M1, M2, M3 e o MacBook Neo) | A partir do macOS, ao lado do macOS | Ver [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs com Intel | ISO x86 | Substitui o macOS. Ver [Macs com Intel](05-mac-support.md#intel-macs) |
| Portáteis NVIDIA RTX Spark | ISO ARM | Ver [abaixo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Ver [abaixo](#nvidia-dgx-spark) |
| Portáteis Snapdragon | ISO Snapdragon | Ver [abaixo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth e ecrãs até 1440p |

### Portáteis NVIDIA RTX Spark

O ASUS ProArt P14 e o Dell XPS 16 Creator Edition são totalmente suportados. Instala com o ISO ARM, como em [Instalar o Omarchy](02-getting-started.md).

Atualiza primeiro o firmware do portátil: com firmware de pré-lançamento, a GPU NVIDIA não consegue arrancar e o ambiente de trabalho é desenhado pelo processador.

### NVIDIA DGX Spark

O DGX Spark corre o ambiente de trabalho Omarchy completo, por isso pode ser o teu computador do dia a dia, bem como uma máquina para [modelos locais](32-ai.md#local-models). Instala com o ISO ARM. A suspensão e a hibernação estão desativadas nesta máquina, ver [energia, suspensão e hibernação](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Portáteis Snapdragon

Instala com o ISO Snapdragon. O Omarchy instala o firmware de som, bateria e gráficos para o teu modelo, por isso funciona mesmo numa máquina que nunca teve Windows.

| Nível de suporte | Modelos |
| --- | --- |
| Melhor suportados | ASUS Zenbook A14 e Zenbook A16 |
| Logo atrás | Lenovo Yoga Slim 7x |
| Também funcionam | ASUS Zenbook 14, Vivobook S 15 e S 16, e ProArt PZ13; Lenovo IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 e Surface Pro 11; HP OmniBook X 14 e OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Ver [Are We ARM Yet?](https://arewearmyet.com/) para mais informações.

### Raspberry Pi 4

O Raspberry Pi 4 Model B corre o Omarchy a partir do ISO ARM, com Bluetooth e ecrãs até 1440p.

## Máquinas virtuais

Uma máquina virtual (VM) permite-te experimentar o Omarchy dentro do sistema operativo que já utilizas, sem instalar nada no teu disco.

| Onde | Como |
| --- | --- |
| Mac com Apple Silicon | O [Try Omarchy](https://github.com/omacom/try-omarchy) corre o Omarchy numa máquina virtual em qualquer Mac com Apple Silicon com macOS 15 ou mais recente, sem nada para particionar nem instalar ao lado do macOS |
| VirtualBox | [Também podes correr o Omarchy dentro disso](https://github.com/omacom/omarchy/discussions/176), mas o desempenho provavelmente não vai ser grande coisa |
| VMware Workstation no Windows 11 | [O Omarchy também já foi configurado dentro disso](https://github.com/omacom/omarchy/discussions/572) |

Também podes experimentar o Omarchy num PC real sem o instalar: prime `Space` no ecrã de boas-vindas do instalador, como descrito em [Instalar o Omarchy](02-getting-started.md).

## Projetos da comunidade

Estes são feitos por membros da comunidade, não pelo próprio Omarchy.

### Steam Deck

A Steam Deck corre Arch, o que significa que podes correr o Omarchy na tua Steam Deck. Altynbek Orumbayev tem [um script de configuração completo e uma explicação de como fazê-lo](https://github.com/aorumbayev/deckarchy). Quão fixe é isto!

### NixOS

O Omarchy é, na realidade, Arch + Hyprland, mas Henry Sipp [portou a essência da configuração para NixOS](https://github.com/henrysipp/omarchy-nix). Por isso, se foste nix-pilled, aqui está um bom ponto de partida. Pode ou não manter-se atualizado com as alterações mais recentes do Omarchy, mas mesmo assim é bastante fixe!

## Outra coisa!

Se estás a tentar pôr o Omarchy a funcionar numa configuração que não está abrangida aqui, entra no canal #omarchy-on-other no [Discord da comunidade](https://discord.gg/tXFUdasqhY).
