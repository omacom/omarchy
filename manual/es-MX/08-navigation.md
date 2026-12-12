# Ventanas y espacios de trabajo

Omarchy es un escritorio en mosaico: las ventanas se acomodan solas para llenar la pantalla en lugar de encimarse, y te mueves entre ellas, y entre espacios de trabajo (escritorios virtuales), desde el teclado. Todo en Omarchy pasa con el teclado. _¡TODO!_

Cuando el sistema arranca por primera vez, te recibe un espacio de trabajo vacío con la barra superior y el dock, y puedes hacer clic en una app del dock o en el logo de Omarchy en la barra superior. Pero la forma rápida es presionar `Super + Space` para mostrar el menú de Omarchy, y desde ahí puedes hacer casi todo.

![Un espacio de trabajo vacío con la barra superior arriba y el dock de apps fijadas abajo](images/navigation-dock.webp)

Pero ni siquiera se supone que el menú de Omarchy sea la forma principal de operar el sistema la mayor parte del tiempo. ¡Puedes ir más rápido que eso! Todas las apps más importantes están asignadas directamente a atajos individuales. Inicias la terminal con `Super + Return` y un navegador con `Super + Shift + Return`. Prueba hacer una tras otra y verás la magia del mosaico de Hyprland en acción:

![Un navegador y una terminal en mosaico, uno al lado del otro](images/navigation-browser-terminal.webp)

Luego puedes presionar `Super + J` para apilarlos uno encima del otro en lugar de lado a lado:

![El navegador apilado encima de la terminal](images/navigation-stacked.webp)

Presiona `Super + J` otra vez para regresarlos a su posición lado a lado. Luego prueba `Super + Shift + Arrow Right` mientras estás en el navegador para intercambiar las ventanas.

Ahora prueba `Super + Shift + T` para iniciar el Activity Monitor. Aparecerá como una ventana flotante, con una barra de título para arrastrarla y botones para minimizarla, maximizarla, ponerla en mosaico y cerrarla. Toda ventana flotante tiene una, esté donde esté. Puedes ponerla en mosaico con su botón de mosaico o con `Super + T` (y presionarlo otra vez para volverla flotante, ya que una ventana en mosaico no tiene barra de título). Ahora presiona `Super + Shift + F` para abrir el administrador de archivos. Tendrás una configuración impecable de cuatro ventanas:

![Cuatro ventanas en mosaico: navegador, terminal, monitor de actividad y administrador de archivos](images/navigation-fourway-tiling.webp)

### Cómo moverse

Estos son los atajos que usarás todo el día. La lista completa está en [atajos de teclado](10-hotkeys.md), y `Super + K` la muestra en pantalla.

| Atajo | Función |
| --- | --- |
| `Super + Arrow` | Mover el foco a la ventana en esa dirección. El cursor se mueve al centro de ella, y en el borde de una pantalla, el foco sigue hacia el monitor de ese lado |
| `Super + Shift + Arrow` | Intercambiar la ventana con la que está en esa dirección |
| `Super + 2` | Ir al segundo espacio de trabajo |
| `Super + Shift + 2` | Mover la ventana enfocada al segundo espacio de trabajo (`Super + Shift + 1` la regresa) |
| `Super + Shift + Alt + 2` | Mover la ventana enfocada al segundo espacio de trabajo sin cambiar a él |
| `Super + W` o `Super + Q` | Cerrar la ventana |
| `Ctrl + Alt + Delete` | Cerrar todas las ventanas |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Ancho completo, manteniendo la barra superior |
| `Super + Ctrl + F` | Pantalla completa dentro de la ventana (¡ideal para YouTube!) |

Si mantienes presionado `Super` y usas el mouse para hacer clic en una ventana, podrás reacomodar dónde queda. Si mantienes presionado `Super` y usas el botón derecho del mouse, puedes cambiar el tamaño de la ventana libremente.

### Más de un monitor

Con más de un monitor, cada monitor tiene sus propios espacios de trabajo del 1 al 10, y la barra superior de cada monitor muestra sus propios espacios de trabajo y el que está mostrando.

- `Super + 2` va al segundo espacio de trabajo del monitor en el que estás.
- `Super + Tab` recorre en ciclo los espacios de trabajo del monitor en el que estás.
- `Super + Shift + Ctrl + Arrows` mueve la ventana en la que estás al monitor en esa dirección, al espacio de trabajo que está mostrando.
- `Super + Shift + Alt + Arrows` mueve el espacio de trabajo en el que estás al monitor en esa dirección, donde ocupa el mismo número si está libre.

Un monitor conserva sus espacios de trabajo cuando lo desconectas: se unen a los de otra pantalla, numerados después de los que ya tiene, y regresan a sus números anteriores cuando el monitor vuelve.

### Diseño dwindle vs. diseño con desplazamiento

El diseño predeterminado de Omarchy se llama dwindle. Mantiene todas las ventanas que abres en un solo espacio de trabajo visibles en todo momento, aunque tenga que reducirlas.

![El diseño dwindle con tres ventanas compartiendo un espacio de trabajo](images/navigation-dwindle-layout.webp)

Pero también puedes convertir un espacio de trabajo al diseño con desplazamiento, donde las ventanas se alinean lado a lado, más allá del borde visible de la pantalla. O puedes hacerlo flotante, donde las ventanas se enciman libremente y tú las colocas.

![El diseño con desplazamiento con dos ventanas de altura completa y un aviso de que el diseño del espacio de trabajo está configurado como con desplazamiento](images/navigation-scrolling-layout.webp)

Presionar `Super + L` vuelve flotante un espacio de trabajo, presionarlo otra vez lo vuelve con desplazamiento, y una tercera vez lo regresa a dwindle. `Super + Alt + L` recorre las opciones en sentido contrario.

La barra superior marca el espacio de trabajo en el que estás con su diseño: un cuadrado para dwindle, un triángulo para flotante y un círculo para con desplazamiento. Hacer clic en esa marca también recorre los diseños en ciclo, y lo mismo hace la tecla de pantalla en las laptops que tienen una.

La elección es por espacio de trabajo, y se queda guardada. Así puedes mantener el espacio de trabajo 1 en dwindle para navegar y el espacio de trabajo 2 con desplazamiento para programar, y regresarán así después de un reinicio.

Una ventana que de por sí flota (una que sacaste con `Super + T`, o una app que siempre abre en modo flotante) sigue flotando cuando el espacio de trabajo regresa al modo en mosaico.

### El diseño predeterminado

Los espacios de trabajo nuevos, y cualquiera al que no le hayas dado un diseño propio con `Super + L`, usan el diseño predeterminado. Elígelo en _Apariencia > Diseño del espacio de trabajo_: En mosaico, Flotante o Con desplazamiento. `omarchy hyprland workspace layout default scrolling` lo configura desde una terminal.

Cambiar el predeterminado restablece a ese diseño todo espacio de trabajo sin ventanas, mientras que uno con ventanas conserva el diseño que tiene. Una ventana minimizada al dock sigue contando como ventana del espacio de trabajo que dejó.

### Espacios de trabajo flotantes

Un espacio de trabajo flotante funciona como un escritorio tradicional: las ventanas se enciman, y tú las mueves y les cambias el tamaño. Cada ventana recibe una barra de título con los colores de tu tema, con botones para minimizar, maximizar, poner en mosaico y cerrar.

![Un espacio de trabajo flotante con ventanas encimadas, cada una con una barra de título y botones para minimizar, maximizar, poner en mosaico y cerrar](images/navigation-floating-workspace.webp)

- Haz clic en una ventana para traerla al frente.
- Cámbiale el tamaño desde cualquier borde o esquina.
- Haz doble clic en una barra de título para maximizar la ventana manteniendo visible la barra superior, y otra vez para regresarla a su tamaño anterior.
- `Super + M` también minimiza la ventana enfocada. Una ventana minimizada espera en el dock; haz clic en su app para traerla de vuelta.

Chrome y otros navegadores basados en Chromium reciben la misma barra de título, porque Omarchy los configura para usar la barra de título del sistema. Un navegador al que hayas regresado a su propio marco omite la barra de título y usa su propio encabezado en su lugar; `Super + Alt + F` lo maximiza, y `Super + M` lo minimiza.

### El dock

Cada espacio de trabajo tiene un dock, con tus apps fijadas, todo lo que está en ejecución y un botón de apps que abre una cuadrícula con todas las apps. `Super + Alt + Space` y _Aplicaciones_ en el menú de Omarchy también abren esa cuadrícula. El dock se mantiene visible mientras un espacio de trabajo está vacío, y en cuanto el espacio de trabajo tiene una ventana, se oculta hasta que el puntero llega a su borde. Una ventana a pantalla completa lo oculta por completo.

![El dock mostrado sobre dos ventanas en mosaico, el administrador de archivos y Neovim](images/navigation-dock-windows.webp)

![La cuadrícula de apps con un campo de búsqueda y un icono para cada app instalada](images/navigation-apps-grid.webp)

| Haz esto | Para |
| --- | --- |
| Hacer clic en una app | Abrirla, o traer su ventana al frente. Haz clic otra vez para recorrer sus ventanas en ciclo |
| Clic central en una app | Abrir una ventana nueva |
| Clic derecho en una app | Mantenerla en el dock, sacarla de ahí o cerrarla |
| Arrastrar un icono a lo largo del dock | Moverlo. Arrastrar una app en ejecución entre las demás hace que se quede ahí |
| Arrastrar el botón de apps hacia otro borde de la pantalla | Mover el dock ahí |
| Clic derecho en el botón de apps | Configurar _Posición_, _Diseño_, _Visibilidad_ y _Fondo_ |
| Clic derecho en una app de la cuadrícula, o presionar `Delete` | Desinstalarla |

Algunas apps responden distinto a un clic. Files solo trae de vuelta una ventana del espacio de trabajo en el que estás y, si no hay ninguna, abre una nueva. Terminal y Agent siempre inician otra ventana, aunque una ventana minimizada regresa primero. Las apps que mantienes en el dock se ven atenuadas mientras no están en ejecución.

El menú del botón de apps, _Apariencia_ en el menú de Omarchy y los comandos en una terminal cambian la misma configuración:

| Configuración | Qué hace | En el menú de Omarchy | Desde una terminal |
| --- | --- | --- | --- |
| _Posición_ | Elige el borde de la pantalla en el que va el dock | _Apariencia > Dock > Posición del dock_ | `omarchy dock position left` |
| _Diseño_ | Establece [el diseño predeterminado](#the-default-layout) | _Apariencia > Diseño del espacio de trabajo_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidad_ | Mantiene el dock siempre visible, hace que la primera app lo oculte o lo mantiene siempre oculto | _Apariencia > Dock > Visibilidad del dock_ | `omarchy dock visibility always` |
| _Fondo_ | Mantiene los iconos siempre _Vidriosos_ o _Transparentes_ | _Apariencia > Dock > Fondo del dock_ | `omarchy dock background glassy` |

A menos que configures un fondo, los iconos quedan sueltos sobre un espacio de trabajo vacío, y sobre una repisa vidriosa que difumina lo que haya detrás de ellos en cuanto el espacio de trabajo tiene una ventana.

Para apagar el dock, usa _Apariencia > Dock > Visibilidad del dock > Desactivar dock_ o `omarchy dock visibility off`.

### Agrupar ventanas

Un grupo son varias ventanas que comparten una sola casilla del mosaico, como pestañas. Agrupas ventanas con `Super + G`. Una vez que estás en un grupo, toda ventana que inicies mientras esté activo pertenecerá al grupo. Puedes moverte entre estas ventanas agrupadas con `Super + Ctrl + Arrow Left/Right` o con `Super + Alt + 1/2/3/4` para ir directamente a las ventanas agrupadas en orden.

Puedes sacar una ventana del grupo con `Super + Alt + G` o desarmar todo el grupo presionando `Super + G` otra vez. Por último, puedes meter al grupo ventanas que están fuera de él con `Super + Alt + Arrows`.

### Sacar ventanas

Puedes sacar una ventana de su espacio asignado en el espacio de trabajo con `Super + O`. Eso la fijará como una ventana flotante que te sigue a cualquier espacio de trabajo al que vayas. Ideal para reproductores de video y cosas por el estilo.

![El monitor de actividad sacado y flotando sobre dos ventanas en mosaico](images/navigation-popped-window.webp)

### Espacio de trabajo scratchpad

Hay un espacio de trabajo scratchpad especial, de tamaño completo, que se superpone al espacio de trabajo en el que estás. Accedes a lo que hay en él con `Super + S`, y colocas ventanas ahí con `Super + Alt + S`.

Funciona muy bien para controles o una terminal con la que quieres interactuar rápido sin salir del espacio de trabajo actual.

### Consola Quake

Por último, hay una consola Quake de media altura que se despliega sobre el espacio de trabajo en el que estás. Actívala y desactívala con `Super + the key above Tab` (acento grave en las distribuciones de teclado de EE. UU.), y coloca una ventana ahí con `Super + Shift + the key above Tab`.

La primera vez que se abre, inicia tu [agente](32-ai.md) predeterminado, o te pide elegir uno si aún no has elegido ninguno. Mientras la consola tiene una sola ventana, se despliega como un panel centrado en lugar de abarcar toda la pantalla. Pon una segunda app en ella y regresa al ancho completo, para que las dos tengan espacio para estar lado a lado.

Para sacar una ventana del scratchpad o de la consola, envíala directamente a otro espacio de trabajo con algo como `Super + Shift + 1`.

### ¡Cuesta un poco acostumbrarse!

Cuesta un poco acostumbrarse a moverse por tu escritorio así, pero una vez que lo logras, ¡va a ser difícil regresar a una experiencia de escritorio tradicional manejada con el mouse!
