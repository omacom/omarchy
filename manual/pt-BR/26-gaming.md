# Jogos

O Omarchy não é só para _pRoDUtIvIdAdE_, ele também é para se divertir, e o que é mais divertido do que jogar? O Omarchy vem com um conjunto completo de opções de jogos — Steam e RetroArch para jogos nativos e retrô, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas fora do Steam, Moonlight para streaming de PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, além do eterno Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), agora há dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e você sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) na verdade roda Arch!

Todos os instaladores de jogos ficam em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se algum dia quiser desfazer um deles, use _Remover > Jogos_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic são oferecidos apenas em máquinas x86.

## Steam

Instale o [Steam](https://store.steampowered.com/) selecionando _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de instalá-lo, você poderá abrir o Steam com `Super + Space`.

Observe que o Steam pode levar de 10 a 20 segundos para iniciar, e ele não vai mostrar nenhum sinal visual de que está carregando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) selecionando _Instalar > Jogos > Epic Games_ no menu do Omarchy (`Super + Space`). Este é o launcher nativo oficial da Epic para Linux, ainda em preview, e ele configura o Proton sozinho na primeira vez que um jogo do Windows precisa dele. Jogos que dependem de anti-cheat, como Fortnite, ainda não rodam no Linux.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) selecionando _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Ele vem com o conjunto completo de cores libretro, então todos os sistemas clássicos estão cobertos.

O RetroArch já vem totalmente pré-configurado com o lindo shader CRT Royale para aquele visual retrô perfeito.

Para começar:

1. Coloque seus arquivos de BIOS em `~/Games/bios` e suas ROMs em `~/Games/roms`.
2. Abra o RetroArch com `Super + Space` e digitando `retro`.
3. Escaneie o diretório `~/Games/roms` e você está pronto para jogar.

Você também pode dar a um jogo favorito sua própria entrada no launcher de aplicativos com _Instalar > Jogos > RetroArch Game Launcher_, que permite escolher um core e uma ROM e pular direto para o jogo a partir do `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale o web app do Xbox Cloud Gaming selecionando _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). Ele é "só" um web app para o serviço, mas abre rápido e roda muito bem em 1080p.

Se você já tem Xbox Game Pass, esta é uma forma sólida de jogar Fortnite e outros títulos que você não consegue rodar nativamente no Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de jogos em nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selecionando _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra ótima forma de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft selecionando _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Como o Steam, observe que pode demorar um pouco depois de fazer login ou de iniciar para a próxima tela aparecer, e você não vai receber nenhum sinal enquanto espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles do Xbox

Instale o suporte a controles Xbox por Bluetooth selecionando _Instalar > Jogos > Controles do Xbox_ no menu do Omarchy (`Super + Space`). Pareie os controles via Bluetooth (`Super + Ctrl + B`) e eles funcionarão em todos os seus jogos. Você não precisa disso se for só ligar o controle com um cabo USB-C.

## Moonlight (Streaming de jogos de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) selecionando _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`), e você poderá transmitir jogos de um PC Windows executando o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se tanto a sua máquina Omarchy quanto o PC remoto de jogos estiverem conectados por cabo, a experiência é indistinguível de jogar localmente. Aumente a resolução para a nativa, defina a taxa de atualização para 120Hz e coloque o bitrate no máximo — esta é a melhor forma de jogar jogos de tiro competitivos como Fortnite no Linux.

Você também pode transformar uma máquina Omarchy no host executando `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para a sua LAN e o Tailscale.

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) selecionando _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isso dá a você títulos como Diablo, Starcraft e World of Warcraft como uma instalação independente executada sob o GE-Proton — sem precisar de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jogos do Windows)

Instale o [Lutris](https://lutris.net/) selecionando _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos do Windows de lojas como EA e Ubisoft Connect que não têm o seu próprio instalador acima.

A instalação é meio capenga e às vezes parece que nada está acontecendo — só tenha paciência, ele está trabalhando em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) selecionando _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um launcher de código aberto para jogos da GOG e do Amazon Prime Gaming, e ele também pode executar a sua biblioteca da Epic Games.

Como o Lutris, ele pode parecer lento e capenga ao instalar jogos. Dê um tempo a ele.
