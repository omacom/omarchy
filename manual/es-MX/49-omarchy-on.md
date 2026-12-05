# Omarchy en...

### Mac con Apple Silicon

Omarchy para Apple Silicon se ejecuta en Mac con M1, M2 y M3 y en la MacBook Neo, y se instala junto a macOS. Consulta [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) en el capítulo de soporte para Mac.

### Prueba Omarchy en una Mac

[Prueba Omarchy](https://github.com/omacom/try-omarchy) ejecuta Omarchy en una máquina virtual en cualquier Mac con Apple Silicon con macOS 15 o posterior, sin necesidad de particionar ni instalar nada junto a macOS.

### Laptops NVIDIA RTX Spark

La ASUS ProArt P14 y la Dell XPS 16 Creator Edition son totalmente compatibles. Instala con la ISO ARM, como en [Primeros pasos](02-getting-started.md). Primero actualiza el firmware de la laptop: con el firmware preliminar, la GPU de NVIDIA no puede iniciarse y el procesador dibuja el escritorio en su lugar.

### NVIDIA DGX Spark

La DGX Spark ejecuta el escritorio completo de Omarchy, así que puede ser tu computadora de uso diario, además de una máquina para [modelos locales](17-ai.md#local-models). Instala con la ISO ARM.

### Laptops Snapdragon

Instala con la ISO Snapdragon. La ASUS Zenbook A14 y la Zenbook A16 cuentan con el mejor soporte, con la Lenovo Yoga Slim 7x justo detrás. Estas también funcionan: la ASUS Zenbook 14, Vivobook S 15 y S 16, y ProArt PZ13; la Lenovo IdeaPad Slim 5x y la IdeaCentre Mini; la Microsoft Surface Laptop 7, Surface Laptop 8 y Surface Pro 11; la HP OmniBook X 14 y OmniBook 3; la Acer Aspire 16 AI; la Samsung Galaxy Book4 Edge 14; y la Anduril BlueChip. Consulta [Are We ARM Yet?](https://arewearmyet.com/) para obtener más información.

Omarchy instala el firmware de sonido, batería y gráficos para tu modelo, así que funciona incluso en una máquina que nunca ha tenido Windows.

### Raspberry Pi 4

La Raspberry Pi 4 Model B ejecuta Omarchy desde la ISO ARM, con Bluetooth y pantallas de hasta 1440p.

### VirtualBox

VirtualBox es un programa popular para ejecutar VM. [También puedes ejecutar Omarchy dentro de él](https://github.com/omacom/omarchy/discussions/176). Pero es probable que el rendimiento no sea el mejor.

### VMware Workstation en Windows 11

Otro programa popular para ejecutar VM en Windows. [Omarchy también se ha configurado dentro de él](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

La Steam Deck se ejecuta sobre Arch, lo que significa que puedes ejecutar Omarchy en tu Steam Deck. Altynbek Orumbayev tiene [un script completo de instalación y una explicación de cómo hacerlo](https://github.com/aorumbayev/deckarchy). ¡Qué padre!

### NixOS

Omarchy es, en realidad, Arch + Hyprland, pero Henry Sipp ha [portado la esencia de la configuración a NixOS](https://github.com/henrysipp/omarchy-nix). Así que, si ya te enganchó Nix, este es un buen punto de partida. Puede que se mantenga actualizado con los últimos cambios de Omarchy, o puede que no, ¡pero aun así está increíble!

### ¡Algo más!

Si intentas ejecutar Omarchy en una configuración que no es la predeterminada, deberías unirte al canal #omarchy-on-other en [nuestro Discord de la comunidad](https://discord.gg/tXFUdasqhY).
