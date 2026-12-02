# Jogos

O Omarchy não é só para a _pRoDutIViDaDe_, também é para nos divertirmos, e o que é mais divertido do que jogar? O Omarchy vem com um conjunto completo de opções de gaming — Steam e RetroArch para jogar nativamente e em modo retro, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas que não são da Steam, Moonlight para streaming a partir de um PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a cloud, mais o intemporal Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), existem agora dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e sabia que a [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch!

Todos os instaladores de jogos estão em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se alguma vez quiser anular um deles, use _Remover > Jogos_. O Epic Games Launcher, o Minecraft, o NVIDIA GeForce NOW, o Battle.net, o Lutris e o Heroic são disponibilizados apenas em máquinas x86.

## Steam

Instale a [Steam](https://store.steampowered.com/) selecionando _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de a instalar, poderá iniciar a Steam com `Super + Space`.

Tenha em atenção que a Steam pode demorar 10-20 segundos a arrancar, e não vai dar qualquer indicação visual de que está a carregar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) selecionando _Instalar > Jogos > Epic Games Launcher_ no menu do Omarchy (`Super + Space`). É o launcher nativo para Linux da própria Epic, ainda em pré-visualização, e configura o Proton sozinho na primeira vez que um jogo do Windows precisa dele. Jogos que dependem de anti-cheat, como o Fortnite, ainda não funcionam no Linux.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) selecionando _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Vem com o conjunto completo de cores libretro, por isso todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o belíssimo shader CRT Royale para aquele visual retro perfeito.

Para começar:

1. Coloque os seus ficheiros de BIOS em `~/Games/bios` e as suas ROMs em `~/Games/roms`.
2. Inicie o RetroArch com `Super + Space` e escrevendo `retro`.
3. Analise a pasta `~/Games/roms` e está pronto para jogar.

Também pode dar a um jogo favorito a sua própria entrada no launcher de aplicações com _Instalar > Jogos > RetroArch Game Launcher_, que lhe permite escolher um core e uma ROM, e saltar diretamente para o jogo a partir de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale a aplicação web Xbox Cloud Gaming selecionando _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É "apenas" uma aplicação web para o serviço, mas arranca depressa e funciona muito bem a 1080p.

Se já tiver Xbox Game Pass, esta é uma forma sólida de jogar Fortnite e outros títulos que não consegue correr nativamente no Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selecionando _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra excelente forma de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft selecionando _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Tal como a Steam, tenha em atenção que pode demorar algum tempo, depois de iniciar sessão ou de arrancar, até aparecer o ecrã seguinte, e não vai receber qualquer indicação enquanto está à espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandos Xbox

Instale o suporte para comandos Xbox por Bluetooth selecionando _Instalar > Jogos > Xbox Controllers_ no menu do Omarchy (`Super + Space`). Emparelhe os comandos por Bluetooth (`Super + Ctrl + B`) e eles vão funcionar em todos os seus jogos. Não precisa disto se estiver apenas a ligar o comando com um cabo USB-C.

## Moonlight (streaming de jogos a partir de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) selecionando _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`), e pode transmitir jogos a partir de um PC com Windows a correr [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se tanto a sua máquina Omarchy como o PC de gaming remoto estiverem ligados por cabo, a experiência é indistinguível de jogar localmente. Aumente a resolução para a nativa, defina a atualização para 120Hz e ponha o bitrate no máximo — esta é a melhor forma de jogar shooters competitivos como o Fortnite no Linux.

Também pode transformar uma máquina Omarchy no anfitrião executando `omarchy install service sunshine`, o que instala o Sunshine e abre as portas de streaming do Moonlight para a sua LAN e Tailscale.

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) selecionando _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isto dá-lhe títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a correr sob GE-Proton — sem precisar de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instale o [Lutris](https://lutris.net/) selecionando _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos do Windows de lojas como a EA e a Ubisoft Connect que não têm o seu próprio instalador acima.

A instalação é um pouco tosca e, por vezes, parece que não está a acontecer nada — seja paciente, está a trabalhar em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) selecionando _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um launcher de código aberto para jogos da GOG e da Amazon Prime Gaming, e também pode correr a sua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e tosco enquanto está a instalar jogos. Dê-lhe tempo.
