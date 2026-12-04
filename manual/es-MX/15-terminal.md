# Terminal

[Foot](https://codeberg.org/dnkl/foot) es la terminal predeterminada de Omarchy. Es rápida, ligera y compatible incluso con computadoras viejas. Sin embargo, no soporta pestañas ni divisiones nativas.

Si usas Tmux, quizá no te importe, pero si no, también damos soporte completo a _Alacritty_, _Ghostty_ y _Kitty_ como opciones. Elige tu preferida en _Install > Terminal_ en el menú de Omarchy.

Abres una nueva terminal con `Super + Return`. (Esta combinación apuntará automáticamente a la terminal que hayas instalado mediante _Install > Terminal_, y puedes cambiar entre las terminales instaladas en _Setup > Defaults > Terminal_.)

## Tmux

Tmux proporciona una interfaz consistente y programable para paneles, ventanas (también conocidas como pestañas) y sesiones reanudables, sin importar tu terminal. Incluso funciona en hosts remotos, así que cuando te conectas por SSH a un servidor, puedes usar el mismo enfoque.

`Super + Alt + Return` abre Tmux en una terminal nueva. La primera vez, inicia una sesión llamada Work; como Tmux es un proceso persistente, cerrar esa terminal no la termina, y la misma tecla de acceso rápido te regresa directamente a ella. Presiona `Ctrl + Space` (llamada la tecla prefijo) y luego `s` para ver todas tus sesiones activas.

Omarchy incluye una configuración de Tmux optimizada ergonómicamente, que tiene muchas combinaciones de teclas por aprender, así que ten a la mano [la hoja de referencia](07-hotkeys.md#tmux).

## Funciones de layout de Tmux

Como Tmux es programable, podemos usar funciones para crear layouts. Omarchy incluye cuatro funciones diferentes para layouts comunes de desarrollo.

`tdl [agent]` inicia una interfaz dividida en tres partes, tipo IDE, con tu editor a la izquierda, tu agente de IA elegido a la derecha (como `c` para opencode o `cx` para Claude o `codex` para OpenAI), y luego una terminal en la parte inferior. El editor es al que apunte `$EDITOR`, así que primero elige Neovim (u otro editor de terminal) en _Setup > Defaults > Editor_; Plain, el predeterminado en instalaciones nuevas, se abre en su propia ventana en lugar del panel.

Así que `tdl c` iniciaría esto (o simplemente `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

También puedes iniciar un segundo agente con `tdl c cx` (opencode + claude) (o simplemente `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

También está `tds`, que inicia un cuadrado de cuatro divisiones con Neovim arriba a la izquierda, un observador de diff en vivo arriba a la derecha, una terminal abajo a la izquierda y opencode abajo a la derecha. Necesita Hunk desde _Install > CLI_ y OpenCode desde _Install > AI > CLI_.

También puedes iniciar esta configuración de layout para cada subdirectorio en el directorio actual usando `tdlm [agent]`, y luego navegar usando `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Por último, puedes iniciar un enjambre de agentes usando `tsl [panes] [command]`. Así que `tsl 4 c` te dará una cuadrícula de cuatro divisiones con agentes de opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
