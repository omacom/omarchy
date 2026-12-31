# Instalar y quitar software

Omarchy está basado en Arch, que tiene una increíble cantidad de software empaquetado y listo para instalar. Hay dos fuentes: los repositorios oficiales de Arch y el Arch User Repository (AUR), donde la comunidad empaqueta casi todo lo demás.

Todo pasa por el menú de Omarchy (`Super + Space`):

| Quieres | Menú | Terminal |
| --- | --- | --- |
| Instalar un paquete oficial | _Instalar > Paquete_ | `omarchy pkg add [package]` |
| Instalar desde el AUR | _Instalar > AUR_ | |
| Quitar un paquete | _Quitar > Paquete_ | `omarchy pkg drop [package]` |

Cada opción del menú abre una lista de paquetes y la filtra con búsqueda difusa mientras escribes. Para quitar una app que ves en la cuadrícula de aplicaciones, hay una forma más rápida: consulta [desinstalar una app](#uninstalling-an-app). Al quitar un paquete también se eliminan los archivos de configuración de todo el sistema que instaló y cualquier dependencia instalada automáticamente que ya no necesite ningún otro paquete. Tu propia configuración, en tu directorio home, se queda.

Solo recuerda que el AUR no está verificado por el equipo de Arch. Es como RubyGems o npm. Cualquiera puede subir paquetes.

El menú _Instalar_ también tiene instaladores de un solo clic para las opciones más comunes, configurados para encajar con Omarchy: consulta [navegadores](18-browsers.md), [herramientas de desarrollo](31-development-tools.md), [IA](32-ai.md), [aplicaciones y servicios comerciales](22-commercial-apps-services.md), [aplicaciones web](19-web-apps.md) y [juegos](23-gaming.md). Para eliminar el software que trae Omarchy de fábrica, consulta [las preguntas frecuentes](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy no incluye Flatpak configurado de fábrica, porque casi todo ya existe como paquete de Arch o del AUR, y esos se mantienen actualizados con la misma actualización que el resto del sistema. Pero algunas apps solo están disponibles como Flatpak, y agregarlo toma un solo comando:

```
omarchy install flatpak
```

Después de eso, `flatpak install` funciona igual que en cualquier otro lugar, y las apps aparecen en el menú de Omarchy y en la cuadrícula de aplicaciones junto a todo lo demás. Las actualizaciones propias de Omarchy no las tocan, así que ejecuta `flatpak update` tú mismo de vez en cuando. NVIDIA GeForce NOW, en _Instalar > Juegos_, viene como Flatpak y te lo configura automáticamente.

## AppImages

Un AppImage es un solo archivo que contiene toda la app. No hay nada que instalar: hazlo ejecutable y ejecútalo.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Si se queja de FUSE, ejecútalo agregando `--appimage-extract-and-run`, o instala la pieza que le falta con `omarchy pkg add fuse2`.

No aparecerá en el menú de Omarchy ni en la cuadrícula de aplicaciones, y se actualiza solo o no se actualiza nunca. Si la misma app está en el AUR, esa suele ser la mejor opción.

## Desinstalar una app

La forma más rápida de quitar una app es desde la cuadrícula de aplicaciones (`Super + Alt + Space`): haz clic derecho en la app, o selecciónala y presiona `Delete`. Funciona igual si vino de un paquete, de un Flatpak o si es una de tus [aplicaciones web](19-web-apps.md).

La mayoría de lo que instalas desde el menú _Instalar_ tiene una opción equivalente en _Quitar_, y _Quitar > Paquete_ se encarga de cualquier otra cosa. Al desinstalar una app, se te pide tu contraseña y se te avisa cuando ya no está.
