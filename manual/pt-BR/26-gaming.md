# Jogos

O Omarchy não é só para _pRoDUtIvIdAdE_, também é para se divertir, e o que é mais divertido do que jogar? O Omarchy já vem com um conjunto completo de opções de jogos — Steam e RetroArch para jogos nativos e retrô, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas fora do Steam, Moonlight para streaming de PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, além do eterno Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), agora existem dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e você sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) na verdade roda Arch?

Todos os instaladores de jogos ficam em _Install > Gaming_ no menu do Omarchy (`Super + Space`). Se um dia quiser desfazer um deles, use _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic são oferecidos apenas em máquinas x86.

Enquanto um jogo está em foco, o cursor do mouse sai do caminho: ele some depois de alguns segundos parado e volta quando você move o mouse. Útil quando você joga com um controle.

## Steam

Instale o [Steam](https://store.steampowered.com/) selecionando _Install > Gaming > Steam_ no menu do Omarchy (`Super + Space`).

Depois de instalar, você poderá abrir o Steam com `Super + Space`.

Observe que o Steam pode levar de 10 a 20 segundos para iniciar, e não vai mostrar nenhum feedback visual de que está carregando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) selecionando _Install > Gaming > Epic Games_ no menu do Omarchy (`Super + Space`). Esse é o launcher nativo oficial da Epic para Linux, ainda em prévia, e ele configura o Proton sozinho na primeira vez que um jogo do Windows precisa dele. Jogos que dependem de anti-cheat, como Fortnite, ainda não rodam no Linux.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) selecionando _Install > Gaming > RetroArch_ no menu do Omarchy (`Super + Space`). Ele vem com o conjunto completo de cores libretro, então todos os sistemas clássicos estão cobertos.

O RetroArch já vem totalmente pré-configurado com o lindo shader CRT Royale para aquele visual retrô perfeito.

Para começar:

1. Coloque seus arquivos de BIOS em `~/Games/bios` e suas ROMs em `~/Games/roms`.
2. Abra o RetroArch com `Super + Space` e digitando `retro`.
3. Escaneie o diretório `~/Games/roms` e você está pronto para jogar.

Você também pode dar a um jogo favorito sua própria entrada no launcher de aplicativos com _Install > Gaming > RetroArch Game Launcher_, que permite escolher um core e uma ROM e pular direto para o jogo a partir do `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale o web app do Xbox Cloud Gaming selecionando _Install > Gaming > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É "só" um web app para o serviço, mas inicia rápido e roda muito bem em 1080p.

Se você já tem Xbox Game Pass, essa é uma ótima maneira de jogar Fortnite e outros títulos que não dá para rodar nativamente no Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selecionando _Install > Gaming > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra ótima maneira de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft selecionando _Install > Gaming > Minecraft_ no menu do Omarchy (`Super + Space`).

Como no Steam, observe que pode demorar um pouco depois de fazer login ou iniciar para a próxima tela aparecer, e você não vai receber nenhum feedback enquanto espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles do Xbox

Instale o suporte a controles Xbox Bluetooth selecionando _Install > Gaming > Xbox Controllers_ no menu do Omarchy (`Super + Space`). Emparelhe os controles via Bluetooth (`Super + Ctrl + B`) e eles vão funcionar em todos os seus jogos. Você não precisa disso se for só ligar seu controle com um cabo USB-C.

## Moonlight (streaming de jogos de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) selecionando _Install > Gaming > Moonlight_ no menu do Omarchy (`Super + Space`), e você pode transmitir jogos de um PC com Windows rodando [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se tanto a sua máquina com Omarchy quanto o PC remoto de jogos estiverem conectados por cabo, a experiência é indistinguível de jogar localmente. Aumente a resolução para a nativa, defina a atualização para 120Hz e coloque a taxa de bits no máximo — essa é a melhor maneira de jogar shooters competitivos como Fortnite no Linux.

Você também pode transformar uma máquina com Omarchy no host executando `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para a sua LAN e o Tailscale.

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) selecionando _Install > Gaming > Battle.net_ no menu do Omarchy (`Super + Space`). Isso oferece títulos como Diablo, Starcraft e World of Warcraft como uma instalação independente rodando sob o GE-Proton — sem precisar de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instale o [Lutris](https://lutris.net/) selecionando _Install > Gaming > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a maneira de jogar jogos do Windows de lojas como EA e Ubisoft Connect que não têm seu próprio instalador acima.

A instalação é meio precária e parece que nada está acontecendo às vezes — só tenha paciência, ele está trabalhando em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) selecionando _Install > Gaming > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um launcher de código aberto para jogos do GOG e do Amazon Prime Gaming, e também pode rodar a sua biblioteca da Epic Games.

Como o Lutris, ele pode parecer lento e precário ao instalar jogos. Dê um tempo a ele.
