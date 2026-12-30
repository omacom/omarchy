# Ventanas y espacios de trabajo

Omarchy es un escritorio en mosaico: las ventanas se acomodan para llenar la pantalla en lugar de encimarse, y te mueves entre ellas, y entre espacios de trabajo (escritorios virtuales), desde el teclado. Todo en Omarchy sucede vía el teclado. _¡TODO!_

Cuando el sistema inicia por primera vez, obtienes un espacio de trabajo vacío con la barra superior y el dock, y puedes hacer clic en una app en el dock o en el logotipo de Omarchy en la barra superior. Pero la manera rápida es presionar `Super + Space` para mostrar el menú de Omarchy, y desde aquí puedes hacer prácticamente todo.

![Un espacio de trabajo vacío con la barra superior arriba y el dock de apps fijadas abajo](images/navigation-dock.webp)

Pero el menú de Omarchy ni siquiera está pensado para ser la forma principal de operar el sistema la mayor parte del tiempo. ¡Puedes ser más rápido que eso! Todas las apps más importantes están asignadas directamente a atajos individuales. Inicias la terminal con `Super + Return` y un navegador con `Super + Shift + Return`. Prueba hacer una después de la otra, y verás la magia del mosaico de Hyprland en acción:

![Un navegador y una terminal en mosaico, lado a lado](images/navigation-browser-terminal.webp)

Luego puedes presionar `Super + J` para apilarlas una sobre otra en lugar de lado a lado:

![El navegador apilado sobre la terminal](images/navigation-stacked.webp)

Presiona `Super + J` otra vez para regresarlas a sus posiciones lado a lado. Luego prueba `Super + Shift + Arrow Right` mientras estás en el navegador para intercambiar las ventanas.

Ahora prueba `Super + Shift + T` para iniciar el Activity Monitor. Eso aparecerá como una ventana flotante, con una barra de título para arrastrarla y botones para minimizar, maximizar, poner en mosaico y cerrar. Cada ventana flotante recibe una, esté donde esté. Puedes ponerla en mosaico usando su botón de mosaico o `Super + T` (y presionar eso otra vez para volverla flotante, ya que una ventana en mosaico no tiene barra de título). Ahora presiona `Super + Shift + F` para abrir el administrador de archivos. Tendrás una configuración impecable en cuatro partes:

![Cuatro ventanas en mosaico: navegador, terminal, monitor de actividad y administrador de archivos](images/navigation-fourway-tiling.webp)

### Moverse por el sistema

Estos son los atajos que usarás todo el día. La lista completa está en [hotkeys](10-hotkeys.md), y `Super + K` la muestra en pantalla.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | Mueve el foco a la ventana en esa dirección. El cursor se mueve al centro de ella, y en el borde de una pantalla, el foco continúa hacia el monitor de ese lado |
| `Super + Shift + Arrow` | Intercambia la ventana con la que está en esa dirección |
| `Super + 2` | Ve al segundo espacio de trabajo |
| `Super + Shift + 2` | Mueve la ventana enfocada al segundo espacio de trabajo (`Super + Shift + 1` la regresa) |
| `Super + Shift + Alt + 2` | Mueve la ventana enfocada al segundo espacio de trabajo sin cambiar a él |
| `Super + W` or `Super + Q` | Cierra la ventana |
| `Ctrl + Alt + Delete` | Cierra todas las ventanas |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Ancho completo, conservando la barra superior |
| `Super + Ctrl + F` | Pantalla completa dentro de la ventana (¡ideal para YouTube!) |

Si mantienes presionado `Super` y usas el mouse para hacer clic en una ventana, podrás reacomodar dónde se ubica. Si mantienes presionado `Super` y usas el botón derecho del mouse, puedes cambiar el tamaño de la ventana libremente.

### Más de un monitor

Con más de un monitor, cada monitor tiene sus propios espacios de trabajo del 1 al 10, y la barra superior de cada monitor muestra sus propios espacios de trabajo y el que está mostrando.

- `Super + 2` va al segundo espacio de trabajo del monitor en el que estás.
- `Super + Tab` recorre los espacios de trabajo en el monitor en el que estás.
- `Super + Shift + Ctrl + Arrows` mueve la ventana en la que estás al monitor en esa dirección, al espacio de trabajo que está mostrando.
- `Super + Shift + Alt + Arrows` mueve el espacio de trabajo en el que estás al monitor en esa dirección, donde toma el mismo número si está libre.

Un monitor conserva sus espacios de trabajo cuando lo desconectas: se unen a los de otra pantalla, numerados después de los que ya tiene, y vuelven a sus números anteriores cuando el monitor regresa.

### Dwindle frente al diseño de desplazamiento

El diseño predeterminado de Omarchy se llama dwindle. Mantiene todas las ventanas que abres en un solo espacio de trabajo visibles en todo momento, incluso si tiene que reducirlas.

![El diseño dwindle con tres ventanas compartiendo un espacio de trabajo](images/navigation-dwindle-layout.webp)

Pero también puedes elegir convertir un espacio de trabajo al diseño de desplazamiento, donde las ventanas se alinean lado a lado, más allá del borde visible de la pantalla. O puedes hacerlo flotante, donde las ventanas se enciman libremente y tú las colocas.

![El diseño de desplazamiento con dos ventanas de altura completa y un aviso de que el diseño del espacio de trabajo está establecido en desplazamiento](images/navigation-scrolling-layout.webp)

Presionar `Super + L` convierte un solo espacio de trabajo en flotante, presionarlo otra vez lo convierte en desplazamiento, y presionarlo una tercera vez lo regresa a dwindle. `Super + Alt + L` recorre los diseños en el sentido contrario.

La barra superior marca el espacio de trabajo en el que estás con su diseño: un cuadrado para dwindle, un triángulo para flotante y un círculo para desplazamiento. Hacer clic en esa marca también recorre el diseño, y también lo hace la tecla de pantalla en las laptops que tienen una.

La elección es por espacio de trabajo, y se mantiene. Así que puedes mantener el espacio de trabajo 1 en dwindle para navegar y el espacio de trabajo 2 en desplazamiento para código, y volverán así después de un reinicio.

Una ventana que flota de todos modos (una que sacaste con `Super + T`, o una app que siempre se abre flotante) sigue flotando cuando el espacio de trabajo vuelve al mosaico.

### El diseño predeterminado

Los espacios de trabajo nuevos, y cualquiera al que no le hayas dado un diseño propio con `Super + L`, usan el diseño predeterminado. Elígelo en _Appearance > Workspace Layout_: Tiling, Floating o Scrolling. `omarchy hyprland workspace layout default scrolling` lo establece desde una terminal.

Cambiar el diseño predeterminado restablece a él cada espacio de trabajo sin ventanas, mientras que uno con ventanas conserva el diseño que tiene. Una ventana minimizada al dock sigue contando como una ventana en el espacio de trabajo que dejó.

### Espacios de trabajo flotantes

Un espacio de trabajo flotante funciona como un escritorio tradicional: las ventanas se enciman, y tú las mueves y cambias su tamaño. Cada ventana recibe una barra de título con los colores de tu tema, con botones para minimizar, maximizar, poner en mosaico y cerrar.

![Un espacio de trabajo flotante con ventanas encimadas, cada una con una barra de título y botones para minimizar, maximizar, poner en mosaico y cerrar](images/navigation-floating-workspace.webp)

- Haz clic en una ventana para traerla al frente.
- Cambia su tamaño desde cualquier borde o esquina.
- Haz doble clic en una barra de título para maximizar la ventana manteniendo la barra superior a la vista, y otra vez para recuperar su tamaño anterior.
- `Super + M` también minimiza la ventana enfocada. Una ventana minimizada espera en el dock; haz clic en su app para traerla de vuelta.

Chrome y otros navegadores basados en Chromium reciben la misma barra de título, porque Omarchy los configura para usar la barra de título del sistema. Un navegador que hayas cambiado de vuelta a su propio marco se salta la barra de título y usa su propio encabezado en su lugar; `Super + Alt + F` lo maximiza, y `Super + M` lo minimiza.

### El dock

Cada espacio de trabajo tiene un dock, con tus apps fijadas, todo lo que está en ejecución y un botón de apps que abre una cuadrícula de cada app. `Super + Alt + Space` y _Apps_ en el menú de Omarchy también abren esa cuadrícula. El dock permanece visible mientras un espacio de trabajo está vacío, y una vez que el espacio de trabajo tiene una ventana, se oculta hasta que el puntero llega a su borde. Una ventana a pantalla completa lo oculta por completo.

![El dock mostrado sobre dos ventanas en mosaico, el administrador de archivos y Neovim](images/navigation-dock-windows.webp)

![La cuadrícula de apps con un campo de búsqueda y un ícono para cada app instalada](images/navigation-apps-grid.webp)

| Haz esto | Para |
| --- | --- |
| Haz clic en una app | Ábrela, o trae su ventana al frente. Haz clic otra vez para recorrer sus ventanas |
| Haz clic central en una app | Abre una ventana nueva |
| Haz clic derecho en una app | Mantenla en el dock, sácala o ciérrala |
| Arrastra un ícono a lo largo del dock | Muévelo. Arrastrar una app en ejecución entre las demás la mantiene ahí |
| Arrastra el botón de apps hacia otro borde de la pantalla | Mueve el dock ahí |
| Haz clic derecho en el botón de apps | Establece _Position_, _Layout_, _Visibility_ y _Background_ |
| Haz clic derecho en una app en la cuadrícula, o presiona `Delete` | Desinstálala |

Algunas apps responden a un clic de manera diferente. Files solo trae de vuelta una ventana del espacio de trabajo en el que estás y, en caso contrario, abre una nueva. Terminal y Agent siempre inician otra ventana, aunque una ventana minimizada vuelve primero. Las apps que mantienes en el dock se ven desvanecidas mientras no están en ejecución.

El menú del botón de apps, _Appearance_ en el menú de Omarchy y los comandos en una terminal cambian los mismos ajustes:

| Ajuste | Qué hace | En el menú de Omarchy | Desde una terminal |
| --- | --- | --- | --- |
| _Position_ | Elige el borde de la pantalla donde se ubica el dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Establece [the default layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mantiene el dock siempre visible, hace que la primera app lo oculte, o lo mantiene siempre oculto | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mantiene los íconos _Glassy_ o _Clear_ siempre | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

A menos que establezcas un fondo, los íconos quedan desnudos sobre un espacio de trabajo vacío, y sobre una repisa vidriosa que difumina lo que haya detrás de ellos una vez que el espacio de trabajo tiene una ventana.

Para apagar el dock, usa _Appearance > Dock > Visibility > Disable_ o `omarchy dock visibility off`. Entonces solo aparece mientras una ventana está minimizada, para que puedas recuperar esa ventana, a menos que la barra tenga una [window list or menu bar](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Íconos del escritorio

El escritorio viene vacío tal como está. _Appearance > Desktop Icons_ coloca íconos en el lado izquierdo o derecho de él, para tu computadora, carpeta personal, documentos, disco, red, navegador, terminal, ajustes y papelera. Haz doble clic en uno para abrirlo.

Para tener solo algunos de ellos, nombra los que quieres, en orden:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar ventanas

Un grupo es varias ventanas que comparten un solo mosaico, como pestañas. Agrupas ventanas usando `Super + G`. Una vez que estás en un grupo, cada ventana que inicies mientras eso esté activo pertenecerá al grupo. Puedes moverte entre estas ventanas agrupadas usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para ir directamente a las ventanas agrupadas en orden.

Puedes mover una ventana fuera del grupo con `Super + Alt + G` o desarmar todo el grupo presionando `Super + G` otra vez. Por último, puedes mover ventanas que están fuera del grupo hacia adentro con `Super + Alt + Arrows`.

### Sacar ventanas

Puedes sacar una ventana de su asignación de espacio de trabajo con `Super + O`. Eso la fijará como una ventana flotante que te seguirá a cualquier espacio de trabajo al que vayas. Ideal para reproductores de video y cosas por el estilo.

![El monitor de actividad sacado y flotando sobre dos ventanas en mosaico](images/navigation-popped-window.webp)

### Espacio de trabajo scratchpad

Hay un espacio de trabajo scratchpad especial de tamaño completo que se superpone a cualquier espacio de trabajo en el que estés actualmente. Accedes a lo que hay en él usando `Super + S`, y colocas ventanas ahí usando `Super + Alt + S`.

Funciona bien para controles o una terminal con la que quieres interactuar rápidamente sin salir del espacio de trabajo actual.

### Consola Quake

Por último, hay una consola Quake de media altura que se despliega hacia abajo sobre cualquier espacio de trabajo en el que estés actualmente. Actívala y desactívala con `Super + the key above Tab` (grave en las distribuciones de EE. UU.), y coloca una ventana ahí usando `Super + Shift + the key above Tab`.

La primera vez que se abre, inicia una terminal. Si prefieres tener ahí tu [agent](32-ai.md) predeterminado, elígelo en _Setup > Keyboard > Qconsole_. Las máquinas instaladas antes de que existiera este ajuste se quedan en el agent hasta que lo cambies.

Mientras la consola contiene una sola ventana, se despliega hacia abajo como un panel centrado en lugar de abarcar la pantalla. Pon una segunda app en ella y volverá al ancho completo, para que las dos tengan espacio para estar lado a lado.

Para mover una ventana fuera del scratchpad o de la consola, envíala directamente a otro espacio de trabajo con algo como `Super + Shift + 1`.

### ¡Toma un poco acostumbrarse!

Toma un poco de tiempo acostumbrarse a navegar tu escritorio así, pero una vez que lo hagas, ¡será difícil volver a una experiencia de escritorio tradicional controlada con el mouse!
