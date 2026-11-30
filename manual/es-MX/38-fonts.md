# Fuentes

Omarchy usa JetBrainsMono Nerd Font como fuente tanto de la terminal como del sistema de forma predeterminada, excepto en una instalación para China continental (la región `cn`), que empieza con Maple Mono CN (ve abajo).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Puedes cambiar esto desde el menú _Apariencia > Fuente_ en el menú de Omarchy (`Super + Space`). Eso establece la fuente monoespaciada en todas partes: la terminal, la barra y cualquier otra cosa que la pida.

Puedes instalar otras fuentes de programación populares vía _Instalar > Estilo > Fuente_ en el menú de Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka y Maple Mono CN están a un clic de distancia, en sus versiones Nerd Font para que los glifos en la barra y la terminal sigan funcionando. Instalar una también cambia todo el sistema a esa fuente, y puedes volver cuando quieras en _Apariencia > Fuente_.

## Chino, japonés y coreano

El chino, el japonés y el coreano comparten muchos caracteres, pero dibujan algunos de ellos de forma diferente, así que el mismo carácter a un lector le parece correcto y a otro le parece ajeno. Elegir uno de estos idiomas en _Configuración > Región > Idioma_, o su método de entrada, establece las formas correspondientes. Para elegirlas tú mismo, ejecuta `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwán) o `hk` (Hong Kong) en una terminal; `omarchy font cjk default` vuelve a la elección del sistema, que son las formas japonesas. El texto que una página web o un documento marca con su propio idioma, y todo el escritorio mientras está en uno de estos idiomas, mantiene las formas de ese idioma.

Para una terminal que muestra chino, Maple Mono CN dibuja los caracteres Han por sí misma, cada uno de exactamente dos celdas de ancho, en el mismo estilo que sus letras latinas e iconos. Una instalación para China continental empieza con esta fuente. Como dibuja Han por sí misma, con las formas de China continental, el ajuste de formas de arriba y el idioma con el que una página o un documento etiqueta su texto solo alcanzan a las fuentes de respaldo: donde sea que Maple Mono sea la fuente monoespaciada, Han en el texto monoespaciado se dibuja a su manera.
