# Plugins del shell

El escritorio de Omarchy se ejecuta como un único proceso Quickshell de larga duración llamado `omarchy-shell`, y casi todo lo que ves en pantalla es un plugin dentro de él. La barra es un plugin. También lo son los paneles que se despliegan desde ella, las superposiciones de pantalla completa como el selector de emojis y el gestor del portapapeles, el propio menú de Omarchy, la pantalla de bloqueo, el cuadro de diálogo de polkit y los servicios sin interfaz que vigilan tu batería y ponen tu pantalla en tonos cálidos por la noche.

No es solo un detalle de implementación. Significa que puedes desactivar partes del escritorio, sustituirlas o escribir las tuyas sin tocar una sola línea del código fuente de Omarchy.

Los plugins propios vienen con Omarchy y viven en `$OMARCHY_PATH/shell/plugins/`. Todo lo que agregues tú — tus propios experimentos o algo que encontraste en GitHub — vive en `~/.config/omarchy/plugins/`. Ambos se descubren de la misma forma al iniciar, pero los integrados reciben interfaces del shell de confianza, mientras que los plugins de terceros reciben una interfaz limitada, restringida a su propio servicio y ciclo de vida. Los clones de los integrados conservan solo la configuración específica del origen y las llamadas de UI necesarias para el comportamiento original.

## Ver lo que tienes

```
omarchy plugin list
```

Eso imprime cada plugin descubierto con su id, si está activado, si es propio o de terceros, sus tipos y su nombre para mostrar. Agrega `--json` si lo vas a pasar a otra cosa.

Los id de los plugins usan espacios de nombres. Todos los integrados empiezan con `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — y ese espacio de nombres está reservado, así que un plugin de terceros nunca puede reclamarlo.

## Activarlos y desactivarlos

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

O usa el menú: _Setup > Plugins_ tiene Enable, Disable, Add, Clone y Remove, cada uno con un selector que solo ofrece los plugins que tienen sentido para esa acción.

El estado de activación se guarda en `~/.config/omarchy/shell.json`, y la regla difiere ligeramente para los dos tipos de plugin. Un plugin de terceros está activado exactamente cuando su id aparece en alguna parte de ese archivo: como una entrada del diseño de la barra, como una entrada en `plugins[]` o como `bar.id`. Los plugins propios que no son widgets de la barra funcionan al revés: están activados por defecto y solo se desactivan si aparecen en `disabledPlugins[]`.

Un plugin de barra completa no tiene ningún estado desactivado. Siempre hay exactamente una barra, así que la reemplazas activando otra. La ubicación de los widgets de la barra se explica en [la barra superior](05-the-top-bar.md).

## Agregar un plugin desde git

Un plugin de terceros es simplemente un repositorio git con un `manifest.json` en su raíz.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de hacer cualquier cosa, te dice sin rodeos que los plugins se ejecutan como código arbitrario, sin sandbox, dentro de tu proceso del shell de larga duración, te muestra la URL y te pide que confirmes. Tómatelo en serio. La interfaz de plugins de terceros no expone directamente los servicios de autenticación, y una barra de reemplazo recibe solo capacidades limitadas para la UI configurada que no es de autenticación. Los plugins visuales siguen compartiendo la escena QML del shell y pueden recorrer los objetos padre ordinarios, mientras que todo el código de los plugins se ejecuta con acceso a todo lo que puede alcanzar tu cuenta de usuario. El estado de autenticación se protege por separado manteniendo esos servicios fuera del grafo de objetos del host alcanzable. Solo agrega repositorios que estés dispuesto a ejecutar, y léelos antes de activarlos.

Una barra de reemplazo puede renderizar los widgets instalados, pero los widgets de terceros respaldados por un servicio pueden tener funcionalidad reducida ahí porque la barra no tiene permitido solicitar el objeto de servicio activo de otro plugin. Vuelve a la barra integrada `omarchy.bar` si un widget así necesita su servicio complementario.

Luego clona el repositorio en un directorio temporal de preparación, valida el manifiesto, rechaza la instalación si otro plugin ya reclama ese id y lo mueve a `~/.config/omarchy/plugins/<id>/`. Sin `--enable`, te pregunta si quieres activarlo ahora, y puedes decir que no e ir a leer el código primero. Para indicar dónde va un widget de la barra, dale una ubicación — `--section tray`, `--index 2` o `--before`/`--after` otro widget —, lo que lo activa justo ahí, sin hacer preguntas. Nunca ejecuta nada del plugin, nunca ejecuta un hook de instalación y nunca pide sudo: clona archivos, revisa el manifiesto y cambia un bit por IPC.

Actualizar consiste en un pull fast-forward de ese mismo checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sin id, actualiza todos los plugins gestionados con git que tengas. Te muestra el diff antes de aplicarlo, se niega a actualizar si tienes cambios locales que no puede superar con fast-forward y revierte si la nueva revisión no pasa la validación.

```
omarchy plugin remove acme.weather
```

Al eliminarlo, primero desactiva el plugin y luego lo borra si es un checkout de git (el repositorio sigue existiendo en el origen) o lo desenlaza si es un enlace simbólico. Una carpeta de plugin hecha a mano y sin repositorio git se mueve a una copia de seguridad con marca de tiempo dentro del directorio de plugins, en lugar de borrarse por completo.

## Clonar un plugin integrado para modificarlo

Esta es mi parte favorita. Si quieres cambiar cómo se comporta un widget integrado, no edites los archivos que están en `$OMARCHY_PATH`: pertenecen al paquete y la siguiente actualización los sobrescribirá. Mejor clónalo:

```
omarchy plugin clone omarchy.clock
```

Eso copia todo el plugin en `~/.config/omarchy/plugins/dhh.clock` (tu nombre de usuario, no el mío), lo renombra a "My Clock", lo activa y cambia el shell del integrado a tu copia, conservando la posición y los ajustes de un widget de la barra ya existente. Agrega `--edit` para abrir el nuevo directorio en tu `$EDITOR` de inmediato, que es lo que hace por ti el menú _Setup > Plugins > Clone Plugin_.

El prefijo con tu nombre de usuario hace que el id de tu clon sea tuyo, así que compartirlo no choca con el de nadie más. Las llamadas hechas al id original del integrado se redirigen a tu clon, así que nada que hiciera referencia a `omarchy.clock` necesita actualizarse. Y si haces un desastre, `omarchy plugin remove dhh.clock` restaura el integrado.

Guardar un archivo en cualquier lugar dentro de `~/.config/omarchy/plugins/` recarga el código del plugin automáticamente, así que puedes dejar el editor abierto y ver cómo se aplican tus cambios.

## Escribir el tuyo

Un plugin es un directorio con un `manifest.json` y algo de QML. El manifiesto declara `schemaVersion: 1`, un `id`, `name`, `version`, uno o más `kinds` y un objeto `entryPoints` que apunta al archivo QML de cada tipo:

| Tipo | Qué es |
|------|------------|
| `bar-widget` | Un componente que la barra activa puede colocar en una sección |
| `panel` | Una ventana flotante persistente o invocada |
| `overlay` | Una superposición de pantalla completa |
| `menu` | Una superficie de menú invocada |
| `service` | Un singleton sin interfaz que se ejecuta en segundo plano |
| `bar` | Una barra completa que reemplaza a la integrada |

Un plugin puede declarar varios tipos a la vez: el plugin de medios es a la vez un `service` y un `bar-widget`. Los widgets de la barra reciben un bloque extra `barWidget` con un nombre para mostrar, una categoría, un `defaultSection` opcional y `allowMultiple`, que indica si tiene sentido tener más de uno en la barra. La mayoría de los widgets lo ponen en `false`; los espaciadores y los indicadores lo ponen en `true`.

Antes de publicar cualquier cosa, revísalo:

```
omarchy plugin validate ./my-plugin
```

Eso ejecuta las mismas comprobaciones que hace el shell al cargarlo: la versión del esquema, los campos obligatorios, un id que no esté reservado, puntos de entrada que sean rutas relativas seguras y que realmente existan, un punto de entrada para cada tipo que declaraste y que no haya enlaces simbólicos en ninguna parte dentro de la carpeta.

Para desarrollar plugins, consulta la [referencia del shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) y el [catálogo de plugins propios](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Compartir el tuyo con el mundo

Cuando hayas hecho algo que te guste, ponlo en un repositorio git público. Ese es todo el mecanismo de distribución: cualquiera puede ejecutar entonces `omarchy plugin add` con tu URL y tenerlo funcionando en segundos.

Para ayudar a que la gente realmente lo encuentre, inclúyelo en [plugins.omarchy.org](https://plugins.omarchy.org). Ese es el mercado de plugins del shell de Omarchy y es el primer lugar donde buscar cuando te preguntas si alguien ya creó el widget que estás a punto de escribir. ¡Échale un vistazo antes de empezar!
