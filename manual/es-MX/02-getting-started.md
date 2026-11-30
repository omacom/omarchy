# Primeros pasos

Omarchy se instala usando un ISO. Puedes elegir entre una instalación de disco completo, que se apodera de todo el disco, o una instalación en espacio libre, que coloca Omarchy en el espacio sin asignar de un disco: así haces arranque dual junto a Windows u otro sistema operativo (consulta [instalación de arranque dual](50-dual-boot-install.md) — ten en cuenta que primero tendrás que desactivar BitLocker en Windows). De cualquier forma, la instalación usa cifrado completo por defecto, y la opción de disco completo borrará el disco seleccionado, ¡así que asegúrate de hacer una copia de seguridad antes de usar uno existente!

En una Mac con Apple Silicon, la instalación se hace desde macOS, sin ISO ni memoria USB. Consulta [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarga el ISO de Omarchy](https://omarchy.org/) primero, ponlo en una memoria USB (usa [Rufus](https://rufus.ie/) en Windows, [balenaEtcher](https://etcher.balena.io/) en Mac, o [caligula](https://github.com/ifd3f/caligula) en Linux), y arranca desde la memoria.

_Tienes que desactivar Secure Boot y/o TPM en el BIOS. Tienes que desactivarlos para poder instalar Omarchy. Son esquemas de seguridad de Microsoft pensados para Windows y distribuciones de Linux afiliadas a Microsoft._

Después responde las preguntas de configuración, y confírmalas así:

 ![install-config](images/install-config.webp)

Después selecciona un disco para tu instalación, relájate y mira el espectáculo de la instalación. Puede terminar en menos de un minuto en las máquinas modernas más rápidas, pero no debería tardar más de 5 minutos ni siquiera en una computadora más vieja.

 ![install-done](images/install-done.webp)

¡Ya estás listo para Omarchy!

### ¡Usa un teclado con cable o de 2.4ghz!

El cifrado de disco completo no te permitirá ingresar la contraseña desde un teclado Bluetooth al arrancar. Igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Necesitarás un teclado que use un dongle de 2.4ghz o un cable (¡que además es mucho mejor para la latencia!). ¡A mí personalmente me encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para otro dueño

Si estás configurando una máquina para alguien más —un familiar, un empleado nuevo, un comprador— no deberías responder las preguntas personales en su lugar. Presiona `Ctrl + C` en la primera pantalla del instalador (la selección de teclado), y Omarchy te ofrecerá preparar la máquina para otro dueño. El sistema se instala de inmediato, pero toda la configuración personal —distribución del teclado, nombre de usuario, contraseña— se pospone hasta que la máquina arranca por primera vez. El disco sigue cifrado por defecto, y la contraseña que el nuevo dueño elija en ese primer arranque también se convierte en la contraseña de cifrado. (Una máquina que ya has estado usando también puede entregarse sin reinstalar — consulta [restablecer la computadora](48-security.md).)

### Instalaciones desatendidas

El ISO también puede instalarse completamente por su cuenta —sin teclado, sin asistente— cuando recibe su configuración en un segundo disco. Esa es la forma de tratar a Omarchy como imagen base para VMs y máquinas de una flota. Consulta [instalaciones desatendidas](51-unattended-installs.md).

### Cifrado

Omarchy siempre se instala con cifrado. Es la opción segura y responsable para cualquier computadora que pueda perderse o ser robada. ¡No quieres que cualquiera con acceso a tu hardware pueda quedarse con tus datos!

Para una máquina que tiene que arrancar sin nadie ahí para escribir la contraseña del disco, como una máquina remota o una que le entregaste a un agente, activa en su lugar el [inicio de sesión sin contraseña](48-security.md#passwordless-login).

### Idioma

Omarchy habla 50 idiomas —el mismo conjunto que omarchy.org— y el inglés es el predeterminado. Para cambiarlo, abre el menú de Omarchy y ve a _Configuración > Región > Idioma_, o ejecuta `omarchy language <code>` en una terminal (`omarchy language list` muestra los códigos). El menú, el escritorio y las notificaciones propias de Omarchy cambian de idioma de inmediato, y también lo hace cada aplicación que abras después. Las aplicaciones que ya estaban abiertas cambian cuando las reinicias.

Para mantener el idioma pero escribir las fechas, horas, números, dinero, unidades y tamaños de papel como lo hace otra región (inglés con fechas europeas y un reloj de 24 horas, por ejemplo), elige una región en _Configuración > Región > Formatos_, donde cada opción muestra un ejemplo, o ejecuta `omarchy region formats <code>` (`omarchy region formats list` muestra los códigos). _Igual que el idioma_ vuelve a los formatos propios del idioma. Como un cambio de idioma, alcanza a las aplicaciones que abras después.

Omarchy viene en dos ediciones. La edición de China tiene los mirrors de Omarchy en China, y aplicaciones que funcionan en China continental en lugar de las bloqueadas, con sus atajos de teclado; la edición global es todo lo demás. El instalador elige la edición de China a partir de una zona horaria de China continental. Para cambiar, elige _China_ o _Global_ en _Configuración > Región > Edición_, o ejecuta `omarchy region set cn` o `omarchy region set global`. Agrega las aplicaciones y atajos de teclado de la edición y actualiza el sistema desde sus mirrors de inmediato; las herramientas de desarrollo como npm, pip y Go se ajustan después de tu próximo reinicio. En máquinas ARM, los paquetes del sistema siguen viniendo de los mirrors globales, ya que los de China por ahora solo tienen paquetes x86.

### Ayuda si te atascas

Si te atascas, normalmente puedes encontrar a alguien dispuesto a ayudar en el canal _#omarchy-help_ en [el Discord de la comunidad](https://omarchy.org/discord).
