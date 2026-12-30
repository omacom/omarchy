# Energía, suspensión e hibernación

Este capítulo explica cómo ahorra energía tu máquina: el perfil de energía con el que funciona, la suspensión (reposo, con tu sesión conservada en memoria) y la hibernación (tu sesión guardada en disco y la máquina apagada). La suspensión viene activada por defecto. La hibernación se configura con un solo comando. Si alguna de las dos no funciona bien en tu hardware, puedes desactivarla.

### Perfiles de energía

Un perfil de energía equilibra el rendimiento frente a la duración de la batería. En una laptop, Omarchy recuerda tu perfil por separado para cuando está conectada y para cuando funciona con batería, y cambia entre ambos al conectarla y desconectarla. De fábrica, eso significa rendimiento con AC y equilibrado con batería.

La forma más rápida de cambiarlo es el panel de energía de la barra superior (`Super + Ctrl + P`), que enumera los perfiles que ofrece tu máquina. En laptops compatibles también permite establecer un límite de carga, con una carga completa al 100% para cuando viajas.

![El panel de energía que muestra la carga de la batería, su estado, un día de historial de batería y los tres perfiles de energía](images/power-panel.webp)

Desde la terminal:

| Comando | Qué hace |
| --- | --- |
| `omarchy powerprofiles list` | Muestra los perfiles que ofrece tu máquina |
| `omarchy powerprofiles set autodetect power-saver` | Establece el perfil para el estado en el que estás actualmente |
| `omarchy powerprofiles set battery power-saver` | Establece el perfil para un estado por su nombre, sin desconectar nada |

Lo que elijas será lo que recuperes la próxima vez que estés en ese estado.

En una máquina con muy poca memoria, o en una que deba dedicar todo lo que tiene a una sola tarea, puedes ejecutar Omarchy sin la barra superior, los paneles ni las animaciones. Consulta [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Activar o desactivar la suspensión

La suspensión está en el menú del sistema, en _System_ en el menú de Omarchy o con `Super + Esc`. Cerrar la tapa de una laptop cuando funciona con batería también la suspende (consulta [monitores](34-monitors.md#extending-and-mirroring-laptop-displays) para ver qué hace la tapa cuando estás conectado).

Si la suspensión no funciona de forma consistente en tu máquina, ejecuta `omarchy toggle suspend` en la terminal para ocultar la opción del menú del sistema. El mismo comando la vuelve a mostrar.

### Activar o desactivar la hibernación

La hibernación no se configura hasta que tú la pides:

1. Asegúrate de tener espacio en disco. La hibernación crea un volumen `/swap` en tu unidad de arranque del tamaño de tu RAM, así que en una máquina de 32GB siempre necesitarás 32GB+ libres para eso.
2. Ejecuta `omarchy hibernation setup` en la terminal.
3. Busca la opción de hibernar en el menú del sistema (_System_ o `Super + Esc`) y comprueba si funciona de forma consistente en tu sistema.

Si no funciona, elimínala de nuevo con `omarchy hibernation remove`.

La hibernación funciona con cualquiera de los dos cargadores de arranque (systemd-boot o Limine), pero no mientras [Secure Boot](49-security.md#secure-boot) esté activado, y no está disponible en las Mac con Apple Silicon.

### NVIDIA DGX Spark y otras máquinas GB10

En las máquinas NVIDIA GB10, como la DGX Spark y la ASUS Ascent GX10, la suspensión y la hibernación están desactivadas, igual que en DGX OS de NVIDIA, porque todavía no se ha demostrado que el reposo funcione en ese hardware. Ahí no aplican la activación o desactivación de la suspensión ni la configuración de la hibernación.

Para volver a activar el reposo de todos modos, elimina `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` con `sudo rm`. Entonces la suspensión volverá al menú y la hibernación podrá configurarse como en otras máquinas. Ejecutar `sudo omarchy apply hardware --install-user "$USER"` vuelve a colocar el archivo.
