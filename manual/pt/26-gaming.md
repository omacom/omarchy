# Jogos

O Omarchy não serve só para _pRoDuTiViDaDe_, também serve para nos divertirmos, e há lá coisa mais divertida do que jogar? O Omarchy traz um conjunto completo de opções para jogar — Steam e RetroArch para jogar jogos nativos e retro, o Epic Games Launcher, o Battle.net, o Lutris e o Heroic para lojas fora do Steam, o Moonlight para streaming a partir de um PC, o Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, e ainda o intemporal Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), existem agora dezenas de milhares de jogos modernos jogáveis em Linux. Ah, e sabias que a [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch!

Todos os instaladores de jogos estão em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se algum dia quiseres anular um deles, usa _Remover > Jogos_. O Epic Games, o Minecraft, o NVIDIA GeForce NOW, o Battle.net, o Lutris e o Heroic só são disponibilizados em máquinas x86.

Enquanto um jogo estiver em foco, o cursor do rato sai do caminho: esconde-se após alguns segundos parado e volta a aparecer quando moves o rato. Dá jeito quando jogas com um comando.

## Steam

Instala o [Steam](https://store.steampowered.com/) ao selecionares _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de o instalares, poderás iniciar o Steam com `Super + Space`.

Tem em atenção que o Steam pode demorar 10-20 segundos a arrancar e não vai mostrar qualquer indicação visual de que está a carregar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala o [Epic Games Launcher](https://launcher.epicgames.com/) ao selecionares _Instalar > Jogos > Epic Games_ no menu do Omarchy (`Super + Space`). É o launcher nativo da Epic para Linux, ainda em fase preliminar, e configura o Proton sozinho na primeira vez que um jogo do Windows dele precisa. Jogos que dependem de anti-cheat, como o Fortnite, ainda não correm em Linux.

## RetroArch

Instala o [RetroArch](https://www.retroarch.com/) ao selecionares _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Vem com o conjunto completo de núcleos libretro, por isso todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o bonito shader CRT Royale para aquele visual retro perfeito.

Para começares:

1. Coloca os teus ficheiros BIOS em `~/Games/bios` e as tuas ROMs em `~/Games/roms`.
2. Inicia o RetroArch com `Super + Space` e a escrever `retro`.
3. Analisa a pasta `~/Games/roms` e estás pronto para jogar.

Também podes dar a um jogo favorito uma entrada própria no lançador de aplicações com _Instalar > Jogos > RetroArch Game Launcher_, que te permite escolher um núcleo e uma ROM e saltar diretamente para o jogo a partir do `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala a aplicação web Xbox Cloud Gaming ao selecionares _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É "apenas" uma aplicação web para o serviço, mas arranca depressa e corre muito bem a 1080p.

Se já tiveres Xbox Game Pass, esta é uma forma sólida de jogares Fortnite e outros títulos que não consegues correr nativamente em Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ao selecionares _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra excelente forma de jogar títulos que não estão disponíveis nativamente em Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala o Minecraft ao selecionares _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Tal como o Steam, tem em atenção que pode demorar algum tempo, depois de iniciares sessão ou de arrancares, até aparecer o ecrã seguinte, e não vais receber qualquer indicação enquanto esperas.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandos Xbox

Instala o suporte para comandos Xbox por Bluetooth ao selecionares _Instalar > Jogos > Comandos Xbox_ no menu do Omarchy (`Super + Space`). Emparelha os comandos por Bluetooth (`Super + Ctrl + B`) e eles funcionarão em todos os teus jogos. Não precisas disto se estiveres apenas a ligar o comando por cabo com um cabo USB-C.

## Moonlight (Streaming de jogos a partir de um PC)

Instala o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) ao selecionares _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`), e poderás transmitir jogos de um PC com Windows a correr [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se tanto a tua máquina Omarchy como o PC de jogos remoto estiverem ligados por cabo, a experiência é indistinguível de jogar localmente. Aumenta a resolução até à nativa, define a frequência de atualização para 120Hz e coloca o bitrate no máximo — esta é a melhor forma de jogar shooters competitivos como o Fortnite em Linux.

Também podes transformar uma máquina Omarchy no anfitrião ao executares `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para a tua LAN e para o Tailscale.

## Battle.net

Instala o [Battle.net](https://eu.shop.battle.net/en-us) ao selecionares _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isto dá-te títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a correr sob GE-Proton — sem precisares de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instala o [Lutris](https://lutris.net/) ao selecionares _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos do Windows de lojas como a EA e a Ubisoft Connect que não têm instalador próprio acima.

A instalação é um bocado tosca e, por vezes, parece que não está a acontecer nada — tem paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instala o [Heroic Launcher](https://heroicgameslauncher.com/) ao selecionares _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um lançador de código aberto para jogos do GOG e do Amazon Prime Gaming, e também consegue correr a tua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e tosco enquanto está a instalar jogos. Dá-lhe tempo.
