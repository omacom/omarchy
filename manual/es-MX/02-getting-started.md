# Instalación de Omarchy

En una Mac con Apple Silicon, la instalación se hace desde macOS, sin ISO ni memoria USB. Consulta [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

En otras máquinas compatibles, Omarchy se instala desde una memoria USB en tan solo unos segundos en las máquinas modernas más rápidas y en no más de 30 segundos incluso en una computadora más vieja. La instalación siempre está completamente cifrada, y una instalación de disco completo borra la unidad seleccionada, ¡así que asegúrate de hacer una copia de seguridad antes de usar una existente!

1. [Descarga la ISO de Omarchy](https://omarchy.org/) para tu máquina (consulta [qué ISO](#which-iso) abajo).
2. Ponla en una memoria USB. Usa [Rufus](https://rufus.ie/) en Windows, [balenaEtcher](https://etcher.balena.io/) en Mac o [caligula](https://github.com/ifd3f/caligula) en Linux.
3. Desactiva **Secure Boot** en los ajustes de UEFI (la pantalla de firmware que las PC más viejas llaman BIOS), pero deja **TPM 2.0** activado. Omarchy es compatible con Secure Boot, pero la propia memoria USB todavía no puede arrancar con esa opción activada, así que lo [configuras](49-security.md#secure-boot) una vez que Omarchy esté instalado.
4. Arranca desde la memoria USB.
5. Responde las preguntas de configuración y confírmalas así:

   ![La tabla de revisión del instalador con tus respuestas, con Sí y "No, cambiarlo" abajo](images/install-config.webp)

6. Selecciona una unidad para tu instalación, siéntate y disfruta el espectáculo de la instalación.

   ![El instalador informando que Omarchy se instaló en 2.51 segundos, con un botón Reiniciar ahora](images/install-done.webp)

¡Ya estás listo para usar Omarchy!

¿Todavía no estás listo para instalar? Pulsa `Space` en la pantalla de bienvenida del instalador para probar el escritorio completo de Omarchy sin tocar tus discos. El hardware y los controladores de tu máquina se configuran para la sesión, así que puedes probar Wi-Fi, sonido, temas y aplicaciones de verdad.

### Qué ISO

Hay tres ISO, así que elige la de tu máquina:

- **x86** para PC con un procesador Intel o AMD.
- **ARM** para la NVIDIA DGX Spark, las laptops RTX Spark de ASUS y Dell y la Raspberry Pi 4.
- **Snapdragon** para laptops con un procesador Qualcomm Snapdragon.

En China continental, descarga en su lugar las ISO de la edición para China desde [omarchy.cn](https://omarchy.cn/).

### Disco completo o arranque dual

El instalador ofrece dos tipos de instalación:

- Una **instalación de disco completo** ocupa toda la unidad y la borra.
- Una **instalación en espacio libre** coloca a Omarchy en el espacio sin asignar de una unidad. Así es como puedes tener arranque dual junto a Windows u otro sistema operativo. Primero tendrás que desactivar BitLocker en Windows. Consulta [instalación con arranque dual](04-dual-boot-install.md).

### ¡Usa un teclado con cable o de 2.4ghz!

El cifrado de disco completo no te permitirá ingresar la contraseña desde un teclado Bluetooth al arrancar, igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Necesitarás un teclado que use un dongle de 2.4ghz o un cable (¡que además es mucho mejor para la latencia!). Personalmente, me encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard).

### Instalar para otro dueño

Si estás configurando una máquina para otra persona (un familiar, un empleado nuevo, un comprador), no deberías responder las preguntas personales en su nombre. Pulsa `Ctrl + C` en la primera pantalla del instalador (la selección de teclado) y Omarchy te ofrecerá preparar la máquina para otro dueño.

El sistema se instala de inmediato, pero toda la configuración personal (distribución de teclado, nombre de usuario, contraseña) se pospone hasta que la máquina arranca por primera vez. La unidad sigue cifrada, y la contraseña que el nuevo dueño elija en ese primer arranque también se convierte en la contraseña de cifrado.

Una máquina que ya has estado usando también puede entregarse sin reinstalarla. Consulta [restablecer la computadora](49-security.md).

### Instalaciones desatendidas

La ISO también puede instalarse completamente por sí sola, sin teclado y sin asistente, cuando se le entrega su configuración en una segunda unidad. Esa es la forma de tratar a Omarchy como una imagen base para VM y máquinas de una flota. Consulta [instalaciones desatendidas](06-unattended-installs.md).

### Cifrado

No hay opción para instalar sin cifrado. Es la elección segura y responsable para cualquier computadora que pueda perderse o ser robada. ¡No quieres que cualquier persona con acceso a tu hardware pueda obtener tus datos!

Para una máquina que tiene que arrancar sin que haya nadie ahí para escribir la contraseña del disco, como una máquina remota o una que le entregaste a un agente, activa en su lugar el [inicio de sesión sin contraseña](49-security.md#passwordless-login).

### Ayuda si te quedas atascado

Si te quedas atascado, normalmente puedes encontrar a alguien dispuesto a ayudar en el canal _#omarchy-help_ en [el Discord de la comunidad](https://omarchy.org/discord).
