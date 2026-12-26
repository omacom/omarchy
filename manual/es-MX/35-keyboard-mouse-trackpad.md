# Teclado, ratón y trackpad

Las distribuciones de teclado y los idiomas de entrada se eligen desde el menú de Omarchy (`Super + Space`), en _Setup > Keyboard_. Todo lo demás, más detallado, como la velocidad de repetición de teclas, la sensibilidad del puntero, el desplazamiento natural y los gestos del trackpad, se configura en _Setup > Hardware > Input_, que abre tus ajustes de entrada en tu editor. Todo lo que configures ahí reemplaza los valores predeterminados de Omarchy.

## Distribuciones de teclado

Elige las distribuciones con las que escribes, como inglés y francés, en _Setup > Keyboard > Layouts_. Las opciones son las mismas que ofreció el instalador. Si tienes más de una, presiona `Super + I` para recorrerlas y `Super + Shift + I` para retroceder, o usa el indicador de teclado que aparece a la derecha de la barra superior.

## Ajuste fino del teclado, el ratón y el trackpad

Hyprland te permite configurar todas tus entradas con gran detalle. Puedes hacer que la repetición del teclado sea supersónicamente rápida o que el trackpad use desplazamiento natural. Aquí tienes un ejemplo de lo que puedes poner en _Setup > Hardware > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Puedes [consultar todas las opciones de entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) en la wiki de Hyprland.

### La tecla de composición

CapsLock funciona como una tecla Caps Lock normal, y `Shift + CapsLock` es la tecla de composición, la tecla que inicia los [emojis rápidos](10-hotkeys.md#quick-emojis) y [otros completados rápidos](10-hotkeys.md#quick-completions). Si prefieres tener la tecla de composición en otro lugar, reemplaza `omarchy:shift_caps_compose` en `kb_options`. Por ejemplo, esto mueve la tecla de composición a Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Usar Alt como Super

En algunos teclados, no es cómodo usar la tecla Windows o Cmd como Super. Puedes intercambiarla con Alt con este cambio:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Teclas de función

La fila superior del teclado de una laptop envía las teclas multimedia (volumen, brillo, etc.) de forma predeterminada, y mantener presionada `Fn` da F1-F12. `Fn + Esc` lo bloquea en el sentido contrario hasta que la vuelves a presionar.

La mayoría de los teclados recuerdan ese bloqueo por sí mismos. Las laptops ASUS y los teclados estilo Apple se lo dejan a Linux, que los inicia con las teclas multimedia en cada arranque. Para que en su lugar inicien con F1-F12, ejecuta `omarchy device keyboard toprow fnkeys` (y `omarchy device keyboard toprow mediakeys` para volver). En algunas laptops surte efecto después de reiniciar. Las Mac con Apple Silicon conservan su propio ajuste.

## Gestos del trackpad

Desliza en el trackpad para moverte por el escritorio:

| Gesto | Acción |
| --- | --- |
| Tres dedos a la izquierda / derecha | Workspace anterior / siguiente, incluidos los vacíos |
| Tres dedos hacia arriba | Activar/desactivar la consola de IA |
| Tres dedos hacia abajo | Abrir el menú de Omarchy |
| Cuatro dedos a la izquierda / derecha | Mover la ventana activa al workspace anterior / siguiente |
| Cuatro dedos hacia abajo | Activar/desactivar pantalla completa |

Para cambiar uno, desactívalo en _Setup > Hardware > Input_ antes de agregar tu propio [gesto del trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), ya que Hyprland no aceptará dos gestos con los mismos dedos y la misma dirección:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desactivar todos los gestos de Omarchy, define `omarchy_default_gestures = false` cerca del inicio de `~/.config/hypr/hyprland.lua`, antes de que carguen los valores predeterminados de Omarchy.

En laptops Dell XPS con un touchpad háptico, también puedes ajustar la fuerza del clic a baja, media o alta en _Trigger > Hardware > Touchpad Haptics_.

## Escribir en chino, japonés y coreano

Estos idiomas se escriben mediante un método de entrada: escribes sonidos o trazos en un teclado normal, y el método de entrada los convierte en caracteres. Omarchy configura uno para ti y le da a cada idioma las mismas teclas rápidas de cambio.

### Configuración

Durante la instalación, selecciona japonés, coreano, chino (simplificado, Pinyin), Taiwán (Zhuyin) o Hong Kong (Cangjie) cuando el instalador te pida tu teclado. Omarchy configura el teclado y el método de entrada correspondiente automáticamente, incluso durante la configuración sin conexión del primer arranque.

| Opción del instalador | Método de entrada |
| --- | --- |
| Japonés | Mozc |
| Japonés (teclado de EE. UU.) | Mozc con una distribución de teclado de EE. UU. |
| Coreano | Hangul estándar de dos conjuntos |
| Chino (simplificado, Pinyin) | Pinyin |
| Taiwán (Zhuyin) | Chewing, en su distribución Zhuyin estándar |
| Hong Kong (Cangjie) | Cangjie, con formas de caracteres de Hong Kong |

Después de la instalación, agrega o quita métodos de entrada en _Setup > Keyboard > Input Methods_. Al igual que _Layouts_, el selector se abre dentro del menú de Omarchy con tus selecciones actuales marcadas. Haz clic o presiona `Enter` para activar o desactivar una opción, y cada cambio se aplica de inmediato. Deseleccionar un método de entrada lo quita del ciclo sin desinstalarlo, y la distribución de teclado sigue disponible.

Seleccionar un idioma de entrada no cambia el idioma del escritorio. Al revés, elegir japonés, coreano o chino en _Setup > Region > Language_ agrega su método de entrada cuando todavía no tienes ninguno.

### Cambiar mientras escribes

La escritura comienza en modo latino.

| Tecla | Qué hace |
| --- | --- |
| `Super + I` | Pasa al siguiente método de entrada o distribución de teclado |
| `Super + Shift + I` | Retrocede en el ciclo, así que con tres configurados puedes moverte entre dos vecinos |
| Tocar `Shift` por sí sola | Sale de un método de entrada como Pinyin a las letras latinas, y vuelve con el siguiente toque, como funcionan Sogou, Microsoft Pinyin y macOS. `Shift` más una letra sigue escribiendo una mayúscula. |
| 全角/半角 (teclados japoneses) | Activa/desactiva la entrada en japonés |
| 変換 / 無変換 (teclados japoneses) | Activa / desactiva la entrada en japonés |
| 한/영 (coreano) | Activa y desactiva Hangul |
| 한자 (coreano) | Convierte a Hanja |

Con el coreano, 한/영 y 한자 funcionan ya sea que tu teclado tenga teclas dedicadas o envíe Right Alt y Right Ctrl para ellas, como hacen muchas laptops. Por eso, Right Alt y Right Ctrl no son modificadores simples ahí, y el dictado se activa/desactiva con `Alt + Space` en su lugar.

El indicador de teclado aparece a la derecha de la barra superior una vez que tienes más de una distribución de teclado o método de entrada. Haz clic en él para cambiar de idioma de entrada; el japonés muestra あ para hiragana. Si también tienes varias distribuciones de teclado, haz clic derecho en el indicador para recorrerlas.

Para elegir entre opciones de caracteres japoneses, cambia a japonés, escribe una palabra como `nihongo` y luego presiona `Space` dos veces. Presiona `Enter` para aceptar tu elección.

### Es bueno saberlo

- Las teclas de Hangul, Zhuyin y Cangjie se mantienen en sus posiciones estándar incluso cuando escribes letras latinas con Dvorak, Colemak o AZERTY. Si las tuyas no, porque agregaste Hangul o Chewing en una versión anterior de Omarchy, deselecciónalo y vuélvelo a seleccionar en _Setup > Keyboard > Input Methods_ para mover sus teclas ahí. Omarchy no toca un motor con el que ya escribes.
- `Ctrl + Space` sigue disponible para Tmux y Herdr, y `Shift + CapsLock` sigue siendo la tecla de composición.
- `Super + I` funciona junto con cualquier tecla de cambio de Fcitx que ya uses, y tus teclas de cambio personalizadas se conservan. Puedes reemplazar la tecla rápida en _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy y Array vienen en el mismo paquete que Cangjie y aparecen en el selector de _Input Methods_.
- Tanto los métodos de entrada como la tecla de composición se ejecutan sobre el servicio [Fcitx5](https://fcitx-im.org/) que ya está en marcha en cada sesión. Para distribuciones o teclas alternativas del motor, instala su herramienta de ajustes con `omarchy pkg add fcitx5-configtool` y ejecútala desde una terminal.

### Desde la terminal

`omarchy setup keyboard` y `omarchy setup input` abren los mismos selectores que el menú. Para agregar un idioma directamente, usa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
