# Actualizaciones

Una sola opción del menú mantiene todo al día: _Actualizar > Omarchy_ en el menú de Omarchy (`Super + Space`), o `omarchy update` en la terminal. Actualiza Omarchy y todos los paquetes del sistema, y antes crea una [instantánea](48-system-snapshots.md), así que una actualización que salga mal nunca está a más de un reinicio de distancia de poder deshacerse.

Cuando hay una nueva versión disponible, aparece un icono de flecha circular a la derecha de tu reloj. Haz clic en él y comenzará el proceso de actualización.

![El icono de actualización junto al reloj en la barra superior](images/update-available.webp)

### Qué hace una actualización

Omarchy en sí está instalado como paquetes normales de pacman (pacman es el gestor de paquetes de Arch) desde el [Repositorio de paquetes de Omarchy](https://github.com/omacom-io/omarchy-pkgs). Una actualización:

1. Crea una instantánea del sistema tal como está.
2. Instala [la versión más reciente de Omarchy](https://github.com/omacom/omarchy/releases) y actualiza todos los paquetes del sistema desde el [espejo de Arch de Omarchy](https://github.com/omacom-io/omarchy-mirror).
3. Ejecuta las migraciones pendientes, los pequeños scripts que ponen tu configuración actual en línea con la nueva versión.
4. Actualiza los paquetes del [AUR](https://aur.archlinux.org/), si has instalado alguno.

### No actualices directamente con pacman o yay

Si ya conoces Arch, podrías tener la tentación de ejecutar simplemente `pacman -Syu` o `yay -Syu` por tu cuenta. Pero entonces te perderías la instantánea, las migraciones y las actualizaciones de configuración que Omarchy ejecuta junto con los paquetes nuevos. Por eso Omarchy detiene una actualización directa del sistema y te indica que uses `omarchy update` en su lugar. (Si de verdad sabes lo que haces, la protección te dirá cómo omitirla para una sola transacción).

### Revertir actualizaciones que salen mal

Si tienes un problema después de una actualización, revierte el sistema a la instantánea creada justo antes de ella. Elige _Sistema > Instantáneas_ en el menú de Omarchy, o mantén pulsada `Space` mientras la máquina arranca, y elige la instantánea anterior a la actualización. En instalaciones más antiguas que arrancan con Limine, pulsa cualquier tecla cuando Limine inicie y elige ahí la instantánea. Consulta [instantáneas del sistema](48-system-snapshots.md) para ver el procedimiento completo, incluido qué hacer cuando la máquina ni siquiera arranca.

Si son tus archivos de configuración los que están dañados y no la actualización, consulta [restablecer los valores predeterminados](44-dotfiles.md#resetting-to-the-defaults).

### Actualizaciones de firmware

Tus paquetes no son lo único que se queda obsoleto. Muchos portátiles y periféricos distribuyen firmware para BIOS, SSD y docks a través del Linux Vendor Firmware Service, y _Actualizar > Firmware_ en el menú de Omarchy descargará e instalará lo que tu hardware tenga pendiente. La primera vez que lo ejecutes instalará `fwupd`. Mucho firmware solo se puede escribir durante un reinicio, así que no te sorprendas si te pide uno.

Cuando necesites cambiar un ajuste en el propio BIOS, mantén pulsada `Alt` en el menú del sistema (`Super + Escape`) y _Reiniciar_ se convertirá en _Reiniciar en el BIOS_, que reinicia directamente en la configuración del firmware sin tener que pulsar la tecla correcta al arrancar. Desde la terminal, usa `omarchy system firmware`.

### Cuatro canales

Un canal decide qué tan recientes son tus actualizaciones. La mayoría debería quedarse en stable.

| Canal | Qué recibes | Para quién es |
| --- | --- | --- |
| stable | Las [versiones oficiales](https://github.com/omacom/omarchy/releases/), además del [espejo estable de Arch de Omarchy](https://github.com/omacom-io/omarchy-mirror), que va un mes detrás de los paquetes más recientes de Arch para que las nuevas incompatibilidades se detecten antes de que te causen problemas | Todos. Las instalaciones nuevas empiezan aquí (edge en Apple Silicon, donde puedes elegir stable en _Actualizar > Canal_). |
| RC | La versión candidata de la próxima versión mayor, para la validación final | Cualquiera que quiera ayudar con el pulido final. Ven a convivir en #omarchy-release-candidates en Discord. |
| edge | Las compilaciones de desarrollo más recientes de Omarchy y los paquetes más recientes de Arch en cuanto están disponibles | Personas con experiencia en Linux que saben cómo recuperar un sistema con problemas y quieren ayudar a detectar fallas desde temprano. |
| dev | Omarchy enlazado directamente a un checkout de git del código fuente en `~/omarchy`, combinado con los paquetes de edge | Usuarios experimentados de Linux que trabajan directamente en Omarchy y están dispuestos a tolerar que algo se rompa. |

Cambia entre canales con _Actualizar > Canal_ desde el menú de Omarchy, o `omarchy channel set <stable|rc|edge|dev>` en la terminal, con `omarchy channel current` para ver en cuál estás.

### Cambiar de kernel

El kernel es el núcleo de Linux, la parte que se comunica con tu hardware. Omarchy arranca con su propio kernel `linux-omarchy`, pero puedes mantener otros instalados junto a él, como el kernel `linux` estándar de Arch o una compilación experimental que estés probando.

Cuando hay más de uno, _Actualizar > Kernel_ en el menú de Omarchy los enumera con una marca junto al que arranca por defecto. Elige otro, introduce tu contraseña una vez, y arrancará después del siguiente reinicio. Los demás kernels permanecen en el menú de arranque, así que todavía puedes elegir uno manualmente si el nuevo predeterminado te da problemas.

En la terminal:

- `omarchy kernel` muestra el predeterminado actual.
- `omarchy kernel list` muestra qué hay instalado.
- `omarchy kernel set <kernel>` cambia.
