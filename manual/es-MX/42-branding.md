# Identidad visual

Tanto el protector de pantalla como la pantalla Acerca de muestran el logotipo de Omarchy, dibujado con caracteres de texto. Puedes reemplazarlo con el logotipo de tu empresa, tu propio arte o unas cuantas palabras. Ambos se cambian en _Apariencia > Identidad visual_ del menú de Omarchy (`Super + Space`).

### Protector de pantalla

Cambia el logotipo del protector de pantalla en _Apariencia > Identidad visual > Protector de pantalla_. Es un logotipo ASCII, así que puedes editar el texto directamente, pero también puedes pasarle una imagen png o svg, y Omarchy la convierte a ASCII. Se ve bastante bien.

![El protector de pantalla animando el logotipo de Omarchy en caracteres de texto](images/branding-screensaver.webp)

En ese menú hay tres opciones:

- **Editar texto** abre `~/.config/omarchy/branding/screensaver.txt` en tu editor. Escribe o pega lo que quieras: arte ASCII, tu nombre, una grosería. Guarda y sal, y el protector de pantalla se activa de inmediato para que puedas verlo.
- **Establecer desde una imagen** abre un selector de archivos para un png o svg, lo convierte a ASCII y te muestra el resultado. Los logotipos con una silueta clara funcionan mucho mejor que las fotos.
- **Restaurar predeterminado** vuelve a poner el logotipo de Omarchy.

### Pantalla Acerca de

Las mismas tres opciones están en _Apariencia > Identidad visual > Acerca de_ para la pantalla _Acerca de_ que obtienes desde el menú de Omarchy, y funcionan de forma idéntica. El archivo es `~/.config/omarchy/branding/about.txt`, y la ventana Acerca de aparece después de cada cambio. El arte de Acerca de se convierte a un tamaño más pequeño que el del protector de pantalla, ya que tiene que caber en una ventana en lugar de llenar tu pantalla.

Mientras la ventana está abierta, una franja de luz blanca brillante barre el arte cada pocos segundos. Tu propio arte también la recibe, siempre que cada carácter que lo compone ocupe una sola columna, como todo lo que produce _Establecer desde una imagen_. El arte hecho con emoji o caracteres de doble ancho se queda quieto, y lo mismo pasa con la pantalla si mantienes una configuración de fastfetch propia. Es a propósito, no es un error.

![La pantalla Acerca de con el logotipo de Omarchy junto a los detalles de hardware y software](images/branding-about.webp)

### Convertir imágenes por tu cuenta

Ambas opciones de _Establecer desde una imagen_ solo están llamando a `omarchy transcode ascii`, que puedes ejecutar directamente si quieres controlar la conversión:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Acepta `--width` y `--height` en columnas y filas de la terminal, un `--mode` que puede ser `braille` (el predeterminado, y mucho más fino) o `block`, un `--threshold` en porcentaje para decidir qué píxeles cuentan como parte del logotipo, y `--invert` para cuando tu logotipo es claro sobre un fondo oscuro. Si una conversión sale como una mancha, el umbral suele ser el ajuste que hay que mover.

### Palabras en lugar de un logotipo

`omarchy ascii` dibuja texto en Delta Corps Priest 1, la fuente FIGlet con la que está dibujada la propia marca denominativa de Omarchy, así que un protector de pantalla puede decir algo en lugar de mostrar una imagen:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Acepta el texto como argumentos, o lo lee desde una tubería cuando no se le da ninguno. La fuente solo tiene letras y espacios, sin dígitos ni signos de puntuación, así que cualquier otra cosa se omite, y el comando te dice qué caracteres descartó.
