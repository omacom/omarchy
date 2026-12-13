# Jogos

O Omarchy não é só para _pRoDUtIvIdAdE_, também é para se divertir, e o que é mais divertido do que jogar? Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permite que jogos do Windows rodem no Linux, agora há dezenas de milhares de jogos modernos jogáveis aqui. Ah, e você sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) na verdade roda Arch?

Todos os instaladores de jogos ficam em _Install > Gaming_ no menu do Omarchy (`Super + Space`), e _Remove > Gaming_ desfaz qualquer um deles. Depois de instalado, você abre cada um digitando o nome dele lá, como qualquer outro aplicativo.

| Instalador | Para que serve | Máquinas |
| --- | --- | --- |
| [Steam](#steam) | Sua biblioteca Steam, com jogos do Windows rodando via Proton | Todas |
| [Epic Games](#epic-games) | O Epic Games Launcher, incluindo Fortnite | Somente x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Somente x86 |
| [Lutris](#lutris-windows-games) | Jogos do Windows de lojas como EA e Ubisoft Connect | Somente x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming e sua biblioteca da Epic | Somente x86 |
| [RetroArch](#retroarch) | Emulação dos sistemas clássicos | Todas |
| [Minecraft](#minecraft) | Minecraft | Somente x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming na nuvem da Microsoft | Todas |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming na nuvem da NVIDIA | Somente x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming do seu próprio PC gamer | Todas |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope e GameMode | Todas |
| [Xbox Controllers](#xbox-controllers) | Uma correção para controles sem fio que não pareiam | Todas |

Enquanto um jogo está em foco, o cursor do mouse sai do caminho: ele se esconde depois de alguns segundos parado e volta quando você move o mouse. Útil quando você joga com um controle.

## Steam

Instale o [Steam](https://store.steampowered.com/) com _Install > Gaming > Steam_.

Observe que o Steam pode levar de 10 a 20 segundos para iniciar, e ele não vai dar nenhum feedback visual de que está carregando.

![A loja do Steam rodando no Omarchy](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) com _Install > Gaming > Epic Games_.

### Fortnite

O Fortnite roda no Omarchy no beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configure o [Secure Boot](49-security.md#secure-boot).
2. Instale o Epic Games Launcher, faça login e instale o Fortnite.
3. Inicie o Fortnite e siga quaisquer prompts do Easy Anti-Cheat.

Os torneios ainda não estão disponíveis no beta para Linux. Veja o [FAQ do beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) com _Install > Gaming > Battle.net_. Isso te dá títulos como Diablo, Starcraft e World of Warcraft como uma instalação independente rodando sob o GE-Proton (uma versão comunitária do Proton), então não é preciso Steam, Lutris ou Heroic.

![StarCraft rodando pelo Battle.net](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instale o [Lutris](https://lutris.net/) com _Install > Gaming > Lutris_. O Lutris é a forma de jogar jogos do Windows de lojas como EA e Ubisoft Connect que não têm seu próprio instalador aqui.

A instalação é meio capenga e parece que nada está acontecendo em alguns momentos. Só tenha paciência, ele está trabalhando em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) com _Install > Gaming > Heroic Launcher_. O Heroic é um launcher de código aberto para jogos da GOG e do Amazon Prime Gaming, e também pode rodar sua biblioteca da Epic Games.

Como o Lutris, ele pode parecer lento e capenga ao instalar jogos. Dê tempo a ele.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) com _Install > Gaming > RetroArch_. Ele vem com o conjunto completo de cores libretro (os próprios emuladores), então todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o belo shader CRT Royale para aquele visual retrô perfeito. Seu menu é um pôr do sol em pixel art sobre uma grade neon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois que você tiver escaneado suas ROMs. Troque de tema e o menu acompanha na próxima vez que você iniciar o RetroArch.

Para começar:

1. Coloque seus arquivos de BIOS em `~/Games/bios` e suas ROMs em `~/Games/roms`.
2. Abra o RetroArch pressionando `Super + Space` e digitando `retro`.
3. Escaneie o diretório `~/Games/roms` e você está pronto para jogar.

Você também pode dar a um jogo favorito sua própria entrada no menu do Omarchy com _Install > Gaming > RetroArch Game Launcher_, que permite escolher um core e uma ROM e pular direto para o jogo a partir do `Super + Space`.

![Um jogo de arcade rodando no RetroArch com um filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Instale o Minecraft com _Install > Gaming > Minecraft_.

Como o Steam, ele pode levar um tempo depois de fazer login ou iniciar para a próxima tela aparecer, e você não vai receber nenhum feedback enquanto espera.

![O launcher do Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instale o aplicativo web do Xbox Cloud Gaming com _Install > Gaming > Xbox Cloud Gaming_. É "só" um aplicativo web para o serviço, mas ele inicia rápido e roda muito bem em 1080p.

Onde o serviço está disponível, o Fortnite é transmitido de graça com uma conta Microsoft, e os planos Game Pass com jogos na nuvem liberam o restante do catálogo.

![A biblioteca do Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) com _Install > Gaming > NVIDIA GeForce NOW_. Outra ótima forma de jogar títulos que não estão disponíveis nativamente no Linux.

![A biblioteca de jogos do NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming de jogos de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) com _Install > Gaming > Moonlight_, e você pode transmitir jogos de um PC Windows rodando o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se as duas máquinas estiverem conectadas por cabo, o streaming parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e você pode jogar jogos exclusivos do Windows como Valorant ou Call of Duty a partir do seu desktop Omarchy.

Você também pode transformar uma máquina Omarchy no host executando `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para sua LAN e Tailscale.

## Gaming Tools

Instale MangoHud, Gamescope e GameMode de uma vez com _Install > Gaming > Gaming Tools_. Você os usa a partir das opções de inicialização de um jogo no Steam ou em outro launcher:

| Opção de inicialização | O que ela faz |
| --- | --- |
| `MANGOHUD=1 %command%` | Mostra um overlay com FPS e tempos de quadro |
| `gamemoderun %command%` | Dá prioridade de CPU ao jogo |
| `gamescope -f -- %command%` | Roda o jogo em tela cheia em seu próprio compositor pequeno, isolado do desktop |

Saia e entre novamente depois de instalar para que o GameMode possa aplicar seus aumentos de prioridade.

## Laptops com duas GPUs

Alguns laptops gamer, como o ASUS ROG Zephyrus G14, têm tanto uma GPU integrada que consome pouca energia quanto uma dedicada para jogos. Neles, o menu do Omarchy tem um alternador em _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ usa apenas a GPU integrada e mantém a dedicada desligada. É a opção para duração da bateria.
- _Switch to dGPU_ volta ao modo híbrido, onde a GPU dedicada fica disponível para jogos.

Só aparece aquela em que você não está. Escolher ela pede sua confirmação e depois reinicia, já que a mudança só entra em vigor em uma inicialização nova. Na primeira vez, ele também instala a ferramenta `supergfxctl` que faz a troca.

Pelo terminal, `omarchy device gpu hybrid` faz o mesmo. Em uma máquina com uma única GPU, a entrada nem aparece no menu.

## Xbox Controllers

Os controles Xbox simplesmente funcionam. Conecte um com um cabo USB ou pareie por Bluetooth (`Super + Ctrl + B`).

Se um controle sem fio continuar piscando depois do pareamento, execute _Install > Gaming > Xbox Controllers_ se ele estiver lá, depois esqueça o controle e pareie novamente. Outros dispositivos Bluetooth também podem precisar ser pareados novamente.

Se você instalou outro kernel ou segurou as atualizações do kernel do Omarchy, _Install > Gaming > Xbox Controllers_ adiciona suporte a Bluetooth que só funciona com o [Secure Boot](49-security.md#secure-boot) desligado. Para mudar para o driver assinado, volte a usar apenas o kernel do Omarchy, deixe-o atualizar e depois execute `omarchy install gaming xbox-controllers`.
