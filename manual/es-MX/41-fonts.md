# Fuentes

Omarchy usa una sola fuente monoespaciada para todo: la terminal, la barra superior y cualquier otra cosa que necesite una. De fábrica es JetBrainsMono Nerd Font, excepto en una instalación en chino simplificado, que empieza con Maple Mono CN (ver abajo).

![Neovim mostrando código Ruby en JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Cámbiala en _Apariencia > Fuente_ en el menú de Omarchy (`Super + Space`).

Instala otras fuentes de programación populares desde _Apariencia > Fuente > Instalar_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka y Maple Mono CN están a un clic de distancia. Vienen en sus versiones Nerd Font, que agregan los glifos de íconos de los que dependen la barra superior y la terminal. Instalar una también cambia todo el sistema a esa fuente, y puedes volver a cambiar cuando quieras en _Apariencia > Fuente_.

## Chino, japonés y coreano

El chino, el japonés y el coreano comparten muchos caracteres, pero algunos los dibujan de forma distinta, así que el mismo carácter le parece correcto a un lector y extraño a otro. Elegir uno de estos idiomas en _Configuración > Región > Idioma_, o su método de entrada, establece las formas correspondientes por ti.

Para elegirlas tú mismo, ejecuta `omarchy font cjk` en una terminal con uno de estos:

| Argumento | Formas |
| --- | --- |
| `jp` | Japonés |
| `kr` | Coreano |
| `sc` | Chino simplificado |
| `tc` | Chino tradicional (Taiwán) |
| `hk` | Chino tradicional (Hong Kong) |
| `default` | La elección del sistema, que son las formas japonesas |

Dos cosas conservan sus propias formas sin importar lo que configures: el texto que una página web o un documento marca con su propio idioma, y todo el escritorio mientras su idioma sea uno de estos tres.

Para una terminal que muestre chino, usa Maple Mono CN. Dibuja los caracteres Han por sí misma, cada uno de exactamente dos celdas de ancho, con el mismo estilo que sus letras latinas y sus íconos. Omarchy instalado en chino simplificado empieza con esta fuente, y cambiar el idioma después no cambia la fuente.

Maple Mono CN siempre dibuja los caracteres Han con las formas de China continental. Así que dondequiera que sea tu fuente monoespaciada, el texto Han monoespaciado se ve a su manera, y ni la configuración de formas anterior ni la etiqueta de idioma propia de una página cambian eso. Esas solo afectan a las demás fuentes.
