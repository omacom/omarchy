# Temas

Omarchy viene con veintitrés temas hermosos. Puedes elegir entre ellos desde _Apariencia > Tema_ en el Menú de Omarchy (`Super + Space`) o ir directamente al selector de temas con `Super + Ctrl + T`.

Cada tema le da estilo al escritorio, la terminal, neovim, la pantalla de actividad (btop), tu navegador (Chrome, Chromium, Edge o Brave) y todo el shell de Omarchy: barra superior, menú, notificaciones, OSD y la pantalla de bloqueo. (En Obsidian, debes seleccionar manualmente el tema de Omarchy desde _Apariencia > Temas_ dentro de la aplicación).

Los temas tienen un conjunto de imágenes de fondo entre las que puedes elegir con `Super + Ctrl + W`.

Puedes encontrar aún más temas en [la página de temas adicionales](https://omarchy.org/themes/) o incluso [crear tu propio tema](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### Iconos de aplicaciones

Los iconos del lanzador de aplicaciones y del dock se dibujan con los colores de tu tema, así que cambian junto con él. Provienen de un conjunto de iconos, que eliges aparte del tema en _Apariencia > Iconos_, a partir de vistas previas de cada conjunto, de la misma forma en que eliges un tema:

- _Papercraft_ es el predeterminado: todo lo que viene instalado, dibujado en un solo estilo. Las aplicaciones conocidas por su logo, como Chrome, HEY o YouTube, conservan su forma y adoptan los colores del tema.
- _Arcade_ dibuja las mismas aplicaciones como pixel art de 8 bits, como lo haría una consola de videojuegos vieja.
- _Original_ muestra cada aplicación con el icono que le dio su creador.

Puedes instalar un conjunto de iconos que alguien más haya creado con _Instalar > Estilo > Iconos_ (o `omarchy icons install <git url>`), y eliminarlo de nuevo en _Eliminar > Iconos_. _Actualizar > Iconos adicionales_ obtiene la versión más reciente de los conjuntos que tienes instalados.

Para crear el tuyo, coloca tus iconos en `~/.config/omarchy/icons/<name>/`, un archivo por aplicación, nombrado según la línea `Icon=` del archivo `.desktop` de la aplicación. Un archivo terminado en `.svg` se muestra tal como está. Un archivo terminado en `.svg.tpl` se dibuja con los colores del tema: escribe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` donde va un color. El conjunto predeterminado en `/usr/share/omarchy/icons/papercraft/` es un buen lugar para partir. Agrega un `preview.png` para mostrar tu conjunto en el selector; sin uno, Omarchy dibuja una vista previa a partir de tus iconos. Para cambiar un solo icono del conjunto predeterminado, coloca tu versión en `~/.config/omarchy/icons/papercraft/`.

### Arranque e inicio de sesión

La pantalla que te pide la contraseña de tu disco cuando la computadora arranca, y la pantalla de inicio de sesión, también siguen el tema. Cada vez que cambias de tema, adoptan su fondo, texto, acento y colores rojos, así que no hay un diseño de desbloqueo aparte que elegir. En las Mac con Apple Silicon, la pantalla de la contraseña del disco conserva el aspecto predeterminado de Omarchy sin importar el tema.
