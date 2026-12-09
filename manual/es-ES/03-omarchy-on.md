# Hardware compatible y máquinas virtuales

En una PC con un procesador Intel o AMD, instalas Omarchy con la ISO x86 como se describe en [Instalar Omarchy](02-getting-started.md). Este capítulo cubre todo lo demás: las máquinas ARM y las Mac compatibles con Omarchy, cómo probarlo en una máquina virtual y los proyectos de la comunidad que lo llevan más lejos.

## Máquinas compatibles

| Máquina | Cómo instalar | Notas |
| --- | --- | --- |
| Macs con Apple Silicon (M1, M2, M3 y la MacBook Neo) | Desde macOS, junto a macOS | Consulta [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs con Intel | ISO x86 | Reemplaza macOS. Consulta [Macs con Intel](05-mac-support.md#intel-macs) |
| Portátiles NVIDIA RTX Spark | ISO ARM | Consulta [más abajo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Consulta [más abajo](#nvidia-dgx-spark) |
| Portátiles Snapdragon | ISO Snapdragon | Consulta [más abajo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth y pantallas hasta 1440p |

### Portátiles NVIDIA RTX Spark

La ASUS ProArt P14 y la Dell XPS 16 Creator Edition son totalmente compatibles. Instálalo con la ISO ARM, como en [Instalar Omarchy](02-getting-started.md).

Primero actualiza el firmware de el portátil: con el firmware preliminar, la GPU NVIDIA no puede iniciar y el escritorio lo dibuja el procesador en su lugar.

### NVIDIA DGX Spark

La DGX Spark ejecuta el escritorio completo de Omarchy, así que puede ser tu ordenador de todos los días y también una máquina para [modelos locales](32-ai.md#local-models). Instálalo con la ISO ARM. La suspensión y la hibernación están desactivadas en esta máquina; consulta [energía, suspensión e hibernación](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Portátiles Snapdragon

Instálalo con la ISO Snapdragon. Omarchy instala el firmware de sonido, batería y gráficos de tu modelo, así que funciona incluso en una máquina que nunca tuvo Windows.

| Qué tan bien | Modelos |
| --- | --- |
| Con mejor soporte | ASUS Zenbook A14 y Zenbook A16 |
| Justo detrás | Lenovo Yoga Slim 7x |
| También funcionan | ASUS Zenbook 14, Vivobook S 15 y S 16, y ProArt PZ13; Lenovo IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Portátil 7, Surface Portátil 8 y Surface Pro 11; HP OmniBook X 14 y OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Consulta [Are We ARM Yet?](https://arewearmyet.com/) para obtener más información.

### Raspberry Pi 4

La Raspberry Pi 4 Model B ejecuta Omarchy desde la ISO ARM, con Bluetooth y pantallas hasta 1440p.

## Máquinas virtuales

Una máquina virtual (VM) te permite probar Omarchy dentro del sistema operativo que ya usas, sin instalar nada en tu disco.

| Dónde | Cómo |
| --- | --- |
| Mac con Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) ejecuta Omarchy en una máquina virtual en cualquier Mac con Apple Silicon con macOS 15 o más reciente, sin nada que particionar ni instalar junto a macOS |
| VirtualBox | [También puedes ejecutar Omarchy ahí dentro](https://github.com/omacom/omarchy/discussions/176), pero el rendimiento probablemente no será muy bueno |
| VMware Workstation en Windows 11 | [Omarchy también se ha configurado ahí dentro](https://github.com/omacom/omarchy/discussions/572) |

También puedes probar Omarchy en una PC real sin instalarlo: pulsa `Space` en la pantalla de bienvenida del instalador, como se describe en [Instalar Omarchy](02-getting-started.md).

## Proyectos de la comunidad

Estos los crean miembros de la comunidad, no Omarchy mismo.

### Steam Deck

La Steam Deck funciona con Arch, lo que significa que puedes ejecutar Omarchy en tu Steam Deck. Altynbek Orumbayev tiene [un script de configuración completo y una explicación de cómo hacerlo](https://github.com/aorumbayev/deckarchy). ¡Qué pasada!

### NixOS

Omarchy en realidad es Arch + Hyprland, pero Henry Sipp ha [llevado la esencia de la configuración a NixOS](https://github.com/henrysipp/omarchy-nix). Así que si ya te has pasado a Nix, este es un buen punto de partida. Puede que no esté siempre al día con los últimos cambios de Omarchy, ¡pero aun así es genial!

## ¡Otra cosa!

Si estás tratando de hacer funcionar Omarchy en una configuración que no se cubre aquí, únete al canal #omarchy-on-other en [el Discord de la comunidad](https://discord.gg/tXFUdasqhY).
