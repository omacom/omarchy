# Instantáneas del sistema

Creamos instantáneas automáticamente con cada actualización de Omarchy, pero si quieres crear la tuya, puedes usar `omarchy-snapshot create`.

Cómo arrancas y restauras una instantánea depende del gestor de arranque con el que inicia tu máquina. Las instalaciones UEFI nuevas usan systemd-boot; las instalaciones más viejas, las máquinas BIOS y las Mac con Intel usan Limine. `omarchy-boot-backend` te dice cuál tienes. Una instalación más vieja pasa a systemd-boot cuando ejecutas _Setup > Security > Secure Boot_ (consulta [Secure Boot](48-security.md#secure-boot)). Ese cambio no se puede deshacer y elimina las instantáneas tomadas antes de hacerlo, así que primero asegúrate de que no necesitas ninguna de ellas.

## Con systemd-boot

Elige _System > Snapshots_ en el menú de Omarchy y escoge la instantánea en la que quieres arrancar. La máquina se reinicia en ella una sola vez. O mantén presionada Space mientras la máquina arranca para ver el menú de arranque, donde cada instantánea aparece con la más reciente primero, junto con su versión de Omarchy y su fecha.

Una instantánea arranca con una capa temporal encima, así que puedes usarla como de costumbre, pero cualquier cosa que cambies desaparece en el siguiente reinicio. Para conservarla, hazla tu sistema: haz clic en la notificación que aparece cuando inicias sesión, elige _System > Snapshots > Restore This Snapshot_, o ejecuta `omarchy-snapshot restore`. La restauración ocurre mientras la máquina se reinicia. El sistema tal como estaba antes permanece en el menú de arranque como _Before restore_, y `omarchy-snapshot restore backup` lo recupera.

Desde la terminal:

- `omarchy-snapshot list` enumera las instantáneas en las que puedes arrancar;
- `omarchy-snapshot boot 12` se reinicia en la instantánea 12 una sola vez;
- `omarchy-snapshot restore 12` convierte la instantánea 12 en el sistema en el siguiente reinicio, y `omarchy-snapshot restore --cancel` te permite cambiar de opinión antes de ese reinicio.

## Con Limine

Para arrancar y restaurar una instantánea, la seleccionas desde el gestor de arranque Limine. El menú de arranque permanece oculto de forma predeterminada, así que presiona cualquier tecla en cuanto Limine inicie para mostrarlo.

Desde esa pantalla, elige la instantánea en la que quieres arrancar según la fecha y la versión. La versión de Omarchy en el momento de la instantánea se puede ver en la esquina inferior izquierda.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Cuando entres, aparecerá una notificación que te avisará que estás en una instantánea arrancable y, si haces clic en ella, iniciará el proceso de restauración. Como alternativa, puedes utilizar `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Qué cubre una restauración

Una restauración recupera tu sistema de archivos raíz, pero no tu `/home`. Así que sirve para revertir una actualización del sistema rota, pero no para recuperar archivos personales perdidos.

Esto también significa que tu directorio `~/.config` se mantiene tal cual. Así que si estás regresando a una versión anterior de una biblioteca o aplicación que almacena archivos de configuración en un formato nuevo, tendrás que resolverlo manualmente.

Lo mismo aplica al propio registro de Omarchy sobre qué migraciones ya se ejecutaron: vive en tu directorio home, así que sobrevive a la restauración. Las migraciones que se ejecutaron después de que se tomó la instantánea permanecen marcadas como completadas, aunque los cambios que hicieron en el sistema de archivos raíz se hayan revertido, y la siguiente `omarchy update` no las volverá a ejecutar. Así que si actualizas de nuevo después de una restauración y todavía falta algo que una actualización anterior había configurado, esa es la razón probable.
