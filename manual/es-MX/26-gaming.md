# Juegos

Omarchy no es solo para la _pRoDUcTiViDaD_, también es para divertirse, ¿y qué hay más divertido que jugar? Omarchy incluye todo un conjunto de opciones para jugar: Steam y RetroArch para juegos nativos y retro, Epic Games Launcher, Battle.net, Lutris y Heroic para tiendas que no son Steam, Moonlight para streaming desde una PC, Xbox Cloud Gaming + NVIDIA GeForce NOW para jugar en la nube, además del clásico Minecraft.

Gracias al increíble trabajo de Valve en [la capa de compatibilidad Proton](https://en.wikipedia.org/wiki/Proton_(software)), ahora hay decenas de miles de juegos modernos que se pueden jugar en Linux. Ah, ¿y sabías que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realidad usa Arch?

Todos los instaladores de juegos están en _Instalar > Juegos_ en el menú de Omarchy (`Super + Space`). Si alguna vez quieres deshacer una instalación, usa _Eliminar > Juegos_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris y Heroic solo se ofrecen en equipos x86.

Mientras un juego tiene el foco, el cursor del mouse se quita del camino: se oculta después de un par de segundos sin moverse y vuelve a aparecer cuando mueves el mouse. Muy útil cuando juegas con un control.

## Steam

Instala [Steam](https://store.steampowered.com/) seleccionando _Instalar > Juegos > Steam_ en el menú de Omarchy (`Super + Space`).

Después de instalarlo, podrás iniciar Steam con `Super + Space`.

Ten en cuenta que Steam puede tardar de 10 a 20 segundos en iniciarse y no va a mostrar ninguna señal visual de que está cargando.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instala el [Epic Games Launcher](https://launcher.epicgames.com/) seleccionando _Instalar > Juegos > Epic Games_ en el menú de Omarchy (`Super + Space`). Es el propio launcher nativo de Epic para Linux, todavía en versión preliminar, y configura Proton por sí solo la primera vez que un juego de Windows lo necesita. Los juegos que dependen de sistemas antitrampas, como Fortnite, todavía no funcionan en Linux.

## RetroArch

Instala [RetroArch](https://www.retroarch.com/) seleccionando _Instalar > Juegos > RetroArch_ en el menú de Omarchy (`Super + Space`). Incluye el conjunto completo de núcleos libretro, así que todos los sistemas clásicos están cubiertos.

RetroArch viene totalmente preconfigurado con el hermoso shader CRT Royale para ese aspecto retro perfecto.

Para empezar:

1. Coloca tus archivos BIOS en `~/Games/bios` y tus ROMs en `~/Games/roms`.
2. Inicia RetroArch con `Super + Space` y escribe `retro`.
3. Escanea el directorio `~/Games/roms` y ya estás listo para jugar.

También puedes darle a un juego favorito su propia entrada en el lanzador de aplicaciones con _Instalar > Juegos > Lanzador de juegos de RetroArch_, que te permite elegir un núcleo y una ROM, y entrar directo al juego desde `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instala la aplicación web de Xbox Cloud Gaming seleccionando _Instalar > Juegos > Xbox Cloud Gaming_ en el menú de Omarchy (`Super + Space`). Es "solo" una aplicación web para el servicio, pero inicia rápido y funciona muy bien a 1080p.

Si ya tienes Xbox Game Pass, esta es una buena manera de jugar Fortnite y otros títulos que no puedes ejecutar de forma nativa en Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instala el servicio de juegos en la nube [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionando _Instalar > Juegos > NVIDIA GeForce NOW_ en el menú de Omarchy (`Super + Space`). Otra excelente manera de jugar títulos que no están disponibles de forma nativa en Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instala Minecraft seleccionando _Instalar > Juegos > Minecraft_ en el menú de Omarchy (`Super + Space`).

Al igual que Steam, ten en cuenta que puede tardar un rato en aparecer la siguiente pantalla después de iniciar sesión o de abrirlo, y no vas a recibir ninguna señal mientras esperas.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controles de Xbox

Instala el soporte para controles de Xbox por Bluetooth seleccionando _Instalar > Juegos > Controles de Xbox_ en el menú de Omarchy (`Super + Space`). Enlaza los controles por Bluetooth (`Super + Ctrl + B`) y funcionarán en todos tus juegos. No necesitas esto si simplemente conectas tu control con un cable USB-C.

## Moonlight (streaming de juegos desde una PC)

Instala el [cliente Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionando _Instalar > Juegos > Moonlight_ en el menú de Omarchy (`Super + Space`), y podrás transmitir juegos desde una PC con Windows que ejecute [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si tanto tu equipo con Omarchy como la PC remota para jugar están conectados por cable, la experiencia es indistinguible de jugar localmente. Sube la resolución a la nativa, ajusta la frecuencia de actualización a 120Hz y lleva la tasa de bits al máximo: esta es la mejor manera de jugar shooters competitivos como Fortnite en Linux.

También puedes convertir un equipo con Omarchy en el anfitrión ejecutando `omarchy install service sunshine`, lo que instala Sunshine y abre los puertos de streaming de Moonlight para tu LAN y Tailscale.

## Battle.net

Instala [Battle.net](https://eu.shop.battle.net/en-us) seleccionando _Instalar > Juegos > Battle.net_ en el menú de Omarchy (`Super + Space`). Esto te da títulos como Diablo, Starcraft y World of Warcraft en una instalación independiente que se ejecuta bajo GE-Proton, sin necesidad de Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (juegos de Windows)

Instala [Lutris](https://lutris.net/) seleccionando _Instalar > Juegos > Lutris_ en el menú de Omarchy (`Super + Space`). Lutris es la manera de jugar títulos de Windows de tiendas como EA y Ubisoft Connect que no tienen su propio instalador arriba.

La instalación es un poco torpe y a veces parece que no está pasando nada: solo ten paciencia, está trabajando en segundo plano.

## Heroic Launcher

Instala el [Heroic Launcher](https://heroicgameslauncher.com/) seleccionando _Instalar > Juegos > Heroic Launcher_ en el menú de Omarchy (`Super + Space`). Heroic es un launcher de código abierto para juegos de GOG y Amazon Prime Gaming, y también puede ejecutar tu biblioteca de Epic Games.

Al igual que Lutris, puede sentirse lento y torpe mientras instala juegos. Dale tiempo.
