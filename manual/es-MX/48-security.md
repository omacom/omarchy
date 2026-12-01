# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Esto está pensado para ser un sistema operativo que puedes usar para hacer _Trabajo Real_ en el _Mundo Real_. Donde perder una laptop no puede convertirse en una emergencia de seguridad. Así que esto es lo que hacemos:

1. *El cifrado completo del disco está siempre activado*: Este es el paso más importante para asegurar la protección física de tus datos. Si tu computadora se pierde o te la roban, los datos están totalmente cifrados usando el estándar LUKS (Linux Unified Key Setup).
2. *El firewall está activado por defecto*: Todo el tráfico entrante está bloqueado por defecto, con unas pocas excepciones: el puerto 53317 para [LocalSend](https://localsend.org/); las consultas DNS al propio resolvedor de la computadora en la dirección del puente de Docker (172.17.0.1), aceptadas desde los rangos de direcciones privadas que Docker asigna a sus contenedores; y DNS multicast (puerto 5353), que permite que las impresoras y otros dispositivos de tu red se encuentren entre sí y también anuncia ahí el nombre de tu computadora. Además de eso, el firewall mantiene las concesiones estándar de UFW para ping, obtener una dirección de tu router (DHCP) y descubrimiento UPnP. Incluso ssh está desactivado hasta que lo actives en _Setup > Security > SSHD_, que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra ataques de fuerza bruta). Incluso restringimos el acceso a Docker usando la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos accidentalmente al mundo.
3. *Arch siempre tiene las actualizaciones más recientes*: Arch, la distro subyacente sobre la que está construido Omarchy, es una distribución rolling. Esto significa que cualquier vulnerabilidad de seguridad que se descubra y se parchee en cualquier paquete está disponible rápidamente para instalarla usando `omarchy-update`. De esa forma, siempre estás ejecutando las versiones más recientes y seguras de todo.
4. *Omarchy mantiene sus propios paquetes y mirror*: Omarchy solo depende, por defecto, de paquetes de los repositorios core/extra/multilib de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Omarchy Package Repository. Puedes instalar software directamente desde AUR, pero la instalación base no lo hace — solo unas pocas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes desde AUR.
5. *Cloudflare nos protege de DDoS*: La infraestructura de distribución de Omarchy — las ISO, los paquetes de Omarchy, el mirror de Arch — está protegida detrás del formidable escudo contra DDoS de Cloudflare y alojada en su CDN. Esto proporciona una disponibilidad excelente.

## Cambiar tus contraseñas

Tienes dos contraseñas en una instalación cifrada: la que desbloquea la unidad al arrancar, y la que usas para iniciar sesión y con `sudo`. La configuración inicial hace que ambas sean la misma. _Update > Password_ en el menú de Omarchy cambia ambas a la vez, para que sigan siendo la misma: te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después establece tu contraseña de inicio de sesión para que coincida. Sin cifrado de la unidad, cambia solo tu contraseña de inicio de sesión. Si un cambio se interrumpe, ejecuta _Update > Password_ de nuevo: te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con esa. Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy-drive-password` en una terminal.

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a alguien más, no tienes que reinstalarla. Ejecuta _Remove > Factory Reset_ en el menú de Omarchy, escribe `reset` para confirmar, introduce tu contraseña de cifrado de la unidad si te la pide, y reinicia. Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación, y elimina la identidad de la máquina — conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo dueño introduzca su propio nombre, contraseña y contraseña de cifrado.

Funciona restaurando la instantánea base que crea el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy. Y en una unidad instalada sin cifrado, como lo permitían los instaladores anteriores, un restablecimiento es una eliminación en lugar de un borrado seguro, así que si los datos eran sensibles, haz una instalación limpia en su lugar.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedir la contraseña, con mayor frecuencia cuando un agente de IA está haciendo un largo tramo de trabajo del sistema por ti. _Setup > Security > Passwordless Sudo_ te pregunta cuánto tiempo permitir el acceso: **15 minutos**, **1 hora**, **1 día** o **Permanentemente**. Un ícono rojo de advertencia aparece junto a los demás indicadores de la barra de menú mientras el acceso está activo. Haz clic en él o ejecuta el comando de nuevo para desactivar el acceso. También puedes pasar tu propio número de minutos (de 1 a 1440) con `omarchy-sudo-passwordless 30`, o usar `omarchy-sudo-passwordless permanent`.

El acceso con tiempo limitado expira automáticamente, incluso inmediatamente después de reanudar desde una suspensión que cruzó la fecha límite. Reiniciar la computadora lo termina antes. El acceso permanente sobrevive a los reinicios y permanece activado hasta que lo desactives.

Actualizar o eliminar el paquete de configuración de Omarchy termina cualquier concesión temporal antes de que cambie su soporte de expiración. Si el comando reporta un error de autorización o de limpieza, resuélvelo antes de intentar habilitar otra concesión; un error no significa que el acceso sin contraseña esté inactivo.

Tenlo bien claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pregunte. Ese es todo el punto, y también es todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa o una que le entregaste a un agente. _Setup > Security > Passwordless Login_ pone una clave que desbloquea el disco en la imagen de arranque, para que la máquina arranque directo a tu escritorio, para el **Siguiente arranque**, los **Siguientes 3 arranques** o **Siempre**. Al despertar de la suspensión también deja de pedirte tu contraseña. Ejecútalo de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites.

## Claves de firma

La clave pública para todas las firmas de las ISO y el paquete del repo de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene y se usará para desplegar cualquier posible actualización sin problemas.

Puedes encontrar la firma de cualquier versión ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
