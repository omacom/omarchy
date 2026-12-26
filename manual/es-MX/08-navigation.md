# Ventanas y espacios de trabajo

Omarchy es un escritorio en mosaico: las ventanas se acomodan solas para llenar la pantalla en lugar de encimarse, y te mueves entre ellas, y entre espacios de trabajo (escritorios virtuales), desde el teclado. Todo en Omarchy ocurre vía el teclado. _¡TODO!_

Cuando el sistema arranca por primera vez, obtienes un espacio de trabajo vacío con la barra superior y el dock, y puedes hacer clic en una app en el dock o en el logo de Omarchy en la barra superior. Pero la forma rápida es presionar `Super + Space` para mostrar el menú de Omarchy, y desde ahí puedes hacer prácticamente todo.

![Un espacio de trabajo vacío con la barra superior arriba y el dock de apps fijadas abajo](images/navigation-dock.webp)

Pero el menú de Omarchy ni siquiera está pensado para ser la forma principal de operar el sistema la mayor parte del tiempo. ¡Puedes ir más rápido que eso! Todas las apps más importantes están asignadas directamente a atajos individuales. Inicias la terminal con `Super + Return` y un navegador con `Super + Shift + Return`. Prueba hacer una tras otra y verás la magia del mosaico de Hyprland en acción:

![Un navegador y una terminal en mosaico, uno al lado del otro](images/navigation-browser-terminal.webp)

Luego puedes presionar `Super + J` para apilarlas una sobre la otra en lugar de ponerlas lado a lado:

![El navegador apilado sobre la terminal](images/navigation-stacked.webp)

Presiona `Super + J` de nuevo para regresarlas a sus posiciones lado a lado. Luego prueba `Super + Shift + Arrow Right` mientras estás en el navegador para intercambiar las ventanas.

Ahora prueba `Super + Shift + T` para iniciar el Activity Monitor. Eso aparecerá como una ventana flotante, con una barra de título para arrastrarla y botones para minimizar, maximizar, poner en mosaico y cerrarla. Cada ventana flotante tiene una, esté donde esté. Puedes ponerla en mosaico usando su botón de mosaico o `Super + T` (y presionar eso de nuevo para volverla flotante, ya que una ventana en mosaico no tiene barra de título). Ahora presiona `Super + Shift + F` para abrir el administrador de archivos. Tendrás una disposición impecable en cuatro partes:

![Cuatro ventanas en mosaico: navegador, terminal, activity monitor y administrador de archivos](images/navigation-fourway-tiling.webp)

### Moverte por el sistema

Estos son los atajos que usarás todo el día. La lista completa está en [atajos de teclado](10-hotkeys.md), y `Super + K` la muestra en pantalla.

| Atajo | Función |
| --- | --- |
| `Super + Arrow` | Mueve el foco a la ventana en esa dirección. El cursor se mueve al centro de ella, y en el borde de una pantalla, el foco continúa hacia el monitor de ese lado |
| `Super + Shift + Arrow` | Intercambia la ventana con la que está en esa dirección |
| `Super + 2` | Ve al segundo espacio de trabajo |
| `Super + Shift + 2` | Mueve la ventana enfocada al segundo espacio de trabajo (`Super + Shift + 1` la regresa) |
| `Super + Shift + Alt + 2` | Mueve la ventana enfocada al segundo espacio de trabajo sin cambiar a él |
| `Super + W` o `Super + Q` | Cierra la ventana |
| `Ctrl + Alt + Delete` | Cierra todas las ventanas |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Ancho completo, manteniendo la barra superior |
| `Super + Ctrl + F` | Pantalla completa dentro de la ventana (¡ideal para YouTube!) |

Si mantienes presionada `Super` y usas el ratón para hacer clic en una ventana, podrás reorganizar dónde queda. Si mantienes presionada `Super` y usas el botón derecho del ratón, puedes redimensionar la ventana libremente.

### Más de un monitor

Con más de un monitor, cada monitor tiene sus propios espacios de trabajo del 1 al 10, y la barra superior de cada monitor muestra sus propios espacios de trabajo y el que está mostrando.

- `Super + 2` va al segundo espacio de trabajo del monitor en el que estás.
- `Super + Tab` recorre los espacios de trabajo en el monitor en el que estás.
- `Super + Shift + Ctrl + Arrows` mueve la ventana en la que estás al monitor en esa dirección, al espacio de trabajo que está mostrando.
- `Super + Shift + Alt + Arrows` mueve el espacio de trabajo en el que estás al monitor en esa dirección, donde toma el mismo número si está libre.

Un monitor conserva sus espacios de trabajo cuando lo desconectas: se unen a los de otra pantalla, numerados después de los que ya tiene, y regresan a sus números anteriores cuando el monitor vuelve.

### Diseño dwindle vs. diseño de desplazamiento

El diseño predeterminado de Omarchy se llama dwindle. Mantiene todas las ventanas que abres en un solo espacio de trabajo visibles en todo momento, aunque tenga que encogerlas.

![El diseño dwindle con tres ventanas compartiendo un espacio de trabajo](images/navigation-dwindle-layout.webp)

Pero también puedes elegir convertir un espacio de trabajo al diseño de desplazamiento, donde las ventanas se alinean lado a lado, más allá del borde visible de la pantalla. O puedes hacerlo flotante, donde las ventanas se enciman libremente y las colocas tú mismo.

![El diseño de desplazamiento con dos ventanas de altura completa y un aviso de que el diseño del espacio de trabajo está establecido en desplazamiento](images/navigation-scrolling-layout.webp)

Presionar `Super + L` vuelve flotante un solo espacio de trabajo, presionarlo de nuevo lo vuelve de desplazamiento, y una tercera presión lo regresa a dwindle. `Super + Alt + L` los recorre en el sentido contrario.

La barra superior marca el espacio de trabajo en el que estás con su diseño: un cuadrado para dwindle, un triángulo para flotante y un círculo para desplazamiento. Hacer clic en esa marca también recorre los diseños, y también lo hace la tecla de pantalla en las laptops que tienen una.

La elección es por espacio de trabajo, y se mantiene. Así puedes mantener el espacio de trabajo 1 en dwindle para navegar y el espacio de trabajo 2 en desplazamiento para código, y regresarán así después de un reinicio.

Una ventana que flota de todos modos (una que sacaste con `Super + T`, o una app que siempre se abre flotante) sigue flotando cuando el espacio de trabajo regresa al mosaico.

### El diseño predeterminado

Los espacios de trabajo nuevos, y cualquiera al que no le hayas dado un diseño propio con `Super + L`, usan el diseño predeterminado. Elígelo en _Apariencia > Diseño del espacio de trabajo_: Mosaico, Flotante o Desplazamiento. `omarchy hyprland workspace layout default scrolling` lo establece desde una terminal.

Cambiar el predeterminado restablece a él todo espacio de trabajo sin ventanas, mientras que uno con ventanas conserva el diseño que tiene. Una ventana minimizada en el dock todavía cuenta como una ventana en el espacio de trabajo que dejó.

### Espacios de trabajo flotantes

Un espacio de trabajo flotante funciona como un escritorio tradicional: las ventanas se enciman, y tú las mueves y les cambias el tamaño. Cada ventana obtiene una barra de título en los colores de tu tema, con botones para minimizar, maximizar, poner en mosaico y cerrar.

![Un espacio de trabajo flotante con ventanas encimadas, cada una con una barra de título y botones para minimizar, maximizar, poner en mosaico y cerrar](images/navigation-floating-workspace.webp)

- Haz clic en una ventana para traerla al frente.
- Cambia su tamaño desde cualquier borde o esquina.
- Haz doble clic en una barra de título para maximizar la ventana manteniendo visible la barra superior, y de nuevo para recuperar su tamaño anterior.
- `Super + M` también minimiza la ventana enfocada. Una ventana minimizada espera en el dock; haz clic en su app para recuperarla.

Chrome y otros navegadores basados en Chromium obtienen la misma barra de título, porque Omarchy los configura para usar la barra de título del sistema. Un navegador que hayas regresado a su propio marco se salta la barra de título y usa su propio encabezado en su lugar; `Super + Alt + F` lo maximiza, y `Super + M` lo minimiza.

### El dock

Cada espacio de trabajo tiene un dock, con tus apps fijadas, todo lo que está en ejecución y un botón de apps que abre una cuadrícula de todas las apps. `Super + Alt + Space` y _Apps_ en el menú de Omarchy también abren esa cuadrícula. El dock permanece visible mientras un espacio de trabajo está vacío, y una vez que el espacio de trabajo tiene una ventana, se oculta hasta que el puntero llega a su borde. Una ventana en pantalla completa lo oculta por completo.

![El dock mostrado sobre dos ventanas en mosaico, el administrador de archivos y Neovim](images/navigation-dock-windows.webp)

![La cuadrícula de apps con un campo de búsqueda y un icono para cada app instalada](images/navigation-apps-grid.webp)

| Haz esto | Para |
| --- | --- |
| Haz clic en una app | Abrirla, o traer su ventana al frente. Haz clic de nuevo para recorrer sus ventanas |
| Haz clic central en una app | Abrir una ventana nueva |
| Haz clic derecho en una app | Mantenerla en el dock, sacarla o cerrarla |
| Arrastra un icono a lo largo del dock | Moverlo. Arrastrar una app en ejecución entre las demás la mantiene ahí |
| Arrastra el botón de apps hacia otro borde de la pantalla | Mover el dock ahí |
| Haz clic derecho en el botón de apps | Establecer _Position_, _Layout_, _Visibility_ y _Background_ |
| Haz clic derecho en una app en la cuadrícula, o presiona `Delete` | Desinstalarla |

Algunas apps responden a un clic de forma diferente. Files solo recupera una ventana del espacio de trabajo en el que estás y, en caso contrario, abre una nueva. Terminal y Agent siempre inician otra ventana, aunque una ventana minimizada regresa primero. Las apps que mantienes en el dock se ven atenuadas mientras no están en ejecución.

El menú del botón de apps, _Apariencia_ en el menú de Omarchy y los comandos en una terminal cambian los mismos ajustes:

| Ajuste | Qué hace | En el menú de Omarchy | Desde una terminal |
| --- | --- | --- | --- |
| _Position_ | Elige el borde de la pantalla donde se ubica el dock | _Apariencia > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Establece [el diseño predeterminado](#the-default-layout) | _Apariencia > Diseño del espacio de trabajo_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mantiene el dock siempre visible, hace que la primera app lo oculte, o lo mantiene siempre oculto | _Apariencia > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mantiene los iconos _Glassy_ o _Clear_ siempre | _Apariencia > Dock > Background_ | `omarchy dock background glassy` |

A menos que establezcas un fondo, los iconos quedan sueltos sobre un espacio de trabajo vacío, y sobre una repisa cristalina que difumina lo que está detrás de ellos una vez que el espacio de trabajo tiene una ventana.

Para apagar el dock, usa _Apariencia > Dock > Visibility > Disable_ o `omarchy dock visibility off`.

### Iconos del escritorio

El escritorio viene vacío tal cual. _Apariencia > Iconos del escritorio_ coloca iconos en el lado izquierdo o derecho de él, para tu computadora, carpeta personal, documentos, disco, red, navegador, terminal, ajustes y papelera. Haz doble clic en uno para abrirlo.

Para tener solo algunos de ellos, nombra los que quieres, en orden:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar ventanas

Un grupo es varias ventanas que comparten un mosaico, como pestañas. Agrupas ventanas usando `Super + G`. Una vez que estás en un grupo, cada ventana que inicies mientras eso esté activo pertenecerá al grupo. Puedes moverte entre estas ventanas agrupadas usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para ir directamente a las ventanas agrupadas en orden.

Puedes sacar una ventana del grupo con `Super + Alt + G` o desarmar todo el grupo presionando `Super + G` de nuevo. Finalmente, puedes mover ventanas de fuera del grupo hacia dentro con `Super + Alt + Arrows`.

### Sacar ventanas

Puedes sacar una ventana de su asignación de espacio de trabajo con `Super + O`. Eso la fijará como una ventana flotante que te sigue a cualquier espacio de trabajo al que vayas. Ideal para reproductores de video y similares.

![El activity monitor sacado y flotando sobre dos ventanas en mosaico](images/navigation-popped-window.webp)

### Espacio de trabajo scratchpad

Hay un espacio de trabajo scratchpad especial de tamaño completo que se superpone al espacio de trabajo en el que estás actualmente. Accedes a lo que hay en él usando `Super + S`, y colocas ventanas ahí usando `Super + Alt + S`.

Funciona bien para controles o una terminal con la que quieres interactuar rápidamente sin salir del espacio de trabajo actual.

### Consola Quake

Finalmente, hay una consola Quake de media altura que se despliega sobre el espacio de trabajo en el que estás actualmente. Actívala y desactívala con `Super + the key above Tab` (grave en las distribuciones de EE. UU.), y coloca una ventana ahí usando `Super + Shift + the key above Tab`.

La primera vez que se abre, inicia tu [agente](32-ai.md) predeterminado, o te pide elegir uno si aún no has elegido ninguno. Mientras la consola contiene una sola ventana, se despliega como un panel centrado en lugar de abarcar la pantalla. Pon una segunda app en ella y regresa al ancho completo, para que las dos tengan espacio para estar lado a lado.

Para sacar una ventana del scratchpad o de la consola, envíala directamente a otro espacio de trabajo con algo como `Super + Shift + 1`.

### ¡Lleva algo de tiempo acostumbrarse!

Lleva un poco de tiempo acostumbrarte a moverte por tu escritorio así, pero una vez que lo haces, ¡será difícil regresar a una experiencia de escritorio tradicional manejada con el ratón!
