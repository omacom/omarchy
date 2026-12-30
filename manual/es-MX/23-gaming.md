# Gaming

Omarchy no es solo para la _pRoDUcTiVItY_, también es para divertirte, ¿y qué es más divertido que gaming? Gracias al increíble trabajo de Valve en [la capa de compatibilidad Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permite que los juegos de Windows se ejecuten en Linux, ahora hay decenas de miles de juegos modernos jugables aquí. Ah, ¿y sabías que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realidad ejecuta Arch?

Todos los instaladores de gaming están en _Install > Gaming_ en el menú de Omarchy (`Super + Space`), y _Remove > Gaming_ deshace cualquiera de ellos. Una vez instalado, inicias cada uno escribiendo su nombre ahí, como cualquier otra app.

| Instalador | Para qué sirve | Equipos |
| --- | --- | --- |
| [Steam](#steam) | Tu biblioteca de Steam, con juegos de Windows ejecutándose a través de Proton | Todos |
| [Epic Games](#epic-games) | Epic Games Launcher, incluido Fortnite | Solo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Solo x86 |
| [Lutris](#lutris-windows-games) | Juegos de Windows de tiendas como EA y Ubisoft Connect | Solo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming y tu biblioteca de Epic | Solo x86 |
| [RetroArch](#retroarch) | Emulación de los sistemas clásicos | Todos |
| [Minecraft](#minecraft) | Minecraft | Solo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming en la nube de Microsoft | Todos |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming en la nube de NVIDIA | Solo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming desde tu propia PC para gaming | Todos |
| [Xbox Controllers](#xbox-controllers) | Una solución para controles inalámbricos que no se emparejan | Todos |

Mientras un juego tiene el foco, el cursor del mouse se quita del camino: se oculta después de un par de segundos sin moverse y vuelve cuando mueves el mouse. Muy útil cuando juegas con un control.

## Steam

Instala [Steam](https://store.steampowered.com/) con _Install > Gaming > Steam_.

Ten en cuenta que Steam puede tardar de 10 a 20 segundos en iniciar y no va a mostrar ninguna señal visual de que está cargando.

![La tienda de Steam ejecutándose en Omarchy](images/gaming-steam.webp)

## Epic Games

Instala [Epic Games Launcher](https://launcher.epicgames.com/) con _Install > Gaming > Epic Games_.

### Fortnite

Fortnite se ejecuta en Omarchy en la beta para Linux de Epic, en PC con Intel y AMD con Secure Boot configurado:

1. Configura [Secure Boot](49-security.md#secure-boot).
2. Instala Epic Games Launcher, inicia sesión e instala Fortnite.
3. Inicia Fortnite y sigue cualquier indicación de Easy Anti-Cheat.

Los torneos aún no están disponibles en la beta para Linux. Consulta las [preguntas frecuentes de la beta para Linux de Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instala [Battle.net](https://eu.shop.battle.net/en-us) con _Install > Gaming > Battle.net_. Esto te da títulos como Diablo, Starcraft y World of Warcraft como una instalación independiente que se ejecuta con GE-Proton (una compilación de Proton hecha por la comunidad), así que no necesitas Steam, Lutris ni Heroic.

![StarCraft ejecutándose a través de Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows games)

Instala [Lutris](https://lutris.net/) con _Install > Gaming > Lutris_. Lutris es la forma de jugar juegos de Windows de tiendas como EA y Ubisoft Connect que no tienen su propio instalador aquí.

La instalación es un poco tosca y a veces parece que no está pasando nada. Solo ten paciencia, está trabajando en segundo plano.

## Heroic Launcher

Instala [Heroic Launcher](https://heroicgameslauncher.com/) con _Install > Gaming > Heroic Launcher_. Heroic es un launcher de código abierto para juegos de GOG y Amazon Prime Gaming, y también puede ejecutar tu biblioteca de Epic Games.

Como Lutris, puede sentirse lento y tosco mientras instala juegos. Dale tiempo.

## RetroArch

Instala [RetroArch](https://www.retroarch.com/) con _Install > Gaming > RetroArch_. Viene con el conjunto completo de núcleos libretro (los emuladores en sí), así que todos los sistemas clásicos están cubiertos.

RetroArch viene totalmente preconfigurado con el hermoso shader CRT Royale para ese aspecto retro perfecto. Su menú es una puesta de sol en pixel art sobre una cuadrícula de neón, dibujada con los colores de tu tema actual, con el arte de caja junto a cada juego una vez que hayas escaneado tus ROMs. Cambia de tema y el menú lo seguirá la próxima vez que inicies RetroArch.

Para empezar:

1. Coloca tus archivos BIOS en `~/Games/bios` y tus ROMs en `~/Games/roms`.
2. Inicia RetroArch presionando `Super + Space` y escribiendo `retro`.
3. Escanea el directorio `~/Games/roms` y ya estás listo para jugar.

También puedes darle a un juego favorito su propia entrada en el menú de Omarchy con _Install > Gaming > RetroArch Game Launcher_, que te permite elegir un núcleo y un ROM, y saltar directo al juego desde `Super + Space`.

![Un juego arcade ejecutándose en RetroArch con un filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Instala Minecraft con _Install > Gaming > Minecraft_.

Como Steam, puede tardar un rato después de iniciar sesión o arrancar para que aparezca la siguiente pantalla, y no vas a recibir ninguna señal mientras esperas.

![El launcher de Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instala la app web de Xbox Cloud Gaming con _Install > Gaming > Xbox Cloud Gaming_. Es "solo" una app web para el servicio, pero inicia rápido y se ejecuta muy bien a 1080p.

Donde el servicio está disponible, Fortnite se transmite gratis con una cuenta de Microsoft, y los planes de Game Pass con juego en la nube abren el resto del catálogo.

![La biblioteca de Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instala el servicio de gaming en la nube [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) con _Install > Gaming > NVIDIA GeForce NOW_. Otra gran forma de jugar títulos que no están disponibles de forma nativa en Linux.

![La biblioteca de juegos de NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

Instala el [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) con _Install > Gaming > Moonlight_, y podrás transmitir juegos desde una PC con Windows que ejecute [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si ambas máquinas están conectadas por cable, el stream se siente local. Configura la resolución nativa, 120Hz y la tasa de bits máxima, y podrás jugar juegos exclusivos de Windows como Valorant o Call of Duty desde tu escritorio Omarchy.

También puedes convertir una máquina Omarchy en el host ejecutando `omarchy install service sunshine`, que instala Sunshine y abre los puertos de streaming de Moonlight para tu LAN y Tailscale.

## Laptops con dos GPUs

Algunas laptops para gaming, como la ASUS ROG Zephyrus G14, tienen tanto una GPU integrada que ahorra energía como una dedicada para juegos. En esas, el menú de Omarchy tiene un interruptor en _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ usa solo la GPU integrada y mantiene apagada la dedicada. Esa es la opción para la duración de la batería.
- _Switch to dGPU_ vuelve al modo híbrido, donde la GPU dedicada está disponible para juegos.

Solo se muestra la que no estás usando actualmente. Al elegirla te pide que confirmes, luego reinicia, ya que el cambio solo surte efecto con un arranque nuevo. La primera vez, también instala la herramienta `supergfxctl` que hace el cambio.

Desde una terminal, `omarchy device gpu hybrid` hace lo mismo. En una máquina con una sola GPU, la entrada ni siquiera está en el menú.

## Xbox Controllers

Los controles de Xbox simplemente funcionan. Conecta uno con un cable USB o emparéjalo por Bluetooth (`Super + Ctrl + B`).

Si un control inalámbrico sigue parpadeando después de emparejarse, ejecuta _Install > Gaming > Xbox Controllers_ si está ahí, luego olvida el control y emparéjalo de nuevo. Puede que otros dispositivos Bluetooth también necesiten emparejarse de nuevo.

Si instalaste otro kernel o impediste que el kernel de Omarchy se actualice, _Install > Gaming > Xbox Controllers_ agrega soporte Bluetooth que solo funciona con [Secure Boot](49-security.md#secure-boot) desactivado. Para cambiar al controlador firmado, vuelve solo al kernel de Omarchy, deja que se actualice y luego ejecuta `omarchy install gaming xbox-controllers`.
