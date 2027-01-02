# Aplicaciones web

Una aplicación web es un sitio web en su propia ventana sin marco, con su propia entrada en el menú de Omarchy y en la cuadrícula de aplicaciones y, si quieres, su propio atajo de teclado. Se siente como una aplicación, pero debajo está tu navegador. Omarchy incluye un conjunto de ellas, y puedes agregar cualquier sitio.

## Agrega las tuyas

Agrega una aplicación web usando _Instalar > Aplicación web_ en el menú de Omarchy (`Super + Space`). Te pedirá el nombre de la aplicación, la URL de la aplicación y la URL del icono, si no puede obtener el icono del sitio mismo. Puedes conseguir excelentes iconos PNG para muchas aplicaciones web populares en [Dashboard Icons](https://dashboardicons.com).

Después podrás acceder a ella a través del menú de Omarchy (`Super + Space`). Para asignarle un atajo de teclado, o cambiar uno de los existentes, ve a _Configuración > Teclado > Atajos de teclado_.

Si deseas quitar una aplicación web, solo ve a _Quitar > Aplicación web_ en el menú de Omarchy.

Dos cosas que debes saber:

- Lo mejor es iniciar sesión en todas tus cuentas usando un navegador normal antes de usar las aplicaciones web. La ventana sin marco no funciona bien con 1Password, así que es más fácil si ya iniciaste sesión.
- Cuando estés en una aplicación web, puedes copiar la URL actual al portapapeles usando `Alt + Shift + L`.

## Las aplicaciones web que vienen instaladas

| Aplicación web | Atajo de teclado | Qué es |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para un correo nuevo) | Un servicio de correo electrónico que es una gran alternativa para quienes están cansados de Gmail, Outlook o Apple Mail. Lo hace [37signals](https://37signals.com/), donde se originó Omarchy |
| HEY Calendar | `Super + Shift + C` | El calendario que viene con HEY |
| [Basecamp](https://basecamp.com/) | Menú de Omarchy | Un servicio de gestión de proyectos que ayuda a los equipos pequeños a avanzar más rápido, con todo en un solo lugar en lugar de una mezcolanza de Trello, Slack, Asana, Notion o lo que sea. También lo hace 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | El chatbot de IA más popular del mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | El chatbot de xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Uno de los servicios de mensajería más populares del mundo. Se abre con la extensión WhatsApp Slim de Omarchy, que hace que siga tu tema y contrae la lista de chats cuando la ventana es angosta |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para una publicación nueva) | Donde se conocen primero las noticias |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La plataforma de video más popular del mundo |
| [Netflix](https://www.netflix.com/) | Menú de Omarchy | Incluido en las instalaciones nuevas |
| [Zoom](https://zoom.us/) | Menú de Omarchy | El sistema de videollamadas más popular en EE. UU. Omarchy envuelve el cliente web de Zoom, y los enlaces de reuniones de Zoom se abren directamente en él. Se pueden hacer reuniones de 40 minutos sin una cuenta de paga |
| [Discord](https://discord.com/) | Menú de Omarchy | Donde se reúne la mayoría de las comunidades de videojuegos y de código abierto, incluida [la propia de Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) también es una aplicación web, en `Super + Shift + M`. La edición para China cambia los servicios que no funcionan en China continental por unos locales; consulta [iniciar aplicaciones](10-hotkeys.md#launching-apps).

## Aplicaciones de Google

Las instalaciones nuevas incluyen un lanzador de _Google Services_ en el menú de Omarchy. Ábrelo y será reemplazado por las aplicaciones web de abajo.

Selecciona _Instalar > Servicio > Google_ para agregar Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets y Slides como aplicaciones web. Quita el paquete con _Quitar > Servicio > Google_, o quita aplicaciones individuales con _Quitar > Aplicación web_. _Quitar > Preinstalados_ deja el paquete en su lugar.

Dos de ellas tienen atajos de teclado, que abren el sitio hayas instalado o no el paquete: `Super + Shift + Ctrl + G` para Messages y `Super + Shift + P` para Photos.

## Aplicaciones de Microsoft

Selecciona _Instalar > Servicio > Microsoft_ para agregar Outlook, Word, Excel, PowerPoint, Teams y OneDrive como aplicaciones web. Cada aplicación tiene su propio lanzador y se abre directamente, usando las URL comerciales de Microsoft 365 y tu perfil de navegador existente. Se abren en las mismas ventanas sin marco que las demás aplicaciones web de Omarchy; no instalan el cliente separado de Teams for Linux.

Quita el paquete con _Quitar > Servicio > Microsoft_, o quita aplicaciones individuales con _Quitar > Aplicación web_. También puedes instalar solo las aplicaciones que quieras a través de _Instalar > Aplicación web_.

### Otras nubes de Microsoft y perfiles de trabajo

Para una nube gubernamental o soberana, edita la URL en la línea `Exec=` del lanzador correspondiente dentro de `~/.local/share/applications/`, como `Microsoft Teams.desktop`, usando la URL que te proporcione tu organización. Escribe cualquier `%` literal en esa línea como `%%`. Los cambios se aplican la próxima vez que la inicies. Si vuelves a ejecutar el instalador del paquete, reemplazará sus lanzadores con las URL predeterminadas.

Para mantener separados los inicios de sesión del trabajo, agrega un directorio de datos del navegador al final de la línea `Exec=` de cada lanzador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Reemplaza el directorio de ejemplo con una ruta absoluta de tu elección y usa la misma ruta para los seis lanzadores para compartir los inicios de sesión del trabajo entre ellas. Las aplicaciones web usan el navegador compatible seleccionado de Omarchy, con Chrome como alternativa y luego Chromium, cuando el navegador predeterminado no es compatible.
