# Jogos

O Omarchy não é só para a _pRoDUTiViDaDE_, também é para se divertir, e o que é mais divertido do que jogar? Graças ao trabalho incrível da Valve na [camada de compatibilidade Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permite que os jogos do Windows corram no Linux, há agora dezenas de milhares de jogos modernos jogáveis aqui. Ah, e sabia que a [Steam Deck](https://store.steampowered.com/steamdeck/) corre, na verdade, Arch?

Todos os instaladores de jogos estão em _Instalar > Jogos_ no menu do Omarchy (`Super + Space`), e _Remover > Jogos_ desfaz qualquer um deles. Depois de instalados, inicia cada um ao escrever o nome dele lá, como qualquer outra aplicação.

| Instalador | Para que serve | Máquinas |
| --- | --- | --- |
| [Steam](#steam) | A sua biblioteca Steam, com jogos do Windows a correr através do Proton | Todas |
| [Epic Games](#epic-games) | O Epic Games Launcher, incluindo o Fortnite | Apenas x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Apenas x86 |
| [Lutris](#lutris-windows-games) | Jogos do Windows de lojas como a EA e a Ubisoft Connect | Apenas x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming e a sua biblioteca Epic | Apenas x86 |
| [RetroArch](#retroarch) | Emulação dos sistemas clássicos | Todas |
| [Minecraft](#minecraft) | Minecraft | Apenas x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Transmissão na nuvem da Microsoft | Todas |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Transmissão na nuvem da NVIDIA | Apenas x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Transmissão a partir do seu próprio PC de jogos | Todas |
| [Comandos da Xbox](#xbox-controllers) | Uma correção para comandos sem fios que não emparelham | Todas |

Enquanto um jogo estiver em foco, o cursor do rato sai do caminho: esconde-se depois de alguns segundos parado e volta quando mexe o rato. Dá jeito quando joga com um comando.

## Steam

Instale o [Steam](https://store.steampowered.com/) com _Instalar > Jogos > Steam_.

Tenha em atenção que o Steam pode demorar 10-20 segundos a arrancar e não vai dar qualquer indicação visual de que está a carregar.

![A loja Steam a correr no Omarchy](images/gaming-steam.webp)

## Epic Games

Instale o [Epic Games Launcher](https://launcher.epicgames.com/) com _Instalar > Jogos > Epic Games_.

### Fortnite

O Fortnite corre no Omarchy na versão beta para Linux da Epic, em PCs Intel e AMD com o Secure Boot configurado:

1. Configure o [Secure Boot](49-security.md#secure-boot).
2. Instale o Epic Games Launcher, inicie sessão e instale o Fortnite.
3. Inicie o Fortnite e siga as indicações do Easy Anti-Cheat que forem apresentadas.

Os torneios ainda não estão disponíveis na versão beta para Linux. Consulte as [Perguntas frequentes da Epic sobre a versão beta para Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instale o [Battle.net](https://eu.shop.battle.net/en-us) com _Instalar > Jogos > Battle.net_. Isto dá-lhe títulos como Diablo, Starcraft e World of Warcraft numa instalação autónoma a correr com GE-Proton (uma versão do Proton feita pela comunidade), pelo que não é preciso Steam, Lutris nem Heroic.

![O StarCraft a correr através do Battle.net](images/gaming-starcraft.webp)

## Lutris (jogos do Windows)

Instale o [Lutris](https://lutris.net/) com _Instalar > Jogos > Lutris_. O Lutris é a forma de jogar jogos do Windows de lojas como a EA e a Ubisoft Connect que não têm instalador próprio aqui.

A instalação é um pouco atribulada e, por vezes, parece que não está a acontecer nada. Tenha paciência, está a trabalhar em segundo plano.

## Heroic Launcher

Instale o [Heroic Launcher](https://heroicgameslauncher.com/) com _Instalar > Jogos > Heroic Launcher_. O Heroic é um lançador de código aberto para jogos da GOG e da Amazon Prime Gaming, e também pode correr a sua biblioteca da Epic Games.

Tal como o Lutris, pode parecer lento e pouco polido enquanto está a instalar jogos. Dê-lhe tempo.

## RetroArch

Instale o [RetroArch](https://www.retroarch.com/) com _Instalar > Jogos > RetroArch_. Vem com o conjunto completo de núcleos libretro (os próprios emuladores), pelo que todos os sistemas clássicos estão cobertos.

O RetroArch vem totalmente pré-configurado com o belíssimo shader CRT Royale para aquele visual retro perfeito. O menu é um pôr do sol em pixel-art sobre uma grelha néon, desenhado nas cores do seu tema atual, com a arte da caixa ao lado de cada jogo depois de analisar os seus ROMs. Mude de tema e o menu acompanha-o na próxima vez que iniciar o RetroArch.

Para começar:

1. Coloque os seus ficheiros BIOS em `~/Games/bios` e os seus ROMs em `~/Games/roms`.
2. Inicie o RetroArch premindo `Super + Space` e escrevendo `retro`.
3. Analise o diretório `~/Games/roms` e está pronto para jogar.

Também pode dar a um jogo favorito a sua própria entrada no menu do Omarchy com _Instalar > Jogos > Lançador de Jogos do RetroArch_, que lhe permite escolher um núcleo e um ROM e saltar diretamente para o jogo a partir de `Super + Space`.

![Um jogo arcade a correr no RetroArch com um filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Instale o Minecraft com _Instalar > Jogos > Minecraft_.

Tal como o Steam, pode demorar algum tempo, depois de iniciar sessão ou de arrancar, até aparecer o ecrã seguinte, e não vai ter qualquer indicação enquanto espera.

![O lançador do Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instale a aplicação web Xbox Cloud Gaming com _Instalar > Jogos > Xbox Cloud Gaming_. É «apenas» uma aplicação web para o serviço, mas arranca depressa e corre muito bem a 1080p.

Onde o serviço está disponível, o Fortnite é transmitido gratuitamente com uma conta Microsoft, e os planos Game Pass com jogo na nuvem abrem o resto do catálogo.

![A biblioteca do Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instale o serviço de jogos na nuvem [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) com _Instalar > Jogos > NVIDIA GeForce NOW_. Outra excelente forma de jogar títulos que não estão disponíveis de forma nativa no Linux.

![A biblioteca de jogos do NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (transmissão de jogos a partir de um PC)

Instale o [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) com _Instalar > Jogos > Moonlight_ e pode transmitir jogos a partir de um PC com Windows a correr o [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se ambas as máquinas estiverem ligadas por cabo, a transmissão parece local. Defina a resolução nativa, 120Hz e a taxa de bits máxima, e pode jogar jogos exclusivos do Windows, como Valorant ou Call of Duty, a partir do seu ambiente de trabalho Omarchy.

Também pode transformar uma máquina com Omarchy no anfitrião ao executar `omarchy install service sunshine`, o que instala o Sunshine e abre as portas de transmissão do Moonlight para a sua LAN e para o Tailscale.

## Portáteis com duas GPUs

Alguns portáteis de jogos, como o ASUS ROG Zephyrus G14, têm uma GPU integrada, que consome pouca energia, e uma GPU dedicada para jogos. Nesses casos, o menu do Omarchy tem um interruptor em _Acionador > Hardware_ (`Super + Ctrl + H`):

- _Mudar para iGPU_ utiliza apenas a GPU integrada e mantém a dedicada desligada. É a opção para a duração da bateria.
- _Mudar para dGPU_ volta ao modo híbrido, em que a GPU dedicada fica disponível para jogos.

Só é mostrada a opção em que não se encontra. Ao escolhê-la, é-lhe pedido que confirme e, em seguida, o sistema reinicia, uma vez que a alteração só produz efeito com um arranque novo. Na primeira vez, também instala a ferramenta `supergfxctl`, que faz a mudança.

A partir de um terminal, `omarchy device gpu hybrid` faz o mesmo. Numa máquina com uma única GPU, a entrada nem sequer aparece no menu.

## Comandos da Xbox

Os comandos da Xbox simplesmente funcionam. Ligue um com um cabo USB ou emparelhe-o por Bluetooth (`Super + Ctrl + B`).

Se um comando sem fios continuar a piscar depois de emparelhado, execute _Instalar > Jogos > Comandos da Xbox_ se estiver lá, depois esqueça o comando e volte a emparelhá-lo. Outros dispositivos Bluetooth também poderão ter de ser emparelhados novamente.

Se instalou outro kernel ou impediu que o kernel do Omarchy fosse atualizado, _Instalar > Jogos > Comandos da Xbox_ adiciona suporte Bluetooth que só funciona com o [Secure Boot](49-security.md#secure-boot) desativado. Para mudar para o controlador assinado, volte a usar apenas o kernel do Omarchy, deixe-o atualizar e, depois, execute `omarchy install gaming xbox-controllers`.
