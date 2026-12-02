# Primeros pasos

Omarchy se instala usando una ISO. Puedes elegir entre una instalación en todo el disco, que se apodera de la unidad completa, o una instalación en el espacio libre, que coloca Omarchy en el espacio no asignado de una unidad: así es como haces arranque dual junto a Windows u otro sistema operativo (consulta [instalación con arranque dual](50-dual-boot-install.md); ten en cuenta que primero tendrás que desactivar BitLocker en Windows). En cualquier caso, la instalación usa cifrado completo de forma predeterminada, y la opción de todo el disco borrará la unidad seleccionada, ¡así que asegúrate de hacer una copia de seguridad antes de usar una unidad existente!

En una Mac con Apple Silicon, la instalación se hace desde macOS, sin ISO ni memoria USB. Consulta [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarga la ISO de Omarchy](https://omarchy.org/) primero, ponla en una memoria USB (usa [Rufus](https://rufus.ie/) en Windows, [balenaEtcher](https://etcher.balena.io/) en Mac o [caligula](https://github.com/ifd3f/caligula) en Linux) y arranca desde la memoria.

_Debes desactivar Secure Boot y/o TPM en el BIOS. Tienes que desactivarlos para poder instalar Omarchy. Son esquemas de seguridad de Microsoft pensados para Windows y para distribuciones de Linux afiliadas a Microsoft._

Después responde las preguntas de configuración y confírmalas así:

 ![install-config](images/install-config.webp)

Después selecciona una unidad para la instalación, siéntate y disfruta el espectáculo de la instalación. Puede terminarse en menos de un minuto en las máquinas modernas más rápidas, pero no debería tardar más de 5 minutos ni siquiera en una computadora más vieja.

 ![install-done](images/install-done.webp)

¡Ya estás listo para Omarchy!

### ¡Usa un teclado con cable o de 2.4ghz!

El cifrado completo del disco no te permitirá ingresar la contraseña desde un teclado Bluetooth al arrancar. Igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Necesitarás un teclado que use un dongle de 2.4ghz o un cable (¡que además es mucho mejor para la latencia!). ¡A mí personalmente me encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalación para otro propietario

Si estás configurando una máquina para otra persona —un familiar, un nuevo empleado, un comprador—, no deberías responder las preguntas personales en su nombre. Presiona `Ctrl + C` en la primera pantalla del instalador (la selección del teclado) y Omarchy te ofrecerá preparar la máquina para otro propietario. El sistema se instala de inmediato, pero toda la configuración personal —distribución del teclado, nombre de usuario, contraseña— se pospone hasta que la máquina arranque por primera vez. La unidad sigue cifrada, y la contraseña que el nuevo propietario elija en ese primer arranque se convierte también en la contraseña de cifrado. (Una máquina que ya has estado usando también se puede entregar sin reinstalarla; consulta [restablecer la computadora](48-security.md).)

### Instalaciones desatendidas

La ISO también puede instalarse completamente por sí sola —sin teclado, sin asistente— cuando se le entrega su configuración en una segunda unidad. Esa es la forma de tratar a Omarchy como una imagen base para VMs y máquinas de una flota. Consulta [instalaciones desatendidas](51-unattended-installs.md).

### Cifrado

Omarchy siempre se instala con cifrado. Es la opción segura y responsable para cualquier computadora que pueda perderse o ser robada. ¡No quieres que cualquiera que tenga acceso a tu hardware pueda obtener tus datos!

Para una máquina que debe arrancar sin que haya nadie ahí para teclear la contraseña del disco, como una máquina remota o una que le entregaste a un agent, activa en su lugar el [inicio de sesión sin contraseña](48-security.md#passwordless-login).

### Idioma

Omarchy habla 50 idiomas —el mismo conjunto que omarchy.org— y el inglés es el predeterminado. Para cambiarlo, abre el menú de Omarchy y ve a _Setup > Region > Language_, o ejecuta `omarchy language <code>` en una terminal (`omarchy language list` muestra los códigos). El menú, el escritorio y las notificaciones propias de Omarchy cambian de idioma de inmediato, y todas las aplicaciones que abras después también lo siguen. Las aplicaciones que ya estaban abiertas cambian una vez que las reinicias.

Para mantener el idioma pero escribir las fechas, las horas, los números, el dinero, las unidades y los tamaños de papel como se hace en otra región (inglés con fechas europeas y un reloj de 24 horas, por ejemplo), elige una región en _Setup > Region > Formats_, donde cada opción muestra un ejemplo, o ejecuta `omarchy region formats <code>` (`omarchy region formats list` muestra los códigos). _Same as language_ vuelve a los formatos propios del idioma. Al igual que un cambio de idioma, esto alcanza a las aplicaciones que abras después.

Omarchy viene en dos ediciones. La edición China tiene los espejos de Omarchy en China y aplicaciones que funcionan en China continental en lugar de las bloqueadas, con sus atajos de teclado; la edición global es todo lo demás. El instalador elige la edición China a partir de una zona horaria de China continental. Para cambiarla, elige _China_ o _Global_ en _Setup > Region > Edition_, o ejecuta `omarchy region set cn` o `omarchy region set global`. Esto agrega las aplicaciones y los atajos de teclado de la edición y actualiza el sistema desde sus espejos de inmediato; las herramientas de desarrollo como npm, pip y Go lo siguen después de tu próximo reinicio.

### Ayuda si te atoras

Si te atoras, normalmente puedes encontrar a alguien dispuesto a ayudar en el canal _#omarchy-help_ en [el Discord de la comunidad](https://omarchy.org/discord).
