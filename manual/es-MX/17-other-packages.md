# Instalar y quitar software

Omarchy está construido sobre Arch, que tiene una cantidad impresionante de software empaquetado y listo para instalar. Hay dos fuentes: los repositorios oficiales de Arch y el Arch User Repository (AUR), donde la comunidad empaqueta casi todo lo demás.

Todo pasa por el menú de Omarchy (`Super + Space`):

| Lo que quieres hacer | Menú | Terminal |
| --- | --- | --- |
| Instalar un paquete oficial | _Instalar > Paquete_ | `omarchy pkg add [package]` |
| Instalar desde el AUR | _Instalar > AUR_ | |
| Quitar un paquete | _Quitar > Paquete_ | `omarchy pkg drop [package]` |

Cada opción del menú abre una lista de paquetes y la filtra con búsqueda difusa mientras escribes. Para quitar una app que ves en la cuadrícula de aplicaciones, hay una forma más rápida: consulta [desinstalar una app](#uninstalling-an-app). Al quitar un paquete también se eliminan los archivos de configuración de todo el sistema que haya instalado y cualquier dependencia instalada automáticamente que ya no necesite ningún otro paquete. Tu configuración personal, guardada en tu directorio home, se queda.

Solo recuerda que el AUR no pasa por la revisión del equipo de Arch. Es como RubyGems o npm. Cualquiera puede subir paquetes.

El menú _Instalar_ también tiene instaladores de un solo clic para las opciones más comunes, configurados para adaptarse a Omarchy: consulta [navegadores](18-browsers.md), [herramientas de desarrollo](31-development-tools.md), [IA](32-ai.md), [aplicaciones y servicios comerciales](22-commercial-apps-services.md), [aplicaciones web](19-web-apps.md) y [juegos](23-gaming.md). Para eliminar el software que venía con Omarchy, consulta [las preguntas frecuentes](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy no configura Flatpak de fábrica, porque casi todo ya existe como paquete de Arch o del AUR, y esos paquetes se mantienen actualizados con la misma actualización que el resto del sistema. Pero algunas apps solo están disponibles como Flatpak, y agregarlo toma un solo comando:

```
omarchy install flatpak
```

Después de eso, `flatpak install` funciona como en cualquier otro lugar, y las apps aparecen en el menú de Omarchy y en la cuadrícula de aplicaciones junto a todo lo demás. Las actualizaciones propias de Omarchy no las tocan, así que ejecuta `flatpak update` tú mismo de vez en cuando. NVIDIA GeForce NOW, en _Instalar > Juegos_, viene como Flatpak y te configura todo esto automáticamente.

## AppImages

Una AppImage es un solo archivo que contiene toda la app. No hay nada que instalar: hazlo ejecutable y ejecútalo.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Si se queja por FUSE, ejecútalo agregando `--appimage-extract-and-run`, o instala la pieza que le falta con `omarchy pkg add fuse2`.

No aparecerá en el menú de Omarchy ni en la cuadrícula de aplicaciones, y se actualiza sola o no se actualiza nunca. Si la misma app está en el AUR, esa suele ser la mejor opción.

## Desinstalar una app

La forma más rápida de quitar una app es desde la cuadrícula de aplicaciones (`Super + Alt + Space`): haz clic derecho en la app, o selecciónala y presiona `Delete`. Esto funciona ya sea que venga de un paquete, de un Flatpak o que sea una de tus [aplicaciones web](19-web-apps.md).

Casi todo lo que instalas desde el menú _Instalar_ tiene una opción correspondiente en _Quitar_, y _Quitar > Paquete_ se encarga de cualquier otra cosa.
