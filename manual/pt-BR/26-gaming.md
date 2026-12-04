# Jogos

O Omarchy não é só para _pRoDUtIvIdAdE_, ele também serve para se divertir, e o que é mais divertido do que jogar? O Omarchy vem com um conjunto completo de opções para jogos — Steam e RetroArch para jogos nativos e retrô, o Epic Games Launcher, Battle.net, Lutris e Heroic para lojas fora da Steam, Moonlight para streaming de PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para a nuvem, além do eterno Minecraft.

Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), agora existem dezenas de milhares de jogos modernos jogáveis no Linux. Ah, e você sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) na verdade roda Arch?

Todos os instaladores de jogos ficam em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`). Se algum dia você quiser desfazer um deles, use _Remover > Jogos_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic são oferecidos apenas em máquinas x86.

Enquanto um jogo está em foco, o cursor do mouse sai do caminho: ele se esconde depois de alguns segundos parado e volta quando você move o mouse. Útil quando você joga com um controle.

## Steam

Instale a [Steam](https://store.steampowered.com/) selecionando _Instalar > Jogos > Steam_ no menu do Omarchy (`Super + Space`).

Depois de instalá-la, você poderá iniciar a Steam com `Super + Space`.

Observe que a Steam pode levar de 10 a 20 segundos para iniciar, e ela não vai dar nenhum retorno visual de que está carregando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) selecionando _Instalar > Jogos > Epic Games_ no menu do Omarchy (`Super + Space`).

### Fortnite

O Fortnite roda no Omarchy no beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configure o [Secure Boot](48-security.md#secure-boot).
2. Instale o Epic Games Launcher, faça login e instale o Fortnite.
3. Inicie o Fortnite e siga qualquer aviso do Easy Anti-Cheat.

Os torneios ainda não estão disponíveis no beta para Linux. Veja o [FAQ do beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) selecionando _Instalar > Jogos > RetroArch_ no menu do Omarchy (`Super + Space`). Ele vem com o conjunto completo de cores libretro, então todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o lindo shader CRT Royale para aquele visual retrô perfeito. Seu menu é um pôr do sol em pixel art sobre uma grade neon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois que você escanear suas ROMs. Troque de tema e o menu acompanha na próxima vez que você iniciar o RetroArch.

Para começar:

1. Coloque seus arquivos de BIOS em `~/Games/bios` e suas ROMs em `~/Games/roms`.
2. Inicie o RetroArch com `Super + Space` e digitando `retro`.
3. Escaneie o diretório `~/Games/roms` e você estará pronto para jogar.

Você também pode dar a um jogo favorito sua própria entrada no lançador de aplicativos com _Instalar > Jogos > RetroArch Game Launcher_, que permite escolher um core e uma ROM e ir direto para o jogo a partir do `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instale o web app do Xbox Cloud Gaming selecionando _Instalar > Jogos > Xbox Cloud Gaming_ no menu do Omarchy (`Super + Space`). Ele é "só" um web app para o serviço, mas inicia rápido e roda muito bem a 1080p.

Onde o serviço está disponível, o Fortnite é transmitido de graça com uma conta Microsoft, e os planos do Game Pass com jogos na nuvem liberam o restante do catálogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selecionando _Instalar > Jogos > NVIDIA GeForce NOW_ no menu do Omarchy (`Super + Space`). Outra ótima maneira de jogar títulos que não estão disponíveis nativamente no Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instale o Minecraft selecionando _Instalar > Jogos > Minecraft_ no menu do Omarchy (`Super + Space`).

Como a Steam, observe que pode demorar um pouco depois de fazer login ou iniciar para a próxima tela aparecer, e você não vai ter nenhum retorno enquanto espera.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles do Xbox

Os controles do Xbox simplesmente funcionam. Conecte um com um cabo USB ou emparelhe-o por Bluetooth (`Super + Ctrl + B`).

Se um controle sem fio continuar piscando depois do emparelhamento, execute _Instalar > Jogos > Xbox Controllers_ no menu do Omarchy (`Super + Space`), se ele estiver lá, depois esqueça o controle e emparelhe-o novamente. Outros dispositivos Bluetooth também podem precisar ser emparelhados novamente.

Se você instalou outro kernel ou impediu que o kernel do Omarchy fosse atualizado, _Instalar > Jogos > Xbox Controllers_ adiciona suporte a Bluetooth para uso com o Secure Boot desativado. Para mudar para o driver assinado, volte a usar apenas o kernel do Omarchy, deixe-o atualizar e depois execute `omarchy install gaming xbox-controllers`.

## Moonlight (streaming de jogos de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) selecionando _Instalar > Jogos > Moonlight_ no menu do Omarchy (`Super + Space`), e você poderá transmitir jogos de um PC Windows executando o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se as duas máquinas estiverem conectadas por cabo, a transmissão parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e você poderá jogar jogos exclusivos do Windows, como Valorant ou Call of Duty, a partir do seu desktop Omarchy.

Você também pode transformar uma máquina com Omarchy no host executando `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para a sua LAN e o Tailscale.

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) selecionando _Instalar > Jogos > Battle.net_ no menu do Omarchy (`Super + Space`). Isso oferece títulos como Diablo, Starcraft e World of Warcraft como uma instalação independente executada sob o GE-Proton — sem precisar de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instale o [Lutris](https://lutris.net/) selecionando _Instalar > Jogos > Lutris_ no menu do Omarchy (`Super + Space`). O Lutris é a maneira de jogar jogos do Windows de lojas como EA e Ubisoft Connect que não têm seu próprio instalador acima.

A instalação é um pouco truncada e parece que nada está acontecendo às vezes — só tenha paciência, ele está trabalhando em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) selecionando _Instalar > Jogos > Heroic Launcher_ no menu do Omarchy (`Super + Space`). O Heroic é um lançador de código aberto para jogos da GOG e do Amazon Prime Gaming, e ele também pode executar sua biblioteca da Epic Games.

Como o Lutris, ele pode parecer lento e truncado ao instalar jogos. Dê um tempo a ele.
