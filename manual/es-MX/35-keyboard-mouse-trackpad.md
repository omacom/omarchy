# Teclado, mouse y trackpad

Las distribuciones de teclado y los idiomas de entrada se eligen desde el menú de Omarchy (`Super + Space`), en _Configuración > Teclado_. Todo lo más fino, como la velocidad de repetición de teclas, la sensibilidad del puntero, el desplazamiento natural y los gestos del trackpad, se configura en _Configuración > Entrada_, que abre tu configuración de entrada en tu editor. Todo lo que configures ahí reemplaza los valores predeterminados de Omarchy.

## Distribuciones de teclado

Elige las distribuciones con las que escribes, como inglés y francés, en _Configuración > Teclado > Distribuciones_. Las opciones son las mismas que ofreció el instalador. Si tienes más de una, presiona `Super + I` para recorrerlas y `Super + Shift + I` para retroceder, o usa el indicador de teclado que aparece a la derecha de la barra superior.

## Ajustar el teclado, el mouse y el trackpad

Hyprland te permite configurar todas tus entradas con gran detalle. Puedes hacer que la repetición del teclado sea supersónicamente rápida o que el trackpad use desplazamiento natural. Aquí tienes un ejemplo de lo que debes poner en _Configuración > Entrada_:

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

Puedes [ver todas las opciones de entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) en el wiki de Hyprland.

### La tecla de composición

CapsLock funciona como un Caps Lock normal, y `Shift + CapsLock` es la tecla de composición, la tecla que inicia los [emojis rápidos](10-hotkeys.md#quick-emojis) y [otras compleciones](10-hotkeys.md#quick-completions). Si prefieres tener la tecla de composición en otro lugar, reemplaza `omarchy:shift_caps_compose` en `kb_options`. Por ejemplo, esto mueve la tecla de composición a Right Alt:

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

La fila superior de un teclado de laptop envía las teclas multimedia (volumen, brillo, etc.) de forma predeterminada, y mantener presionado `Fn` da F1-F12. `Fn + Esc` lo bloquea en el sentido contrario hasta que lo presiones de nuevo.

La mayoría de los teclados recuerdan ese bloqueo por sí mismos. Las laptops ASUS y los teclados estilo Apple lo dejan en manos de Linux, que los inicia con las teclas multimedia en cada arranque. Para que en su lugar inicien con F1-F12, ejecuta `omarchy device keyboard toprow fnkeys` (y `omarchy device keyboard toprow mediakeys` para volver). En algunas laptops surte efecto después de reiniciar. Las Mac con Apple Silicon conservan su propia configuración.

## Gestos del trackpad

Desliza en el trackpad para moverte por el escritorio:

| Gesto | Acción |
| --- | --- |
| Tres dedos a la izquierda / derecha | Espacio de trabajo anterior / siguiente, incluidos los vacíos |
| Tres dedos hacia arriba | Activar o desactivar la consola de IA |
| Tres dedos hacia abajo | Abrir el menú de Omarchy |
| Cuatro dedos a la izquierda / derecha | Mover la ventana activa al espacio de trabajo anterior / siguiente |
| Cuatro dedos hacia abajo | Activar o desactivar pantalla completa |

Para cambiar uno, desactívalo en _Configuración > Entrada_ antes de agregar tu propio [gesto del touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), ya que Hyprland no aceptará dos gestos con los mismos dedos y la misma dirección:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desactivar todos los gestos de Omarchy, establece `omarchy_default_gestures = false` cerca de la parte superior de `~/.config/hypr/hyprland.lua`, antes de que se carguen los valores predeterminados de Omarchy.

En laptops Dell XPS con un touchpad háptico, también puedes establecer la intensidad del clic en baja, media o alta en _Activador > Hardware > Háptica del touchpad_.

## Escribir en chino, japonés y coreano

Estos idiomas se escriben mediante un método de entrada: escribes sonidos o trazos en un teclado normal, y el método de entrada los convierte en caracteres. Omarchy configura uno para ti y le da a todos los idiomas los mismos atajos de cambio.

### Configurarlo

Durante la instalación, selecciona japonés, coreano, chino (simplificado, Pinyin), Taiwán (Zhuyin) u Hong Kong (Cangjie) cuando el instalador te pregunte por tu teclado. Omarchy configura automáticamente el teclado y el método de entrada correspondiente, incluso durante la configuración sin conexión del primer arranque.

| Opción del instalador | Método de entrada |
| --- | --- |
| Japonés | Mozc |
| Japonés (teclado de EE. UU.) | Mozc con una distribución de teclado estadounidense |
| Coreano | Hangul estándar de dos conjuntos |
| Chino (simplificado, Pinyin) | Pinyin |
| Taiwán (Zhuyin) | Chewing, en su disposición Zhuyin estándar |
| Hong Kong (Cangjie) | Cangjie, con formas de caracteres de Hong Kong |

Después de la instalación, agrega o quita métodos de entrada en _Configuración > Teclado > Métodos de entrada_. Al igual que _Distribuciones_, el selector se abre dentro del menú de Omarchy con tus selecciones actuales marcadas. Haz clic o presiona `Enter` para activar o desactivar una opción, y cada cambio se aplica de inmediato. Deseleccionar un método de entrada lo quita del ciclo sin desinstalarlo, y la distribución de teclado sigue disponible.

Seleccionar un idioma de entrada no cambia el idioma del escritorio. Al revés, elegir japonés, coreano o chino en _Configuración > Región > Idioma_ agrega su método de entrada cuando aún no tienes ninguno.

### Cambiar mientras escribes

La escritura empieza en modo latino.

| Tecla | Qué hace |
| --- | --- |
| `Super + I` | Pasa al siguiente método de entrada o distribución de teclado |
| `Super + Shift + I` | Retrocede en el ciclo, así que con tres configurados puedes moverte entre dos vecinos |
| Tocar `Shift` por sí sola | Sale de un método de entrada como Pinyin hacia las letras latinas, y vuelve con el siguiente toque, como funcionan Sogou, Microsoft Pinyin y macOS. `Shift` más una letra sigue escribiendo una mayúscula. |
| 全角/半角 (teclados japoneses) | Activa o desactiva la entrada en japonés |
| 変換 / 無変換 (teclados japoneses) | Activa / desactiva la entrada en japonés |
| 한/영 (coreano) | Activa y desactiva Hangul |
| 한자 (coreano) | Convierte a Hanja |

Con el coreano, 한/영 y 한자 funcionan ya sea que tu teclado tenga teclas dedicadas o envíe Right Alt y Right Ctrl para ellas, como hacen muchas laptops. Así que ahí Right Alt y Right Ctrl no son modificadores simples, y el dictado se activa o desactiva con `Alt + Space` en su lugar.

El indicador de teclado aparece a la derecha de la barra superior cuando tienes más de una distribución de teclado o método de entrada. Haz clic en él para cambiar los idiomas de entrada; el japonés muestra あ para hiragana. Si también tienes varias distribuciones de teclado, haz clic derecho en el indicador para recorrerlas.

Para elegir entre las opciones de caracteres en japonés, cambia a japonés, escribe una palabra como `nihongo` y luego presiona `Space` dos veces. Presiona `Enter` para aceptar tu elección.

### Conviene saber

- Las teclas de Hangul, Zhuyin y Cangjie permanecen en sus posiciones estándar incluso cuando escribes letras latinas con Dvorak, Colemak o AZERTY. Si las tuyas no, porque agregaste Hangul o Chewing en una versión anterior de Omarchy, deselecciónalo y vuelve a seleccionarlo en _Configuración > Teclado > Métodos de entrada_ para mover sus teclas ahí. Omarchy no toca un motor con el que ya escribes.
- `Ctrl + Space` sigue disponible para Tmux y Herdr, y `Shift + CapsLock` sigue siendo la tecla de composición.
- `Super + I` funciona junto con cualquier tecla de cambio de Fcitx que ya uses, y tus teclas de cambio personalizadas se conservan. Puedes anular el atajo en _Configuración > Teclado > Atajos de teclado_.
- Quick, Boshiamy y Array vienen en el mismo paquete que Cangjie y aparecen en el selector de _Métodos de entrada_.
- Tanto los métodos de entrada como la tecla de composición se ejecutan en el servicio [Fcitx5](https://fcitx-im.org/) que ya se ejecuta en cada sesión. Para distribuciones o teclas alternativas del motor, instala su herramienta de configuración con `omarchy pkg add fcitx5-configtool` y ejecútala desde una terminal.

### Desde la terminal

`omarchy setup keyboard` y `omarchy setup input` abren los mismos selectores que el menú. Para agregar un idioma directamente, usa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` o `cangjie5`.
