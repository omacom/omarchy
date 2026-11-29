# Navegación

Todo en Omarchy se hace con el teclado — ¡TODO! Cuando el sistema arranca por primera vez, literalmente no puedes hacer nada solo con el mouse. Pero puedes presionar `Super + Space` para mostrar el menú de Omarchy y desde ahí puedes hacer prácticamente todo.

Pero el menú de Omarchy ni siquiera está pensado para ser la forma principal de operar el sistema la mayor parte del tiempo. ¡Podemos hacerlo más rápido! Todas las aplicaciones más importantes están asignadas directamente a atajos individuales. Inicias la terminal con `Super + Return` y un navegador con `Super + Shift + Return`. Prueba hacer una cosa tras la otra y verás la magia del mosaico de Hyprland en acción:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Puedes presionar luego `Super + J` para apilarlas una encima de la otra en lugar de una al lado de la otra:

 ![navigation-stacked](images/navigation-stacked.webp)

Presiona `Super + J` de nuevo para devolverlas a sus posiciones una al lado de la otra. Luego prueba `Super + Shift + Arrow Right` mientras estás en el navegador para intercambiar las ventanas.

Ahora prueba `Super + Shift + T` para iniciar el monitor de actividad. Aparecerá como una ventana flotante, con una barra de título por la que puedes arrastrarla y botones para minimizarla, maximizarla, ponerla en mosaico y cerrarla. Toda ventana flotante recibe una, esté donde esté. Puedes ponerla en mosaico con su botón de mosaico o con `Super + T` (y presionar eso de nuevo para volver a hacerla flotante, ya que una ventana en mosaico no tiene barra de título). Ahora presiona `Super + Shift + F` para abrir el administrador de archivos. Tendrás una configuración ordenada de cuatro elementos:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegas entre las ventanas para elegir cuál quieres que esté activa con `Super + Arrow`. Eso cambiará el foco y moverá el cursor al centro de la nueva aplicación. En el borde de una pantalla, continúa hacia el monitor de ese lado.

Si presionas `Super + Shift + 2`, moverás la aplicación enfocada actualmente al segundo espacio de trabajo. `Super + Shift + 1` la devuelve. (Y `Super + Shift + Alt + 2` moverá la aplicación enfocada actualmente al segundo espacio de trabajo sin cambiar a él).

Con más de un monitor, cada monitor tiene sus propios espacios de trabajo del 1 al 10. `Super + 2` va al segundo espacio de trabajo del monitor en el que estás, y la barra superior de cada monitor muestra sus propios espacios de trabajo y el que está mostrando. `Super + Tab` recorre los espacios de trabajo del monitor en el que estás. `Super + Shift + Ctrl + Arrows` mueve la ventana en la que estás al monitor en esa dirección, al espacio de trabajo que está mostrando, y `Super + Shift + Alt + Arrows` mueve el espacio de trabajo en el que estás al monitor en esa dirección, donde toma el mismo número si está libre. Un monitor conserva sus espacios de trabajo cuando lo desconectas: se unen a los de otra pantalla, numerados después de los que ya tiene, y vuelven a sus números anteriores cuando el monitor regresa.

Si mantienes presionado `Super` y usas el mouse para hacer clic en una ventana, podrás reorganizar dónde está colocada. Si mantienes presionado `Super` y usas el botón derecho del mouse, puedes redimensionar la ventana libremente.

Cierras una ventana con `Super + W` o `Super + Q` (y cierras todas las ventanas con `Ctrl + Alt + Delete`).

También puedes ir a pantalla completa con `Super + F` o incluso solo a todo lo ancho (manteniendo la barra superior) con `Super + Alt + F` o a pantalla completa dentro de una ventana con `Super + Ctrl + F` (¡ideal para YouTube!).

### Dwindle frente al diseño con desplazamiento

El diseño predeterminado de Omarchy se llama dwindle. Mantiene todas las ventanas que abres en un solo espacio de trabajo visibles en todo momento, aunque tenga que reducirlas.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero también puedes elegir convertir un espacio de trabajo al diseño con desplazamiento, donde las ventanas se alinean una al lado de la otra, más allá del borde visible de la pantalla. O puedes hacerlo flotante, donde las ventanas se superponen libremente y tú las colocas.

Presionar `Super + L` convierte un solo espacio de trabajo en flotante, presionarlo de nuevo lo convierte en desplazamiento, y una tercera presión lo devuelve a dwindle. `Super + Alt + L` los recorre en el otro sentido. Una ventana que flota de todos modos — una que sacaste con `Super + T`, o una app que siempre se abre flotante — sigue flotando cuando el espacio de trabajo vuelve al mosaico. La barra superior marca el espacio de trabajo en el que estás con su diseño: un cuadrado para dwindle, un triángulo para flotante y un círculo para desplazamiento. Hacer clic en esa marca también recorre el diseño, y también lo hace la tecla de pantalla en las laptops que tienen una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La elección es por espacio de trabajo, y se mantiene. Así que puedes mantener el espacio de trabajo 1 en dwindle para navegar y el espacio de trabajo 2 en desplazamiento para código, y volverán así después de un reinicio.

Si deseas usar el diseño con desplazamiento como predeterminado, puedes configurarlo en `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espacios de trabajo flotantes

Un espacio de trabajo flotante funciona como un escritorio tradicional: las ventanas se superponen, y tú las mueves y las redimensionas. Cada ventana recibe una barra de título con los colores de tu tema, con botones para minimizar, maximizar, poner en mosaico y cerrar. `Super + M` también minimiza la ventana enfocada. Una ventana minimizada espera en el dock; haz clic en su app para traerla de vuelta. Haz clic en una ventana para traerla al frente. Redimensiónala desde cualquier borde o esquina. Haz doble clic en una barra de título para maximizar la ventana manteniendo visible la barra superior, y de nuevo para recuperar su tamaño anterior. Chrome y otros navegadores basados en Chromium, Disks y Document Viewer omiten la barra de título y usan su propio encabezado en su lugar; `Super + Alt + F` los maximiza, y `Super + M` los minimiza.

Cada espacio de trabajo tiene un dock, con tus apps fijadas, todo lo que está en ejecución y una cuadrícula de todas las apps detrás del botón de apps, que `Super + Alt + Space` y _Apps_ en el menú de Omarchy también abren. Haz clic derecho en una app de la cuadrícula, o presiona `Delete`, para desinstalarla. Haz clic en una app para abrirla, o para traer su ventana al frente; haz clic de nuevo para recorrer sus ventanas. Files solo trae de vuelta una ventana del espacio de trabajo en el que estás y en caso contrario abre una nueva, y Terminal y Agent siempre inician otra, aunque una ventana minimizada regresa primero. El clic central abre una ventana nueva. Arrastra un ícono a lo largo del dock para moverlo; arrastrar una app en ejecución entre las demás hace que se quede ahí. Haz clic derecho para mantener una app en el dock, sacarla o cerrarla. El dock permanece visible mientras un espacio de trabajo está vacío, y una vez que el espacio de trabajo tiene una ventana, se oculta hasta que el puntero llega a su borde. Una ventana en pantalla completa lo oculta por completo. Arrastra el botón de apps hacia otro borde de la pantalla para mover el dock allí. Haz clic derecho en él para _Posición_, para elegir un borde, _Diseño_, para establecer el diseño predeterminado como lo hace _Apariencia > Diseño del espacio de trabajo_, y _Visibilidad_, para mantener el dock siempre visible, hacer que la primera app lo oculte, o mantenerlo siempre oculto. `omarchy dock visibility always` lo configura desde una terminal. La posición también está en _Apariencia > Dock > Posición del dock_, y `omarchy dock position left` la configura desde una terminal. Las apps que mantienes en el dock se atenúan mientras no están en ejecución. Para limitar el dock a los espacios de trabajo flotantes, usa _Apariencia > Dock > Dock solo en flotantes_ o `omarchy dock tiling off`.

Los espacios de trabajo nuevos, y cualquiera al que no le hayas dado un diseño propio con `Super + L`, usan el diseño predeterminado. Cambiar el predeterminado restablece a él todo espacio de trabajo sin ventanas, mientras que uno con ventanas conserva el diseño que tiene. Una ventana minimizada al dock sigue contando como una ventana en el espacio de trabajo que dejó. Elígelo en _Apariencia > Diseño del espacio de trabajo_: Mosaico, Flotante o Desplazamiento. `omarchy hyprland workspace layout default scrolling` lo configura desde una terminal.

### Agrupar ventanas

Las ventanas se pueden agrupar usando `Super + G`. Una vez que estás en un grupo, cada ventana que inicies mientras eso esté activo pertenecerá al grupo. Puedes moverte entre estas ventanas agrupadas usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para ir directamente a las ventanas agrupadas en orden.

Puedes sacar una ventana del grupo con `Super + Alt + G` o desarmar todo el grupo presionando `Super + G` de nuevo. Por último, puedes mover ventanas fuera del grupo hacia dentro de él con `Super + Alt + Arrows`.

### Sacar ventanas

Puedes sacar una ventana de su asignación de espacio de trabajo con `Super + O`. Eso la fijará como una ventana flotante que te sigue a cualquier espacio de trabajo al que vayas. ¡Ideal para reproductores de video y cosas así!

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espacio de trabajo scratchpad

Hay un espacio de trabajo scratchpad especial de tamaño completo que se superpone a cualquier espacio de trabajo en el que estés actualmente. Accedes a lo que hay en él usando `Super + S`, y colocas ventanas ahí usando `Super + Alt + S`.

Funciona bien para controles o una terminal con la que quieres interactuar rápidamente sin salir del espacio de trabajo actual.

### Consola Quake

Por último, hay una consola Quake de media altura que se despliega sobre cualquier espacio de trabajo en el que estés actualmente. Actívala o desactívala con `Super + the key above Tab` (grave en las distribuciones de EE. UU.), y coloca una ventana ahí usando `Super + Shift + the key above Tab`.

La primera vez que se abre, inicia tu agente predeterminado, o te pide que elijas uno si aún no has elegido uno. Mientras la consola contiene una sola ventana, se despliega como un panel centrado en lugar de abarcar la pantalla. Pon una segunda app en ella y vuelve a todo lo ancho, para que las dos tengan espacio para estar una al lado de la otra.

Para mover una ventana fuera del scratchpad o de la consola, envíala directamente a otro espacio de trabajo con algo como `Super + Shift + 1`.

### ¡Cuesta un poco acostumbrarse!

Cuesta un poco acostumbrarse a navegar tu escritorio así, ¡pero una vez que lo haces, será difícil volver a una experiencia de escritorio tradicional controlada por el mouse!
