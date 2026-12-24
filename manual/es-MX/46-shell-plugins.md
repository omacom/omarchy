# Plugins del shell

Casi todo lo que ves en el escritorio de Omarchy es un plugin: la barra superior y cada widget que hay en ella, los paneles que se despliegan desde ella, las superposiciones de pantalla completa como el selector de emojis y el administrador del portapapeles, el menú de Omarchy en sí, la pantalla de bloqueo y los servicios en segundo plano que vigilan tu batería y calientan tu pantalla por la noche. Todos se ejecutan dentro de un solo programa de larga duración llamado `omarchy-shell`, construido sobre Quickshell.

Eso te importa porque significa que puedes desactivar partes del escritorio, intercambiarlas, agregar las que otras personas han hecho o escribir las tuyas propias, sin tocar ni una línea del código fuente de Omarchy.

Hay dos tipos:

- **Plugins integrados** vienen con Omarchy y viven en `$OMARCHY_PATH/shell/plugins/`. Sus id empiezan todos con `omarchy.`, como `omarchy.clock`, `omarchy.network` y `omarchy.notifications`. Ese prefijo está reservado, así que el plugin de nadie más puede reclamarlo.
- **Plugins de terceros** son cualquier cosa que agregues tú mismo, tus propios experimentos o algo que encontraste en línea. Viven en `~/.config/omarchy/plugins/`, y obtienen una vista más limitada del shell que los integrados.

## Ver lo que tienes

```
omarchy plugin list
```

Eso imprime cada plugin con su id, si está habilitado, si es integrado o de terceros, sus tipos y su nombre visible. Agrega `--json` si lo vas a pasar a otra cosa.

## Activarlos y desactivarlos

Usa _Setup > Plugins_ en el menú de Omarchy (`Super + Space`), que tiene Enable, Disable, Add, Clone y Remove, cada uno con un selector que solo ofrece los plugins que tienen sentido para esa acción. O desde la terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra en sí es un plugin sin estado desactivado. Siempre hay exactamente una barra, así que la reemplazas al habilitar otra. Dónde van los widgets en la barra se explica en [la barra superior](09-the-top-bar.md).

## Agregar un plugin que hizo otra persona

Empieza en [plugins.omarchy.org](https://plugins.omarchy.org), el marketplace de plugins del shell de Omarchy. Un plugin de terceros es solo un repositorio git con un `manifest.json` en su raíz, así que agregas uno con su URL, desde _Setup > Plugins > Add Plugin_ o la terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de hacer cualquier cosa, te muestra la URL y te pide que confirmes. Tómalo en serio: un plugin es código sin sandbox que se ejecuta dentro de tu escritorio, con todo lo que tu cuenta de usuario puede alcanzar. Omarchy mantiene sus servicios de autenticación fuera del alcance de un plugin de terceros, pero esa es la única barrera. Solo agrega repositorios que estés dispuesto a ejecutar, y léelos antes de habilitarlos.

Agregar un plugin solo copia archivos. Descarga el repositorio, verifica que sea un plugin válido, se niega si otro plugin ya reclama el mismo id y lo mueve a `~/.config/omarchy/plugins/<id>/`. Nunca ejecuta nada del plugin, nunca ejecuta un hook de instalación y nunca pide sudo. Sin `--enable`, te pregunta si quieres activarlo ahora, y puedes decir que no e ir primero a leer el código.

Para indicar dónde va un widget de la barra, dale una ubicación: `--section tray`, `--index 2`, o `--before`/`--after` otro widget. Eso lo activa justo ahí, sin preguntar.

### Actualizar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sin id, actualiza cada plugin que agregaste desde git. Te muestra el diff antes de aplicarlo, se niega a actualizar si tienes cambios locales que no puede superar con un fast-forward y revierte si la nueva versión no pasa la validación.

### Eliminar

```
omarchy plugin remove acme.weather
```

La eliminación deshabilita el plugin primero, luego lo borra si vino de git (el repositorio sigue en línea), o lo desvincula si es un symlink. Una carpeta de plugin hecha a mano y sin repositorio git se mueve a un respaldo con marca de tiempo dentro del directorio de plugins, en lugar de borrarse por completo.

## Clonar un integrado para modificarlo

Esta es mi parte favorita. Si quieres cambiar cómo se comporta un widget integrado, no edites los archivos que están bajo `$OMARCHY_PATH`. Esos pertenecen al paquete y la siguiente actualización los sobrescribirá. Mejor clónalo:

```
omarchy plugin clone omarchy.clock
```

Eso copia todo el plugin a `~/.config/omarchy/plugins/dhh.clock` (tu nombre de usuario, no el mío), lo renombra a "My Clock", lo habilita y cambia el shell del integrado a tu copia, manteniendo la posición y la configuración de un widget de barra ya existente. Agrega `--edit` para abrir el nuevo directorio en tu `$EDITOR` de inmediato, que es lo que el menú _Setup > Plugins > Clone Plugin_ hace por ti.

El prefijo de nombre de usuario mantiene el id de tu clon como tuyo, así que compartirlo no choca con el de nadie más. Todo lo que se refería a `omarchy.clock` se redirige a tu clon, así que nada más necesita actualizarse. Y si haces un desastre, `omarchy plugin remove dhh.clock` vuelve a poner el integrado.

Al guardar un archivo en cualquier parte dentro de `~/.config/omarchy/plugins/`, el plugin se recarga automáticamente, así que puedes dejar el editor abierto y ver cómo tus cambios llegan.

## Escribir el tuyo propio

Un plugin es un directorio con un `manifest.json` y algo de QML, el lenguaje en el que se escriben las interfaces de Quickshell. El manifest declara `schemaVersion: 1`, un `id`, `name`, `version`, uno o más `kinds` y un objeto `entryPoints` que apunta al archivo QML de cada tipo:

| Tipo | Qué es |
|------|------------|
| `bar-widget` | Un componente que la barra activa puede colocar en una sección |
| `panel` | Una ventana flotante persistente o invocada |
| `overlay` | Una superposición de pantalla completa |
| `menu` | Una superficie de menú invocada |
| `service` | Un singleton sin interfaz y sin UI |
| `bar` | Una barra completa que reemplaza a la integrada |

Un plugin puede declarar varios tipos a la vez: el plugin de medios es tanto un `service` como un `bar-widget`. Los widgets de barra obtienen un bloque extra `barWidget` con un nombre visible, una categoría, un `defaultSection` opcional y `allowMultiple`, que dice si tiene sentido tener más de uno en la barra. La mayoría de los widgets lo ponen en `false`; los espaciadores y los indicadores lo ponen en `true`.

Antes de publicar cualquier cosa, revísalo:

```
omarchy plugin validate ./my-plugin
```

Eso ejecuta las mismas comprobaciones que el shell hace al momento de cargarlo: la versión del esquema, los campos obligatorios, un id que no esté reservado, puntos de entrada que sean rutas relativas seguras y que realmente existan, un punto de entrada para cada tipo que declaraste y que no haya symlinks en ningún lugar dentro de la carpeta.

Para el desarrollo de plugins, consulta la [referencia del shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) y el [catálogo de plugins oficiales](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Lo que los plugins de terceros sí y no pueden hacer

- Un plugin de terceros obtiene una interfaz limitada a su propio servicio y ciclo de vida, sin acceso directo a los servicios de autenticación. Los plugins visuales siguen compartiendo la escena QML del shell, y todo el código de plugin se ejecuta con todo lo que tu cuenta de usuario puede alcanzar.
- Un clon de un integrado conserva solo las llamadas de configuración y de UI que su original necesitaba.
- Una barra de reemplazo puede mostrar los widgets instalados, pero un widget de terceros que depende de su propio servicio en segundo plano puede tener una funcionalidad reducida ahí, porque a la barra no se le permite solicitar el servicio activo de otro plugin. Regresa a la `omarchy.bar` integrada si ese widget necesita su servicio complementario.

### Cómo se guarda el estado habilitado

El estado habilitado vive en `~/.config/omarchy/shell.json`. Un plugin de terceros está habilitado exactamente cuando su id aparece en algún lugar de ese archivo: como una entrada del diseño de la barra, como una entrada en `plugins[]`, o como `bar.id`. Los plugins integrados que no son widgets de barra funcionan al revés: están activados por defecto y solo se desactivan al aparecer en `disabledPlugins[]`.

## Compartir el tuyo con el mundo

Una vez que hayas hecho algo que te guste, ponlo en un repositorio git público. Ese es todo el mecanismo de distribución: cualquiera puede ejecutar entonces `omarchy plugin add` con tu URL y tenerlo funcionando en segundos.

Para ayudar a que la gente lo encuentre de verdad, inclúyelo en [plugins.omarchy.org](https://plugins.omarchy.org). También es el primer lugar al que ir cuando te preguntas si alguien ya creó el widget que estás a punto de escribir. ¡Revísalo antes de empezar!
