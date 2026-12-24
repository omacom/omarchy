# Instalación de Omarchy

En un Mac con Apple Silicon, en cambio, instalas desde macOS, sin ISO ni unidad USB. Consulta [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

En otras máquinas compatibles, Omarchy se instala desde una memoria USB en menos de un minuto en las máquinas modernas más rápidas y en no más de 5 minutos incluso en un ordenador más vieja. La instalación siempre está cifrada por completo, y una instalación en todo el disco borra la unidad seleccionada, así que asegúrate de hacer una copia de seguridad antes de usar una existente.

1. [Descarga la ISO de Omarchy](https://omarchy.org/) para tu máquina (consulta [qué ISO](#which-iso) más abajo).
2. Ponla en una memoria USB. Usa [Rufus](https://rufus.ie/) en Windows, [balenaEtcher](https://etcher.balena.io/) en Mac, o [caligula](https://github.com/ifd3f/caligula) en Linux.
3. Desactiva **Secure Boot** en los ajustes UEFI (la pantalla de firmware que las PC más viejas llaman BIOS), pero deja activado **TPM 2.0**. Omarchy es compatible con Secure Boot, pero la memoria USB en sí aún no puede arrancar con esa opción activada, así que [lo configuras](49-security.md#secure-boot) una vez que Omarchy esté instalado.
4. Arranca desde la memoria USB.
5. Responde las preguntas de configuración y confírmalas así:

![La tabla de revisión del instalador con tus respuestas, con Yes y «No, change it» abajo](images/install-config.webp)

6. Selecciona una unidad para tu instalación, y relájate a ver el espectáculo de la instalación.

![El instalador informando que Omarchy se instaló en 2.51 segundos, con un botón Reboot Now](images/install-done.webp)

¡Ahora estás listo para Omarchy!

¿Todavía no estás listo para instalar? Pulsa `Space` en la pantalla de bienvenida del instalador para probar el escritorio completo de Omarchy sin tocar tus discos. El hardware y los controladores de tu máquina se configuran para la sesión, así que puedes probar Wi-Fi, sonido, temas y aplicaciones de verdad.

### Qué ISO

Hay tres ISO, así que elige la de tu máquina:

- **x86** para PC con un procesador Intel o AMD.
- **ARM** para la NVIDIA DGX Spark, los portátiles RTX Spark de ASUS y Dell, y la Raspberry Pi 4.
- **Snapdragon** para portátiles con un procesador Qualcomm Snapdragon.

En China continental, descarga en su lugar las ISO de la edición para China desde [omarchy.cn](https://omarchy.cn/).

### Disco completo o arranque dual

El instalador ofrece dos tipos de instalación:

- Una **instalación en todo el disco** se apodera de toda la unidad y la borra.
- Una **instalación en espacio libre** pone a Omarchy en el espacio sin asignar de una unidad. Así es como haces arranque dual junto a Windows u otro sistema operativo. Primero tendrás que desactivar BitLocker en Windows. Consulta [instalación con arranque dual](04-dual-boot-install.md).

### ¡Usa un teclado con cable o de 2,4 GHz!

El cifrado de todo el disco no te permitirá introducir la contraseña desde un teclado Bluetooth al arrancar, igual que no puedes usar un teclado Bluetooth para entrar al BIOS en una PC. Necesitarás un teclado que use un dongle de 2.4ghz o un cable (¡que además es mucho mejor para la latencia!). ¡Personalmente me encanta el [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para otro propietario

Si estás configurando una máquina para otra persona (un familiar, un nuevo empleado, un comprador), no deberías responder las preguntas personales en su nombre. Pulsa `Ctrl + C` en la primera pantalla del instalador (la selección del teclado), y Omarchy te ofrecerá preparar la máquina para otro propietario en su lugar.

El sistema se instala de inmediato, pero toda la configuración personal (distribución del teclado, nombre de usuario, contraseña) se pospone hasta que la máquina arranca por primera vez. La unidad sigue cifrada, y la contraseña que el nuevo propietario elija en ese primer arranque también se convierte en la contraseña de cifrado.

Una máquina que ya has estado usando también puede entregarse sin reinstalar. Consulta [restablecer el ordenador](49-security.md).

### Instalaciones desatendidas

La ISO también puede instalarse por completo por sí sola, sin teclado y sin asistente, cuando recibe su configuración en una segunda unidad. Esa es la manera de tratar a Omarchy como imagen base para VM y máquinas de una flota. Consulta [instalaciones desatendidas](06-unattended-installs.md).

### Cifrado

No hay opción para instalar sin cifrado. Es la opción segura y responsable para cualquier ordenador que pueda perderse o ser robado. ¡No quieres que cualquiera con acceso a tu hardware pueda obtener tus datos!

Para una máquina que tiene que arrancar sin nadie ahí para escribir la contraseña del disco, como una máquina remota o una que le entregaste a un agente, activa en su lugar el [inicio de sesión sin contraseña](49-security.md#passwordless-login).

### Idioma

Omarchy habla 51 idiomas. El inglés es el predeterminado. Para cambiarlo, abre el menú de Omarchy y ve a _Configurar > Región > Idioma_, o ejecuta `omarchy language <code>` en una terminal (`omarchy language list` muestra los códigos). El menú, el escritorio y las notificaciones propias de Omarchy cambian de idioma de inmediato, y cada aplicación que abras después también lo seguirá. Las aplicaciones que ya estaban abiertas cambian una vez que las reinicias.

![El menú de Omarchy cambiando entre inglés, catalán, griego, polaco y cingalés](images/language-menu.webp)

Para mantener el idioma pero escribir las fechas, las horas, los números, el dinero, las unidades y los tamaños de papel como lo hace otra región (inglés con fechas europeas y un reloj de 24 horas, por ejemplo), elige una región en _Configurar > Región > Formatos_, donde cada opción muestra un ejemplo, o ejecuta `omarchy region formats <code>` (`omarchy region formats list` muestra los códigos). _Igual que el idioma_ vuelve a los formatos propios del idioma. Al igual que un cambio de idioma, llega a las aplicaciones que abras después.

Omarchy viene en dos ediciones. La edición para China tiene los servidores de descarga de Omarchy en China e incluye aplicaciones que funcionan en China continental en sustitución de las bloqueadas, con sus propios atajos. La edición global es la que se usa en los demás casos. El instalador elige la edición para China si seleccionas una zona horaria de China continental.

Para cambiar, elige _China_ o _Global_ en _Configurar > Región > Edición_, o ejecuta `omarchy region set cn` o `omarchy region set global`. Añade las aplicaciones y los atajos de teclado de la edición y actualiza el sistema desde los servidores de esa edición. Las herramientas de desarrollo como npm, pip y Go usan los servidores correspondientes después de reiniciar.

### Ayuda si te quedas atascado

Si te quedas atascado, normalmente puedes encontrar a alguien dispuesto a ayudar en el canal _#omarchy-help_ en [el Discord de la comunidad](https://omarchy.org/discord).
