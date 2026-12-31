# Complementos de shell

Casi todo lo que ves en el escritorio de Omarchy es un complemento: la barra superior y cada widget que contiene, los paneles que se despliegan desde ella, las superposiciones de pantalla completa como el selector de emojis y el administrador del portapapeles, el propio menú de Omarchy, la pantalla de bloqueo y los servicios en segundo plano que vigilan tu batería y calientan tu pantalla por la noche. Todos se ejecutan dentro de un único programa de larga duración llamado `omarchy-shell`, construido sobre Quickshell.

Eso te importa porque significa que puedes desactivar partes del escritorio, reemplazarlas, agregar las que han creado otras personas o escribir las tuyas, sin tocar ni una línea del código fuente de Omarchy.

Hay dos tipos:

- **Complementos integrados**: vienen con Omarchy y viven en `$OMARCHY_PATH/shell/plugins/`. Sus id comienzan todos con `omarchy.`, como `omarchy.clock`, `omarchy.network` y `omarchy.notifications`. Ese prefijo está reservado, así que ningún complemento de otra persona puede usarlo.
- **Complementos de terceros**: todo lo que agregas tú, tus propios experimentos o algo que encontraste en línea. Viven en `~/.config/omarchy/plugins/` y tienen una vista más limitada del shell que los integrados.

## Ver lo que tienes

```
omarchy plugin list
```

Eso imprime cada complemento con su id, si está activado, si es integrado o de terceros, sus tipos y su nombre visible. Agrega `--json` si vas a pasarlo a otra herramienta.

## Activarlos y desactivarlos

Usa _Configuración > Complementos_ en el menú de Omarchy (`Super + Space`), que tiene Activar, Desactivar, Agregar, Clonar y Eliminar, cada uno con un selector que solo ofrece los complementos que tienen sentido para esa acción. O desde la terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La propia barra es un complemento sin estado desactivado. Siempre hay exactamente una barra, así que la reemplazas activando otra. Dónde se colocan los widgets en la barra se explica en [la barra superior](09-the-top-bar.md).

Las solicitudes de autorización de escritorio de Omarchy (Polkit) necesitan la pantalla de bloqueo para confirmar que tienes la sesión desbloqueada. Si desactivas `omarchy.lock` sin un reemplazo que funcione, el escritorio rechaza las solicitudes sin mostrar ninguna solicitud, incluso mientras estás usando el escritorio. Ejecuta `omarchy plugin enable omarchy.lock` y vuelve a intentar la acción. Esto no cambia cómo funciona `sudo` en una terminal.

## Agregar un complemento creado por otra persona

Empieza en [plugins.omarchy.org](https://plugins.omarchy.org), el marketplace de complementos de shell para Omarchy. Un complemento de terceros es solo un repo de git con un `manifest.json` en su raíz, así que agregas uno con su URL, desde _Configuración > Complementos > Agregar_ o desde la terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de hacer cualquier cosa, te muestra la URL y te pide que confirmes. Tómatelo en serio: un complemento es código sin aislamiento que se ejecuta dentro de tu escritorio, con acceso a todo lo que puede alcanzar tu cuenta de usuario. Omarchy mantiene sus servicios de autenticación fuera del alcance de un complemento de terceros, pero esa es la única barrera. Agrega solo repos que estés dispuesto a ejecutar, y léelos antes de activarlos.

Agregar un complemento solo copia archivos. Descarga el repo, comprueba que sea un complemento válido, se niega si otro complemento ya utiliza el mismo id y lo mueve a `~/.config/omarchy/plugins/<id>/`. Nunca ejecuta nada del complemento, nunca ejecuta un hook de instalación y nunca pide sudo. Sin `--enable` te pregunta si quieres activarlo ahora, y puedes decir que no e ir a leer el código primero.

Para indicar dónde va un widget de barra, dale una ubicación: `--section tray`, `--index 2`, o `--before`/`--after` otro widget. Eso lo activa justo ahí, sin preguntar.

### Actualizar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sin id actualiza todos los complementos que agregaste desde git. Te muestra la diferencia antes de aplicarla y rechaza las actualizaciones que sobrescribirían ediciones locales o archivos ignorados. Valida la actualización junto con cualquier edición local conservada antes de cambiar la copia instalada. Si la validación falla, la versión instalada y las ediciones locales se quedan como estaban.

### Eliminar

```
omarchy plugin remove acme.weather
```

Al eliminarlo, primero se desactiva el complemento y luego se borra si vino de git (el repo sigue en línea), o se desenlaza si es un enlace simbólico. Una carpeta de complemento hecha a mano y sin repo de git se mueve a una copia de seguridad con marca de tiempo dentro del directorio de complementos, en lugar de borrarse por completo.

## Clonar un complemento integrado para modificarlo

Esta es mi parte favorita. Si quieres cambiar cómo se comporta un widget integrado, no edites los archivos bajo `$OMARCHY_PATH`. Esos pertenecen al paquete y la siguiente actualización los sobrescribirá. Clónalo en su lugar:

```
omarchy plugin clone omarchy.clock
```

Eso copia todo el complemento en `~/.config/omarchy/plugins/dhh.clock` (tu nombre de usuario, no el mío), lo renombra como "Mi reloj", lo activa y cambia el shell del integrado a tu copia, manteniendo la posición y la configuración de un widget de barra ya existente. Agrega `--edit` para abrir el nuevo directorio en tu `$EDITOR` de inmediato, que es lo que hace por ti _Configuración > Complementos > Clonar_ del menú.

El prefijo con el nombre de usuario hace que el id de tu clon sea tuyo, así que compartirlo no entra en conflicto con el de nadie más. Todo lo que hacía referencia a `omarchy.clock` se dirige a tu clon, así que nada más necesita actualizarse. Y si haces un desastre, `omarchy plugin remove dhh.clock` restablece el integrado.

Guardar un archivo en cualquier lugar bajo `~/.config/omarchy/plugins/` recarga el complemento automáticamente, así que puedes dejar el editor abierto y ver cómo llegan tus cambios.

## Escribir el tuyo propio

Un complemento es un directorio con un `manifest.json` y algo de QML, el lenguaje en el que están escritas las interfaces de Quickshell. El manifiesto declara `schemaVersion: 1`, un `id`, `name`, `version`, uno o más `kinds`, y un objeto `entryPoints` que apunta al archivo QML de cada tipo:

| Tipo | Qué es |
|------|------------|
| `bar-widget` | Un componente que la barra activa puede colocar en una sección |
| `panel` | Una ventana flotante persistente o que aparece al invocarla |
| `overlay` | Una superposición de pantalla completa |
| `menu` | Una superficie de menú que aparece al invocarla |
| `service` | Un singleton sin interfaz y sin UI |
| `bar` | Una barra completa que reemplaza la integrada |

Un complemento puede declarar varios tipos a la vez: el complemento multimedia es a la vez un `service` y un `bar-widget`. Los widgets de barra reciben un bloque `barWidget` adicional con un nombre visible, una categoría, un `defaultSection` opcional y `allowMultiple`, que indica si tiene sentido tener más de uno en la barra. La mayoría de los widgets lo ponen en `false`; los separadores y los indicadores lo ponen en `true`.

Antes de publicar cualquier cosa, compruébalo:

```
omarchy plugin validate ./my-plugin
```

Eso ejecuta las mismas comprobaciones que hace el shell al cargar: la versión del esquema, los campos obligatorios, un id que no esté reservado, puntos de entrada que sean rutas relativas seguras y que existan de verdad, un punto de entrada para cada tipo que declaraste y ningún enlace simbólico en ningún lugar dentro de la carpeta.

Para el desarrollo de complementos, consulta la [referencia del shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) y el [catálogo de complementos oficiales](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Qué pueden y qué no pueden hacer los complementos de terceros

- Un complemento de terceros recibe una interfaz limitada a su propio servicio y ciclo de vida, sin acceso directo a los servicios de autenticación. Los complementos visuales siguen compartiendo la escena QML del shell, y todo el código de los complementos se ejecuta con acceso a todo lo que puede alcanzar tu cuenta de usuario.
- Un clon de un complemento integrado conserva solo las llamadas de configuración y de interfaz de usuario que necesitaba su original.
- Una barra de reemplazo puede mostrar los widgets instalados, pero un widget de terceros que depende de su propio servicio en segundo plano puede tener una funcionalidad reducida ahí, porque la barra no tiene permitido solicitar el servicio activo de otro complemento. Vuelve a la `omarchy.bar` integrada si un widget así necesita su servicio complementario.

### Cómo se guarda el estado de activación

El estado de activación vive en `~/.config/omarchy/shell.json`. Un complemento de terceros está activado exactamente cuando su id aparece en algún lugar de ese archivo: como una entrada del diseño de la barra, como una entrada en `plugins[]`, o como `bar.id`. Con los complementos integrados que no son widgets de barra es al revés: están activados por defecto y solo se desactivan si aparecen en `disabledPlugins[]`.

## Compartir el tuyo con el mundo

Una vez que hayas creado algo que te gusta, ponlo en un repo de git público. Ese es todo el mecanismo de distribución: cualquiera puede entonces ejecutar `omarchy plugin add` con tu URL y tenerlo funcionando en segundos.

Para ayudar a que la gente lo encuentre de verdad, inclúyelo en [plugins.omarchy.org](https://plugins.omarchy.org). También es el primer lugar donde buscar cuando te preguntas si alguien ya ha creado el widget que estás a punto de escribir. ¡Échale un vistazo antes de empezar!
