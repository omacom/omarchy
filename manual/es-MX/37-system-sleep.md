# Energía, suspensión e hibernación

Este capítulo explica cómo tu máquina ahorra energía: el perfil de energía que usa, la suspensión (dormir, con tu sesión guardada en la memoria) y la hibernación (tu sesión guardada en el disco y la máquina apagada). La suspensión viene activada por defecto. Configurar la hibernación solo lleva un comando. Si alguna de las dos falla en tu hardware, puedes desactivarla.

### Perfiles de energía

Un perfil de energía equilibra el rendimiento frente a la duración de la batería. En una laptop, Omarchy recuerda tu perfil por separado para cuando está conectada y para cuando funciona con batería, y cambia entre ambos al conectarla y desconectarla. De fábrica, eso significa rendimiento con corriente alterna y equilibrado con batería.

La forma más rápida de cambiarlo es el panel de energía de la barra superior (`Super + Ctrl + P`), que muestra los perfiles que ofrece tu máquina. Si tu laptop tiene una tecla de rendimiento, también recorre los perfiles uno por uno. En laptops compatibles también establece un límite de carga, con una carga completa al 100% para cuando viajas.

![El panel de energía que muestra la carga de la batería, su estado, un día de historial de batería y los tres perfiles de energía](images/power-panel.webp)

Desde la terminal:

| Comando | Qué hace |
| --- | --- |
| `omarchy powerprofiles list` | Muestra los perfiles que ofrece tu máquina |
| `omarchy powerprofiles set autodetect power-saver` | Establece el perfil para el estado en el que estás ahorita |
| `omarchy powerprofiles set battery power-saver` | Establece el perfil para un estado por nombre, sin desconectar nada |

Lo que elijas es lo que obtendrás la próxima vez que estés en ese estado.

En una máquina con muy poca memoria, o en una que deba dedicar todo lo que tiene a una sola tarea, puedes ejecutar Omarchy sin la barra superior, los paneles y las animaciones. Consulta [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Activar o desactivar la suspensión

La suspensión está en el menú del sistema, en _System_ en el menú de Omarchy o con `Super + Esc`. Cerrar la tapa de una laptop con batería también la suspende (consulta [monitores](34-monitors.md#extending-and-mirroring-laptop-displays) para ver qué hace la tapa cuando estás conectado).

Si la suspensión no funciona de forma consistente en tu máquina, ejecuta `omarchy toggle suspend` en la terminal para ocultar la opción del menú del sistema. El mismo comando la vuelve a mostrar.

### Activar o desactivar la hibernación

La hibernación no se configura hasta que tú lo pides:

1. Asegúrate de tener espacio en el disco. La hibernación crea un volumen `/swap` en tu disco de arranque del tamaño de tu RAM, así que en una máquina de 32GB siempre necesitarás más de 32GB libres para ello.
2. Ejecuta `omarchy hibernation setup` en la terminal.
3. Busca la opción de hibernar en el menú del sistema (_System_ o `Super + Esc`) y comprueba si funciona de forma consistente en tu sistema.

Si no funciona, elimínala de nuevo con `omarchy hibernation remove`.

La hibernación funciona con cualquiera de los dos cargadores de arranque (systemd-boot o Limine), pero no mientras [Secure Boot](49-security.md#secure-boot) esté activado, y no está disponible en Macs con Apple Silicon.

### NVIDIA DGX Spark y otras máquinas GB10

En máquinas NVIDIA GB10, como la DGX Spark y la ASUS Ascent GX10, la suspensión y la hibernación están desactivadas, igual que en DGX OS de NVIDIA, porque todavía no se ha demostrado que la suspensión funcione en ese hardware. Ahí no aplican ni el interruptor de suspensión ni la configuración de hibernación.

Para volver a activar la suspensión de todos modos, elimina `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` con `sudo rm`. La suspensión volverá entonces al menú y la hibernación podrá configurarse como en otras máquinas. Ejecutar `sudo omarchy apply hardware --install-user "$USER"` vuelve a colocar el archivo.
