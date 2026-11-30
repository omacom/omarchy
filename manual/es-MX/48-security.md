# Seguridad

Omarchy se toma la seguridad sumamente en serio. Esto está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_. Donde perder una laptop no pueda convertirse en una emergencia de seguridad. Así que esto es lo que hacemos:

1. *El cifrado de disco completo siempre está activado*: Este es el paso más importante para asegurar la protección física de tus datos. Si tu computadora se pierde o te la roban, los datos están totalmente cifrados usando LUKS estándar (Linux Unified Key Setup).
2. *El firewall está activado por defecto*: Todo el tráfico entrante está bloqueado por defecto, con algunas excepciones: el puerto 53317 para [LocalSend](https://localsend.org/); las consultas DNS al resolutor propio de la computadora en la dirección del puente de Docker (172.17.0.1), aceptadas desde los rangos de direcciones privadas que Docker asigna a sus contenedores; y DNS multicast (puerto 5353), que permite que las impresoras y otros dispositivos de tu red se encuentren entre sí y también anuncia ahí el nombre de tu computadora. Además de esas, el firewall mantiene los permisos estándar de UFW para ping, obtener una dirección de tu router (DHCP) y descubrimiento UPnP. Incluso ssh está desactivado hasta que lo actives vía _Configuración > Seguridad > SSHD_, lo que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra ataques de fuerza bruta). Incluso restringimos el acceso a Docker usando la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos accidentalmente al mundo.
3. *Arch siempre tiene las actualizaciones más recientes*: Arch, la distribución subyacente en la que está construido Omarchy, es una distribución rolling. Esto significa que cualquier vulnerabilidad de seguridad que se descubra y se parchee en cualquier paquete estará disponible rápidamente para instalarse usando `omarchy-update`. De esa manera, siempre estás ejecutando las versiones más recientes y seguras de todo.
4. *Omarchy mantiene sus propios paquetes y mirror*: Por defecto, Omarchy solo depende de paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM, además de Asahi ALARM en Apple Silicon) y de su propio Omarchy Package Repository. Puedes instalar software directamente desde AUR, pero la instalación base no lo hace: solo unas cuantas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes de AUR.
5. *Cloudflare nos protege contra DDoS*: La infraestructura de distribución de Omarchy —las ISO, los paquetes de Omarchy, el mirror de Arch— está protegida detrás del formidable escudo contra DDoS de Cloudflare y alojada en su CDN. Esto brinda una disponibilidad excelente.

## Cambiar tus contraseñas

En una instalación cifrada tienes dos contraseñas: la que desbloquea la unidad al arrancar y la que usas para iniciar sesión y para `sudo`. La configuración inicial hace que sean la misma. _Actualizar > Contraseña_ en el menú de Omarchy cambia ambas a la vez, para que sigan siendo la misma: pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después establece tu contraseña de inicio de sesión para que coincida. Sin cifrado de unidad, cambia solo tu contraseña de inicio de sesión. Si un cambio se interrumpe, ejecuta _Actualizar > Contraseña_ otra vez: pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con ella. Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy-drive-password` en una terminal.

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a otra persona, no tienes que reinstalarla. Ejecuta _Eliminar > Restablecimiento de fábrica_ en el menú de Omarchy, escribe `reset` para confirmar, introduce tu contraseña de cifrado de la unidad si se te pide y reinicia. Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, descarta todos los paquetes y cambios del sistema que hiciste desde la instalación y borra la identidad de la máquina: conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer inicio, listo para que su nuevo propietario introduzca su propio nombre, contraseña y contraseña de cifrado.

Funciona restaurando la instantánea base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy. Y en una unidad instalada sin cifrado, como permitían los instaladores anteriores, un restablecimiento es una eliminación en lugar de un borrado seguro, así que si los datos eran sensibles, haz una instalación limpia en su lugar.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedir la contraseña, con mayor frecuencia cuando un agente de IA está haciendo un tramo largo de trabajo del sistema por ti. _Configuración > Seguridad > Sudo sin contraseña_ pregunta durante cuánto tiempo permitir el acceso: **15 minutos**, **1 hora**, **1 día** o **Permanentemente**. Aparece un icono rojo de advertencia junto a los demás indicadores de la barra de menús mientras el acceso esté activo. Haz clic en él o ejecuta el comando otra vez para desactivar el acceso. También puedes pasar tu propio número de minutos (de 1 a 1440) con `omarchy-sudo-passwordless 30`, o usar `omarchy-sudo-passwordless permanent`.

El acceso por tiempo vence automáticamente, incluso inmediatamente después de reanudar desde una suspensión que haya cruzado la fecha límite. Reiniciar la computadora lo termina antes. El acceso permanente sobrevive a los reinicios y permanece activado hasta que lo desactives.

Actualizar o eliminar el paquete de configuración de Omarchy termina cualquier concesión temporal antes de que cambie su soporte de vencimiento. Si el comando reporta un error de autorización o de limpieza, resuélvelo antes de intentar activar otra concesión; un error no significa que el acceso sin contraseña esté inactivo.

Tenlo bien claro: mientras esté activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se te pregunte. Ese es todo el punto, y también todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa o una que le entregaste a un agente. _Configuración > Seguridad > Inicio de sesión sin contraseña_ pone una clave que desbloquea el disco en la imagen de arranque, para que la máquina arranque directamente a tu escritorio, para **El siguiente arranque**, **Los siguientes 3 arranques** o **Siempre**. Al despertar de la suspensión también deja de pedirte tu contraseña. Ejecútalo otra vez para desactivarlo, lo que elimina la clave del disco.

Mientras esté activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites.

## Claves de firma

La clave pública para todas las firmas de las ISO y del paquete del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene y se usará para desplegar cualquier posible actualización sin complicaciones.

Puedes encontrar la firma de cualquier versión de la ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
