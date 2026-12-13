# Jogos

O Omarchy não é só para a _pRoDuTiViDaDe_, também é para nos divertirmos, e o que é mais divertido do que jogar? Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permite correr jogos do Windows no Linux, há agora dezenas de milhares de jogos modernos que se podem jogar aqui. Ah, e sabia que o [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch!

Todos os instaladores de jogos estão em _Install > Gaming_ no menu do Omarchy (`Super + Space`), e _Remove > Gaming_ desfaz qualquer um deles. Depois de instalado, inicia cada um ao escrever o nome dele ali, tal como qualquer outra aplicação.

| Instalador | Para que serve | Máquinas |
| --- | --- | --- |
| [Steam](#steam) | A sua biblioteca Steam, com jogos do Windows a correr através do Proton | Todos |
| [Epic Games](#epic-games) | O Epic Games Launcher, que inclui o Fortnite | só x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | só x86 |
| [Lutris](#lutris-windows-games) | Jogos do Windows de lojas como a EA e a Ubisoft Connect | só x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming e a sua biblioteca Epic | só x86 |
| [RetroArch](#retroarch) | Emulação dos sistemas clássicos | Todos |
| [Minecraft](#minecraft) | Minecraft | só x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming na nuvem da Microsoft | Todos |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming na nuvem da NVIDIA | só x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming a partir do seu próprio PC de jogos | Todos |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope e GameMode | Todos |
| [Xbox Controllers](#xbox-controllers) | Uma correção para comandos sem fios que não emparelham | Todos |

Enquanto um jogo está em foco, o cursor do rato sai do caminho: esconde-se após alguns segundos parado, e volta quando mexe o rato. É útil quando joga com um comando.

## Steam

Instale o [Steam](https://store.steampowered.com/) com _Install > Gaming > Steam_.

Tenha em atenção que o Steam pode demorar 10-20 segundos a arrancar, e não vai dar qualquer indicação visual de que está a carregar.

![A loja Steam a correr no Omarchy](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) com _Install > Gaming > Epic Games_.

### Fortnite

O Fortnite corre no Omarchy na versão beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configure o [Secure Boot](49-security.md#secure-boot).
2. Instale o Epic Games Launcher, inicie sessão e instale o Fortnite.
3. Inicie o Fortnite e siga quaisquer indicações do Easy Anti-Cheat.

Os torneios ainda não estão disponíveis na versão beta para Linux. Consulte as [perguntas frequentes da versão beta para Linux da Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) com _Install > Gaming > Battle.net_. Isto dá-lhe títulos como Diablo, Starcraft e World of Warcraft como uma instalação autónoma a correr com o GE-Proton (uma versão do Proton feita pela comunidade), pelo que não é preciso Steam, Lutris nem Heroic.

![O StarCraft a correr através do Battle.net](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instale o [Lutris](https://lutris.net/) com _Install > Gaming > Lutris_. O Lutris é a forma de jogar jogos do Windows de lojas como a EA e a Ubisoft Connect que não têm instalador próprio aqui.

A instalação é um pouco tosca e, por vezes, parece que não está a acontecer nada. Tenha paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) com _Install > Gaming > Heroic Launcher_. O Heroic é um launcher de código aberto para jogos da GOG e da Amazon Prime Gaming, e também consegue correr a sua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e tosco ao instalar jogos. Dê-lhe tempo.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) com _Install > Gaming > RetroArch_. Vem com o conjunto completo de núcleos libretro (os próprios emuladores), por isso todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o bonito shader CRT Royale para aquele visual retro perfeito. O menu dele é um pôr do sol em pixel art sobre uma grelha néon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois de analisar os seus ROMs. Mude de tema e o menu acompanha na próxima vez que iniciar o RetroArch.

Para começar:

1. Coloque os seus ficheiros BIOS em `~/Games/bios` e os seus ROMs em `~/Games/roms`.
2. Inicie o RetroArch ao premir `Super + Space` e ao escrever `retro`.
3. Analise a pasta `~/Games/roms` e está pronto para jogar.

Também pode dar a um jogo favorito uma entrada própria no menu do Omarchy com _Install > Gaming > RetroArch Game Launcher_, que lhe permite escolher um núcleo e um ROM e saltar diretamente para o jogo a partir do `Super + Space`.

![Um jogo de arcade a correr no RetroArch com um filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Instale o Minecraft com _Install > Gaming > Minecraft_.

Tal como o Steam, pode demorar algum tempo após iniciar sessão ou arrancar até aparecer o ecrã seguinte, e não vai receber qualquer indicação enquanto espera.

![O launcher do Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instale a aplicação web Xbox Cloud Gaming com _Install > Gaming > Xbox Cloud Gaming_. É "apenas" uma aplicação web para o serviço, mas arranca depressa e corre muito bem a 1080p.

Onde o serviço está disponível, o Fortnite é transmitido gratuitamente com uma conta Microsoft, e os planos Game Pass com jogo na nuvem abrem o resto do catálogo.

![A biblioteca do Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) com _Install > Gaming > NVIDIA GeForce NOW_. Outra excelente forma de jogar títulos que não estão disponíveis nativamente no Linux.

![A biblioteca de jogos do NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming de jogos a partir de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) com _Install > Gaming > Moonlight_, e pode transmitir jogos de um PC Windows a correr o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se ambas as máquinas estiverem ligadas por cabo, a transmissão parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e pode jogar jogos exclusivos do Windows como Valorant ou Call of Duty a partir do seu ambiente de trabalho Omarchy.

Também pode transformar uma máquina Omarchy no anfitrião ao executar `omarchy install service sunshine`, que instala o Sunshine e abre as portas de streaming do Moonlight para a sua LAN e para o Tailscale.

## Ferramentas de jogos

Instale o MangoHud, o Gamescope e o GameMode de uma só vez com _Install > Gaming > Gaming Tools_. Utiliza-os a partir das opções de arranque de um jogo no Steam ou noutro launcher:

| Opção de arranque | O que faz |
| --- | --- |
| `MANGOHUD=1 %command%` | Mostra uma sobreposição com os FPS e os tempos de fotograma |
| `gamemoderun %command%` | Dá prioridade de CPU ao jogo |
| `gamescope -f -- %command%` | Corre o jogo em ecrã inteiro no seu próprio compositor pequeno, isolado do ambiente de trabalho |

Termine sessão e volte a iniciá-la depois da instalação para que o GameMode possa aplicar os aumentos de prioridade.

## Portáteis com duas GPUs

Alguns portáteis de jogos, como o ASUS ROG Zephyrus G14, têm tanto uma GPU integrada que consome pouca energia como uma dedicada para jogos. Nesses, o menu do Omarchy tem um interruptor em _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ utiliza apenas a GPU integrada e mantém a dedicada desligada. É a opção para a duração da bateria.
- _Switch to dGPU_ volta ao modo híbrido, em que a GPU dedicada fica disponível para jogos.

Só é mostrada aquela em que não está. Ao escolhê-la, é-lhe pedido que confirme e, depois, o sistema reinicia, já que a alteração só produz efeito num arranque novo. Da primeira vez, também instala a ferramenta `supergfxctl` que faz a troca.

A partir de um terminal, `omarchy device gpu hybrid` faz o mesmo. Numa máquina com uma só GPU, a entrada nem sequer aparece no menu.

## Comandos Xbox

Os comandos Xbox simplesmente funcionam. Ligue um com um cabo USB, ou emparelhe-o por Bluetooth (`Super + Ctrl + B`).

Se um comando sem fios continuar a piscar depois do emparelhamento, execute _Install > Gaming > Xbox Controllers_ se ele lá estiver, depois esqueça o comando e volte a emparelhá-lo. Outros dispositivos Bluetooth também poderão precisar de ser emparelhados novamente.

Se instalou outro kernel ou impediu o kernel do Omarchy de ser atualizado, o _Install > Gaming > Xbox Controllers_ acrescenta suporte Bluetooth que só funciona com o [Secure Boot](49-security.md#secure-boot) desligado. Para mudar para o driver assinado, volte apenas ao kernel do Omarchy, deixe-o atualizar e, depois, execute `omarchy install gaming xbox-controllers`.
