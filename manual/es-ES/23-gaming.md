# Videojuegos

Omarchy no es solo para la _pRoDUcTiVItY_, también es para divertirse, ¿y qué es más divertido que jugar? Gracias al increíble trabajo de Valve en [la capa de compatibilidad Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permite que los juegos de Windows corran en Linux, ahora hay decenas de miles de juegos modernos jugables aquí. Ah, ¿y sabías que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realidad corre Arch?

Todos los instaladores de juegos están en _Instalar > Juegos_ en el menú de Omarchy (`Super + Space`), y _Quitar > Juegos_ deshace cualquiera de ellos. Una vez instalado, inicias cada uno escribiendo su nombre ahí, como cualquier otra app.

| Instalador | Para qué sirve | Equipos |
| --- | --- | --- |
| [Steam](#steam) | Tu biblioteca de Steam, con juegos de Windows corriendo a través de Proton | Todos |
| [Epic Games](#epic-games) | El Epic Games Launcher, incluido Fortnite | Solo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Solo x86 |
| [Lutris](#lutris-windows-games) | Juegos de Windows de tiendas como EA y Ubisoft Connect | Solo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming y tu biblioteca de Epic | Solo x86 |
| [RetroArch](#retroarch) | Emulación de los sistemas clásicos | Todos |
| [Minecraft](#minecraft) | Minecraft | Solo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming en la nube desde Microsoft | Todos |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming en la nube desde NVIDIA | Solo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming desde tu propia PC gamer | Todos |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope y GameMode | Todos |
| [Xbox Controllers](#xbox-controllers) | Una solución para controles inalámbricos que no se emparejan | Todos |

Mientras un juego tiene el foco, el cursor del mouse se quita del camino: se oculta después de un par de segundos sin moverse y vuelve cuando mueves el ratón. Muy útil cuando juegas con un control.

## Steam

Instala [Steam](https://store.steampowered.com/) con _Instalar > Juegos > Steam_.

Ten en cuenta que Steam puede tardar 10-20 segundos en iniciar, y no mostrará ninguna señal visual de que está cargando.

![La tienda de Steam corriendo en Omarchy](images/gaming-steam.webp)

## Epic Games

Instala el [Epic Games Launcher](https://launcher.epicgames.com/) con _Instalar > Juegos > Epic Games_.

### Fortnite

Fortnite corre en Omarchy en la beta para Linux de Epic, en PC con Intel y AMD con Secure Boot configurado:

1. Configura [Secure Boot](49-security.md#secure-boot).
2. Instala el Epic Games Launcher, inicia sesión e instala Fortnite.
3. Inicia Fortnite y sigue las indicaciones de Easy Anti-Cheat que aparezcan.

Los torneos todavía no están disponibles en la beta para Linux. Consulta las [preguntas frecuentes de la beta para Linux de Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instala [Battle.net](https://eu.shop.battle.net/en-us) con _Instalar > Juegos > Battle.net_. Esto te da títulos como Diablo, Starcraft y World of Warcraft como una instalación independiente que corre bajo GE-Proton (una compilación de Proton hecha por la comunidad), así que no necesitas Steam, Lutris ni Heroic.

![StarCraft corriendo a través de Battle.net](images/gaming-starcraft.webp)

## Lutris (juegos de Windows)

Instala [Lutris](https://lutris.net/) con _Instalar > Juegos > Lutris_. Lutris es la forma de jugar juegos de Windows de tiendas como EA y Ubisoft Connect que no tienen su propio instalador aquí.

La instalación es un poco tosca y a veces parece que no está pasando nada. Solo ten paciencia: está trabajando en segundo plano.

## Heroic Launcher

Instala el [Heroic Launcher](https://heroicgameslauncher.com/) con _Instalar > Juegos > Heroic Launcher_. Heroic es un launcher de código abierto para juegos de GOG y Amazon Prime Gaming, y también puede correr tu biblioteca de Epic Games.

Como Lutris, puede sentirse lento y tosco mientras instala juegos. Dale tiempo.

## RetroArch

Instala [RetroArch](https://www.retroarch.com/) con _Instalar > Juegos > RetroArch_. Viene con el conjunto completo de núcleos libretro (los emuladores en sí), así que todos los sistemas clásicos están cubiertos.

RetroArch viene totalmente preconfigurado con el hermoso shader CRT Royale para ese look retro perfecto. Su menú es una puesta de sol en pixel art sobre una cuadrícula neón, dibujada con los colores de tu tema actual, con el arte de caja junto a cada juego una vez que hayas escaneado tus ROMs. Cambia de tema y el menú lo seguirá la próxima vez que inicies RetroArch.

Para empezar:

1. Deja tus archivos BIOS en `~/Games/bios` y tus ROMs en `~/Games/roms`.
2. Inicia RetroArch presionando `Super + Space` y escribiendo `retro`.
3. Escanea el directorio `~/Games/roms` y ya estás listo para jugar.

También puedes darle a un juego favorito su propia entrada en el menú de Omarchy con _Instalar > Juegos > Lanzador de juegos RetroArch_, que te permite elegir un núcleo y un ROM, y entrar directo al juego desde `Super + Space`.

![Un juego arcade corriendo en RetroArch con un filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Instala Minecraft con _Instalar > Juegos > Minecraft_.

Como Steam, puede tardar un rato después de iniciar sesión o de arrancar para que aparezca la siguiente pantalla, y no vas a recibir ninguna indicación mientras esperas.

![El launcher de Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instala la app web de Xbox Cloud Gaming con _Instalar > Juegos > Xbox Cloud Gaming_. Es "solo" una app web para el servicio, pero inicia rápido y corre muy bien a 1080p.

Donde el servicio está disponible, Fortnite se transmite gratis con una cuenta de Microsoft, y los planes de Game Pass con juego en la nube abren el resto del catálogo.

![La biblioteca de Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instala el servicio de juego en la nube [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) con _Instalar > Juegos > NVIDIA GeForce NOW_. Otra gran forma de jugar títulos que no están disponibles de forma nativa en Linux.

![La biblioteca de juegos de NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming de juegos desde una PC)

Instala el [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) con _Instalar > Juegos > Moonlight_, y podrás transmitir juegos desde una PC con Windows que corra [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si ambas máquinas están conectadas por cable, el stream se siente local. Configura la resolución nativa, 120Hz y la tasa de bits máxima, y podrás jugar juegos exclusivos de Windows como Valorant o Call of Duty desde tu escritorio Omarchy.

También puedes convertir una máquina Omarchy en el host ejecutando `omarchy install service sunshine`, que instala Sunshine y abre los puertos de streaming de Moonlight para tu LAN y Tailscale.

## Gaming Tools

Instala MangoHud, Gamescope y GameMode de una sola vez con _Instalar > Juegos > Herramientas gaming_. Los usas desde las opciones de lanzamiento de un juego en Steam o en otro launcher:

| Opción de lanzamiento | Qué hace |
| --- | --- |
| `MANGOHUD=1 %command%` | Muestra un overlay con FPS y tiempos de cuadro |
| `gamemoderun %command%` | Le da prioridad de CPU al juego |
| `gamescope -f -- %command%` | Corre el juego en pantalla completa en su propio compositor pequeño, aislado del escritorio |

Cierra sesión y vuelve a entrar después de instalar para que GameMode pueda aplicar sus mejoras de prioridad.

## Portátiles con dos GPU

Algunas portátiles gamer, como la ASUS ROG Zephyrus G14, tienen tanto una GPU integrada que consume poca energía como una dedicada para juegos. En esas, el menú de Omarchy tiene un interruptor en _Activar > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ usa solo la GPU integrada y mantiene apagada la dedicada. Esa es la opción para ahorrar batería.
- _Switch to dGPU_ vuelve al modo híbrido, donde la GPU dedicada está disponible para juegos.

Solo se muestra la opción en la que no estás. Al elegirla te pide confirmación y luego reinicia, ya que el cambio solo surte efecto con un arranque nuevo. La primera vez, también instala la herramienta `supergfxctl` que hace el cambio.

Desde una terminal, `omarchy device gpu hybrid` hace lo mismo. En una máquina con una sola GPU, la entrada no está en el menú en absoluto.

## Mandos de Xbox

Los controles de Xbox simplemente funcionan. Conecta uno con un cable USB, o emparéjalo por Bluetooth (`Super + Ctrl + B`).

Si un control inalámbrico sigue parpadeando después de emparejarlo, ejecuta _Instalar > Juegos > Mandos Xbox_ si está ahí, luego olvida el control y vuelve a emparejarlo. Es posible que otros dispositivos Bluetooth también necesiten emparejarse de nuevo.

Si instalaste otro kernel o impediste que el kernel de Omarchy se actualizara, _Instalar > Juegos > Mandos Xbox_ añade soporte Bluetooth que solo funciona con [Secure Boot](49-security.md#secure-boot) desactivado. Para cambiar al controlador firmado, vuelve a usar solo el kernel de Omarchy, deja que se actualice y luego ejecuta `omarchy install gaming xbox-controllers`.
