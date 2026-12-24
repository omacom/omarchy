# Jogos

O Omarchy não serve só para _pRoDuTiViDaDe_, ele também serve para se divertir, e o que é mais divertido do que jogar? Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permite que jogos do Windows rodem no Linux, agora existem dezenas de milhares de jogos modernos jogáveis aqui. Ah, e você sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) na verdade roda Arch!

Todos os instaladores de jogos ficam em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`), e _Remover > Jogos_ desfaz qualquer um deles. Depois de instalado, você inicia cada um digitando o nome dele ali, como qualquer outro aplicativo.

| Instalador | Para que serve | Máquinas |
| --- | --- | --- |
| [Steam](#steam) | Sua biblioteca Steam, com jogos do Windows rodando através do Proton | Todos |
| [Epic Games](#epic-games) | O Epic Games Launcher, incluindo Fortnite | Somente x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Somente x86 |
| [Lutris](#lutris-windows-games) | Jogos do Windows de lojas como EA e Ubisoft Connect | Somente x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming e sua biblioteca Epic | Somente x86 |
| [RetroArch](#retroarch) | Emulação dos sistemas clássicos | Todos |
| [Minecraft](#minecraft) | Minecraft | Somente x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Transmissão na nuvem da Microsoft | Todos |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Transmissão na nuvem da NVIDIA | Somente x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Transmissão do seu próprio PC gamer | Todos |
| [Xbox Controllers](#xbox-controllers) | Uma correção para controles sem fio que não pareiam | Todos |

Enquanto um jogo está em foco, o cursor do mouse sai do caminho: ele se esconde depois de alguns segundos parado e volta quando você move o mouse. Útil quando você joga com um controle.

## Steam

Instale o [Steam](https://store.steampowered.com/) com _Instalar > Jogos > Steam_.

Observe que o Steam pode levar de 10 a 20 segundos para iniciar, e ele não vai dar nenhum retorno visual de que está carregando.

![A loja Steam rodando no Omarchy](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) com _Instalar > Jogos > Epic Games_.

### Fortnite

O Fortnite roda no Omarchy no beta para Linux da Epic, em PCs Intel e AMD com Secure Boot configurado:

1. Configure o [Secure Boot](49-security.md#secure-boot).
2. Instale o Epic Games Launcher, faça login e instale o Fortnite.
3. Inicie o Fortnite e siga qualquer solicitação do Easy Anti-Cheat.

Os torneios ainda não estão disponíveis no beta para Linux. Veja o [FAQ do beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) com _Instalar > Jogos > Battle.net_. Isso te dá títulos como Diablo, Starcraft e World of Warcraft como uma instalação independente rodando sob o GE-Proton (uma compilação comunitária do Proton), então nenhum Steam, Lutris ou Heroic é necessário.

![StarCraft rodando através do Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows games)

Instale o [Lutris](https://lutris.net/) com _Instalar > Jogos > Lutris_. O Lutris é a forma de jogar jogos do Windows de lojas como EA e Ubisoft Connect que não têm seu próprio instalador aqui.

A instalação é meio capenga e parece que nada está acontecendo às vezes. Só tenha paciência, ele está funcionando em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) com _Instalar > Jogos > Heroic Launcher_. O Heroic é um lançador de código aberto para jogos da GOG e do Amazon Prime Gaming, e ele também pode rodar sua biblioteca da Epic Games.

Assim como o Lutris, ele pode parecer lento e capenga ao instalar jogos. Dê tempo a ele.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) com _Instalar > Jogos > RetroArch_. Ele vem com o conjunto completo de cores libretro (os próprios emuladores), então todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o lindo shader CRT Royale para aquele visual retrô perfeito. Seu menu é um pôr do sol em pixel art sobre uma grade neon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois que você escanear seus ROMs. Troque de tema e o menu acompanha na próxima vez que você iniciar o RetroArch.

Para começar:

1. Coloque seus arquivos BIOS em `~/Games/bios` e seus ROMs em `~/Games/roms`.
2. Inicie o RetroArch pressionando `Super + Space` e digitando `retro`.
3. Escaneie o diretório `~/Games/roms` e você está pronto para jogar.

Você também pode dar a um jogo favorito sua própria entrada no menu do Omarchy com _Instalar > Jogos > RetroArch Game Launcher_, que permite escolher um core e um ROM, e ir direto para o jogo a partir de `Super + Space`.

![Um jogo de arcade rodando no RetroArch com um filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Instale o Minecraft com _Instalar > Jogos > Minecraft_.

Assim como o Steam, ele pode demorar um pouco depois de fazer login ou iniciar para a próxima tela aparecer, e você não vai receber nenhum retorno enquanto espera.

![O lançador do Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instale o aplicativo web Xbox Cloud Gaming com _Instalar > Jogos > Xbox Cloud Gaming_. Ele é "só" um aplicativo web para o serviço, mas inicia rápido e roda muito bem em 1080p.

Onde o serviço está disponível, o Fortnite é transmitido gratuitamente com uma conta Microsoft, e os planos Game Pass com jogo na nuvem abrem o restante do catálogo.

![A biblioteca do Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) com _Instalar > Jogos > NVIDIA GeForce NOW_. Outra ótima forma de jogar títulos que não estão disponíveis nativamente no Linux.

![A biblioteca de jogos do NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) com _Instalar > Jogos > Moonlight_, e você pode transmitir jogos de um PC Windows rodando [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se as duas máquinas estiverem conectadas por cabo, a transmissão parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e você pode jogar jogos exclusivos do Windows como Valorant ou Call of Duty a partir do seu desktop Omarchy.

Você também pode transformar uma máquina Omarchy no host executando `omarchy install service sunshine`, que instala o Sunshine e abre as portas de transmissão do Moonlight para sua LAN e Tailscale.

## Laptops com duas GPUs

Alguns laptops gamers, como o ASUS ROG Zephyrus G14, têm tanto uma GPU integrada que economiza energia quanto uma dedicada para jogos. Nesses, o menu do Omarchy tem um interruptor em _Disparar > Hardware_ (`Super + Ctrl + H`):

- _Alternar para iGPU_ usa somente a GPU integrada e mantém a dedicada desligada. Essa é a opção para duração da bateria.
- _Alternar para dGPU_ volta ao modo híbrido, onde a GPU dedicada fica disponível para jogos.

Somente aquela em que você não está é mostrada. Escolher ela pede sua confirmação, depois reinicia, já que a mudança só entra em vigor em uma inicialização nova. Na primeira vez, ele também instala a ferramenta `supergfxctl` que faz a alternância.

A partir de um terminal, `omarchy device gpu hybrid` faz o mesmo. Em uma máquina com uma GPU, a entrada nem aparece no menu.

## Xbox Controllers

Os controles do Xbox simplesmente funcionam. Conecte um com um cabo USB, ou pareie ele por Bluetooth (`Super + Ctrl + B`).

Se um controle sem fio continuar piscando depois do pareamento, execute _Instalar > Jogos > Xbox Controllers_ se ele estiver lá, depois esqueça o controle e pareie ele novamente. Outros dispositivos Bluetooth também podem precisar ser pareados novamente.

Se você instalou outro kernel ou segurou o kernel do Omarchy fora das atualizações, _Instalar > Jogos > Xbox Controllers_ adiciona suporte Bluetooth que só funciona com o [Secure Boot](49-security.md#secure-boot) desligado. Para mudar para o driver assinado, volte a usar só o kernel do Omarchy, deixe ele atualizar, depois execute `omarchy install gaming xbox-controllers`.
