# Aplicaciones web

Una aplicación web es un sitio web en su propia ventana sin marco, con su propia entrada en el menú de Omarchy y en la cuadrícula de aplicaciones y, si quieres, su propio atajo de teclado. Se siente como una aplicación, pero por debajo es tu navegador. Omarchy viene con un conjunto de ellas, y puedes agregar cualquier sitio.

## Agregar las tuyas

Agrega una aplicación web usando _Instalar > Aplicación web_ en el menú de Omarchy (`Super + Space`). Te pedirá el nombre de la aplicación, la URL de la aplicación y la URL del ícono, si no puede obtener el ícono del propio sitio. Puedes conseguir excelentes íconos PNG para muchas aplicaciones web populares en [Dashboard Icons](https://dashboardicons.com).

Después podrás acceder a ella a través del menú de Omarchy (`Super + Space`). Para asignarle un atajo de teclado, o cambiar uno de los que ya existen, ve a _Configuración > Teclado > Atajos de teclado_.

Si quieres eliminar una aplicación web, solo ve a _Eliminar > Aplicación web_ en el menú de Omarchy.

Dos cosas que debes saber:

- Conviene iniciar sesión en todas tus cuentas usando un navegador normal antes de usar las aplicaciones web. La ventana sin marco no funciona bien con 1Password, así que es más fácil si ya iniciaste sesión.
- Cuando estés en una aplicación web, puedes copiar la URL actual al portapapeles usando `Alt + Shift + L`.

## Las aplicaciones web que vienen instaladas

| Aplicación web | Atajo de teclado | Qué es |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para un correo nuevo) | Un servicio de correo que es una excelente alternativa para quienes ya están hartos de Gmail, Outlook o Apple Mail. Lo hace [37signals](https://37signals.com/), donde surgió Omarchy |
| HEY Calendar | `Super + Shift + C` | El calendario que viene con HEY |
| [Basecamp](https://basecamp.com/) | Menú de Omarchy | Un servicio de gestión de proyectos que ayuda a los equipos pequeños a avanzar más rápido, con todo en un solo lugar en vez de un revoltijo de Trello, Slack, Asana, Notion o lo que sea. También lo hace 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | El chatbot de IA más popular del mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | El chatbot de xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Uno de los servicios de mensajería más populares del mundo. Se abre con la extensión WhatsApp Slim de Omarchy, que hace que siga tu tema y contrae la lista de chats cuando la ventana es estrecha |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menú de Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para una publicación nueva) | Donde se dan las noticias de último momento |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La plataforma de video más popular del mundo |
| [Netflix](https://www.netflix.com/) | Menú de Omarchy | Incluido en instalaciones nuevas |
| [Zoom](https://zoom.us/) | Menú de Omarchy | El sistema de videollamadas más popular de Estados Unidos. Omarchy envuelve el cliente web de Zoom, y los enlaces de reuniones de Zoom se abren directo en él. Se pueden tener reuniones de 40 minutos sin una cuenta de pago |
| [Discord](https://discord.com/) | Menú de Omarchy | Donde se juntan la mayoría de las comunidades de videojuegos y de código abierto, incluida [la propia de Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) también es una aplicación web, con `Super + Shift + M`. La edición para China cambia los servicios que no funcionan en China continental por unos locales; consulta [lanzamiento de aplicaciones](10-hotkeys.md#launching-apps).

## Aplicaciones de Microsoft

Selecciona _Instalar > Servicio > Microsoft_ para agregar Outlook, Word, Excel, PowerPoint, Teams y OneDrive como aplicaciones web. Cada aplicación tiene su propio lanzador y se abre directamente, usando las URL comerciales de Microsoft 365 y tu perfil de navegador actual. Se abren en las mismas ventanas sin marco que las demás aplicaciones web de Omarchy; no instalan el cliente separado de Teams for Linux.

Elimina el paquete con _Eliminar > Servicios > Microsoft_, o elimina aplicaciones individuales con _Eliminar > Aplicación web_. También puedes instalar solo las aplicaciones que quieras a través de _Instalar > Aplicación web_.

### Otras nubes de Microsoft y perfiles de trabajo

Para una nube gubernamental o soberana, edita la URL en la línea `Exec=` del lanzador correspondiente en `~/.local/share/applications/`, como `Microsoft Teams.desktop`, usando la URL que te dé tu organización. Escribe cualquier `%` literal en esa línea como `%%`. Los cambios se aplican la próxima vez que lo abras. Si vuelves a ejecutar el instalador del paquete, reemplazará sus lanzadores con las URL predeterminadas.

Para mantener separados los inicios de sesión del trabajo, agrega un directorio de datos del navegador a la línea `Exec=` de cada lanzador:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Reemplaza el directorio de ejemplo con una ruta absoluta que tú elijas y usa la misma ruta para los seis lanzadores para compartir los inicios de sesión del trabajo entre ellos. Las aplicaciones web usan el navegador compatible seleccionado de Omarchy, recurriendo a Chrome y luego a Chromium cuando el navegador predeterminado no es compatible.
