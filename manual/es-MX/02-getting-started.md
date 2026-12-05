# Primeros pasos

Omarchy se instala usando una ISO. Puedes elegir entre una instalación en todo el disco, que se apodera de toda la unidad, o una instalación en espacio libre, que coloca Omarchy en el espacio sin asignar de una unidad — así haces arranque dual junto a Windows u otro sistema operativo (consulta [instalación con arranque dual](50-dual-boot-install.md) — ten en cuenta que primero tendrás que desactivar BitLocker en Windows). De cualquier manera, la instalación siempre está totalmente cifrada, y la opción de todo el disco borrará la unidad seleccionada, ¡así que asegúrate de hacer una copia de seguridad antes de usar una unidad existente!

En una Mac con Apple Silicon, lo instalas desde macOS, sin ISO ni memoria USB. Consulta [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primero [descarga la ISO de Omarchy](https://omarchy.org/), ponla en una memoria USB (usa [Rufus](https://rufus.ie/) en Windows, [balenaEtcher](https://etcher.balena.io/) en Mac, o [caligula](https://github.com/ifd3f/caligula) en Linux) y arranca desde la memoria.

Hay tres ISO, así que elige la de tu máquina:

- **x86** para PCs con un procesador Intel o AMD.
- **ARM** para la NVIDIA DGX Spark, las laptops RTX Spark de ASUS y Dell, y la Raspberry Pi 4.
- **Snapdragon** para laptops con un procesador Qualcomm Snapdragon.

En China continental, descarga en su lugar las ISO de la edición para China desde [omarchy.cn](https://omarchy.cn/).

Omarchy es compatible con Secure Boot, y lo [configuras](48-security.md#secure-boot) una vez que Omarchy está instalado. La memoria USB en sí todavía no puede arrancar con eso activado, así que desactiva **Secure Boot** en los ajustes de tu UEFI antes de arrancar desde la memoria, pero deja **TPM 2.0** activado.

¿Todavía no estás listo para instalar? Presiona `Space` en la pantalla de bienvenida del instalador para probar el escritorio completo de Omarchy sin tocar tus discos. El hardware y los controladores de tu máquina quedan configurados para la sesión, así que puedes probar Wi-Fi, sonido, temas y aplicaciones de verdad.

Luego responde las preguntas de configuración y confírmalas así:

 ![install-config](images/install-config.webp)

Luego selecciona una unidad para tu instalación, siéntate y mira el espectáculo de la instalación. Puede terminar en menos de un minuto en las máquinas modernas más rápidas, pero no debería tardar más de 5 minutos ni siquiera en una computadora más vieja.

 ![install-done](images/install-done.webp)

¡Ya estás listo para usar Omarchy!

### ¡Usa un teclado con cable o de 2.4ghz!

El cifrado de todo el disco no te permitirá ingresar la contraseña desde un teclado Bluetooth al arrancar. Igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Necesitarás un teclado que use un receptor 2.4ghz o un cable (¡que además es mucho mejor para la latencia!). Personalmente me encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard).

### Instalación para otro propietario

Si estás preparando una máquina para otra persona — un familiar, un nuevo empleado, un comprador — no deberías estar respondiendo las preguntas personales en su nombre. Presiona `Ctrl + C` en la primera pantalla del instalador (la de selección de teclado), y Omarchy ofrecerá preparar la máquina para otro propietario. El sistema se instala de inmediato, pero toda la configuración personal — distribución del teclado, nombre de usuario, contraseña — se pospone hasta que la máquina arranca por primera vez. La unidad sigue cifrada, y la contraseña que el nuevo propietario elija en ese primer arranque también se convierte en la contraseña de cifrado. (Una máquina que ya has estado usando también puede entregarse sin reinstalar — consulta [restablecer la computadora](48-security.md).)

### Instalaciones desatendidas

La ISO también puede instalarse por completo sola — sin teclado, sin asistente — cuando recibe su configuración en una segunda unidad. Es la manera de tratar a Omarchy como una imagen base para VMs y máquinas de una flota. Consulta [instalaciones desatendidas](51-unattended-installs.md).

### Cifrado

Omarchy siempre se instala con cifrado. Es la opción segura y responsable para cualquier computadora que pueda perderse o ser robada. ¡No quieres que cualquiera que tenga acceso a tu hardware pueda obtener tus datos!

Para una máquina que tiene que arrancar sin que haya nadie para escribir la contraseña del disco, como una máquina remota o una que le entregaste a un agente, activa en su lugar el [inicio de sesión sin contraseña](48-security.md#passwordless-login).

### Idioma

Omarchy habla 50 idiomas — el mismo conjunto que omarchy.org — y el inglés es el predeterminado. Para cambiar, abre el menú de Omarchy y ve a _Configuración > Región > Idioma_, o ejecuta `omarchy language <code>` en una terminal (`omarchy language list` muestra los códigos). El menú, el escritorio y las notificaciones propias de Omarchy cambian de idioma de inmediato, y cada aplicación que abras después también lo sigue. Las aplicaciones que ya estaban abiertas cambian una vez que las reinicias.

Para mantener el idioma pero escribir fechas, horas, números, dinero, unidades y tamaños de papel como lo hace otra región (inglés con fechas europeas y un reloj de 24 horas, por ejemplo), elige una región en _Configuración > Región > Formatos_, donde cada opción muestra un ejemplo, o ejecuta `omarchy region formats <code>` (`omarchy region formats list` muestra los códigos). _Igual que el idioma_ vuelve a los formatos propios del idioma. Al igual que un cambio de idioma, alcanza a las aplicaciones que abras después.

Omarchy viene en dos ediciones. La edición para China tiene los mirrors de Omarchy para China y aplicaciones que funcionan en China continental en lugar de las bloqueadas, con sus atajos de teclado; la edición global es todo lo demás. El instalador elige la edición para China a partir de una zona horaria de China continental. Para cambiar, elige _China_ o _Global_ en _Configuración > Región > Edición_, o ejecuta `omarchy region set cn` u `omarchy region set global`. Agrega las aplicaciones y los atajos de teclado de la edición y actualiza el sistema desde sus mirrors de inmediato; las herramientas para desarrolladores como npm, pip y Go lo siguen después de tu próximo reinicio.

### Ayuda si te atoras

Si te atoras, normalmente puedes encontrar a alguien dispuesto a ayudar en el canal _#omarchy-help_ en [el Discord de la comunidad](https://omarchy.org/discord).
