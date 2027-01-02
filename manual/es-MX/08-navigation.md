# Ventanas y espacios de trabajo

Omarchy es un escritorio de mosaico: las ventanas se acomodan solas para llenar la pantalla en lugar de encimarse, y te mueves entre ellas, y entre espacios de trabajo (escritorios virtuales), desde el teclado. Todo en Omarchy pasa por el teclado. _¡TODO!_

La forma más rápida de aprenderlo es dejar que Omi te lo enseñe: elige _Aprender > Tour con Omi_ en el menú de Omarchy, o haz clic en la notificación que recibes en una instalación nueva. Ella abre algunas apps, las mueve por ahí, y luego te pone a probar tú mismo las teclas de acceso rápido. Toma un par de minutos, activa tu sonido si está silenciado, y se detiene con `Super + D`.

Cuando el sistema arranca por primera vez, obtienes un espacio de trabajo vacío con la barra superior y el dock, y puedes hacer clic en una app en el dock o en el logo de Omarchy en la barra superior. Pero la forma rápida es presionar `Super + Space` para mostrar el menú de Omarchy, y desde ahí puedes hacer prácticamente todo.

![Un espacio de trabajo vacío con la barra superior arriba y el dock de apps ancladas abajo](images/navigation-dock.webp)

Pero el menú de Omarchy ni siquiera está pensado para ser la forma principal de operar el sistema la mayor parte del tiempo. ¡Puedes ir más rápido que eso! Todas las apps más importantes están asignadas directamente a teclas de acceso rápido individuales. Inicias la terminal con `Super + Return` y un navegador con `Super + Shift + Return`. Prueba hacer una tras otra, y verás la magia del mosaico de Hyprland en acción:

![Un navegador y una terminal en mosaico uno al lado del otro](images/navigation-browser-terminal.webp)

Luego puedes presionar `Super + J` para apilarlas una encima de la otra en lugar de una al lado de la otra:

![El navegador apilado encima de la terminal](images/navigation-stacked.webp)

Presiona `Super + J` otra vez para regresarlas a sus posiciones una al lado de la otra. Luego prueba `Super + Shift + Arrow Right` mientras estás en el navegador para intercambiar las ventanas.

Ahora prueba `Super + Shift + T` para iniciar el Monitor de actividad. Aparecerá como una ventana flotante, con una barra de título para arrastrarla y botones para minimizarla, maximizarla, ponerla en mosaico y cerrarla. Cada ventana flotante tiene una, esté donde esté. Puedes ponerla en mosaico usando su botón de mosaico o `Super + T` (y presiona eso otra vez para hacerla flotante de nuevo, ya que una ventana en mosaico no tiene barra de título). Ahora presiona `Super + Shift + F` para abrir el administrador de archivos. Tendrás una configuración ordenada de cuatro vías:

![Cuatro ventanas en mosaico: navegador, terminal, monitor de actividad y administrador de archivos](images/navigation-fourway-tiling.webp)

### Cómo moverte

Estas son las teclas de acceso rápido que usarás todo el día. La lista completa está en [teclas de acceso rápido](10-hotkeys.md), y `Super + K` la muestra en pantalla.

| Tecla de acceso rápido | Función |
| --- | --- |
| `Super + Arrow` | Mueve el foco a la ventana en esa dirección. El cursor se mueve al centro de ella, y en el borde de una pantalla, el foco continúa al monitor de ese lado |
| `Super + Shift + Arrow` | Intercambia la ventana con la que está en esa dirección |
| `Super + 2` | Ir al segundo espacio de trabajo |
| `Super + Shift + 2` | Mueve la ventana con el foco al segundo espacio de trabajo (`Super + Shift + 1` la regresa) |
| `Super + Shift + Alt + 2` | Mueve la ventana con el foco al segundo espacio de trabajo sin cambiar a él |
| `Super + W` o `Super + Q` | Cerrar la ventana |
| `Ctrl + Alt + Delete` | Cerrar todas las ventanas |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Ancho completo, manteniendo la barra superior |
| `Super + Ctrl + F` | Pantalla completa dentro de la ventana (¡ideal para YouTube!) |

Si mantienes presionada `Super` y usas el mouse para hacer clic en una ventana, podrás reacomodar dónde queda. Si mantienes presionada `Super` y usas el botón derecho del mouse, puedes redimensionar la ventana libremente.

### Más de un monitor

Con más de un monitor, cada monitor tiene sus propios espacios de trabajo del 1 al 10, y la barra superior de cada monitor muestra sus propios espacios de trabajo y el que está mostrando.

- `Super + 2` va al segundo espacio de trabajo del monitor en el que estás.
- `Super + Tab` recorre en ciclo los espacios de trabajo en el monitor en el que estás.
- `Super + Shift + Ctrl + Arrows` mueve la ventana en la que estás al monitor en esa dirección, al espacio de trabajo que está mostrando.
- `Super + Shift + Alt + Arrows` mueve el espacio de trabajo en el que estás al monitor en esa dirección, donde toma el mismo número si está libre.

Un monitor conserva sus espacios de trabajo cuando lo desconectas: se unen a los de otra pantalla, numerados después de los que ya tiene, y vuelven a sus números anteriores cuando el monitor regresa.

### Diseño dwindle vs. diseño de desplazamiento

El diseño predeterminado de Omarchy se llama dwindle. Mantiene todas las ventanas que abres en un solo espacio de trabajo visibles en todo momento, aunque tenga que encogerlas.

![El diseño dwindle con tres ventanas compartiendo un espacio de trabajo](images/navigation-dwindle-layout.webp)

Pero también puedes elegir convertir un espacio de trabajo en el diseño de desplazamiento, donde las ventanas se alinean una al lado de la otra, más allá del borde visible de la pantalla. O puedes hacerlo flotante, donde las ventanas se enciman libremente y las colocas tú mismo.

![El diseño de desplazamiento con dos ventanas de altura completa y un aviso de que el diseño del espacio de trabajo está establecido en desplazamiento](images/navigation-scrolling-layout.webp)

Presionar `Super + L` hace flotante un solo espacio de trabajo, presionarlo otra vez lo vuelve de desplazamiento, y una tercera presión lo regresa a dwindle. `Super + Alt + L` los recorre en el sentido contrario.

La barra superior marca el espacio de trabajo en el que estás con su diseño: un cuadrado para dwindle, un triángulo para flotante y un círculo para desplazamiento. Hacer clic en esa marca también recorre los diseños en ciclo, y también lo hace la tecla de pantalla en las laptops que tienen una.

La elección es por espacio de trabajo, y se mantiene. Así que puedes dejar el espacio de trabajo 1 en dwindle para navegar y el espacio de trabajo 2 en desplazamiento para código, y volverán así después de un reinicio.

Una ventana que de todos modos flota (una que sacaste con `Super + T`, o una app que siempre abre flotante) sigue flotando cuando el espacio de trabajo regresa al mosaico.

### El diseño predeterminado

Los espacios de trabajo nuevos, y cualquiera al que no le hayas dado un diseño propio con `Super + L`, usan el diseño predeterminado. Elígelo en _Apariencia > Diseño del espacio de trabajo_: Mosaico, Flotante o Desplazamiento. `omarchy hyprland workspace layout default scrolling` lo establece desde una terminal.

Cambiar el predeterminado restablece a ese diseño cada espacio de trabajo sin ventanas, mientras que uno con ventanas conserva el diseño que tiene. Una ventana minimizada al dock todavía cuenta como una ventana en el espacio de trabajo que dejó.

### Espacios de trabajo flotantes

Un espacio de trabajo flotante funciona como un escritorio tradicional: las ventanas se enciman, y tú las mueves y les cambias el tamaño. Cada ventana recibe una barra de título con los colores de tu tema, con botones para minimizar, maximizar, poner en mosaico y cerrar.

![Un espacio de trabajo flotante con ventanas encimadas, cada una con una barra de título y botones para minimizar, maximizar, poner en mosaico y cerrar](images/navigation-floating-workspace.webp)

- Haz clic en una ventana para traerla al frente.
- Cambia su tamaño desde cualquier borde o esquina.
- Haz doble clic en una barra de título para maximizar la ventana manteniendo la barra superior a la vista, y otra vez para que recupere su tamaño anterior.
- `Super + M` también minimiza la ventana con el foco. Una ventana minimizada espera en el dock; haz clic en su app para traerla de vuelta.

Chrome y otros navegadores basados en Chromium reciben la misma barra de título, porque Omarchy los configura para usar la barra de título del sistema. Un navegador que hayas regresado a su propio marco se salta la barra de título y en su lugar usa su propio encabezado; `Super + Alt + F` lo maximiza, y `Super + M` lo minimiza.

### El dock

Cada espacio de trabajo tiene un dock, con tus apps ancladas, todo lo que está en ejecución, y un botón de apps que abre una cuadrícula de cada app. `Super + Alt + Space` y _Apps_ en el menú de Omarchy también abren esa cuadrícula. El dock se mantiene visible mientras un espacio de trabajo está vacío, y una vez que el espacio de trabajo tiene una ventana se oculta hasta que el puntero llega a su borde. Una ventana en pantalla completa lo oculta por completo.

![El dock mostrado sobre dos ventanas en mosaico, el administrador de archivos y Neovim](images/navigation-dock-windows.webp)

![La cuadrícula de apps con un campo de búsqueda y un ícono para cada app instalada](images/navigation-apps-grid.webp)

| Haz esto | Para |
| --- | --- |
| Haz clic en una app | Abrirla, o traer su ventana al frente. Haz clic otra vez para recorrer sus ventanas en ciclo |
| Haz clic con el botón central en una app | Abrir una ventana nueva |
| Haz clic derecho en una app | Mantenerla en el dock, sacarla de ahí o salir de ella |
| Arrastra un ícono a lo largo del dock | Moverlo. Arrastrar una app en ejecución entre las demás la mantiene ahí |
| Arrastra el botón de apps hacia otro borde de la pantalla | Mover el dock ahí |
| Haz clic derecho en el botón de apps | Establecer _Posición_, _Diseño_, _Visibilidad_ y _Fondo_ |
| Haz clic derecho en una app en la cuadrícula, o presiona `Delete` | Desinstalarla |

Algunas apps responden a un clic de forma diferente. Files solo trae de vuelta una ventana del espacio de trabajo en el que estás y, de lo contrario, abre una nueva. Terminal y Agent siempre inician otra ventana, aunque una ventana minimizada regresa primero. Las apps que mantienes en el dock se ven atenuadas mientras no están en ejecución.

El menú del botón de apps, _Apariencia_ en el menú de Omarchy, y los comandos en una terminal cambian todos las mismas configuraciones:

| Configuración | Qué hace | En el menú de Omarchy | Desde una terminal |
| --- | --- | --- | --- |
| _Posición_ | Elige el borde de la pantalla en el que se ubica el dock | _Apariencia > Dock > Posición_ | `omarchy dock position left` |
| _Diseño_ | Establece [el diseño predeterminado](#the-default-layout) | _Apariencia > Diseño del espacio de trabajo_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidad_ | Mantiene el dock siempre visible, hace que la primera app lo oculte, o lo mantiene siempre oculto | _Apariencia > Dock > Visibilidad_ | `omarchy dock visibility always` |
| _Fondo_ | Mantiene los íconos _Glassy_ o _Clear_ siempre | _Apariencia > Dock > Fondo_ | `omarchy dock background glassy` |

A menos que establezcas un fondo, los íconos quedan desnudos en un espacio de trabajo vacío, y sobre una repisa vítrea que difumina lo que haya detrás de ellos una vez que el espacio de trabajo tiene una ventana.

Para apagar el dock, usa _Apariencia > Dock > Visibilidad > Desactivar_ o `omarchy dock visibility off`. Luego solo aparece mientras una ventana está minimizada, para que puedas recuperar esa ventana, a menos que la barra tenga una [lista de ventanas o barra de menús](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Íconos del escritorio

El escritorio viene desnudo, tal como llega. _Apariencia > Íconos del escritorio_ coloca íconos por el lado izquierdo o derecho de él, para tu computadora, carpeta de inicio, documentos, disco, red, navegador, terminal, configuración y papelera. Haz doble clic en uno para abrirlo.

Para tener solo algunos de ellos, nombra los que quieres, en orden:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar ventanas

Un grupo es varias ventanas que comparten un solo mosaico, como pestañas. Agrupas ventanas usando `Super + G`. Una vez que estás en un grupo, cada ventana que inicies mientras eso esté activo pertenecerá al grupo. Puedes moverte entre estas ventanas agrupadas usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para ir directamente a las ventanas agrupadas en orden.

Puedes sacar una ventana de la agrupación con `Super + Alt + G` o desarmar todo el grupo presionando `Super + G` otra vez. Por último, puedes mover ventanas que están fuera del grupo hacia adentro con `Super + Alt + Arrows`.

### Desprender ventanas

Puedes desprender una ventana de su asignación de espacio de trabajo con `Super + O`. Eso la fijará como una ventana flotante que te sigue a cualquier espacio de trabajo al que vayas. ¡Ideal para reproductores de video y cosas por el estilo!

![El monitor de actividad desprendido y flotando sobre dos ventanas en mosaico](images/navigation-popped-window.webp)

### Espacio de trabajo scratchpad

Hay un espacio de trabajo scratchpad especial de tamaño completo que se superpone a cualquier espacio de trabajo en el que estés actualmente. Accedes a lo que hay en él usando `Super + S`, y colocas ventanas ahí usando `Super + Alt + S`.

Funciona bien para controles o una terminal con la que quieres interactuar rápidamente sin dejar el espacio de trabajo actual.

### Consola Quake

Por último, hay una consola Quake de media altura que se despliega sobre cualquier espacio de trabajo en el que estés actualmente. Actívala y desactívala con `Super + the key above Tab` (acento grave en las distribuciones de EE. UU.), y coloca una ventana ahí usando `Super + Shift + the key above Tab`.

La primera vez que se abre, inicia una terminal. Si prefieres tener ahí tu [agente](32-ai.md) predeterminado, elígelo en _Configuración > Teclado > Qconsole_. Las máquinas instaladas antes de que existiera esta configuración se quedan con el agente hasta que la cambies.

Mientras la consola tiene una sola ventana, se despliega como un panel centrado en lugar de abarcar toda la pantalla. Pon una segunda app en ella y regresa al ancho completo, para que las dos tengan espacio para quedar una al lado de la otra.

Para sacar una ventana ya sea del scratchpad o de la consola, envíala directamente a otro espacio de trabajo con algo como `Super + Shift + 1`.

### ¡Lleva algo de tiempo acostumbrarse!

¡Lleva un poco de tiempo acostumbrarse a moverse por tu escritorio así, pero una vez que lo hagas, será difícil regresar a una experiencia de escritorio tradicional manejada con el mouse!
