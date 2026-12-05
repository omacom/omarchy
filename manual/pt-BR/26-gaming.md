# Jogos

O Omarchy não é só para _pRoDUcTiVItY_, também é para se divertir, e o que é mais divertido do que jogar? O Omarchy vem com um conjunto completo de opções para jogos — Steam e RetroArch para jogos nativos e retrô, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas fora da Steam, Moonlight para streaming de PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, além do sempre presente Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), agora existem dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e você sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) na verdade roda Arch!

Todos os instaladores de jogos ficam em _Install > Gaming_ no menu do Omarchy (`Super + Space`). Se algum dia quiser desfazer um deles, use _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic são oferecidos apenas em máquinas x86.

Enquanto um jogo está em foco, o cursor do mouse sai do caminho: ele se esconde depois de alguns segundos parado e volta quando você move o mouse. Útil quando você joga com um controle.

## Steam

Instale a [Steam](https://store.steampowered.com/) selecionando _Install > Gaming > Steam_ no menu do Omarchy (`Super + Space`).

Depois de instalar, você poderá iniciar a Steam com `Super + Space`.

Observe que a Steam pode levar de 10 a 20 segundos para iniciar, e ela não vai mostrar nenhum feedback visual de que está carregando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) selecionando _Install > Gaming > Epic Games_ no menu do Omarchy (`Super + Space`).

### Fortnite

O Fortnite roda no Omarchy no beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configure o [Secure Boot](48-security.md#secure-boot).
2. Instale o Epic Games Launcher, faça login e instale o Fortnite.
3. Inicie o Fortnite e siga qualquer prompt do Easy Anti-Cheat.

Torneios ainda não estão disponíveis no beta para Linux. Consulte o [FAQ do beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) selecionando _Install > Gaming > RetroArch_ no menu do Omarchy (`Super + Space`). Ele vem com o conjunto completo de núcleos libretro, então todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o lindo shader CRT Royale para aquele visual retrô perfeito. Seu menu é um pôr do sol em pixel-art sobre uma grade neon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois que você escanear suas ROMs. Troque de tema e o menu acompanha na próxima vez que você iniciar o RetroArch.

Para começar:

1. Coloque seus arquivos BIOS em `~/Games/bios` e suas ROMs em `~/Games/roms`.
2. Inicie o RetroArch com `Super + Space` e digitando `retro`.
3. Escaneie o diretório `~/Games/roms` e você está pronto para jogar.

Você também pode dar a um jogo favorito sua própria entrada no launcher de aplicativos com _Install > Gaming > RetroArch Game Launcher_, que permite escolher um núcleo e uma ROM e pular direto para o jogo a partir de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale o web app Xbox Cloud Gaming selecionando _Install > Gaming > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). Ele é "apenas" um web app para o serviço, mas inicia rápido e roda muito bem em 1080p.

Onde o serviço está disponível, o Fortnite é transmitido de graça com uma conta Microsoft, e os planos Game Pass com jogos na nuvem abrem o restante do catálogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selecionando _Install > Gaming > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra ótima maneira de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft selecionando _Install > Gaming > Minecraft_ no menu do Omarchy (`Super + Space`).

Como na Steam, observe que pode levar um tempo depois de fazer login ou iniciar para a próxima tela aparecer, e você não vai receber nenhum feedback enquanto espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles do Xbox

Controles do Xbox simplesmente funcionam. Conecte um com um cabo USB ou pareie-o via Bluetooth (`Super + Ctrl + B`).

Se um controle sem fio continuar piscando depois do pareamento, execute _Install > Gaming > Xbox Controllers_ no menu do Omarchy (`Super + Space`) se ele estiver lá, depois esqueça o controle e pareie-o novamente. Outros dispositivos Bluetooth também podem precisar ser pareados novamente.

Se você instalou outro kernel ou impediu que o kernel do Omarchy fosse atualizado, _Install > Gaming > Xbox Controllers_ adiciona suporte Bluetooth para uso com o Secure Boot desligado. Para mudar para o driver assinado, volte a usar apenas o kernel do Omarchy, deixe-o atualizar e depois execute `omarchy install gaming xbox-controllers`.

## Ferramentas para Jogos

Instale MangoHud, Gamescope e GameMode de uma só vez selecionando _Install > Gaming > Gaming Tools_ no menu do Omarchy (`Super + Space`). Use-os nas opções de inicialização de um jogo na Steam ou em outro launcher: `MANGOHUD=1 %command%` mostra um overlay com FPS e tempos de quadro, `gamemoderun %command%` dá prioridade de CPU ao jogo e `gamescope -f -- %command%` o executa em seu próprio micro-compositor. Saia e entre novamente depois de instalar para que o GameMode possa aplicar seus aumentos de prioridade.

## Moonlight (Streaming de jogos de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) selecionando _Install > Gaming > Moonlight_ no menu do Omarchy (`Super + Space`), e você poderá transmitir jogos de um PC Windows executando o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se ambas as máquinas estiverem conectadas por cabo, o streaming parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e você poderá jogar jogos apenas para Windows, como Valorant ou Call of Duty, a partir do seu desktop Omarchy.

Você também pode transformar uma máquina Omarchy no host executando `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para sua LAN e Tailscale.

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) selecionando _Install > Gaming > Battle.net_ no menu do Omarchy (`Super + Space`). Isso oferece títulos como Diablo, Starcraft e World of Warcraft como uma instalação autônoma executada sob o GE-Proton — sem precisar de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jogos de Windows)

Instale o [Lutris](https://lutris.net/) selecionando _Install > Gaming > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a maneira de jogar jogos de Windows de lojas como EA e Ubisoft Connect que não têm seu próprio instalador acima.

A instalação é um pouco capenga e parece que nada está acontecendo às vezes — apenas tenha paciência, ele está funcionando em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) selecionando _Install > Gaming > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um launcher de código aberto para jogos da GOG e do Amazon Prime Gaming, e também pode executar sua biblioteca da Epic Games.

Como o Lutris, ele pode parecer lento e capenga ao instalar jogos. Dê tempo a ele.
