# Jogos

O Omarchy não é só para _pRoDUtIvIdAdE_, também é para se divertir, e o que é mais divertido do que jogar? O Omarchy vem com um conjunto completo de opções de jogos — Steam e RetroArch para jogar jogos nativos e retro, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas que não são a Steam, Moonlight para streaming a partir do PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para jogar na nuvem, e ainda o eterno Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), existem agora dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e sabia que a [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch!

Todos os instaladores de jogos estão em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se alguma vez quiser desfazer uma dessas instalações, use _Remover > Jogos_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic só são disponibilizados em máquinas x86.

Enquanto um jogo está em foco, o cursor do rato sai do caminho: esconde-se após alguns segundos parado e volta a aparecer quando mexe o rato. É útil quando está a jogar com um comando.

## Steam

Instale a [Steam](https://store.steampowered.com/) ao selecionar _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de a instalar, poderá iniciar a Steam com `Super + Space`.

Note que a Steam pode demorar 10-20 segundos a arrancar e não vai mostrar qualquer indicação visual de que está a carregar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) ao selecionar _Instalar > Jogos > Epic Games_ no menu do Omarchy (`Super + Space`).

### Fortnite

O Fortnite corre no Omarchy na versão beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configure o [Secure Boot](48-security.md#secure-boot).
2. Instale o Epic Games Launcher, inicie sessão e instale o Fortnite.
3. Inicie o Fortnite e siga quaisquer instruções do Easy Anti-Cheat.

Os torneios ainda não estão disponíveis na versão beta para Linux. Consulte o [FAQ da beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) ao selecionar _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Vem com o conjunto completo de cores libretro, por isso todos os sistemas clássicos estão abrangidos.

O RetroArch vem totalmente pré-configurado com o belo shader CRT Royale para aquele visual retro perfeito. O menu é um pôr do sol em pixel art sobre uma grelha néon, desenhado com as cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois de analisar os seus ROMs. Mude de tema e o menu acompanha-o na próxima vez que iniciar o RetroArch.

Para começar:

1. Coloque os seus ficheiros BIOS em `~/Games/bios` e os seus ROMs em `~/Games/roms`.
2. Inicie o RetroArch com `Super + Space` e escreva `retro`.
3. Analise o diretório `~/Games/roms` e está pronto para jogar.

Também pode dar a um jogo favorito a sua própria entrada no lançador de aplicações com _Instalar > Jogos > RetroArch Game Launcher_, que lhe permite escolher um core e um ROM e entrar diretamente no jogo a partir de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale a aplicação web Xbox Cloud Gaming ao selecionar _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É "apenas" uma aplicação web para o serviço, mas arranca depressa e corre muito bem a 1080p.

Onde o serviço está disponível, o Fortnite é transmitido gratuitamente com uma conta Microsoft, e os planos Game Pass com jogo na nuvem abrem o resto do catálogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ao selecionar _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra forma excelente de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft ao selecionar _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Tal como a Steam, note que pode demorar algum tempo após iniciar sessão ou arrancar até aparecer o ecrã seguinte, e não vai receber qualquer indicação enquanto espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandos Xbox

Os comandos Xbox simplesmente funcionam. Ligue um com um cabo USB ou emparelhe-o por Bluetooth (`Super + Ctrl + B`).

Se um comando sem fios continuar a piscar depois do emparelhamento, execute _Instalar > Jogos > Comandos Xbox_ no menu do Omarchy (`Super + Space`), se estiver lá, depois esqueça o comando e emparelhe-o novamente. Outros dispositivos Bluetooth também poderão precisar de ser emparelhados novamente.

Se instalou outro kernel ou impediu as atualizações do kernel do Omarchy, _Instalar > Jogos > Comandos Xbox_ adiciona suporte Bluetooth para utilização com o Secure Boot desligado. Para mudar para o controlador assinado, volte a usar apenas o kernel do Omarchy, deixe-o atualizar e depois execute `omarchy install gaming xbox-controllers`.

## Moonlight (Streaming de jogos a partir de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) ao selecionar _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`), e poderá transmitir jogos a partir de um PC Windows a executar o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se ambas as máquinas estiverem ligadas por cabo, a transmissão parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e poderá jogar jogos exclusivos do Windows, como Valorant ou Call of Duty, a partir do seu ambiente de trabalho Omarchy.

Também pode transformar uma máquina Omarchy no anfitrião ao executar `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para a sua LAN e Tailscale.

## Battle.net

Instale a [Battle.net](https://eu.shop.battle.net/en-us) ao selecionar _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isto dá-lhe títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a correr sob GE-Proton — sem precisar da Steam, do Lutris ou do Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jogos Windows)

Instale o [Lutris](https://lutris.net/) ao selecionar _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos Windows de lojas como a EA e a Ubisoft Connect que não têm o seu próprio instalador acima.

A instalação é um pouco instável e, por vezes, parece que não está a acontecer nada — tenha paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) ao selecionar _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um lançador de código aberto para jogos da GOG e da Amazon Prime Gaming, e também pode correr a sua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e instável enquanto está a instalar jogos. Dê-lhe tempo.
