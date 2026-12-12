# Terminal

La terminal es donde escribes comandos, y en Omarchy la vas a usar muchísimo. Abres una nueva con `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) es la terminal predeterminada de Omarchy. Es rápida, ligera y compatible hasta con ordenadores viejos. Sin embargo, no admite pestañas ni divisiones nativas.

Si usas [Tmux](#tmux), puede que no te importe, pero si no, Omarchy también soporta por completo _Alacritty_, _Ghostty_ y _Kitty_ como opciones. Elige la que prefieras en _Instalar > Terminal_ en el menú de Omarchy. `Super + Return` apuntará automáticamente a la terminal que hayas instalado de esa forma, y puedes cambiar entre las terminales instaladas en _Configurar > Predeterminados > Terminal_.

## Tmux

Tmux divide una terminal en paneles y ventanas (es decir, pestañas), y los mantiene en ejecución en una sesión después de que cierras la terminal. Funciona igual sin importar tu terminal, e incluso en hosts remotos, así que cuando te conectas por SSH a un servidor, puedes usar el mismo enfoque.

`Super + Alt + Return` abre Tmux en una terminal nueva. La primera vez, inicia una sesión llamada Work. Cerrar esa terminal no termina la sesión, y la misma tecla de acceso rápido te deja justo de vuelta en ella.

La mayoría de las teclas de acceso rápido de Tmux empiezan con la tecla prefijo: pulsa `Ctrl + Space`, suéltala y luego pulsa la siguiente tecla. Así, `Ctrl + Space` y luego `s` muestra todas tus sesiones activas.

Omarchy incluye una configuración de Tmux optimizada ergonómicamente, que tiene un montón de teclas de acceso rápido por aprender, así que ten [la hoja de referencia a la mano](10-hotkeys.md#tmux) (`Super + Alt + K` la muestra en pantalla).

## Funciones de disposición de Tmux

Como Tmux es programable, un solo comando puede construir todo un layout. Omarchy incluye cuatro funciones para layouts comunes de desarrollo. Ejecútalas dentro de una sesión de Tmux. La lista corta está en [funciones de shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` inicia una interfaz tipo IDE dividida en tres partes, con tu editor a la izquierda, el [agente de IA](32-ai.md) que elijas a la derecha (como `c` para opencode o `cx` para Claude o `codex` para OpenAI), y luego una terminal en la parte inferior.

El editor es lo que apunte `$EDITOR`, así que primero elige Neovim (u otro editor de terminal) en _Configurar > Predeterminados > Editor_. Plain, el predeterminado en instalaciones nuevas, se abre en su propia ventana en lugar de en el panel.

Así, `tdl c` iniciaría esto (o simplemente `ic`):

![El layout tdl: editor a la izquierda, un agente a la derecha y una terminal en toda la parte inferior](images/tmux-tdl.webp)

También puedes iniciar un segundo agente con `tdl c cx` (opencode + claude) (o simplemente `icx`):

![El layout tdl con dos agentes apilados a la derecha](images/tmux-tdl2.webp)

También está `tds`, que inicia un cuadrado de cuatro partes con Neovim arriba a la izquierda, un monitor de diff en vivo arriba a la derecha, una terminal abajo a la izquierda y opencode abajo a la derecha. Necesita Hunk de _Instalar > CLI_ y OpenCode de _Instalar > IA > CLI_.

También puedes iniciar esta configuración de layout para cada subdirectorio en el directorio actual usando `tdlm [agent]`, y luego navegar usando `Alt + 1/2/3/4/5/...`:

![El layout tdlm con una ventana de tmux por cada carpeta de proyecto](images/tmux-tdlm.webp)

Por último, puedes iniciar un enjambre de agentes con `tsl [panes] [command]`. Así, `tsl 4 c` te dará una rejilla de cuatro agentes de opencode:

![El layout tsl con cuatro agentes en una cuadrícula](images/tmux-tsl.webp)
