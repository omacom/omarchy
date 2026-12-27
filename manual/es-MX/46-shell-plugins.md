# Complementos del shell

Casi todo lo que ves en el escritorio de Omarchy es un complemento: la barra superior y cada widget que hay en ella, los paneles que se despliegan desde ahí, las superposiciones a pantalla completa como el selector de emojis y el gestor del portapapeles, el propio menú de Omarchy, la pantalla de bloqueo y los servicios en segundo plano que vigilan tu batería y vuelven más cálida tu pantalla por la noche. Todos se ejecutan dentro de un único programa de ejecución prolongada llamado `omarchy-shell`, construido sobre Quickshell.

Eso te importa porque significa que puedes desactivar partes del escritorio, sustituirlas, agregar otros que otras personas hayan hecho o escribir los tuyos, sin tocar ni una sola línea del código fuente de Omarchy.

Hay dos tipos:

- **Los complementos integrados** vienen con Omarchy y viven en `$OMARCHY_PATH/shell/plugins/`. Todos sus ids empiezan con `omarchy.`, como `omarchy.clock`, `omarchy.network` y `omarchy.notifications`. Ese prefijo está reservado, así que el complemento de nadie más puede usarlo.
- **Los complementos de terceros** son cualquier cosa que agregues tú, tus propios experimentos o algo que encontraste en internet. Viven en `~/.config/omarchy/plugins/` y tienen una vista del shell más limitada que los integrados.

## Ver qué tienes

```
omarchy plugin list
```

Eso muestra todos los complementos con su id, si están activados, si son integrados o de terceros, sus tipos y su nombre visible. Agrega `--json` si vas a pasarlo a otra cosa.

## Activarlos y desactivarlos

Usa _Configuración > Complementos_ en el menú de Omarchy (`Super + Space`), que tiene Activar, Desactivar, Agregar, Clonar y Eliminar, cada uno con un selector que solo ofrece los complementos que tienen sentido para esa acción. O desde la terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La propia barra es un complemento sin estado desactivado. Siempre hay exactamente una barra, así que la reemplazas activando otra. Dónde se colocan los widgets en la barra se explica en [la barra superior](09-the-top-bar.md).

Las solicitudes de autorización del escritorio de Omarchy (Polkit) necesitan que la pantalla de bloqueo confirme que ya desbloqueaste. Si desactivas `omarchy.lock` sin un reemplazo que funcione, el escritorio rechaza las solicitudes sin mostrar ninguna ventana, incluso mientras estás usando el escritorio. Ejecuta `omarchy plugin enable omarchy.lock` y vuelve a intentar la acción. Esto no cambia cómo funciona `sudo` en una terminal.

## Agregar un complemento que hizo otra persona

Empieza en [plugins.omarchy.org](https://plugins.omarchy.org), el marketplace de complementos del shell de Omarchy. Un complemento de terceros no es más que un repo de git con un `manifest.json` en su raíz, así que agregas uno con su URL, desde _Configuración > Complementos > Agregar_ o desde la terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Antes de hacer cualquier cosa, te muestra la URL y te pide que confirmes. Tómatelo en serio: un complemento es código sin sandbox que se ejecuta dentro de tu escritorio, con acceso a todo lo que puede llegar tu cuenta de usuario. Omarchy mantiene sus servicios de autenticación fuera del alcance de un complemento de terceros, pero esa es la única barrera. Solo agrega repos que estés dispuesto a ejecutar, y léelos antes de activarlos.

Agregar un complemento solo copia archivos. Descarga el repo, comprueba que sea un complemento válido, se niega si otro complemento ya usa el mismo id, y lo mueve a `~/.config/omarchy/plugins/<id>/`. Nunca ejecuta nada del complemento, nunca ejecuta un hook de instalación y nunca pide sudo. Sin `--enable` te pregunta si quieres activarlo ahora, y puedes decir que no e ir a leer primero el código.

Para decir dónde va un widget de la barra, dale una ubicación: `--section tray`, `--index 2`, o `--before`/`--after` de otro widget. Eso lo activa justo ahí, sin preguntarte.

### Actualizar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sin ningún id, actualiza todos los complementos que agregaste desde git. Te muestra el diff antes de aplicarlo, se niega a actualizar si tienes cambios locales que no puede superar con fast-forward, y revierte el cambio si la nueva versión no pasa la validación.

### Eliminar

```
omarchy plugin remove acme.weather
```

La eliminación primero desactiva el complemento y luego lo borra si viene de git (el repo sigue en línea), o lo desenlaza si es un symlink. Una carpeta de complemento hecha a mano y sin repo de git se mueve a una copia de seguridad con marca de tiempo dentro del directorio de complementos, en lugar de borrarse de un golpe.

## Clonar un complemento integrado para modificarlo

Esta es mi parte favorita. Si quieres cambiar cómo se comporta un widget integrado, no edites los archivos que están debajo de `$OMARCHY_PATH`. Esos pertenecen al paquete y la próxima actualización los va a sobrescribir. Mejor clónalo:

```
omarchy plugin clone omarchy.clock
```

Eso copia todo el complemento en `~/.config/omarchy/plugins/dhh.clock` (tu nombre de usuario, no el mío), lo renombra a "Mi reloj", lo activa y cambia el shell del integrado a tu copia, manteniendo la posición y la configuración que ya tenía el widget de la barra. Agrega `--edit` para abrir el nuevo directorio en tu `$EDITOR` de inmediato, que es justo lo que hace por ti _Configuración > Complementos > Clonar_ del menú.

El prefijo con el nombre de usuario hace que el id de tu clon sea tuyo, así que al compartirlo no choca con el de nadie más. Todo lo que se refería a `omarchy.clock` se redirige a tu clon, así que no hay que actualizar nada más. Y si haces un desastre, `omarchy plugin remove dhh.clock` vuelve a poner el integrado.

Guardar un archivo en cualquier lugar debajo de `~/.config/omarchy/plugins/` vuelve a cargar el complemento automáticamente, así que puedes dejar el editor abierto y ver cómo llegan tus cambios.

## Escribir el tuyo

Un complemento es un directorio con un `manifest.json` y algo de QML, el lenguaje en el que están escritas las interfaces de Quickshell. El manifiesto declara `schemaVersion: 1`, un `id`, `name`, `version`, uno o más `kinds`, y un objeto `entryPoints` que apunta al archivo QML de cada tipo:

| Tipo | Qué es |
|------|------------|
| `bar-widget` | Un componente que la barra activa puede colocar en una sección |
| `panel` | Una ventana flotante persistente o invocada |
| `overlay` | Una superposición a pantalla completa |
| `menu` | Una superficie de menú invocada |
| `service` | Un singleton sin interfaz de usuario |
| `bar` | Una barra completa que reemplaza a la integrada |

Un complemento puede declarar varios tipos a la vez: el complemento multimedia es a la vez un `service` y un `bar-widget`. Los widgets de la barra reciben un bloque `barWidget` adicional con un nombre visible, una categoría, un `defaultSection` opcional y `allowMultiple`, que dice si tiene sentido tener más de uno en la barra. La mayoría de los widgets lo ponen en `false`; los espaciadores y los indicadores lo ponen en `true`.

Antes de publicar cualquier cosa, revísala:

```
omarchy plugin validate ./my-plugin
```

Eso ejecuta las mismas comprobaciones que hace el shell al cargar: la versión del esquema, los campos obligatorios, un id que no esté reservado, puntos de entrada que sean rutas relativas seguras y que realmente existan, un punto de entrada para cada tipo que declaraste, y que no haya symlinks en ningún lugar dentro de la carpeta.

Para desarrollar complementos, consulta la [referencia del shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) y el [catálogo de complementos propios](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Qué pueden y no pueden hacer los complementos de terceros

- Un complemento de terceros recibe una interfaz limitada a su propio servicio y ciclo de vida, sin acceso directo a los servicios de autenticación. Los complementos visuales siguen compartiendo la escena QML del shell, y todo el código de los complementos se ejecuta con acceso a todo lo que puede llegar tu cuenta de usuario.
- Un clon de un complemento integrado conserva solo las llamadas de configuración e interfaz de usuario que su original necesitaba.
- Una barra de reemplazo puede mostrar los widgets instalados, pero un widget de terceros que depende de su propio servicio en segundo plano puede tener funcionalidad reducida ahí, porque la barra no tiene permitido solicitar el servicio activo de otro complemento. Vuelve a la `omarchy.bar` integrada si uno de esos widgets necesita su servicio complementario.

### Cómo se guarda el estado de activación

El estado de activación vive en `~/.config/omarchy/shell.json`. Un complemento de terceros está activado exactamente cuando su id aparece en algún lugar de ese archivo: como una entrada del diseño de la barra, como una entrada en `plugins[]`, o como `bar.id`. Con los complementos integrados que no son widgets de la barra pasa al revés: están activados por defecto y solo se desactivan si aparecen en `disabledPlugins[]`.

## Compartir el tuyo con el mundo

Una vez que hayas hecho algo que te guste, ponlo en un repo de git público. Ese es todo el mecanismo de distribución: cualquiera puede ejecutar entonces `omarchy plugin add` con tu URL y tenerlo funcionando en segundos.

Para ayudar a que la gente realmente lo encuentre, anúncialo en [plugins.omarchy.org](https://plugins.omarchy.org). También es el primer lugar donde buscar cuando te preguntas si alguien ya construyó el widget que estás a punto de escribir. ¡Échale un vistazo antes de empezar!
