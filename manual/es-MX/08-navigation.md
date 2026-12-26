# Ventanas y espacios de trabajo

Omarchy es un escritorio en mosaico: las ventanas se acomodan solas para llenar la pantalla en lugar de encimarse, y te mueves entre ellas, y entre espacios de trabajo (escritorios virtuales), desde el teclado. Todo en Omarchy pasa por el teclado. _¡TODO!_

Cuando el sistema arranca por primera vez, obtienes un espacio de trabajo vacío con la barra superior y el dock, y puedes hacer clic en una app en el dock o en el logo de Omarchy en la barra superior. Pero la forma rápida es presionar `Super + Space` para mostrar el menú de Omarchy, y desde aquí puedes hacer prácticamente todo.

![Un espacio de trabajo vacío con la barra superior arriba y el dock de apps fijadas abajo](images/navigation-dock.webp)

Pero el menú de Omarchy ni siquiera está pensado para ser la forma principal de operar el sistema la mayor parte del tiempo. ¡Puedes ir más rápido que eso! Todas las apps más importantes están asignadas directamente a atajos individuales. Inicias la terminal con `Super + Return` y un navegador con `Super + Shift + Return`. Prueba hacer una tras otra y verás la magia del mosaico de Hyprland en acción:

![Un navegador y una terminal en mosaico uno al lado del otro](images/navigation-browser-terminal.webp)

Luego puedes presionar `Super + J` para apilarlos uno encima del otro en lugar de uno al lado del otro:

![El navegador apilado encima de la terminal](images/navigation-stacked.webp)

Presiona `Super + J` otra vez para regresarlos a sus posiciones uno al lado del otro. Luego prueba `Super + Shift + Arrow Right` mientras estás en el navegador para intercambiar las ventanas.

Ahora prueba `Super + Shift + T` para iniciar el Monitor de actividad. Aparecerá como una ventana flotante, con una barra de título para arrastrarla y botones para minimizarla, maximizarla, ponerla en mosaico y cerrarla. Cada ventana flotante tiene una, esté donde esté. Puedes ponerla en mosaico con su botón de mosaico o con `Super + T` (y presionar eso otra vez para que vuelva a flotar, ya que una ventana en mosaico no tiene barra de título). Ahora presiona `Super + Shift + F` para abrir el administrador de archivos. Tendrás una configuración ordenada de cuatro ventanas:

![Cuatro ventanas en mosaico: navegador, terminal, monitor de actividad y administrador de archivos](images/navigation-fourway-tiling.webp)

### Cómo moverte

Estos son los atajos que usarás todo el día. La lista completa está en [atajos de teclado](10-hotkeys.md), y `Super + K` la muestra en pantalla.

| Atajo | Función |
| --- | --- |
| `Super + Arrow` | Mueve el foco a la ventana en esa dirección. El cursor se mueve al centro de ella y, en el borde de una pantalla, el foco continúa al monitor de ese lado |
| `Super + Shift + Arrow` | Intercambia la ventana con la que está en esa dirección |
| `Super + 2` | Va al segundo espacio de trabajo |
| `Super + Shift + 2` | Mueve la ventana enfocada al segundo espacio de trabajo (`Super + Shift + 1` la regresa) |
| `Super + Shift + Alt + 2` | Mueve la ventana enfocada al segundo espacio de trabajo sin cambiar a él |
| `Super + W` o `Super + Q` | Cierra la ventana |
| `Ctrl + Alt + Delete` | Cierra todas las ventanas |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Ancho completo, conservando la barra superior |
| `Super + Ctrl + F` | Pantalla completa dentro de la ventana (¡ideal para YouTube!) |

Si mantienes presionada `Super` y usas el mouse para hacer clic en una ventana, podrás reacomodar dónde queda. Si mantienes presionada `Super` y usas el botón derecho del mouse, puedes redimensionar la ventana libremente.

### Más de un monitor

Con más de un monitor, cada monitor tiene sus propios espacios de trabajo del 1 al 10, y la barra superior de cada monitor muestra sus propios espacios de trabajo y el que está mostrando.

- `Super + 2` va al segundo espacio de trabajo del monitor en el que estás.
- `Super + Tab` recorre los espacios de trabajo del monitor en el que estás.
- `Super + Shift + Ctrl + Arrows` mueve la ventana en la que estás al monitor en esa dirección, al espacio de trabajo que está mostrando.
- `Super + Shift + Alt + Arrows` mueve el espacio de trabajo en el que estás al monitor en esa dirección, donde toma el mismo número si está libre.

Un monitor conserva sus espacios de trabajo cuando lo desconectas: se unen a los de otra pantalla, numerados después de los que ya tiene, y regresan a sus números anteriores cuando el monitor vuelve.

### Diseño dwindle frente a diseño con desplazamiento

El diseño predeterminado de Omarchy se llama dwindle. Mantiene todas las ventanas que abres en un solo espacio de trabajo visibles en todo momento, aunque tenga que encogerlas.

![El diseño dwindle con tres ventanas compartiendo un espacio de trabajo](images/navigation-dwindle-layout.webp)

Pero también puedes elegir convertir un espacio de trabajo al diseño con desplazamiento, donde las ventanas se alinean una al lado de la otra, más allá del borde visible de la pantalla. O puedes hacerlo flotante, donde las ventanas se enciman libremente y tú las colocas.

![El diseño con desplazamiento con dos ventanas de altura completa y un aviso de que el diseño del espacio de trabajo está configurado en con desplazamiento](images/navigation-scrolling-layout.webp)

Al presionar `Super + L`, un espacio de trabajo se vuelve flotante; al presionarlo otra vez, se vuelve con desplazamiento, y una tercera vez regresa a dwindle. `Super + Alt + L` los recorre en el otro sentido.

La barra superior marca el espacio de trabajo en el que estás con su diseño: un cuadrado para dwindle, un triángulo para flotante y un círculo para con desplazamiento. Hacer clic en esa marca también recorre los diseños, y lo mismo hace la tecla de pantalla en las laptops que tienen una.

La elección es por espacio de trabajo y se conserva. Así puedes mantener el espacio de trabajo 1 en dwindle para navegar y el espacio de trabajo 2 con desplazamiento para programar, y regresarán así después de un reinicio.

Una ventana que flota de todos modos (una que sacaste con `Super + T`, o una app que siempre se abre flotante) sigue flotando cuando el espacio de trabajo regresa al modo en mosaico.

### El diseño predeterminado

Los espacios de trabajo nuevos, y cualquiera al que no le hayas dado un diseño propio con `Super + L`, usan el diseño predeterminado. Elígelo en _Apariencia > Diseño del espacio de trabajo_: En mosaico, Flotante o Con desplazamiento. `omarchy hyprland workspace layout default scrolling` lo establece desde una terminal.

Cambiar el diseño predeterminado restablece a ese diseño todo espacio de trabajo sin ventanas, mientras que uno con ventanas conserva el diseño que tiene. Una ventana minimizada en el dock sigue contando como ventana en el espacio de trabajo que dejó.

### Espacios de trabajo flotantes

Un espacio de trabajo flotante funciona como un escritorio tradicional: las ventanas se enciman, y tú las mueves y les cambias el tamaño. Cada ventana recibe una barra de título con los colores de tu tema, con botones para minimizar, maximizar, poner en mosaico y cerrar.

![Un espacio de trabajo flotante con ventanas encimadas, cada una con una barra de título y botones para minimizar, maximizar, poner en mosaico y cerrar](images/navigation-floating-workspace.webp)

- Haz clic en una ventana para traerla al frente.
- Cambia su tamaño desde cualquier borde o esquina.
- Haz doble clic en una barra de título para maximizar la ventana conservando la barra superior a la vista, y otra vez para recuperar su tamaño anterior.
- `Super + M` también minimiza la ventana enfocada. Una ventana minimizada espera en el dock; haz clic en su app para traerla de vuelta.

Chrome y otros navegadores basados en Chromium reciben la misma barra de título, porque Omarchy los configura para usar la barra de título del sistema. Un navegador al que hayas regresado a su propio marco omite la barra de título y usa su propio encabezado en su lugar; `Super + Alt + F` lo maximiza, y `Super + M` lo minimiza.

### El dock

Cada espacio de trabajo tiene un dock, con tus apps fijadas, todo lo que está en ejecución, y un botón de apps que abre una cuadrícula de todas las apps. `Super + Alt + Space` y _Apps_ en el menú de Omarchy también abren esa cuadrícula. El dock se mantiene visible mientras un espacio de trabajo está vacío, y una vez que el espacio de trabajo tiene una ventana, se oculta hasta que el puntero llega a su borde. Una ventana en pantalla completa lo oculta por completo.

![El dock mostrado sobre dos ventanas en mosaico, el administrador de archivos y Neovim](images/navigation-dock-windows.webp)

![La cuadrícula de apps con un campo de búsqueda y un ícono para cada app instalada](images/navigation-apps-grid.webp)

| Haz esto | Para |
| --- | --- |
| Haz clic en una app | Abrirla, o traer su ventana al frente. Haz clic otra vez para recorrer sus ventanas |
| Haz clic central en una app | Abrir una ventana nueva |
| Haz clic derecho en una app | Mantenerla en el dock, sacarla de ahí, o cerrarla |
| Arrastra un ícono a lo largo del dock | Moverlo. Arrastrar una app en ejecución entre las demás la mantiene ahí |
| Arrastra el botón de apps hacia otro borde de la pantalla | Mover el dock ahí |
| Haz clic derecho en el botón de apps | Configurar _Posición_, _Diseño_, _Visibilidad_ y _Fondo_ |
| Haz clic derecho en una app en la cuadrícula, o presiona `Delete` | Desinstalarla |

Algunas apps responden a un clic de forma diferente. Files solo trae de vuelta una ventana del espacio de trabajo en el que estás y, si no, abre una nueva. Terminal y Agent siempre inician otra ventana, aunque primero regresa una ventana minimizada. Las apps que mantienes en el dock se ven atenuadas mientras no están en ejecución.

El menú del botón de apps, _Apariencia_ en el menú de Omarchy, y los comandos en una terminal cambian las mismas configuraciones:

| Configuración | Qué hace | En el menú de Omarchy | Desde una terminal |
| --- | --- | --- | --- |
| _Posición_ | Elige el borde de la pantalla donde se ubica el dock | _Apariencia > Dock > Posición_ | `omarchy dock position left` |
| _Diseño_ | Establece [el diseño predeterminado](#the-default-layout) | _Apariencia > Diseño del espacio de trabajo_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidad_ | Mantiene el dock siempre visible, hace que la primera app lo oculte, o lo mantiene siempre oculto | _Apariencia > Dock > Visibilidad_ | `omarchy dock visibility always` |
| _Fondo_ | Mantiene los íconos _Glassy_ o _Clear_ siempre | _Apariencia > Dock > Fondo_ | `omarchy dock background glassy` |

A menos que establezcas un fondo, los íconos quedan sueltos en un espacio de trabajo vacío, y en una repisa vidriosa que difumina lo que hay detrás de ellos una vez que el espacio de trabajo tiene una ventana.

Para apagar el dock, usa _Apariencia > Dock > Visibilidad > Desactivar_ o `omarchy dock visibility off`.

### Agrupar ventanas

Un grupo es varias ventanas compartiendo un solo mosaico, como pestañas. Agrupas ventanas usando `Super + G`. Una vez que estás en un grupo, cada ventana que inicies mientras eso esté activo pertenecerá al grupo. Puedes moverte entre estas ventanas agrupadas usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para ir directamente a las ventanas agrupadas en orden.

Puedes sacar una ventana del grupo con `Super + Alt + G` o desarmar todo el grupo presionando `Super + G` otra vez. Por último, puedes mover ventanas fuera del grupo hacia él con `Super + Alt + Arrows`.

### Sacar ventanas

Puedes sacar una ventana de su asignación de espacio de trabajo con `Super + O`. Eso la fijará como una ventana flotante que te sigue a cualquier espacio de trabajo al que vayas. Ideal para reproductores de video y cosas por el estilo.

![El monitor de actividad sacado y flotando sobre dos ventanas en mosaico](images/navigation-popped-window.webp)

### Espacio de trabajo scratchpad

Hay un espacio de trabajo scratchpad especial de tamaño completo que se superpone al espacio de trabajo en el que estás actualmente. Accedes a lo que hay en él usando `Super + S`, y colocas ventanas ahí usando `Super + Alt + S`.

Funciona bien para controles o una terminal con la que quieres interactuar rápido sin salir del espacio de trabajo actual.

### Consola Quake

Por último, hay una consola Quake de media altura que se despliega sobre el espacio de trabajo en el que estás actualmente. Actívala o desactívala con `Super + the key above Tab` (acento grave en las distribuciones de EE. UU.), y coloca una ventana ahí usando `Super + Shift + the key above Tab`.

La primera vez que se abre, inicia tu [agente](32-ai.md) predeterminado, o te pide que elijas uno si aún no has elegido ninguno. Mientras la consola contiene una sola ventana, se despliega como un panel centrado en lugar de abarcar toda la pantalla. Pon una segunda app en ella y regresa al ancho completo, para que las dos tengan espacio para estar una al lado de la otra.

Para sacar una ventana del scratchpad o de la consola, envíala directamente a otro espacio de trabajo con algo como `Super + Shift + 1`.

### ¡Cuesta un poco acostumbrarse!

Toma un poco de tiempo acostumbrarte a moverte por tu escritorio así, pero una vez que lo hagas, ¡será difícil regresar a una experiencia tradicional de escritorio controlada con el mouse!
