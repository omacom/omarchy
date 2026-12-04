# Juegos

Omarchy no es solo para la _pRoDUcTiViDaD_, también es para divertirse, ¿y qué hay más divertido que jugar? Omarchy trae todo un paquete de opciones para jugar — Steam y RetroArch para juego nativo y retro, Epic Games Launcher, Battle.net, Lutris y Heroic para tiendas fuera de Steam, Moonlight para streaming desde PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para la nube, además del infaltable Minecraft.

Gracias al increíble trabajo de Valve en [la capa de compatibilidad Proton](https://en.wikipedia.org/wiki/Proton_(software)), ahora hay decenas de miles de juegos modernos jugables en Linux. Ah, ¿y sabías que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realidad corre Arch?

Todos los instaladores de juegos están en _Install > Gaming_ en el menú de Omarchy (`Super + Space`). Si alguna vez quieres deshacer uno, usa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris y Heroic se ofrecen solo en máquinas x86.

Mientras un juego tiene el foco, el cursor del mouse se quita de en medio: se oculta después de un par de segundos sin moverse y vuelve cuando mueves el mouse. Muy útil cuando juegas con un control.

## Steam

Instala [Steam](https://store.steampowered.com/) seleccionando _Install > Gaming > Steam_ en el menú de Omarchy (`Super + Space`).

Después de instalarlo, podrás abrir Steam con `Super + Space`.

Ten en cuenta que Steam puede tardar 10-20 segundos en arrancar y no te va a mostrar ninguna señal visual de que está cargando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala [Epic Games Launcher](https://launcher.epicgames.com/) seleccionando _Install > Gaming > Epic Games_ en el menú de Omarchy (`Super + Space`).

### Fortnite

Fortnite corre en Omarchy en la beta de Linux de Epic, en PCs Intel y AMD con Secure Boot configurado:

1. Configura [Secure Boot](48-security.md#secure-boot).
2. Instala Epic Games Launcher, inicia sesión e instala Fortnite.
3. Abre Fortnite y sigue cualquier indicación de Easy Anti-Cheat.

Los torneos todavía no están disponibles en la beta de Linux. Consulta las [preguntas frecuentes de la beta de Linux de Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instala [RetroArch](https://www.retroarch.com/) seleccionando _Install > Gaming > RetroArch_ en el menú de Omarchy (`Super + Space`). Viene con el conjunto completo de núcleos libretro, así que todos los sistemas clásicos están cubiertos.

RetroArch viene totalmente preconfigurado con el hermoso shader CRT Royale para ese look retro perfecto. Su menú es un atardecer en pixel art sobre una rejilla de neón, dibujado con los colores de tu tema actual, con el arte de caja junto a cada juego una vez que escaneaste tus ROMs. Cambia de tema y el menú lo seguirá la próxima vez que abras RetroArch.

Para empezar:

1. Deja tus archivos BIOS en `~/Games/bios` y tus ROMs en `~/Games/roms`.
2. Abre RetroArch con `Super + Space` y escribiendo `retro`.
3. Escanea el directorio `~/Games/roms` y ya estás listo para jugar.

También puedes darle a un juego favorito su propia entrada en el lanzador de aplicaciones con _Install > Gaming > RetroArch Game Launcher_, que te permite elegir un núcleo y un ROM, y entrar directo al juego desde `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala la web app de Xbox Cloud Gaming seleccionando _Install > Gaming > Xbox Cloud Gaming_ en el menú de Omarchy (`Super + Space`). Es "solo" una web app para el servicio, pero arranca rápido y corre muy bien a 1080p.

Donde el servicio está disponible, Fortnite se transmite gratis con una cuenta de Microsoft, y los planes de Game Pass con juego en la nube abren el resto del catálogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala el servicio de juego en la nube [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionando _Install > Gaming > NVIDIA GeForce NOW_ en el menú de Omarchy (`Super + Space`). Otra excelente forma de jugar títulos que no están disponibles de forma nativa en Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala Minecraft seleccionando _Install > Gaming > Minecraft_ en el menú de Omarchy (`Super + Space`).

Como con Steam, ten en cuenta que puede tardar un rato después de iniciar sesión o arrancar para que aparezca la siguiente pantalla, y no vas a recibir ninguna señal mientras esperas.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles de Xbox

Los controles de Xbox simplemente funcionan. Conecta uno con un cable USB o enlázalo por Bluetooth (`Super + Ctrl + B`).

Si un control inalámbrico sigue parpadeando después de enlazarlo, ejecuta _Install > Gaming > Xbox Controllers_ en el menú de Omarchy (`Super + Space`) si está ahí, luego olvida el control y enlázalo de nuevo. Es posible que otros dispositivos Bluetooth también necesiten enlazarse de nuevo.

Si instalaste otro kernel o evitaste que el kernel de Omarchy se actualizara, _Install > Gaming > Xbox Controllers_ agrega soporte Bluetooth para usarlo con Secure Boot desactivado. Para cambiar al controlador firmado, vuelve solo al kernel de Omarchy, deja que se actualice y luego ejecuta `omarchy install gaming xbox-controllers`.

## Moonlight (streaming de juegos desde una PC)

Instala el [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionando _Install > Gaming > Moonlight_ en el menú de Omarchy (`Super + Space`), y podrás transmitir juegos desde una PC con Windows que ejecute [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si ambas máquinas están conectadas por cable, el stream se siente local. Configura la resolución nativa, 120Hz y el bitrate máximo, y podrás jugar juegos exclusivos de Windows como Valorant o Call of Duty desde tu escritorio Omarchy.

También puedes convertir una máquina Omarchy en el host ejecutando `omarchy install service sunshine`, que instala Sunshine y abre los puertos de streaming de Moonlight para tu LAN y Tailscale.

## Battle.net

Instala [Battle.net](https://eu.shop.battle.net/en-us) seleccionando _Install > Gaming > Battle.net_ en el menú de Omarchy (`Super + Space`). Esto te da títulos como Diablo, Starcraft y World of Warcraft como una instalación independiente que corre bajo GE-Proton — no necesitas Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (juegos de Windows)

Instala [Lutris](https://lutris.net/) seleccionando _Install > Gaming > Lutris_ en el menú de Omarchy (`Super + Space`). Lutris es la forma de jugar juegos de Windows de tiendas como EA y Ubisoft Connect que no tienen su propio instalador arriba.

La instalación es un poco torpe y a veces parece que no está pasando nada — solo ten paciencia, está trabajando en segundo plano.

## Heroic Launcher

Instala [Heroic Launcher](https://heroicgameslauncher.com/) seleccionando _Install > Gaming > Heroic Launcher_ en el menú de Omarchy (`Super + Space`). Heroic es un lanzador de código abierto para juegos de GOG y Amazon Prime Gaming, y también puede correr tu biblioteca de Epic Games.

Como Lutris, puede sentirse lento y torpe mientras instala juegos. Dale tiempo.
