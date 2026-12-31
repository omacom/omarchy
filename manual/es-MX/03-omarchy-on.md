# Hardware compatible y máquinas virtuales

En una PC con un procesador Intel o AMD, instalas Omarchy con la ISO x86 como se describe en [Instalar Omarchy](02-getting-started.md). Este capítulo cubre todo lo demás: las máquinas ARM y las Macs compatibles con Omarchy, cómo probarlo en una máquina virtual y los proyectos de la comunidad que lo llevan más lejos.

## Máquinas compatibles

| Máquina | Cómo instalarla | Notas |
| --- | --- | --- |
| Macs con Apple Silicon (M1, M2, M3 y la MacBook Neo) | Desde macOS, junto a macOS | Consulta [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs con Intel | ISO x86 | Reemplaza macOS. Consulta [Macs con Intel](05-mac-support.md#intel-macs) |
| Laptops NVIDIA RTX Spark | ISO ARM | Consulta [abajo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Consulta [abajo](#nvidia-dgx-spark) |
| Laptops Snapdragon | ISO Snapdragon | Consulta [abajo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth y pantallas de hasta 1440p |

### Laptops NVIDIA RTX Spark

La ASUS ProArt P14 y la Dell XPS 16 Creator Edition son totalmente compatibles. Instálala con la ISO ARM, como se describe en [Instalar Omarchy](02-getting-started.md).

Actualiza primero el firmware de la laptop: con el firmware preliminar, la GPU NVIDIA no puede iniciar y el escritorio lo dibuja el procesador.

### NVIDIA DGX Spark

La DGX Spark ejecuta el escritorio completo de Omarchy, así que puede ser tu computadora de todos los días y también una máquina para [modelos locales](32-ai.md#local-models). Instálala con la ISO ARM. La suspensión y la hibernación están desactivadas en esta máquina; consulta [energía, suspensión e hibernación](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptops Snapdragon

Instálala con la ISO Snapdragon. Omarchy instala el firmware de sonido, batería y gráficos para tu modelo, así que funciona incluso en una máquina que nunca tuvo Windows.

Las opciones insignia son la **ASUS Zenbook A14** y la **Zenbook A16**, con la **Lenovo Yoga Slim 7x** justo detrás. Todos los modelos verificados:

| Generación | Modelos |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) y Zenbook A16; HP OmniBook Ultra 14 y OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 y Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" y 15") y Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 y S 16, y ProArt PZ13; Dell XPS 13 9345 (incluida Googlebook) e Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 y OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" y 15"), Surface Pro 11 y Surface Pro de 12 pulgadas; Samsung Galaxy Book4 Edge 14" y 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Consulta [Are We ARM Yet?](https://arewearmyet.com/) para obtener más información.

### Raspberry Pi 4

La Raspberry Pi 4 Model B ejecuta Omarchy desde la ISO ARM, con Bluetooth y pantallas de hasta 1440p.

## Máquinas virtuales

Una máquina virtual (VM) te permite probar Omarchy dentro del sistema operativo que ya usas, sin instalar nada en tu disco.

| Dónde | Cómo |
| --- | --- |
| Mac con Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) ejecuta Omarchy en una máquina virtual en cualquier Mac con Apple Silicon con macOS 15 o más reciente, sin nada que particionar ni instalar junto a macOS |
| VirtualBox | [También puedes ejecutar Omarchy dentro de eso](https://github.com/omacom/omarchy/discussions/176), pero probablemente el rendimiento no será muy bueno |
| VMware Workstation en Windows 11 | [Omarchy también se ha configurado dentro de eso](https://github.com/omacom/omarchy/discussions/572) |

También puedes probar Omarchy en una PC real sin instalarlo: presiona `Space` en la pantalla de bienvenida del instalador, como se describe en [Instalar Omarchy](02-getting-started.md).

## Proyectos de la comunidad

Estos los hacen miembros de la comunidad, no el propio Omarchy.

### Steam Deck

La Steam Deck funciona con Arch, lo que significa que puedes ejecutar Omarchy en tu Steam Deck. Altynbek Orumbayev tiene [un script de configuración completo y una explicación de cómo hacerlo](https://github.com/aorumbayev/deckarchy). ¡Qué padre!

### NixOS

Omarchy en realidad es Arch + Hyprland, pero Henry Sipp ha [llevado la esencia de esta configuración a NixOS](https://github.com/henrysipp/omarchy-nix). Así que si ya te convertiste a Nix, este es un buen punto de partida. Puede que se mantenga actualizado con los últimos cambios de Omarchy o puede que no, ¡pero de todos modos está bastante padre!

## ¡Algo más!

Si estás tratando de que Omarchy funcione en una configuración que no se incluye aquí, únete al canal #omarchy-on-other en [el Discord de la comunidad](https://discord.gg/tXFUdasqhY).
