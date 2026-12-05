# Fuentes

Omarchy usa JetBrainsMono Nerd Font como fuente tanto de la terminal como del sistema de forma predeterminada, excepto en una instalación en chino simplificado, que empieza con Maple Mono CN (ver abajo).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Puedes cambiar esto desde el menú _Appearance > Font_ en el menú de Omarchy (`Super + Space`). Eso establece la fuente monoespaciada en todas partes: la terminal, la barra y cualquier otra cosa que la pida.

Puedes instalar otras fuentes de programación populares desde _Install > Style > Font_ en el menú de Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka y Maple Mono CN están a un solo clic, en sus versiones Nerd Font para que los glifos de la barra y la terminal sigan funcionando. Instalar una también cambia todo el sistema a esa fuente, y puedes volver en cualquier momento desde _Appearance > Font_.

## Chino, japonés y coreano

El chino, el japonés y el coreano comparten muchos caracteres, pero dibujan algunos de ellos de forma diferente, así que el mismo carácter le parece correcto a un lector y extraño a otro. Elegir uno de estos idiomas en _Setup > Region > Language_, o su método de entrada, establece las formas correspondientes. Para elegirlas tú mismo, ejecuta `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwán) o `hk` (Hong Kong) en una terminal; `omarchy font cjk default` vuelve a la elección del sistema, que son las formas japonesas. El texto que una página web o un documento marca con su propio idioma, y todo el escritorio mientras está en uno de estos idiomas, conserva las formas de ese idioma.

Para una terminal que muestra chino, Maple Mono CN dibuja los caracteres Han por sí misma, cada uno de exactamente dos celdas de ancho, con el mismo estilo que sus letras latinas e iconos. Omarchy instalado en chino simplificado empieza con esta fuente; cambiar el idioma después no cambia la fuente. Como dibuja los caracteres Han por sí misma, con las formas de China continental, el ajuste de formas anterior y el idioma con el que una página o un documento etiqueta su texto solo llegan a las fuentes de respaldo: donde Maple Mono es la fuente monoespaciada, los caracteres Han en el texto monoespaciado se dibujan a su manera.
