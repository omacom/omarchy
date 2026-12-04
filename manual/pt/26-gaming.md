# Jogos

O Omarchy não serve só para a _pRoDuTiViDaDe_, também serve para se divertir, e o que há de mais divertido do que jogar? O Omarchy traz um conjunto completo de opções para jogar — Steam e RetroArch para jogar títulos nativos e retro, Epic Games Launcher, Battle.net, Lutris e Heroic para lojas fora do Steam, Moonlight para transmissão a partir de um PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, e ainda o intemporal Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), existem agora dezenas de milhares de jogos modernos jogáveis em Linux. Ah, e sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) usa Arch, na realidade!

Todos os instaladores de jogos estão em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se alguma vez quiser desfazer um deles, use _Remover > Jogos_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic são disponibilizados apenas em máquinas x86.

Enquanto um jogo está em foco, o cursor do rato sai do caminho: esconde-se após alguns segundos parado e volta quando mexe o rato. Dá jeito quando joga com um comando.

## Steam

Instale o [Steam](https://store.steampowered.com/) ao selecionar _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de o instalar, poderá iniciar o Steam com `Super + Space`.

Tenha em atenção que o Steam pode demorar 10-20 segundos a arrancar e não vai mostrar qualquer indicação visual de que está a carregar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) ao selecionar _Instalar > Jogos > Epic Games_ no menu do Omarchy (`Super + Space`). É o iniciador Linux nativo da própria Epic, ainda em pré-visualização, e configura o Proton sozinho na primeira vez que um jogo Windows precisa dele. Jogos que dependem de anti-cheat, como o Fortnite, ainda não funcionam em Linux.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) ao selecionar _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Vem com o conjunto completo de núcleos libretro, por isso todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o belo shader CRT Royale para aquele visual retro perfeito. O menu é um pôr do sol em pixel art sobre uma grelha néon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois de analisar as suas ROMs. Mude de tema e o menu acompanha na próxima vez que iniciar o RetroArch.

Para começar:

1. Coloque os ficheiros BIOS em `~/Games/bios` e as ROMs em `~/Games/roms`.
2. Abra o RetroArch com `Super + Space` e escreva `retro`.
3. Analise a pasta `~/Games/roms` e está pronto para jogar.

Também pode dar a um jogo favorito uma entrada própria no iniciador de aplicações com _Instalar > Jogos > RetroArch Game Launcher_, que lhe permite escolher um núcleo e uma ROM e saltar diretamente para o jogo a partir de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale a aplicação web Xbox Cloud Gaming ao selecionar _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É "apenas" uma aplicação web para o serviço, mas arranca depressa e funciona muito bem a 1080p.

Se já tiver Xbox Game Pass, esta é uma forma sólida de jogar Fortnite e outros títulos que não consegue executar nativamente em Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ao selecionar _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra excelente forma de jogar títulos que não estão disponíveis nativamente em Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft ao selecionar _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Tal como o Steam, tenha em atenção que pode demorar algum tempo, depois de iniciar sessão ou de arrancar, até aparecer o ecrã seguinte, e não vai receber qualquer indicação enquanto espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandos Xbox

Instale o suporte para comandos Xbox Bluetooth ao selecionar _Instalar > Jogos > Xbox Controllers_ no menu do Omarchy (`Super + Space`). Emparelhe os comandos via Bluetooth (`Super + Ctrl + B`) e vão funcionar em todos os seus jogos. Não precisa disto se ligar o comando apenas com um cabo USB-C.

## Moonlight (Transmissão de jogos a partir de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) ao selecionar _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`), e poderá transmitir jogos de um PC Windows a executar [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se tanto a sua máquina Omarchy como o PC de jogos remoto estiverem ligados por cabo, a experiência é indistinguível de jogar localmente. Aumente a resolução para a nativa, defina a taxa de atualização para 120Hz e coloque a taxa de bits no máximo — esta é a melhor forma de jogar shooters competitivos, como o Fortnite, em Linux.

Também pode transformar uma máquina Omarchy no anfitrião ao executar `omarchy install service sunshine`, que instala o Sunshine e abre as portas de transmissão do Moonlight para a sua LAN e para o Tailscale.

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) ao selecionar _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isto dá-lhe títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a funcionar com GE-Proton — sem precisar de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jogos Windows)

Instale o [Lutris](https://lutris.net/) ao selecionar _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos Windows de lojas como a EA e a Ubisoft Connect que não têm um instalador próprio acima.

A instalação é um bocado tosca e, por vezes, parece que não está a acontecer nada — tenha paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) ao selecionar _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um iniciador de código aberto para jogos do GOG e do Amazon Prime Gaming, e também consegue executar a sua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e tosco enquanto instala jogos. Dê-lhe tempo.
