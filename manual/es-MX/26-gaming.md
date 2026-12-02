# Juegos

Omarchy no es solo para la _pRoDUcTiViDaD_, también es para divertirse, ¿y qué es más divertido que jugar? Omarchy incluye todo un conjunto de opciones para jugar — Steam y RetroArch para jugar de forma nativa y retro, el Epic Games Launcher, Battle.net, Lutris y Heroic para tiendas que no son de Steam, Moonlight para streaming desde una PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para la nube, además del siempre vigente Minecraft.

Gracias al increíble trabajo de Valve en [la capa de compatibilidad Proton](https://en.wikipedia.org/wiki/Proton_(software)), ahora hay decenas de miles de juegos modernos que se pueden jugar en Linux. Ah, ¿y sabías que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realidad usa Arch?

Todos los instaladores de juegos están en _Instalar > Juegos_ en el menú de Omarchy (`Super + Space`). Si alguna vez quieres deshacer uno, usa _Eliminar > Juegos_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris y Heroic solo se ofrecen en máquinas x86.

## Steam

Instala [Steam](https://store.steampowered.com/) seleccionando _Instalar > Juegos > Steam_ en el menú de Omarchy (`Super + Space`).

Después de instalarlo, podrás iniciar Steam con `Super + Space`.

Ten en cuenta que Steam puede tardar de 10 a 20 segundos en iniciarse, y no va a mostrar ninguna indicación visual de que está cargando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala el [Epic Games Launcher](https://launcher.epicgames.com/) seleccionando _Instalar > Juegos > Epic Games Launcher_ en el menú de Omarchy (`Super + Space`). Es el propio lanzador nativo de Epic para Linux, todavía en vista previa, y configura Proton por su cuenta la primera vez que un juego de Windows lo necesita. Los juegos que dependen de un sistema antitrampas, como Fortnite, todavía no funcionan en Linux.

## RetroArch

Instala [RetroArch](https://www.retroarch.com/) seleccionando _Instalar > Juegos > RetroArch_ en el menú de Omarchy (`Super + Space`). Viene con el conjunto completo de núcleos libretro, así que todos los sistemas clásicos están cubiertos.

RetroArch viene totalmente preconfigurado con el hermoso shader CRT Royale para ese aspecto retro perfecto.

Para empezar:

1. Coloca tus archivos BIOS en `~/Games/bios` y tus ROMs en `~/Games/roms`.
2. Inicia RetroArch con `Super + Space` y escribiendo `retro`.
3. Escanea el directorio `~/Games/roms` y ya estás listo para jugar.

También puedes darle a un juego favorito su propia entrada en el lanzador de aplicaciones con _Instalar > Juegos > RetroArch Game Launcher_, que te permite elegir un núcleo y una ROM, y entrar directo al juego desde `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala la aplicación web de Xbox Cloud Gaming seleccionando _Instalar > Juegos > Xbox Cloud Gaming_ en el menú de Omarchy (`Super + Space`). Es "solo" una aplicación web para el servicio, pero inicia rápido y funciona muy bien a 1080p.

Si ya tienes Xbox Game Pass, esta es una buena manera de jugar Fortnite y otros títulos que no puedes ejecutar de forma nativa en Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala el servicio de juegos en la nube [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionando _Instalar > Juegos > NVIDIA GeForce NOW_ en el menú de Omarchy (`Super + Space`). Otra gran manera de jugar títulos que no están disponibles de forma nativa en Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala Minecraft seleccionando _Instalar > Juegos > Minecraft_ en el menú de Omarchy (`Super + Space`).

Al igual que Steam, ten en cuenta que puede tardar un rato después de iniciar sesión o de arrancar para que aparezca la siguiente pantalla, y no vas a recibir ninguna indicación mientras esperas.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles de Xbox

Instala el soporte para controles de Xbox por Bluetooth seleccionando _Instalar > Juegos > Xbox Controllers_ en el menú de Omarchy (`Super + Space`). Empareja los controles por Bluetooth (`Super + Ctrl + B`) y funcionarán en todos tus juegos. No necesitas esto si solo vas a conectar tu control con un cable USB-C.

## Moonlight (streaming de juegos desde una PC)

Instala el [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionando _Instalar > Juegos > Moonlight_ en el menú de Omarchy (`Super + Space`), y podrás transmitir juegos desde una PC con Windows que ejecute [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si tanto tu máquina con Omarchy como la PC remota para jugar están conectadas por cable, la experiencia es indistinguible de jugar localmente. Sube la resolución hasta la nativa, ajusta la frecuencia de actualización a 120Hz y pon la tasa de bits al máximo — esta es la mejor manera de jugar shooters competitivos como Fortnite en Linux.

También puedes convertir una máquina con Omarchy en el host ejecutando `omarchy install service sunshine`, que instala Sunshine y abre los puertos de streaming de Moonlight para tu LAN y Tailscale.

## Battle.net

Instala [Battle.net](https://eu.shop.battle.net/en-us) seleccionando _Instalar > Juegos > Battle.net_ en el menú de Omarchy (`Super + Space`). Esto te da títulos como Diablo, Starcraft y World of Warcraft como una instalación independiente que se ejecuta con GE-Proton — no necesitas Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (juegos de Windows)

Instala [Lutris](https://lutris.net/) seleccionando _Instalar > Juegos > Lutris_ en el menú de Omarchy (`Super + Space`). Lutris es la manera de jugar juegos de Windows de tiendas como EA y Ubisoft Connect que no tienen su propio instalador arriba.

La instalación es un poco tosca y a veces parece que no está pasando nada — solo ten paciencia, está trabajando en segundo plano.

## Heroic Launcher

Instala el [Heroic Launcher](https://heroicgameslauncher.com/) seleccionando _Instalar > Juegos > Heroic Launcher_ en el menú de Omarchy (`Super + Space`). Heroic es un lanzador de código abierto para juegos de GOG y Amazon Prime Gaming, y también puede ejecutar tu biblioteca de Epic Games.

Al igual que Lutris, puede sentirse lento y tosco mientras instala juegos. Dale tiempo.
