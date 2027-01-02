# Temas

Un tema define los colores y el fondo de todo el sistema a la vez. Omarchy viene con treinta temas hermosos. Puedes elegir entre ellos desde _Apariencia > Tema > Elegir_ en el menú de Omarchy (`Super + Space`) o ir directo al selector de temas con `Super + Ctrl + T`.

Cada tema le da estilo al escritorio, la terminal, Neovim, el Monitor de actividad (btop), tu navegador (Chrome, Chromium, Edge o Brave) y todo el shell de Omarchy: la barra superior, el menú, las notificaciones, las ventanas emergentes de volumen y brillo, y la pantalla de bloqueo. Para Obsidian, debes seleccionar manualmente el tema de Omarchy desde _Apariencia > Temas_ dentro de la app.

Los temas tienen un conjunto de imágenes de fondo entre las que puedes elegir con `Super + Ctrl + W`. Consulta [fondos](40-backgrounds.md) para agregar las tuyas.

_Máquinas vintage_ es una tarjeta aparte cerca del final. Presiona `Enter` para abrirla y elige entre _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ y _Omarchy XP_, que convierten todo el escritorio en otra computadora, con sus propios iconos, punteros, barras de título, barra, protector de pantalla y pantalla de bloqueo. `Escape` regresa.

La última tarjeta, _Más temas_, abre los temas creados por la comunidad en [themes.omarchy.org](https://themes.omarchy.org). Escribe para buscar y presiona `Enter` para instalar el que elegiste y cambiar a él. _Apariencia > Tema > Actualizar_ obtiene sus versiones más recientes. También puedes [crear tu propio tema](43-making-your-own-theme.md).

### Cursores del mouse

Abre _Apariencia > Cursores > Elegir_ para previsualizar los conjuntos con tus colores actuales. **Kite**, el predeterminado, tiene un puntero doblado y un anillo que gira. **Arcade** combina bordes escalonados y un reloj de arena pixelado con los iconos Arcade. **Monolith** es el sobrio: una cuña sin cola, bordes rectos y esquinas duras en todo, y un anillo de bloques para la espera. Los tres siguen tus colores cuando cambias de tema. Elige **Adwaita** para volver al cursor estándar.

Los temas de cursor que instales por tu cuenta, desde un paquete o en `~/.local/share/icons`, aparecen en el mismo selector con su propia vista previa. Conservan sus propios colores.

También puedes ejecutar `omarchy cursors list`, `omarchy cursors current` y `omarchy cursors set Kite`. Instala un conjunto desde un repositorio Git en _Apariencia > Cursores > Instalar_ o con `omarchy cursors install <git-url>`. Para quitar uno, usa _Apariencia > Cursores > Quitar_ o `omarchy cursors remove <name>`. Al quitar el conjunto activo se restablece Kite.

El puntero del escritorio cambia de inmediato. Si una ventana sigue mostrando el puntero anterior, cierra la app y vuelve a abrirla desde el lanzador. Las apps Qt, Electron, XWayland y Flatpak pueden conservar el cursor que cargaron al iniciar. Una terminal que ya tenías abierta puede pasar la elección anterior a sus procesos hijos.

### Iconos de aplicaciones

Los iconos del lanzador de aplicaciones y del dock se dibujan con los colores de tu tema, así que cambian junto con él. Vienen de un conjunto de iconos, que eliges por separado del tema en _Apariencia > Iconos > Elegir_, desde vistas previas de cada conjunto, de la misma manera en que eliges un tema:

- _Papercraft_ es el predeterminado: todo lo que viene instalado, dibujado con un solo estilo. Las apps conocidas por su logotipo, como Chrome, HEY o YouTube, conservan su forma y adoptan los colores del tema.
- _Arcade_ dibuja las mismas apps como arte pixelado de 8 bits, como lo haría una consola de videojuegos antigua.
- _Cutout_ las dibuja como impresiones llamativas recortadas a mano con un borde de papel. Es el conjunto que trae _Bound_.
- _Original_ muestra cada app con el icono que le dio su creador.

#### Instalar y crear conjuntos de iconos

Puedes instalar un conjunto de iconos creado por otra persona con _Apariencia > Iconos > Instalar_ (o `omarchy icons install <git url>`), y quitarlo de nuevo en _Apariencia > Iconos > Quitar_. _Apariencia > Iconos > Actualizar_ obtiene la versión más reciente de los conjuntos que tienes instalados.

Para crear el tuyo, coloca tus iconos en `~/.config/omarchy/icons/<name>/`, un archivo por app, con el nombre que indica la línea `Icon=` del archivo `.desktop` de la app (su entrada en el lanzador):

- Un archivo que termina en `.svg` se muestra tal cual.
- Un archivo que termina en `.svg.tpl` se dibuja con los colores del tema: escribe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` donde va un color.
- Agrega un `preview.png` para mostrar tu conjunto en el selector. Sin uno, Omarchy genera una vista previa a partir de tus iconos.

El conjunto predeterminado en `/usr/share/omarchy/icons/papercraft/` es un buen lugar para empezar. Para cambiar un solo icono del conjunto predeterminado, coloca tu versión en `~/.config/omarchy/icons/papercraft/`.

### Arranque e inicio de sesión

La pantalla que te pide la contraseña de tu disco cuando la computadora arranca, y la pantalla de inicio de sesión, también siguen el tema. Cada vez que cambias de tema, adoptan su fondo, texto, colores de acento y rojo, y su propia imagen en lugar del logotipo de Omarchy si tiene una, así que no hay un diseño de desbloqueo aparte que elegir. Un tema también puede tener una imagen para la pantalla de apagado. En las Mac con Apple Silicon, la pantalla de contraseña del disco conserva el aspecto predeterminado de Omarchy sin importar el tema.

![La pantalla de contraseña del disco en tres temas, cada uno con el logotipo de Omarchy y el campo de contraseña en los colores de ese tema](images/themes-login.webp)

### Los temas

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
