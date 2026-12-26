# Instantáneas del sistema

Una instantánea es una copia guardada de tu sistema a la que puedes volver al iniciar cuando algo se rompe. Omarchy crea una automáticamente antes de cada actualización, así que una mala actualización nunca está a más de un reinicio de distancia de deshacerse. Puedes crear la tuya cuando quieras con `omarchy snapshot create`.

Una instantánea cubre el sistema, no tus archivos. Recupera el sistema de archivos raíz, que es donde viven el sistema operativo y sus paquetes, pero no `/home`. Así que es la solución para una actualización del sistema que salió mal, y no una forma de recuperar archivos personales perdidos. Para eso necesitas tu propia copia de seguridad: consulta [las instantáneas no son copias de seguridad](#snapshots-are-not-backups).

## ¿Qué gestor de arranque tienes?

El gestor de arranque es el programa pequeño que inicia Omarchy cuando el ordenador se enciende, y también es donde las instantáneas aparecen al arrancar. Omarchy usa uno de dos, y los pasos son distintos. Ejecuta `omarchy boot backend` para ver cuál tienes:

| Qué imprime | Qué tienes | Dónde se encuentra |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Instalaciones UEFI nuevas |
| `limine` | Limine | Instalaciones anteriores, ordenadores con BIOS y Macs con Intel |

## Con systemd-boot

1. **Inicia desde la instantánea.** Elige _Sistema > Instantáneas_ en el menú de Omarchy (`Super + Space`) y selecciona la instantánea desde la que quieres iniciar. El ordenador se reinicia en ella una sola vez. Si el sistema no arranca lo suficiente para llegar ahí, mantén pulsada la tecla `Space` mientras el ordenador inicia para ver el menú de arranque, donde cada instantánea aparece con la más reciente primero, junto con su versión de Omarchy y su fecha.
2. **Pruébala.** Una instantánea inicia con una capa temporal encima, así que puedes usarla como siempre, pero cualquier cosa que cambies desaparecerá en el siguiente reinicio.
3. **Haz que sea tu sistema.** Haz clic en la notificación que aparece cuando inicias sesión, elige _Sistema > Instantáneas > Restaurar esta instantánea_ o ejecuta `omarchy snapshot restore`. La restauración ocurre mientras el ordenador se reinicia.

El sistema tal como estaba antes de la restauración permanece en el menú de arranque como _Before restore_, y `omarchy snapshot restore backup` lo recupera.

Desde la terminal:

| Comando | Qué hace |
| --- | --- |
| `omarchy snapshot list` | Muestra las instantáneas desde las que puedes iniciar |
| `omarchy snapshot boot 12` | Reinicia en la instantánea 12 una sola vez |
| `omarchy snapshot restore 12` | Hace que la instantánea 12 sea el sistema en el siguiente reinicio |
| `omarchy snapshot restore --cancel` | Cambia de parecer antes de ese reinicio |

## Con Limine

1. **Abre el menú de arranque.** Permanece oculto de forma predeterminada, así que pulsa cualquier tecla en cuanto Limine inicie para mostrarlo.
2. **Inicia desde la instantánea.** Elige la instantánea desde la que quieres iniciar según la fecha y la versión. La versión de Omarchy al momento de la instantánea se muestra en la esquina inferior izquierda.

![El menú de arranque de Limine con una lista de instantáneas con fecha bajo Omarchy](images/snapshots-bootloader.webp)

3. **Haz que sea tu sistema.** Una vez que inicias sesión, aparece una notificación que te dice que estás en una instantánea arrancable. Haz clic en ella para iniciar la restauración, o ejecuta `omarchy snapshot restore`.

![Una notificación que dice que estás en una instantánea y que debes restaurarla antes de reiniciar](images/snapshots-restore.webp)

Una instalación con Limine pasa a systemd-boot cuando ejecutas _Configurar > Seguridad > Arranque seguro_ (consulta [Arranque seguro](49-security.md#secure-boot)). Ese cambio no se puede deshacer y elimina las instantáneas creadas antes de hacerlo, así que primero asegúrate de que no necesitas ninguna de ellas.

## Qué no toca una restauración

Como `/home` no se revierte, dos cosas pueden sorprenderte después de una restauración:

- **Tu directorio `~/.config` se queda tal como está.** Si estás volviendo a una versión anterior de una biblioteca o aplicación que guarda sus archivos de configuración en un formato más nuevo, tendrás que resolverlo manualmente.
- **También se conserva el registro de Omarchy de qué migraciones ya se ejecutaron.** Vive en tu directorio personal, así que las migraciones que se ejecutaron después de que se creó la instantánea permanecen marcadas como hechas, aunque los cambios que hicieron en el sistema de archivos raíz se revirtieron, y la siguiente vez que uses `omarchy update` no las volverá a ejecutar. Así que si actualizas de nuevo después de una restauración y todavía falta algo que una actualización anterior había configurado, esa es la razón probable.

## Las instantáneas no son copias de seguridad

Las instantáneas protegen el sistema, no tu trabajo. No incluyen tu directorio personal y viven en la misma unidad que todo lo demás, así que no pueden recuperar un archivo que eliminaste, y desaparecen si la unidad falla o si te roban el portátil. Omarchy no respalda tus archivos por ti. Tienes que elegir una forma y configurarla.

Todo lo que vale la pena conservar está en tu directorio personal: tus documentos, fotos y proyectos, tu configuración en `~/.config` y tus llaves en `~/.ssh`. Tres formas fáciles de guardar una segunda copia:

- **Sincroniza con la nube.** Instala Dropbox con _Instalar > Servicio > Dropbox_ y guarda tus documentos en su carpeta. Consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md).
- **Copia a una unidad externa.** Conéctala y revisa dónde aparece en Files. Si se monta en `/run/media/$USER/Backup`, ejecuta `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Las ejecuciones posteriores copian los archivos modificados y conservan los archivos que eliminaste del portátil. Usa una unidad cifrada si vas a copiar archivos sensibles, como claves SSH.
- **Copia a otra ordenador.** El mismo `rsync` funciona sobre SSH: `rsync -a ~/Work/ nas:Work/`. Para una carpeta que quieres replicar de forma continua mientras trabajas, consulta `rsw` en [funciones de la shell](28-shell-functions.md).

El código está más seguro cuando lo subes a un repositorio remoto de git. Para saber qué archivos de configuración son tuyos y debes conservar, consulta [dotfiles](44-dotfiles.md).

Sea cual sea la que elijas, una copia de seguridad que va en la misma mochila que el portátil solo cubre la mitad de lo que puede salir mal.
