# Instantáneas del sistema

Una instantánea es una copia guardada de tu sistema a la que puedes volver a arrancar cuando algo se rompe. Omarchy crea una automáticamente antes de cada actualización, así que una actualización defectuosa nunca está a más de un reinicio de distancia de deshacerse. Puedes crear la tuya en cualquier momento con `omarchy snapshot create`.

Una instantánea cubre el sistema, no tus propios archivos. Restaura el sistema de archivos raíz, que es donde viven el sistema operativo y sus paquetes, pero no `/home`. Así que es la solución para una actualización del sistema defectuosa, y no una forma de recuperar archivos personales perdidos. Para eso necesitas una copia de seguridad propia: consulta [las instantáneas no son copias de seguridad](#snapshots-are-not-backups).

## ¿Qué cargador de arranque tienes?

El cargador de arranque es el programa pequeño que inicia Omarchy cuando la computadora se enciende, y también es donde las instantáneas se muestran al arrancar. Omarchy usa uno de dos, y los pasos son distintos. Ejecuta `omarchy boot backend` para ver cuál tienes:

| Lo que muestra | Lo que tienes | Se encuentra en |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Instalaciones UEFI nuevas |
| `limine` | Limine | Instalaciones anteriores, equipos BIOS y Macs con Intel |

## Con systemd-boot

1. **Arranca la instantánea.** Elige _System > Snapshots_ en el menú de Omarchy (`Super + Space`) y selecciona la instantánea en la que quieres arrancar. La computadora se reinicia en ella una sola vez. Si el sistema no arranca lo suficiente para llegar ahí, mantén presionada `Space` mientras la computadora se inicia para ver el menú de arranque, donde cada instantánea aparece con la más reciente primero, junto con su versión de Omarchy y su fecha.
2. **Pruébala.** Una instantánea arranca con una capa temporal encima, así que puedes usarla con normalidad, pero todo lo que cambies desaparecerá en el siguiente reinicio.
3. **Hazla tu sistema.** Haz clic en la notificación que aparece cuando inicias sesión, elige _System > Snapshots > Restore This Snapshot_ o ejecuta `omarchy snapshot restore`. La restauración ocurre mientras la computadora se reinicia.

El sistema tal como estaba antes de la restauración permanece en el menú de arranque como _Before restore_, y `omarchy snapshot restore backup` lo vuelve a poner.

Desde la terminal:

| Comando | Qué hace |
| --- | --- |
| `omarchy snapshot list` | Muestra las instantáneas en las que puedes arrancar |
| `omarchy snapshot boot 12` | Reinicia en la instantánea 12 una sola vez |
| `omarchy snapshot restore 12` | Hace que la instantánea 12 sea el sistema en el siguiente reinicio |
| `omarchy snapshot restore --cancel` | Cambia de parecer antes de ese reinicio |

## Con Limine

1. **Abre el menú de arranque.** Permanece oculto de forma predeterminada, así que presiona cualquier tecla en cuanto Limine inicie para mostrarlo.
2. **Arranca la instantánea.** Elige la instantánea en la que quieres arrancar según la fecha y la versión. La versión de Omarchy al momento de la instantánea se muestra en la esquina inferior izquierda.

   ![El menú de arranque de Limine con una lista de instantáneas con fecha bajo Omarchy](images/snapshots-bootloader.webp)

3. **Hazla tu sistema.** Una vez que inicies sesión, aparecerá una notificación que te dice que estás en una instantánea arrancable. Haz clic en ella para iniciar la restauración o ejecuta `omarchy snapshot restore`.

   ![Una notificación que dice que estás en una instantánea y que debes restaurarla antes de reiniciar](images/snapshots-restore.webp)

Una instalación con Limine pasa a systemd-boot cuando ejecutas _Setup > Security > Secure Boot_ (consulta [Arranque seguro](49-security.md#secure-boot)). Ese cambio no se puede deshacer y elimina las instantáneas tomadas antes de él, así que primero asegúrate de no necesitar ninguna de ellas.

## Lo que una restauración no toca

Como `/home` no se revierte, dos cosas pueden sorprenderte después de una restauración:

- **Tu directorio `~/.config` se mantiene tal cual.** Si estás volviendo a una versión anterior de una biblioteca o aplicación que guarda sus archivos de configuración en un formato más nuevo, tendrás que resolverlo manualmente.
- **El registro de Omarchy de qué migraciones ya se ejecutaron también se mantiene.** Vive en tu directorio personal, así que las migraciones que se ejecutaron después de que se tomó la instantánea permanecen marcadas como completadas, aunque los cambios que hicieron en el sistema de archivos raíz se hayan revertido, y la siguiente `omarchy update` no las volverá a ejecutar. Así que si actualizas de nuevo después de una restauración y todavía falta algo que una actualización anterior había configurado, esa es la razón probable.

## Las instantáneas no son copias de seguridad

Las instantáneas protegen el sistema, no tu trabajo. No incluyen tu directorio personal y viven en la misma unidad que todo lo demás, así que no pueden recuperar un archivo que eliminaste, y desaparecen si la unidad se daña o si te roban la laptop. Omarchy no respalda tus archivos por ti. Tienes que elegir una forma y configurarla.

Todo lo que vale la pena conservar está en tu directorio personal: tus documentos, imágenes y proyectos, tus ajustes en `~/.config` y tus claves en `~/.ssh`. Tres formas fáciles de guardar una segunda copia:

- **Sincroniza con la nube.** Instala Dropbox con _Install > Service > Dropbox_ y guarda tus documentos en su carpeta. Consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md).
- **Copia a una unidad externa.** Conéctala y revisa dónde aparece en Files. Si se monta en `/run/media/$USER/Backup`, ejecuta `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Las ejecuciones posteriores copian los archivos modificados y conservan los archivos que hayas eliminado de la laptop. Usa una unidad cifrada si estás copiando archivos sensibles, como claves SSH.
- **Copia a otra computadora.** La misma `rsync` funciona por SSH: `rsync -a ~/Work/ nas:Work/`. Para una carpeta que quieras mantener duplicada continuamente mientras trabajas, consulta `rsw` en [funciones de la shell](28-shell-functions.md).

El código está más seguro cuando se sube a un remoto de git. Para saber qué archivos de configuración son tuyos y debes conservar, consulta [dotfiles](44-dotfiles.md).

Sea cual sea la que elijas, una copia de seguridad que viaja en la misma mochila que la laptop solo cubre la mitad de lo que puede salir mal.
