# Temas

Un tema define los colores y el fondo de todo el sistema de una sola vez. Omarchy incluye veintiocho temas hermosos. Puedes elegir entre ellos desde _Appearance > Theme > Choose_ en el menú de Omarchy (`Super + Space`) o ir directo al selector de temas con `Super + Ctrl + T`.

Cada tema da estilo al escritorio, la terminal, Neovim, Activity Monitor (btop), tu navegador (Chrome, Chromium, Edge o Brave) y todo el shell de Omarchy: la barra superior, el menú, las notificaciones, las ventanas emergentes de volumen y brillo, y la pantalla de bloqueo. En Obsidian, tienes que seleccionar manualmente el tema de Omarchy desde _Appearance > Themes_ dentro de la app.

Los temas tienen un conjunto de imágenes de fondo entre las que puedes elegir con `Super + Ctrl + W`. Consulta [fondos](40-backgrounds.md) para agregar las tuyas.

_Vintage Machines_ es una tarjeta propia casi al final. Presiona `Enter` para abrirla y elige entre _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ y _Omac OS X_, que convierten todo el escritorio en otra computadora, con sus propios íconos, punteros, barras de título, barra y protector de pantalla. `Escape` regresa.

La última tarjeta, _More themes_, abre los temas hechos por la comunidad en [themes.omarchy.org](https://themes.omarchy.org). Escribe para buscar y presiona `Enter` para instalar el que elegiste y cambiar a él. _Appearance > Theme > Update_ obtiene sus versiones más recientes. También puedes [crear tu propio tema](43-making-your-own-theme.md).

### Cursores del mouse

Abre _Appearance > Cursors > Choose_ para ver una vista previa de los conjuntos con tus colores actuales. **Kite**, el predeterminado, tiene un puntero doblado y un anillo que gira. **Arcade** combina bordes escalonados y un reloj de arena de píxeles con los íconos de Arcade. **Monolith** es el sobrio: una cuña sin cola, bordes rectos y esquinas duras en todo, y un anillo de bloques para esperar. Los tres siguen tus colores cuando cambias de tema. Elige **Adwaita** para volver al cursor estándar.

Los temas de cursor que instalas tú mismo, desde un paquete o en `~/.local/share/icons`, aparecen en el mismo selector con su propia vista previa. Conservan sus propios colores.

También puedes ejecutar `omarchy cursors list`, `omarchy cursors current` y `omarchy cursors set Kite`. Instala un conjunto desde un repositorio de Git en _Appearance > Cursors > Install_ o con `omarchy cursors install <git-url>`. Para quitar uno, usa _Appearance > Cursors > Remove_ o `omarchy cursors remove <name>`. Al quitar el conjunto activo vuelve Kite.

El puntero del escritorio cambia de inmediato. Si una ventana todavía muestra el puntero anterior, cierra la app y vuelve a abrirla desde el lanzador. Las apps de Qt, Electron, XWayland y Flatpak pueden conservar el cursor que cargaron al iniciar. Una terminal que ya tenías abierta puede pasar la elección anterior a sus procesos hijos.

### Íconos de apps

Los íconos del lanzador de apps y del dock se dibujan con los colores de tu tema, así que cambian junto con él. Vienen de un conjunto de íconos, que eliges por separado del tema en _Appearance > Icons > Choose_, desde las vistas previas de cada conjunto, igual que eliges un tema:

- _Papercraft_ es el predeterminado: todo lo que viene instalado, dibujado en un solo estilo. Las apps conocidas por su logotipo, como Chrome, HEY o YouTube, conservan su forma y adoptan los colores del tema.
- _Arcade_ dibuja las mismas apps como arte de píxeles de 8 bits, como lo haría una consola de videojuegos vieja.
- _Original_ muestra cada app con el ícono que le dio su creador.

#### Instalar y crear conjuntos de íconos

Puedes instalar un conjunto de íconos que alguien más haya hecho con _Appearance > Icons > Install_ (o `omarchy icons install <git url>`), y quitarlo de nuevo en _Appearance > Icons > Remove_. _Appearance > Icons > Update_ obtiene la versión más reciente de los conjuntos que tienes instalados.

Para crear el tuyo, pon tus íconos en `~/.config/omarchy/icons/<name>/`, un archivo por app, con el nombre de la línea `Icon=` del archivo `.desktop` de la app (su entrada en el lanzador):

- Un archivo que termina en `.svg` se muestra tal cual.
- Un archivo que termina en `.svg.tpl` se dibuja con los colores del tema: escribe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` u `{{ icon_orange }}` donde va un color.
- Agrega un `preview.png` para mostrar tu conjunto en el selector. Sin uno, Omarchy dibuja una vista previa a partir de tus íconos.

El conjunto predeterminado en `/usr/share/omarchy/icons/papercraft/` es un buen punto de partida. Para cambiar un solo ícono del conjunto predeterminado, pon tu versión en `~/.config/omarchy/icons/papercraft/`.

### Arranque e inicio de sesión

La pantalla que pide la contraseña de tu disco cuando arranca la computadora y la pantalla de inicio de sesión también siguen el tema. Cada vez que cambias de tema, adoptan su fondo y sus colores de texto, acento y rojo, y su propia imagen en lugar del logotipo de Omarchy si tiene una, así que no hay un diseño de desbloqueo aparte que elegir. Un tema también puede tener una imagen para la pantalla de apagado. En las Mac con Apple Silicon, la pantalla de la contraseña del disco conserva la apariencia predeterminada de Omarchy sin importar el tema.

![La pantalla de la contraseña del disco en tres temas, cada uno con el logotipo de Omarchy y el campo de contraseña en los colores de ese tema](images/themes-login.webp)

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
