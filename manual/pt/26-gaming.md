# Jogos

O Omarchy não é só para a _pRoDUtIvIdAdE_, é também para nos divertirmos, e o que é mais divertido do que jogar? O Omarchy vem com um conjunto completo de opções de jogo — Steam e RetroArch para jogar títulos nativos e retro, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas que não são a Steam, Moonlight para transmissão a partir do PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, e ainda o intemporal Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), existem agora dezenas de milhares de jogos modernos que se podem jogar no Linux. Ah, e sabias que a [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch!

Todos os instaladores de jogos estão em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se alguma vez quiseres desfazer uma instalação, usa _Remover > Jogos_. O Epic Games, o Minecraft, o NVIDIA GeForce NOW, o Battle.net, o Lutris e o Heroic só estão disponíveis em máquinas x86.

Enquanto um jogo estiver em foco, o cursor do rato sai do caminho: esconde-se após alguns segundos parado e reaparece quando mexes o rato. É útil quando jogas com um comando.

## Steam

Instala o [Steam](https://store.steampowered.com/) ao selecionar _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de o instalares, vais conseguir iniciar o Steam com `Super + Space`.

Tem em atenção que o Steam pode demorar 10-20 segundos a arrancar e que não vai mostrar qualquer indicação visual de que está a carregar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala o [Epic Games Launcher](https://launcher.epicgames.com/) ao selecionar _Instalar > Jogos > Epic Games_ no menu do Omarchy (`Super + Space`).

### Fortnite

O Fortnite corre no Omarchy na versão beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configura o [Secure Boot](48-security.md#secure-boot).
2. Instala o Epic Games Launcher, inicia sessão e instala o Fortnite.
3. Inicia o Fortnite e segue as indicações do Easy Anti-Cheat que surgirem.

Os torneios ainda não estão disponíveis na versão beta para Linux. Consulta o [FAQ da versão beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instala o [RetroArch](https://www.retroarch.com/) ao selecionar _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Vem com o conjunto completo de núcleos libretro, por isso todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o belo shader CRT Royale para aquele visual retro perfeito. O menu é um pôr do sol em pixel art sobre uma grelha néon, desenhado nas cores do teu tema atual, com a arte da caixa ao lado de cada jogo depois de teres analisado as tuas ROMs. Muda de tema e o menu acompanha a mudança na próxima vez que iniciares o RetroArch.

Para começares:

1. Coloca os teus ficheiros BIOS em `~/Games/bios` e as tuas ROMs em `~/Games/roms`.
2. Inicia o RetroArch com `Super + Space` e escreve `retro`.
3. Analisa a pasta `~/Games/roms` e estás pronto para jogar.

Também podes dar a um jogo favorito a sua própria entrada no lançador de aplicações com _Instalar > Jogos > RetroArch Game Launcher_, que te permite escolher um núcleo e uma ROM e saltar diretamente para o jogo a partir do `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala a aplicação web do Xbox Cloud Gaming ao selecionar _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). É «só» uma aplicação web para o serviço, mas arranca depressa e corre muito bem a 1080p.

Onde o serviço está disponível, o Fortnite é transmitido gratuitamente com uma conta Microsoft, e os planos Game Pass com jogo na nuvem abrem o resto do catálogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ao selecionar _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). É outra excelente forma de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala o Minecraft ao selecionar _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Tal como o Steam, tem em atenção que o ecrã seguinte pode demorar algum tempo a aparecer depois de iniciares sessão ou de o jogo arrancar, e que não vais receber qualquer indicação enquanto esperas.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandos Xbox

Os comandos Xbox simplesmente funcionam. Liga um com um cabo USB ou emparelha-o por Bluetooth (`Super + Ctrl + B`).

Se um comando sem fios continuar a piscar depois do emparelhamento, executa _Instalar > Jogos > Comandos Xbox_ no menu do Omarchy (`Super + Space`), se essa opção estiver lá, depois esquece o comando e volta a emparelhá-lo. Outros dispositivos Bluetooth também podem precisar de ser emparelhados novamente.

Se instalaste outro kernel ou impediste o kernel do Omarchy de atualizar, _Instalar > Jogos > Comandos Xbox_ adiciona suporte Bluetooth para utilização com o Secure Boot desligado. Para mudares para o driver assinado, volta a usar apenas o kernel do Omarchy, deixa-o atualizar e depois executa `omarchy install gaming xbox-controllers`.

## Ferramentas de Jogos

Instala o MangoHud, o Gamescope e o GameMode de uma só vez ao selecionar _Instalar > Jogos > Ferramentas de Jogos_ no menu do Omarchy (`Super + Space`). Usa-os nas opções de arranque de um jogo no Steam ou noutro lançador: `MANGOHUD=1 %command%` mostra uma sobreposição com os FPS e os tempos de fotograma, `gamemoderun %command%` dá prioridade de CPU ao jogo e `gamescope -f -- %command%` executa-o no seu próprio micro-compositor. Termina sessão e volta a iniciá-la depois da instalação para que o GameMode possa aplicar os aumentos de prioridade.

## Moonlight (Transmissão de jogos a partir de um PC)

Instala o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) ao selecionar _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`) e podes transmitir jogos a partir de um PC Windows a executar o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se as duas máquinas estiverem ligadas por cabo, a transmissão parece local. Define a resolução nativa, 120Hz e a taxa de bits máxima e podes jogar jogos exclusivos do Windows, como o Valorant ou o Call of Duty, a partir do teu ambiente de trabalho Omarchy.

Também podes transformar uma máquina Omarchy na anfitriã ao executar `omarchy install service sunshine`, que instala o Sunshine e abre as portas de transmissão do Moonlight para a tua LAN e para o Tailscale.

## Battle.net

Instala o [Battle.net](https://eu.shop.battle.net/en-us) ao selecionar _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isto dá-te títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a correr sob GE-Proton — sem precisares do Steam, do Lutris ou do Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jogos Windows)

Instala o [Lutris](https://lutris.net/) ao selecionar _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a forma de jogar jogos Windows de lojas como a EA e a Ubisoft Connect que não têm o seu próprio instalador acima.

A instalação é um pouco tosca e, por vezes, parece que não está a acontecer nada — tem paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instala o [Heroic Launcher](https://heroicgameslauncher.com/) ao selecionar _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um lançador de código aberto para jogos da GOG e do Amazon Prime Gaming e também pode executar a tua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e tosco durante a instalação dos jogos. Dá-lhe tempo.
