# Navegadores

Omarchy se entrega con [Google Chrome](https://www.google.com/chrome/) como navegador predeterminado. `Super + Shift + Return` (o `Super + Shift + B`) lo abre, y `Super + Shift + Alt + B` abre una ventana privada. Está tematizado para coincidir con el resto de tu sistema, y es dentro de él donde funciona cada [aplicación web](19-web-apps.md).

![Google Chrome en el tema de Omarchy mostrando omarchy.org](images/browsers-chrome.webp)

Chrome se abre directamente en una ventana del navegador: no hay pantalla de bienvenida ni mensaje para iniciar sesión, no se envían a Google estadísticas de uso ni informes de fallos, y los mensajes de privacidad para publicidad están desactivados. Aun así, puedes iniciar sesión en tu cuenta de Google desde el botón de perfil cuando quieras sincronizar.

Si Chrome no es de tu agrado, no estás obligado a quedarte con él. En _Install > Browser_ en el menú de Omarchy encontrarás [Chromium](https://www.chromium.org/) (la versión pura de código abierto a partir de la cual se crea Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) y [Ladybird](https://ladybird.org/) (Edge solo en máquinas x86). Elige uno y Omarchy lo instala, lo configura con valores predeterminados razonables y le aplica tu tema actual.

## Convertir uno en el predeterminado

Instalar un navegador no lo promociona. Para cambiar, ve a _Setup > Defaults > Browser_ y elige uno. El predeterminado actual está marcado con una marca de verificación, y elegir un navegador que aún no tienes lo instala primero.

Desde la terminal es:

```bash
omarchy default browser firefox
```

Ejecútalo sin argumento y te dirá cuál es el predeterminado actual. Esto establece el predeterminado para todo el sistema, así que no solo son los atajos de teclado de Omarchy los que se ajustan. Cualquier cosa que abra un enlace, desde una aplicación de chat hasta un comando en la terminal, va al navegador que elegiste.

## Copy URL y Download Video

Los navegadores de la familia Chromium (el propio Chromium, Chrome, Edge, Brave y Brave Origin) vienen con tres extensiones de Omarchy: dos que salen del navegador y llegan al resto de tu sistema, y una que pone orden en WhatsApp.

**Copy URL** pone la dirección de la pestaña actual en tu portapapeles con `Alt + Shift + L`. Eso es más rápido que hacer clic en la barra de direcciones y copiar, y como pasa por el portapapeles del sistema en lugar del del navegador, recibes una notificación de Omarchy que lo confirma y la URL está disponible de inmediato en el [historial del portapapeles](11-unified-clipboard-history.md) y en todas las demás aplicaciones. También hay un botón en la barra de herramientas, si prefieres hacer clic.

**Download Video** toma el video que está reproduciéndose en la página que estás viendo con `Alt + Shift + D`. Le pasa la URL a [yt-dlp](https://github.com/yt-dlp/yt-dlp), así que funciona en muchos más sitios que YouTube, y la descarga llega a `~/Videos`. El avance se muestra en la misma visualización en pantalla que usan el volumen y el brillo, y se actualiza en su sitio en lugar de apilar notificaciones. Configura `OMARCHY_YTDLP_DIR` si prefieres que los archivos vayan a otro lugar. Consulta las [FAQ](51-faq.md) para saber dónde poner las variables de entorno.

Ambas extensiones se comunican con Omarchy a través de un pequeño ayudante que se instala por ti junto con el navegador. Esa es la pieza que permite que el video de una página web acabe en tu directorio de inicio y que una URL acabe en tu historial del portapapeles, algo que una extensión normal no puede hacer por sí sola.

**WhatsApp Slim** hace que WhatsApp Web siga el tema de tu sistema y contrae su lista de chats cuando la ventana es estrecha.

Estas son solo para la familia Chromium. Firefox y Zen no las reciben.

## Firefox y Zen

Firefox y Zen son de una familia distinta, así que reciben un trato distinto: Omarchy los configura con valores predeterminados razonables y los cambia al modo nativo de Wayland (Wayland es el sistema de pantalla en el que funciona Omarchy), que es lo que quieres para el escalado fraccionario y un desplazamiento suave con el panel táctil.

No reciben las extensiones de Chromium mencionadas arriba, y Omarchy no les aplica temas, así que esas partes de la experiencia quedan en tus manos para configurarlas.

## Ladybird

Ladybird es un navegador escrito desde cero, con su propio motor en lugar del de Chromium o el de Firefox. Todavía está en alfa, así que espera sitios que aún no funcionan, y Omarchy lo instala tal cual viene: sin extensiones, sin tema, sin políticas. Tampoco tiene ventana privada, así que `Super + Shift + Alt + B` lo abre con un perfil temporal que se elimina cuando lo cierras. Las [aplicaciones web](19-web-apps.md) siguen funcionando en Chrome o Chromium.

## Quitar uno otra vez

Cualquiera de estos navegadores, Chrome incluido, se puede quitar de nuevo en _Remove > Browser_. Los enlaces irán entonces a Chrome o Chromium si el otro aún está instalado.
