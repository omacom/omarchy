# Hardware compatible y máquinas virtuales

En una PC con un procesador Intel o AMD, instalas Omarchy con la ISO x86 como se describe en [Instalar Omarchy](02-getting-started.md). Este capítulo cubre todo lo demás: las máquinas ARM y las Mac compatibles con Omarchy, cómo probarlo en una máquina virtual y los proyectos de la comunidad que lo llevan más lejos.

## Máquinas compatibles

| Máquina | Cómo instalar | Notas |
| --- | --- | --- |
| Macs con Apple Silicon (M1, M2, M3 y la MacBook Neo) | Desde macOS, junto a macOS | Consulta [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs con Intel | ISO x86 | Reemplaza macOS. Consulta [Macs con Intel](05-mac-support.md#intel-macs) |
| Laptops NVIDIA RTX Spark | ISO ARM | Consulta [abajo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Consulta [abajo](#nvidia-dgx-spark) |
| Laptops Snapdragon | ISO Snapdragon | Consulta [abajo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth y pantallas hasta 1440p |

### NVIDIA RTX Spark laptops

La ASUS ProArt P14 y la Dell XPS 16 Creator Edition son totalmente compatibles. Instálalas con la ISO ARM, como en [Instalar Omarchy](02-getting-started.md).

Primero actualiza el firmware de la laptop: con firmware preliminar, la GPU NVIDIA no puede iniciar y el procesador dibuja el escritorio en su lugar.

### NVIDIA DGX Spark

La DGX Spark ejecuta el escritorio completo de Omarchy, así que puede ser tu computadora de todos los días y también una máquina para [modelos locales](32-ai.md#local-models). Instálala con la ISO ARM. La suspensión y la hibernación están desactivadas en esta máquina; consulta [energía, suspensión e hibernación](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Instálalas con la ISO Snapdragon. Omarchy instala el firmware de sonido, batería y gráficos para tu modelo, así que funciona incluso en una máquina que nunca tuvo Windows.

Las opciones estrella son la **ASUS Zenbook A14** y la **Zenbook A16**, con la **Lenovo Yoga Slim 7x** justo detrás. Todos los modelos verificados:

| Generación | Modelos |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) y Zenbook A16; HP OmniBook Ultra 14 y OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) e IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" y 15") y Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 y S 16, y ProArt PZ13; Dell XPS 13 9345 (incluida Googlebook) e Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 y OmniBook 3 (14-hz0 y 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" y 15"), Surface Pro 11 y Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" y 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Consulta [Are We ARM Yet?](https://arewearmyet.com/) para saber más.

### Raspberry Pi 4

La Raspberry Pi 4 Model B ejecuta Omarchy desde la ISO ARM, con Bluetooth y pantallas hasta 1440p.

## Máquinas virtuales

Una máquina virtual (VM) te permite probar Omarchy dentro del sistema operativo que ya usas, sin instalar nada en tu disco.

| Dónde | Cómo |
| --- | --- |
| Mac con Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) ejecuta Omarchy en una máquina virtual en cualquier Mac con Apple Silicon con macOS 15 o posterior, sin tener que particionar ni instalar nada junto a macOS |
| VirtualBox | [También puedes ejecutar Omarchy ahí dentro](https://github.com/omacom/omarchy/discussions/176), pero probablemente el rendimiento no será muy bueno |
| VMware Workstation en Windows 11 | [Omarchy también se ha configurado ahí dentro](https://github.com/omacom/omarchy/discussions/572) |

También puedes probar Omarchy en una PC real sin instalarlo: presiona `Space` en la pantalla de bienvenida del instalador, como se describe en [Instalar Omarchy](02-getting-started.md).

## Proyectos de la comunidad

Estos los hacen miembros de la comunidad, no el propio Omarchy.

### Steam Deck

La Steam Deck funciona con Arch, lo que significa que puedes ejecutar Omarchy en tu Steam Deck. Altynbek Orumbayev tiene [un script de configuración completo y una explicación de cómo hacerlo](https://github.com/aorumbayev/deckarchy). ¡Qué genial es eso!

### NixOS

Omarchy en realidad es Arch + Hyprland, pero Henry Sipp ha [llevado la esencia de la configuración a NixOS](https://github.com/henrysipp/omarchy-nix). Así que si ya te tragaste la píldora de Nix, este es un buen punto de partida. Puede que se mantenga al día con los cambios más recientes de Omarchy o puede que no, ¡pero aun así está bastante genial!

## ¡Otra cosa!

Si estás tratando de hacer funcionar Omarchy en una configuración que no se cubre aquí, únete al canal #omarchy-on-other en [el Discord de la comunidad](https://discord.gg/tXFUdasqhY).
