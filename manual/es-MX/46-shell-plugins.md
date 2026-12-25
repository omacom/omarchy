# Plugins de shell

Casi todo lo que ves en el escritorio de Omarchy es un plugin: la barra superior y cada widget que hay en ella, los paneles que se despliegan desde ahí, las superposiciones de pantalla completa como el selector de emojis y el administrador del portapapeles, el propio menú de Omarchy, la pantalla de bloqueo y los servicios en segundo plano que vigilan tu batería y le dan un tono cálido a tu pantalla por la noche. Todos se ejecutan dentro de un solo programa de larga duración llamado `omarchy-shell`, construido sobre Quickshell.

Eso te importa porque significa que puedes desactivar partes del escritorio, reemplazarlas, agregar las que han hecho otras personas o escribir las tuyas, sin tocar una sola línea del código fuente de Omarchy.

Hay dos tipos:

- **Plugins integrados** vienen con Omarchy y viven en `$OMARCHY_PATH/shell/plugins/`. Todos sus id empiezan con `omarchy.`, como `omarchy.clock`, `omarchy.network` y `omarchy.notifications`. Ese prefijo está reservado, así que el plugin de nadie más puede usarlo.
- **Plugins de terceros** son todo lo que agregas tú, tus propios experimentos o algo que encontraste en línea. Viven en `~/.config/omarchy/plugins/` y tienen una vista más limitada de la shell que los integrados.

## Ver qué tienes

```
omarchy plugin list
```

Eso muestra cada plugin con su id, si está activado, si es integrado o de terceros, sus tipos y su nombre visible. Agrega `--json` si vas a pasárselo a otra cosa.

## Activarlos y desactivarlos

Usa _Configuración > Plugins_ en el menú de Omarchy (`Super + Space`), que tiene Activar, Desactivar, Agregar, Clonar y Eliminar, cada uno con un selector que solo ofrece los plugins que tienen sentido para esa acción. O desde la terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra en sí es un plugin sin estado de desactivado. Siempre hay exactamente una barra, así que la reemplazas al activar otra. Dónde van los widgets en la barra se explica en [la barra superior](09-the-top-bar.md).

## Agregar un plugin que hizo alguien más

Empieza en [plugins.omarchy.org](https://plugins.omarchy.org), el marketplace de plugins de shell para Omarchy. Un plugin de terceros es simplemente un repositorio git con un `manifest.json` en su raíz, así que agregas uno con su URL, desde _Configuración > Plugins > Agregar_ o desde la terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de hacer cualquier cosa, te muestra la URL y te pide que confirmes. Tómatelo en serio: un plugin es código sin sandbox que se ejecuta dentro de tu escritorio, con acceso a todo lo que puede alcanzar tu cuenta de usuario. Omarchy mantiene sus servicios de autenticación fuera del alcance de un plugin de terceros, pero esa es la única barrera. Solo agrega repositorios que estés dispuesto a ejecutar, y léelos antes de activarlos.

Agregar un plugin solo copia archivos. Descarga el repositorio, comprueba que sea un plugin válido, se niega si otro plugin ya usa el mismo id y lo mueve a `~/.config/omarchy/plugins/<id>/`. Nunca ejecuta nada del plugin, nunca ejecuta un hook de instalación y nunca pide sudo. Sin `--enable` te pregunta si quieres activarlo ahora, y puedes decir que no e ir a leer el código primero.

Para indicar dónde va un widget de la barra, dale una ubicación: `--section tray`, `--index 2`, o `--before`/`--after` otro widget. Eso lo activa justo ahí, sin preguntar.

### Actualizar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sin id actualiza cada plugin que agregaste desde git. Te muestra el diff antes de aplicarlo, se niega a actualizar si tienes cambios locales que no puede superar con fast-forward, y revierte si la nueva versión no pasa la validación.

### Eliminar

```
omarchy plugin remove acme.weather
```

Al eliminarlo, primero se desactiva el plugin y luego se borra si vino de git (el repositorio sigue en línea), o se desvincula si es un symlink. Una carpeta de plugin hecha a mano y sin repositorio git se mueve a una copia de seguridad con marca de tiempo dentro del directorio de plugins en lugar de borrarse por completo.

## Clonar un plugin integrado para modificarlo

Esta es mi parte favorita. Si quieres cambiar cómo se comporta un widget integrado, no edites los archivos que están en `$OMARCHY_PATH`. Esos pertenecen al paquete y la próxima actualización los sobrescribirá. Mejor clónalo:

```
omarchy plugin clone omarchy.clock
```

Eso copia todo el plugin a `~/.config/omarchy/plugins/dhh.clock` (tu nombre de usuario, no el mío), lo renombra a "Mi reloj", lo activa y cambia la shell del integrado a tu copia, manteniendo la posición y la configuración de un widget de barra que ya existía. Agrega `--edit` para abrir el nuevo directorio en tu `$EDITOR` de inmediato, que es lo que hace por ti el menú en _Configuración > Plugins > Clonar_.

El prefijo con el nombre de usuario hace que el id de tu clon sea tuyo, así que compartirlo no choca con el de nadie más. Todo lo que hacía referencia a `omarchy.clock` se redirige a tu clon, así que nada más necesita actualizarse. Y si haces un desastre, `omarchy plugin remove dhh.clock` vuelve a poner el integrado.

Guardar un archivo en cualquier lugar dentro de `~/.config/omarchy/plugins/` recarga el plugin automáticamente, así que puedes dejar el editor abierto y ver cómo llegan tus cambios.

## Escribir el tuyo

Un plugin es un directorio con un `manifest.json` y algo de QML, el lenguaje en el que están escritas las interfaces de Quickshell. El manifiesto declara `schemaVersion: 1`, un `id`, `name`, `version`, uno o más `kinds`, y un objeto `entryPoints` que apunta al archivo QML para cada tipo:

| Tipo | Qué es |
|------|------------|
| `bar-widget` | Un componente que la barra activa puede colocar en una sección |
| `panel` | Una ventana flotante persistente o invocada |
| `overlay` | Una superposición de pantalla completa |
| `menu` | Una superficie de menú invocada |
| `service` | Un singleton headless sin interfaz de usuario |
| `bar` | Una barra completa que reemplaza a la integrada |

Un plugin puede declarar varios tipos a la vez: el plugin de medios es tanto un `service` como un `bar-widget`. Los widgets de barra reciben un bloque extra `barWidget` con un nombre visible, una categoría, un `defaultSection` opcional y `allowMultiple`, que indica si tiene sentido tener más de uno en la barra. La mayoría de los widgets lo ponen en `false`; los separadores y los indicadores lo ponen en `true`.

Antes de publicar cualquier cosa, revísalo:

```
omarchy plugin validate ./my-plugin
```

Eso ejecuta las mismas comprobaciones que hace la shell al momento de cargar: la versión del esquema, los campos obligatorios, un id que no esté reservado, puntos de entrada que sean rutas relativas seguras y que realmente existan, un punto de entrada para cada tipo que declaraste, y que no haya symlinks en ningún lugar dentro de la carpeta.

Para desarrollar plugins, consulta la [referencia de la shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) y el [catálogo de plugins oficiales](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Qué pueden y qué no pueden hacer los plugins de terceros

- Un plugin de terceros recibe una interfaz limitada a su propio servicio y ciclo de vida, sin acceso directo a los servicios de autenticación. Los plugins visuales siguen compartiendo la escena QML de la shell, y todo el código de los plugins se ejecuta con acceso a todo lo que puede alcanzar tu cuenta de usuario.
- Un clon de un integrado conserva solo la configuración y las llamadas a la interfaz de usuario que su original necesitaba.
- Una barra de reemplazo puede mostrar los widgets instalados, pero un widget de terceros que depende de su propio servicio en segundo plano puede tener funcionalidad reducida ahí, porque la barra no tiene permitido solicitar el servicio activo de otro plugin. Vuelve a la `omarchy.bar` integrada si un widget así necesita su servicio complementario.

### Cómo se guarda el estado de activación

El estado de activación vive en `~/.config/omarchy/shell.json`. Un plugin de terceros está activado exactamente cuando su id aparece en algún lugar de ese archivo: como una entrada del diseño de la barra, como una entrada en `plugins[]`, o como `bar.id`. Con los plugins integrados que no son widgets de barra es al revés: están activados por defecto y solo se desactivan si aparecen en `disabledPlugins[]`.

## Compartir el tuyo con el mundo

Una vez que hayas creado algo que te guste, ponlo en un repositorio git público. Ese es todo el mecanismo de distribución: cualquiera puede entonces ejecutar `omarchy plugin add` con tu URL y tenerlo funcionando en segundos.

Para ayudar a que la gente realmente lo encuentre, regístralo en [plugins.omarchy.org](https://plugins.omarchy.org). También es el primer lugar donde buscar cuando te preguntas si alguien ya creó el widget que estás a punto de escribir. ¡Échale un vistazo antes de empezar!
