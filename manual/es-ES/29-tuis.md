# Aplicaciones de terminal

Una TUI (terminal user interface) es una app de pantalla completa que se ejecuta dentro de la terminal y se maneja desde el teclado. Omarchy se apoya en ellas porque son rápidas, siguen tu tema y funcionan igual por SSH. Estas son las que vienen instaladas.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) es una alternativa encantadora a algo como la aplicación GitHub Desktop, y se ejecuta dentro de la terminal.

Puedes ejecutarla directamente, yendo a cualquier directorio administrado por Git y ejecutando `lazygit`. O puedes ejecutarla dentro de [Neovim](30-neovim.md), donde se puede iniciar con `Space G G`.

Saltas entre los diferentes paneles usando `Tab`. En el panel Files, seleccionas archivos para añadirlos al área de preparación usando `Space`, y luego puedes crear un nuevo commit usando `c`. Puedes ver todos los comandos disponibles usando `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) es un estupendo monitor de recursos que muestra el uso de memoria, CPU, disco y red. También enumera todos los procesos activos, que puedes gestionar desde ahí.

Omarchy lo llama Activity Monitor (el Administrador de tareas, si vienes de Windows), y lo inicias desde el lanzador de aplicaciones o pulsando `Super + Shift + T`. Se abre como una ventana flotante, que puedes poner en mosaico con `Super + T`.

## Herdr

[Herdr](https://herdr.dev) es un administrador de espacios de trabajo en la terminal hecho para ejecutar [agentes](32-ai.md) de programación. Te da espacios de trabajo, pestañas y paneles, y los mantiene a todos ejecutándose en una sesión persistente de la que puedes desconectarte y a la que puedes volver más tarde, muy parecido a [Tmux](25-terminal.md#tmux).

Lo inicias (o te vuelves a conectar a tu sesión existente) desde el lanzador de aplicaciones o con `Super + Ctrl + Return`. Omarchy incluye una configuración de Herdr que refleja su configuración de Tmux, así que la tecla prefijo también es `Ctrl + Space` aquí. Puedes explorar todos los atajos de teclado con `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) muestra información del sistema, como la versión del kernel, el tiempo de actividad, el tema, la CPU, la memoria y más. Es un sucesor de la popular herramienta neofetch.

Omarchy lo ha integrado como _Sistema > Acerca de_ en el menú de Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) es un reproductor de música retro para la terminal inspirado en Winamp 2.x, completo con estaciones de radio integradas para ritmos lo-fi. Inícialo con `Super + Shift + Alt + M`, o desde el menú de Omarchy en _Aplicaciones_. Pulsa `?` para ver la lista completa de teclas.

## ¿Qué pasa con Wi-Fi y Bluetooth?

No encontrarás TUIs para Wi-Fi y Bluetooth. Esas tareas les corresponden a los paneles en [la barra superior](09-the-top-bar.md#the-panels). Haz clic en el icono de Wi-Fi en la barra superior (o pulsa `Super + Ctrl + N`) para ver redes y conectarte, y haz clic en el icono de Bluetooth (o pulsa `Super + Ctrl + B`) para emparejar y conectar dispositivos. Consulta [redes](36-networking.md) para más información.

## Añadir los tuyos

Cualquier programa de terminal puede recibir el tratamiento completo de aplicación. Ve a _Instalar > TUI_ en el menú de Omarchy (`Super + Space`), asígnale un nombre, un comando de inicio, un estilo de ventana y un icono, y aparecerá en el lanzador de aplicaciones como cualquier otra aplicación. Puedes eliminarlo de nuevo en _Quitar > TUI_.
