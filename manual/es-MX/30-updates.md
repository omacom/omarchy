# Actualizaciones

Omarchy y tus paquetes se mantienen actualizados mediante _Actualizar > Omarchy_ en el menú de Omarchy (`Super + Space`).

Omarchy en sí se instala como paquetes normales de pacman desde el [Repositorio de paquetes de Omarchy](https://github.com/omacom-io/omarchy-pkgs), así que una actualización instala [la versión más reciente de Omarchy](https://github.com/omacom/omarchy/releases), ejecuta las migraciones pendientes para sincronizar tu sistema con la versión más reciente y actualiza todos los paquetes del sistema desde el [mirror de Arch de Omarchy](https://github.com/omacom-io/omarchy-mirror) y [AUR](https://aur.archlinux.org/) (si instalaste algún paquete de AUR).

Cuando haya nuevas versiones, aparecerá un icono de flecha circular a la derecha de tu reloj. Haz clic en él y empezará el proceso de actualización.

![update-available](images/update-available.webp)

### Cuatro canales

Omarchy se actualiza a través de cuatro canales: stable, RC, edge y dev. Las instalaciones nuevas empiezan en el canal stable (edge en Apple Silicon, donde puedes elegir stable en _Actualizar > Canal_), que sigue las [versiones oficiales](https://github.com/omacom/omarchy/releases/), así como el [mirror estable de Arch de Omarchy](https://github.com/omacom-io/omarchy-mirror) que va un mes detrás de lo más reciente, para que podamos detectar cualquier incompatibilidad nueva que requiera cambios de configuración antes de que cause problemas a la gente.

Pero si quieres ayudar a detectar esos posibles problemas, puedes usar el canal edge. Eso mantendrá tus paquetes de Omarchy siguiendo las compilaciones de desarrollo más recientes y te permitirá actualizar a los paquetes más recientes de Arch en cuanto estén disponibles. Solo debes hacer esto si tienes experiencia con Linux y sabes cómo recuperar un sistema que tenga problemas.

Antes de cualquier versión mayor nueva, haremos la validación final usando el canal RC. Si te interesa ayudar con los últimos detalles, pásate por #omarchy-release-candidates en Discord.

Por último, está el canal dev, que vincula Omarchy directamente con una copia del código fuente obtenida con git en `~/omarchy`, combinada con los paquetes edge. Solo debes usar este canal si eres un usuario experimentado de Linux, trabajas directamente en Omarchy y estás dispuesto a tolerar fallos.

Puedes cambiar entre canales usando _Actualizar > Canal_ en el menú de Omarchy (o `omarchy channel set <stable|rc|edge|dev>` en la terminal, con `omarchy channel current` para ver en cuál estás).

### Cambiar de kernel

Omarchy arranca con su propio kernel `linux-omarchy`, pero puedes mantener otros instalados junto a él, como el kernel `linux` estándar de Arch o una compilación experimental que estés probando. Cuando hay más de uno, _Actualizar > Kernel_ en el menú de Omarchy los enumera con una marca junto al que arranca de forma predeterminada. Elige otro, ingresa tu contraseña una vez y arrancará después del siguiente reinicio. Los demás kernels permanecen en el menú de arranque, así que todavía puedes elegir uno manualmente si el nuevo predeterminado te da problemas. En la terminal, es `omarchy kernel` para ver el predeterminado actual, `omarchy kernel list` para ver qué está instalado y `omarchy kernel set <kernel>` para cambiar.

### Actualizaciones de firmware

Tus paquetes no son lo único que se queda obsoleto. Muchas laptops y periféricos distribuyen firmware de BIOS, SSD y dock a través del Linux Vendor Firmware Service, y _Actualizar > Firmware_ en el menú de Omarchy descargará e instalará lo que tu hardware tenga en espera. Instala `fwupd` la primera vez que lo ejecutas. Gran parte del firmware solo se puede escribir durante un reinicio, así que no te sorprendas si te pide uno.

Cuando necesites cambiar un ajuste en el propio BIOS, mantén presionada `Alt` en el menú del sistema (`Super + Escape`) y _Reiniciar_ se convertirá en _Reiniciar en el BIOS_, que reinicia directamente en la configuración del firmware sin tener que presionar la tecla correcta al arrancar. Desde la terminal, es `omarchy system firmware`.

### Advertencia sobre las actualizaciones directas con pacman/yay

Si ya conoces Arch, podrías tener la tentación de simplemente ejecutar `pacman -Syu` o `yay -Syu` por tu cuenta, pero si lo haces, te perderás la instantánea, las migraciones y las actualizaciones de configuración que Omarchy ejecuta junto con los paquetes nuevos. Por eso Omarchy en realidad detendrá una actualización directa del sistema y te indicará que uses `omarchy update` en su lugar. (Si de verdad sabes lo que haces, la protección te dirá cómo omitirla para una sola transacción).

### Revertir actualizaciones problemáticas

Si alguna vez tienes un problema después de hacer una actualización, puedes revertir tu sistema a la instantánea tomada antes de la actualización. En instalaciones nuevas, elige _Sistema > Instantáneas_ en el menú de Omarchy, o mantén presionada `Space` mientras la máquina arranca, y elige la instantánea anterior a la actualización. En instalaciones más antiguas que arrancan con Limine, presiona cualquier tecla cuando Limine inicie y elige la instantánea ahí. Consulta [instantáneas del sistema](47-system-snapshots.md) para hacer que una instantánea vuelva a ser tu sistema.

![bootloader](images/bootloader.webp)

Si de alguna manera tus archivos de configuración se corrompieron, también puedes realizar una reinstalación de Omarchy usando `omarchy reinstall` en la terminal. Esto reinstalará todos los paquetes predeterminados de Omarchy, te pondrá en stable (edge en Apple Silicon) y degradará cualquier paquete que sea demasiado reciente, y restablecerá todos los archivos de configuración. ¡Ten en cuenta que todos tus cambios de configuración de usuario sobre los valores predeterminados de Omarchy se sobrescribirán al hacer esto!
