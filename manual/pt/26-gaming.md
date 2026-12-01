# Jogos

O Omarchy não é só para _pRoDUcTiVItY_, também é para nos divertirmos, e o que é mais divertido do que jogar? O Omarchy traz todo um conjunto de opções para jogos — Steam e RetroArch para jogar jogos nativos e retro, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas que não são a Steam, Moonlight para streaming a partir do PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a cloud, e ainda o eterno Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), existem agora dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e sabias que a [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch!

Todos os instaladores de jogos estão em _Install > Gaming_ no menu do Omarchy (`Super + Space`). Se alguma vez quiseres desfazer um deles, usa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic são disponibilizados apenas em máquinas x86.

## Steam

Instala a [Steam](https://store.steampowered.com/) ao selecionares _Install > Gaming > Steam_ no menu do Omarchy (`Super + Space`).

Depois de a instalares, vais poder iniciar a Steam com `Super + Space`.

Repara que a Steam pode demorar 10-20 segundos a arrancar, e não vai dar qualquer feedback visual de que está a carregar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala o [Epic Games Launcher](https://launcher.epicgames.com/) ao selecionares _Install > Gaming > Epic Games_ no menu do Omarchy (`Super + Space`). É o launcher nativo para Linux da própria Epic, ainda em antevisão, e configura o Proton sozinho na primeira vez que um jogo do Windows precisa dele. Jogos que dependem de anti-cheat, como o Fortnite, ainda não correm no Linux.

## RetroArch

Instala o [RetroArch](https://www.retroarch.com/) ao selecionares _Install > Gaming > RetroArch_ no menu do Omarchy (`Super + Space`). Vem com o conjunto completo de cores libretro, por isso todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o belíssimo shader CRT Royale para aquele visual retro perfeito.

Para começares:

1. Coloca os teus ficheiros BIOS em `~/Games/bios` e as tuas ROMs em `~/Games/roms`.
2. Inicia o RetroArch com `Super + Space` e a escrever `retro`.
3. Faz a leitura do diretório `~/Games/roms` e estás pronto para jogar.

Também podes dar a um jogo favorito a sua própria entrada no lançador de aplicações com _Install > Gaming > RetroArch Game Launcher_, o que te permite escolher um core e uma ROM, e saltar diretamente para o jogo a partir de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala a aplicação web Xbox Cloud Gaming ao selecionares _Install > Gaming > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É "apenas" uma aplicação web para o serviço, mas arranca depressa e corre muito bem a 1080p.

Se já tens Xbox Game Pass, esta é uma forma sólida de jogares Fortnite e outros títulos que não consegues correr nativamente no Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala o serviço de jogos na cloud [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ao selecionares _Install > Gaming > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra excelente forma de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala o Minecraft ao selecionares _Install > Gaming > Minecraft_ no menu do Omarchy (`Super + Space`).

Tal como a Steam, repara que pode demorar algum tempo, depois de iniciares sessão ou de arrancares, até aparecer o ecrã seguinte, e não vais receber qualquer feedback enquanto estás à espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandos Xbox

Instala o suporte para comandos Xbox por Bluetooth ao selecionares _Install > Gaming > Xbox Controllers_ no menu do Omarchy (`Super + Space`). Emparelha os comandos via Bluetooth (`Super + Ctrl + B`) e eles vão funcionar em todos os teus jogos. Não precisas disto se estiveres apenas a ligar o teu comando com um cabo USB-C.

## Moonlight (Streaming de jogos a partir de um PC)

Instala o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) ao selecionares _Install > Gaming > Moonlight_ no menu do Omarchy (`Super + Space`), e podes fazer streaming de jogos a partir de um PC com Windows a correr [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se tanto a tua máquina Omarchy como o PC de jogos remoto estiverem ligados por cabo, a experiência é indistinguível de jogar localmente. Aumenta a resolução para a nativa, define a atualização para 120Hz e coloca o bitrate no máximo — esta é a melhor forma de jogar shooters competitivos como o Fortnite no Linux.

Também podes transformar uma máquina Omarchy no anfitrião ao executares `omarchy install service sunshine`, o que instala o Sunshine e abre as portas de streaming do Moonlight para a tua LAN e Tailscale.

## Battle.net

Instala o [Battle.net](https://eu.shop.battle.net/en-us) ao selecionares _Install > Gaming > Battle.net_ no menu do Omarchy (`Super + Space`). Isto dá-te títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a correr com GE-Proton — sem precisares de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jogos do Windows)

Instala o [Lutris](https://lutris.net/) ao selecionares _Install > Gaming > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos do Windows de lojas como a EA e a Ubisoft Connect que não têm o seu próprio instalador acima.

A instalação é um bocado tosca e, por vezes, parece que não está a acontecer nada — tem só paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instala o [Heroic Launcher](https://heroicgameslauncher.com/) ao selecionares _Install > Gaming > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um launcher de código aberto para jogos da GOG e da Amazon Prime Gaming, e também consegue correr a tua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e aos soluços enquanto está a instalar jogos. Dá-lhe tempo.
