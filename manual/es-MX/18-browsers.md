# Navegadores

Omarchy viene con [Google Chrome](https://www.google.com/chrome/) como navegador predeterminado. `Super + Shift + Return` (o `Super + Shift + B`) lo abre, y `Super + Shift + Alt + B` abre una ventana privada. Tiene el tema aplicado para que combine con el resto de tu sistema, y es donde se ejecuta cada [aplicación web](19-web-apps.md).

![Google Chrome en el tema de Omarchy mostrando omarchy.org](images/browsers-chrome.webp)

Chrome se abre directo en una ventana del navegador: no hay pantalla de bienvenida ni mensaje para iniciar sesión, no se envían estadísticas de uso ni informes de errores a Google, y las solicitudes de privacidad de anuncios están desactivadas. Aun así, puedes iniciar sesión en tu cuenta de Google desde el botón de perfil cuando quieras la sincronización.

Si Chrome no es lo tuyo, no estás obligado a quedarte con él. En _Install > Browser_ en el menú de Omarchy encontrarás [Chromium](https://www.chromium.org/) (la versión sencilla de código abierto a partir de la cual se crea Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) y [Ladybird](https://ladybird.org/) (Edge solo en máquinas x86). Elige uno y Omarchy lo instala, lo configura con valores predeterminados sensatos y le aplica tu tema actual.

## Establecer uno como predeterminado

Instalar un navegador no lo convierte en predeterminado. Para cambiarlo, ve a _Setup > Defaults > Browser_ y elige uno. El predeterminado actual está marcado con una palomita, y si eliges un navegador que aún no tienes, primero lo instala.

Desde la terminal es:

```bash
omarchy default browser firefox
```

Ejecútalo sin argumentos y te dirá cuál es el predeterminado actual. Esto establece el predeterminado para todo el sistema, así que no son solo las teclas rápidas de Omarchy las que lo siguen. Todo lo que abre un enlace, desde una aplicación de chat hasta un comando de terminal, va al navegador que elegiste.

## Copiar URL y descargar video

Los navegadores de la familia Chromium (el propio Chromium, Chrome, Edge, Brave y Brave Origin) vienen con tres extensiones de Omarchy: dos que salen del navegador y llegan al resto de tu sistema, y una que pone orden en WhatsApp.

**Copy URL** pone la dirección de la pestaña actual en tu portapapeles con `Alt + Shift + L`. Es más rápido que hacer clic en la barra de direcciones y copiar, y como pasa por el portapapeles del sistema y no por el del navegador, recibes una notificación de Omarchy que lo confirma y la URL está disponible de inmediato en el [historial del portapapeles](11-unified-clipboard-history.md) y en cualquier otra aplicación. También hay un botón en la barra de herramientas, si prefieres hacer clic.

**Download Video** toma el video que se está reproduciendo en la página que estás viendo con `Alt + Shift + D`. Le entrega la URL a [yt-dlp](https://github.com/yt-dlp/yt-dlp), así que funciona en muchos más sitios que YouTube, y la descarga llega a `~/Videos`. Una notificación sigue la descarga con su nombre y tamaño, y reproduce el video cuando haces clic en ella al terminar. Si la descarga falla, dice por qué y ofrece intentarlo de nuevo. Establece `OMARCHY_YTDLP_DIR` si prefieres que los archivos vayan a otro lugar. Consulta las [FAQ](51-faq.md) para saber dónde poner las variables de entorno.

Ambas extensiones se comunican con Omarchy a través de un pequeño programa auxiliar que se instala para ti junto con el navegador. Esa es la pieza que permite que el video de una página web termine en tu directorio principal y que una URL termine en tu historial del portapapeles, algo que una extensión normal no puede hacer por sí sola.

**WhatsApp Slim** hace que WhatsApp Web siga el tema de tu sistema y contrae su lista de chats cuando la ventana es angosta.

Estas son solo para la familia Chromium. Firefox y Zen no las reciben.

## Firefox y Zen

Firefox y Zen son una familia distinta, así que reciben un trato distinto: Omarchy los configura con valores predeterminados sensatos y los pone en modo Wayland nativo (Wayland es el sistema de visualización en el que corre Omarchy), que es lo que quieres para el escalado fraccionario y un desplazamiento suave con el panel táctil.

No reciben las extensiones de Chromium de arriba, y Omarchy no les aplica temas, así que esas partes de la experiencia te toca configurarlas a ti.

## Ladybird

Ladybird es un navegador escrito desde cero, con su propio motor en lugar del de Chromium o el de Firefox. Todavía está en alfa, así que espera sitios que aún no funcionan, y Omarchy lo instala tal como viene: sin extensiones, sin tema, sin políticas. Tampoco tiene ventana privada, así que `Super + Shift + Alt + B` lo abre con un perfil temporal que se elimina cuando lo cierras. Las [aplicaciones web](19-web-apps.md) siguen ejecutándose en Chrome o Chromium.

## Quitar uno de nuevo

Cualquiera de estos navegadores, Chrome incluido, se puede volver a quitar en _Remove > Browser_. Los enlaces irán entonces a Chrome o Chromium si el otro sigue instalado.
