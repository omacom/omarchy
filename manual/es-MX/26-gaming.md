# Juegos

Omarchy no es solo para la _pRoDUcTiViDaD_, también es para divertirse, ¿y qué es más divertido que jugar? Omarchy incluye todo un conjunto de opciones para juegos — Steam y RetroArch para jugar títulos nativos y retro, el Epic Games Launcher, Battle.net, Lutris y Heroic para tiendas que no son Steam, Moonlight para transmitir desde una PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para jugar en la nube, además del clásico Minecraft.

Gracias al increíble trabajo de Valve en [la capa de compatibilidad Proton](https://en.wikipedia.org/wiki/Proton_(software)), ahora hay decenas de miles de juegos modernos que se pueden jugar en Linux. Ah, ¿y sabías que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realidad usa Arch?

Todos los instaladores de juegos están en _Instalar > Juegos_ en el menú de Omarchy (`Super + Space`). Si alguna vez quieres deshacer una instalación, usa _Eliminar > Juegos_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris y Heroic solo se ofrecen en máquinas x86.

Mientras un juego tiene el foco, el cursor del mouse no estorba: se oculta después de un par de segundos sin moverse y reaparece cuando mueves el mouse. Es muy útil cuando juegas con un control.

## Steam

Instala [Steam](https://store.steampowered.com/) seleccionando _Instalar > Juegos > Steam_ en el menú de Omarchy (`Super + Space`).

Después de instalarlo, podrás iniciar Steam con `Super + Space`.

Ten en cuenta que Steam puede tardar de 10 a 20 segundos en iniciar y no te va a mostrar ninguna indicación visual de que está cargando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala el [Epic Games Launcher](https://launcher.epicgames.com/) seleccionando _Instalar > Juegos > Epic Games_ en el menú de Omarchy (`Super + Space`).

### Fortnite

Fortnite funciona en Omarchy en la beta de Linux de Epic, en PC Intel y AMD con Secure Boot configurado:

1. Configura [Secure Boot](48-security.md#secure-boot).
2. Instala el Epic Games Launcher, inicia sesión e instala Fortnite.
3. Inicia Fortnite y sigue las indicaciones de Easy Anti-Cheat que aparezcan.

Los torneos todavía no están disponibles en la beta de Linux. Consulta las [preguntas frecuentes de la beta de Linux de Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instala [RetroArch](https://www.retroarch.com/) seleccionando _Instalar > Juegos > RetroArch_ en el menú de Omarchy (`Super + Space`). Incluye el conjunto completo de núcleos libretro, así que todos los sistemas clásicos están cubiertos.

RetroArch viene totalmente preconfigurado con el hermoso shader CRT Royale para ese aspecto retro perfecto. Su menú es un atardecer en pixel art sobre una cuadrícula de neón, dibujado con los colores de tu tema actual, con la portada junto a cada juego una vez que hayas escaneado tus ROM. Cambia de tema y el menú se adaptará la próxima vez que inicies RetroArch.

Para empezar:

1. Deja tus archivos BIOS en `~/Games/bios` y tus ROM en `~/Games/roms`.
2. Inicia RetroArch con `Super + Space` y escribiendo `retro`.
3. Escanea el directorio `~/Games/roms` y ya estás listo para jugar.

También puedes darle a un juego favorito su propia entrada en el lanzador de aplicaciones con _Instalar > Juegos > Lanzador de juegos de RetroArch_, que te permite elegir un núcleo y un ROM, y entrar directo al juego desde `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala la aplicación web de Xbox Cloud Gaming seleccionando _Instalar > Juegos > Xbox Cloud Gaming_ en el menú de Omarchy (`Super + Space`). Es "solo" una aplicación web para el servicio, pero inicia rápido y funciona muy bien a 1080p.

Donde el servicio está disponible, Fortnite se transmite gratis con una cuenta de Microsoft, y los planes de Game Pass con juego en la nube abren el resto del catálogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala el servicio de juegos en la nube [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionando _Instalar > Juegos > NVIDIA GeForce NOW_ en el menú de Omarchy (`Super + Space`). Otra gran forma de jugar títulos que no están disponibles de forma nativa en Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala Minecraft seleccionando _Instalar > Juegos > Minecraft_ en el menú de Omarchy (`Super + Space`).

Al igual que Steam, ten en cuenta que puede tardar un rato en aparecer la siguiente pantalla después de iniciar sesión o de arrancar, y no vas a recibir ninguna indicación mientras esperas.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles Xbox

Los controles de Xbox simplemente funcionan. Conecta uno con un cable USB o enlázalo por Bluetooth (`Super + Ctrl + B`).

Si un control inalámbrico sigue parpadeando después de enlazarlo, ejecuta _Instalar > Juegos > Controles Xbox_ en el menú de Omarchy (`Super + Space`) si aparece ahí, luego olvida el control y vuelve a enlazarlo. Es posible que también tengas que volver a enlazar otros dispositivos Bluetooth.

Si instalaste otro kernel o impediste que el kernel de Omarchy se actualizara, _Instalar > Juegos > Controles Xbox_ agrega compatibilidad con Bluetooth para usarlo con Secure Boot desactivado. Para cambiar al controlador firmado, vuelve a usar solo el kernel de Omarchy, deja que se actualice y luego ejecuta `omarchy install gaming xbox-controllers`.

## Herramientas para juegos

Instala MangoHud, Gamescope y GameMode de una sola vez seleccionando _Instalar > Juegos > Herramientas para juegos_ en el menú de Omarchy (`Super + Space`). Úsalas desde las opciones de lanzamiento de un juego en Steam o en otro lanzador: `MANGOHUD=1 %command%` muestra una superposición con FPS y tiempos de cuadro, `gamemoderun %command%` le da prioridad de CPU al juego y `gamescope -f -- %command%` lo ejecuta en su propio microcompositor. Cierra sesión y vuelve a iniciarla después de instalarlas para que GameMode pueda aplicar sus aumentos de prioridad.

## Moonlight (transmisión de juegos desde una PC)

Instala el [cliente de Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionando _Instalar > Juegos > Moonlight_ en el menú de Omarchy (`Super + Space`), y podrás transmitir juegos desde una PC con Windows que ejecute [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si ambas máquinas están conectadas por cable, la transmisión se siente como si fuera local. Configura la resolución nativa, 120Hz y la tasa de bits máxima, y podrás jugar desde tu escritorio con Omarchy títulos exclusivos de Windows como Valorant o Call of Duty.

También puedes convertir una máquina con Omarchy en el host ejecutando `omarchy install service sunshine`, lo que instala Sunshine y abre los puertos de transmisión de Moonlight para tu LAN y Tailscale.

## Battle.net

Instala [Battle.net](https://eu.shop.battle.net/en-us) seleccionando _Instalar > Juegos > Battle.net_ en el menú de Omarchy (`Super + Space`). Esto te da títulos como Diablo, Starcraft y World of Warcraft como una instalación independiente que funciona con GE-Proton — no necesitas Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (juegos de Windows)

Instala [Lutris](https://lutris.net/) seleccionando _Instalar > Juegos > Lutris_ en el menú de Omarchy (`Super + Space`). Lutris es la forma de jugar juegos de Windows de tiendas como EA y Ubisoft Connect que no tienen su propio instalador arriba.

La instalación es un poco torpe y a veces parece que no está pasando nada — solo ten paciencia, está trabajando en segundo plano.

## Heroic Launcher

Instala el [Heroic Launcher](https://heroicgameslauncher.com/) seleccionando _Instalar > Juegos > Heroic Launcher_ en el menú de Omarchy (`Super + Space`). Heroic es un lanzador de código abierto para juegos de GOG y Amazon Prime Gaming, y también puede ejecutar tu biblioteca de Epic Games.

Como Lutris, se puede sentir lento y torpe mientras instala juegos. Dale tiempo.
