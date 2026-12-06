# Seguridad

Omarchy se toma la seguridad sumamente en serio. Esto está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_, donde perder una laptop no puede convertirse en una emergencia de seguridad. Desde el primer momento, sin que tengas que configurar nada:

- **La ISO actual de Omarchy cifra tu sistema y tus archivos.** Usa LUKS, el cifrado de disco estándar de Linux. Tu contraseña del disco protege tus archivos si tu computadora se pierde o te la roban. Las instalaciones anteriores podrían haberse configurado sin cifrado.
- **El firewall está activado.** Todo el tráfico entrante está bloqueado excepto lo poco que necesita una red doméstica. Consulta [el firewall](#the-firewall).
- **Las correcciones de seguridad llegan rápido.** Arch, la distribución sobre la que está construido Omarchy, es una distribución rolling, así que una corrección para cualquier vulnerabilidad está disponible en cuanto se empaqueta. Ejecuta `omarchy update` y ya la tienes.
- **Tu software proviene de una lista corta de fuentes.** Consulta [de dónde proviene tu software](#where-your-software-comes-from).

El resto de este capítulo es lo que puedes cambiar: tus contraseñas, cuándo te las pide la máquina, cómo entregar una máquina y Secure Boot. Para el inicio de sesión con huella digital y FIDO2, consulta [autenticación por hardware](38-hardware-authentication.md).

## Cambiar tus contraseñas

Una instalación cifrada tiene dos contraseñas: una desbloquea la unidad al arrancar, la otra es para el inicio de sesión y `sudo`. La configuración hace que sean la misma, y _Update > Password_ en el menú de Omarchy (`Super + Space`) cambia ambas juntas, para que se mantengan iguales. Te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después establece tu contraseña de inicio de sesión para que coincida.

- En una máquina sin cifrado de unidad, cambia solo tu contraseña de inicio de sesión.
- Si un cambio se interrumpe, ejecuta _Update > Password_ de nuevo. Te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con esa.
- Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy drive password` en una terminal.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedirla, sobre todo cuando un agente de IA está haciendo un tramo largo de trabajo del sistema por ti. _Setup > Security > Passwordless Sudo_ te pregunta cuánto tiempo permitir el acceso: **15 minutos**, **1 hora**, **1 día** o **Permanentemente**. Un icono de advertencia rojo aparece junto a los demás indicadores en la barra superior mientras el acceso está activo. Haz clic en él o ejecuta el comando de nuevo para desactivar el acceso. También puedes pasar tu propio número de minutos (de 1 a 1440) con `omarchy security passwordless sudo 30`, o usar `omarchy security passwordless sudo permanent`.

El acceso por tiempo vence automáticamente, incluso inmediatamente después de reanudar de una suspensión que cruzó la fecha límite. Reiniciar la computadora lo termina antes. El acceso permanente sobrevive a los reinicios y se mantiene activado hasta que lo desactives.

Una actualización de Omarchy puede terminar el acceso por tiempo antes de lo previsto. Y si el comando reporta un error de autorización o de limpieza, resuélvelo antes de intentarlo de nuevo: un error no significa que el acceso sin contraseña esté desactivado.

Tenlo claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pregunte. Ese es todo el punto, y también todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor casero o una que le entregaste a un agente. _Setup > Security > Passwordless Login_ pone una clave que desbloquea el disco en la imagen de arranque, para que la máquina arranque directo a tu escritorio, para el **Siguiente arranque**, los **Siguientes 3 arranques** o **Siempre**. Al despertar del modo de suspensión también deja de pedir tu contraseña. Ejecútalo de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites. (Para instalaciones desatendidas de este tipo de máquinas, consulta [instalaciones desatendidas](06-unattended-installs.md).)

## Agente SSH

Si tu clave SSH tiene una contraseña, se te pide cada vez que haces `ssh` o `git push`. Un agente SSH guarda la clave desbloqueada por ti, así que escribes la contraseña una sola vez. Omarchy no ejecuta uno de fábrica, pero activarlo es un solo paso:

1. Elige _Setup > Security > SSH Agent_ en el menú de Omarchy.
2. Cierra sesión y vuelve a iniciarla, para que todas las apps se enteren.

La primera vez que uses una clave con contraseña, un diálogo te la pide, con la opción de recordarla en tu llavero para que no se te vuelva a pedir.

Para desactivarlo, elige _Remove > Services > SSH Agent_, y cierra sesión y vuelve a iniciarla.

Si usas 1Password para tus claves SSH, no necesitas esto. 1Password tiene su propio agente.

## El firewall

El firewall está activado por default y bloquea todo el tráfico entrante, con algunas excepciones:

| Permitido entrante | Por qué |
| --- | --- |
| Puerto 53317 | Uso compartido de archivos con [LocalSend](https://localsend.org/) |
| Multicast DNS (puerto 5353) | Permite que las impresoras y otros dispositivos de tu red se encuentren entre sí. También anuncia el nombre de tu computadora ahí. |
| Ping, DHCP y detección UPnP | Los permisos estándar de UFW, incluido obtener una dirección de tu router |
| Consultas DNS de contenedores de Docker | Se aceptan solo en la dirección del puente de Docker (172.17.0.1), el resolver propio de la computadora, desde los rangos de direcciones privadas que Docker da a sus contenedores |

Hay dos cosas más bloqueadas que quizás esperarías que estuvieran abiertas:

- **SSH está desactivado** hasta que lo actives mediante _Setup > Security > SSHD_, lo que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra fuerza bruta).
- **Docker no puede abrir puertos al mundo por accidente.** Omarchy usa la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos.

## De dónde proviene tu software

Por default, Omarchy solo se apoya en paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM) y su propio Repositorio de Paquetes de Omarchy. Puedes instalar software del AUR, pero la instalación base no lo hace. Solo algunas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes del AUR.

La infraestructura de distribución de Omarchy (las ISO, los paquetes de Omarchy, el mirror de Arch) está alojada en el CDN de Cloudflare, detrás de su protección contra DDoS, lo que la mantiene disponible. Todo está firmado, consulta [claves de firma](#signing-keys).

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a alguien más, no tienes que reinstalarla. Ejecuta _Remove > Factory Reset_ en el menú de Omarchy, escribe `reset` para confirmar, ingresa tu contraseña de cifrado de la unidad si se te pide, y reinicia.

Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación, y borra la identidad de la máquina: conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo dueño ingrese su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Tres cosas que debes saber primero:

- Funciona restaurando la [instantánea](48-system-snapshots.md) base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy.
- El restablecimiento de fábrica no es un borrado seguro. En una unidad sin cifrar borra tus archivos, y en una cifrada cambia la contraseña sin volver a cifrar lo que había ahí. Si los datos eran sensibles, usa el procedimiento de borrado seguro del fabricante de la unidad antes de reinstalar y entregar la máquina.
- Si activaste Secure Boot, [desactívalo](#turn-off-secure-boot) antes del restablecimiento. Una máquina que se movió a systemd-boot para Secure Boot regresa a su gestor de arranque original, así que su siguiente dueño configura Secure Boot desde el inicio.

## Claves de firma

Cada ISO y paquete de Omarchy está firmado, para que puedas comprobar que lo que descargaste es lo que Omarchy publicó. La clave pública para todas las firmas de ISO y paquetes del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene, y es la forma en que cualquier cambio futuro de clave llega a tu máquina.

Puedes encontrar la firma de cualquier lanzamiento de ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Las ISO de la edición de China empiezan con `omarchy-cn` en cambio, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot hace que tu computadora compruebe que el gestor de arranque (el programa pequeño que inicia Omarchy) y el kernel están firmados antes de iniciarlos, para que nada alterado pueda cargarse al arrancar. No lo necesitas para el uso diario, pero algunos juegos sí, como [Fortnite](23-gaming.md#fortnite).

Funciona en la mayoría de las PC Intel y AMD, y en máquinas ARM64 con UEFI con TPM 2.0, ARM SMMU y el kernel ARM64 firmado (`linux-omarchy-efi-signed`, como las laptops Snapdragon compatibles). No está disponible en Macs, la Raspberry Pi, la Steam Deck, la HP ZBook Ultra G3a 16, ni en máquinas ARM sin TPM 2.0 o sin gestión de claves de Secure Boot en UEFI. La ZBook necesita una solución alternativa para el modo de suspensión que entra en conflicto con Secure Boot.

La forma más fácil de configurarlo es _Setup > Security > Secure Boot_ en el menú de Omarchy (`Super + Space`), que te guía por todo lo siguiente y se vuelve a abrir después de cada reinicio. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación. Los pasos siguientes son lo mismo hecho a mano.

Varios pasos ocurren en tu configuración UEFI, la pantalla de configuración del firmware que antes se llamaba BIOS. `systemctl reboot --firmware-setup` reinicia directo ahí.

### Antes de empezar

Ten en cuenta a qué renuncias:

- La hibernación no funciona mientras Secure Boot está activado.
- Algunas instantáneas anteriores no se pueden restaurar.

Luego revisa cada uno de estos puntos:

- **¿Windows con BitLocker?** [Suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- **¿Está actualizado?** Ejecuta `omarchy update` y reinicia si te lo pide.
- **¿TPM 2.0 e IOMMU activados?** En tu configuración UEFI, activa **TPM 2.0**, el chip de seguridad de tu computadora (a menudo llamado Intel PTT o AMD fTPM), e **IOMMU**, que delimita qué pueden alcanzar los dispositivos en la memoria (Intel VT-d o AMD-Vi).
- **¿Puedes borrar las claves de Secure Boot?** Tu configuración UEFI debe permitírtelo. Algunas laptops, como muchas Razer Blades, no lo permiten y aún no pueden usar Secure Boot.
- **¿Cuál gestor de arranque?** Ejecuta `omarchy boot backend`. Si dice `limine`, tienes que usar el menú en lugar de los pasos siguientes, porque primero mueve tu computadora a systemd-boot, el gestor de arranque que necesita Secure Boot. Eso toma dos reinicios y no se puede deshacer. El cambio borra tus instantáneas anteriores, y Windows podría desaparecer del menú de arranque, así que asegúrate de que el menú de arranque propio de tu computadora pueda iniciar Windows antes de empezar.

### Activar Secure Boot

1. Comprueba si tu computadora está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si reporta un problema, corrígelo (consulta [Solución de problemas](#troubleshooting)) y ejecuta la comprobación de nuevo.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus claves, o administras tus claves con `sbctl`, salta al paso 3. Si dependes de otras claves personalizadas de Secure Boot, detente aquí y consulta con quien administre esas claves. Borrarlas puede impedir que otro sistema operativo arranque. En caso contrario, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las claves de Secure Boot como se muestra en la tabla siguiente, luego guarda y sal.

3. De vuelta en Omarchy, registra las claves de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En la Snapdragon X2 HP OmniBook Ultra 14, reinicia directo en la configuración UEFI con `systemctl reboot --firmware-setup` y establece **Secure Boot** en **Enabled** antes de arrancar Omarchy. En el primer arranque inmediatamente después de **Clear All Secure Boot Keys**, el firmware de HP puede borrar las claves recién registradas una vez (incluso cuando se entra a UEFI directamente); si UEFI sigue mostrando **Platform Key: Not Enrolled**, sal sin guardar, registra de nuevo una vez más y luego activa **Secure Boot** en UEFI. En otros modelos, reinicia normalmente.

4. La mayoría de las computadoras activan Secure Boot por sí mismas después de esto. Si la tuya no lo hace, actívalo en tu configuración UEFI. En tarjetas ASUS, establece también **OS Type** en **Windows UEFI Mode**.

5. Comprueba que funcione. Cada línea debería decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las claves de Secure Boot

Elige la opción que borre **todas** las claves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres de los menús varían entre modelos, así que consulta el manual de tu computadora si no la encuentras.

| Marca | Dónde encontrarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, luego **Delete All Keys**. Deja Custom Mode activado. Si después la pantalla se queda en negro al arrancar en una computadora de escritorio con una tarjeta gráfica, conecta el monitor a la tarjeta madre en cambio. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, desactiva **Provision Factory Default Keys**, luego _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Reset to Setup Mode_. Responde no si ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, luego confirma cuando reinicies. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

BitLocker es el cifrado de disco de Windows, y puede exigir su clave de recuperación cuando cambia la configuración de arranque. Así que si también usas Windows con BitLocker, suspéndelo mientras configuras Secure Boot. (Suspenderlo es suficiente aquí. Instalar Omarchy junto a Windows es distinto: para eso, BitLocker tiene que estar [desactivado por completo](04-dual-boot-install.md#bitlocker).)

Primero, guarda tu clave de recuperación de 48 dígitos en algún lugar distinto a esta computadora. Luego, antes de cambiar cualquier configuración UEFI, abre una terminal como administrador en Windows y ejecuta:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Cuando estés listo para volver a activar BitLocker, inicia Windows desde el menú de arranque propio de tu computadora y ejecuta esto en una terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactivar Secure Boot

1. Si usas Windows con BitLocker, [suspéndelo](#windows-and-bitlocker) primero.
2. Reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup` y establece **Secure Boot** en **Disabled**.
3. De vuelta en Omarchy, ejecuta:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Solución de problemas

| Problema | Solución |
|---|---|
| La comprobación menciona módulos DKMS | Los módulos DKMS son controladores que tu computadora compiló por sí misma, y Secure Boot no puede cargarlos. Elimina el paquete `-dkms` que nombra y su carpeta sobrante en `/var/lib/dkms`, o reemplázalo con la versión firmada de Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles de Xbox, ejecuta `omarchy install gaming xbox-controllers`. Los controladores firmados necesitan que `linux-omarchy` sea tu único kernel, y que no esté retenido de las actualizaciones. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) en tu configuración UEFI. Si hay una configuración de banco PCR, elige **SHA-256**. |
| IOMMU no está disponible | Activa **Intel VT-d** o **AMD-Vi** en tu configuración UEFI. |
| `iommu.passthrough=0 missing or overridden` | Ejecuta `sudo omarchy boot rebuild` y reinicia. |
| Un error de clave `immutable` durante el registro | Es posible que tu firmware solo haya borrado una clave. Si estás configurando con claves nuevas, usa la opción que borra **todas** las claves de Secure Boot. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En tarjetas ASUS, establece también **OS Type** en **Windows UEFI Mode**. |
| Un error de `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta listada en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy boot rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |
