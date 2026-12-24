# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_, donde perder una laptop no puede convertirse en una emergencia de seguridad. Desde el primer momento, sin que tengas que configurar nada:

- **La ISO actual de Omarchy cifra tu sistema y tus archivos.** Usa LUKS, el cifrado de disco estándar de Linux. Tu contraseña del disco protege tus archivos si pierdes tu computadora o te la roban. Las instalaciones más antiguas pudieron haberse configurado sin cifrado.
- **El firewall está activado.** Todo el tráfico entrante está bloqueado, excepto lo poco que necesita una red doméstica. Consulta [el firewall](#the-firewall).
- **Las correcciones de seguridad llegan rápido.** Arch, la distribución en la que se basa Omarchy, es una distribución rolling, así que una corrección para cualquier vulnerabilidad está disponible en cuanto se empaqueta. Ejecuta `omarchy update` y ya la tienes.
- **Tu software viene de una lista corta de fuentes.** Consulta [de dónde viene tu software](#where-your-software-comes-from).

El resto de este capítulo trata de lo que puedes cambiar: tus contraseñas, cuándo la máquina las pide, cómo entregar una máquina a otra persona y Secure Boot. Para el inicio de sesión con huella digital y FIDO2, consulta [autenticación por hardware](38-hardware-authentication.md).

## Cambiar tus contraseñas

Una instalación cifrada tiene dos contraseñas: una desbloquea la unidad al arrancar y la otra es para iniciar sesión y para `sudo`. La configuración inicial hace que sean la misma, y _Update > Password_ en el menú de Omarchy (`Super + Space`) cambia ambas juntas, para que sigan siendo la misma. Te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después establece tu contraseña de inicio de sesión para que coincida.

- En una máquina sin cifrado de unidad, solo cambia tu contraseña de inicio de sesión.
- Si un cambio se interrumpe, ejecuta _Update > Password_ otra vez. Te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con esa misma.
- Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy drive password` en una terminal.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedir la contraseña, sobre todo cuando un agente de IA está haciendo un tramo largo de trabajo del sistema por ti. _Setup > Security > Passwordless Sudo_ activa eso, y se queda activado, también entre reinicios, hasta que lo desactivas. Todo ese tiempo hay un ícono rojo de advertencia junto a los demás indicadores en la barra superior. Haz clic en él, o ejecuta el comando otra vez, para desactivar sudo sin contraseña. Desde una terminal, es `omarchy security passwordless sudo`.

Si el comando reporta un error de autorización o de limpieza, resuélvelo antes de intentarlo otra vez: un error no significa que sudo sin contraseña esté desactivado.

Tenlo muy claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer lo que sea como root sin que se le pregunte. Ese es todo el punto, y también es todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa o una que le entregaste a un agente. _Setup > Security > Passwordless Login_ coloca una clave que desbloquea el disco dentro de la imagen de arranque, para que la máquina arranque directo a tu escritorio. Despertar del modo de suspensión también deja de pedirte tu contraseña. Se queda activado, con un ícono rojo de advertencia en la barra superior, hasta que haces clic en ese ícono o lo ejecutas otra vez para desactivarlo, lo que quita la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites. (Para instalaciones desatendidas de este tipo de máquinas, consulta [instalaciones desatendidas](06-unattended-installs.md).)

## Claves SSH

Toda computadora con un TPM, el chip de seguridad integrado en la mayoría de las laptops desde 2016, puede tener su propia clave SSH, vinculada a ese chip. Nunca se copia nada secreto entre tus computadoras, y perder una laptop significa quitar una sola clave. Ejecuta `omarchy security ssh key` para ver la clave pública de esta computadora. La primera vez, crea una.

La clave funciona sin frase de contraseña ni avisos, y su archivo no sirve en ninguna otra máquina, así que no se puede copiar y usar en otro lado. Un programa que se ejecute como tú en esta computadora sí puede usarla mientras se está ejecutando. Las claves TPM son ECDSA, no Ed25519, y tanto GitHub como OpenSSH las aceptan.

Una computadora sin TPM, como una Mac con Apple Silicon, no recibe ninguna clave de Omarchy. Trae la tuya, con una frase de contraseña.

Para usar la clave entre tus computadoras, inicia sesión con `gh auth login` para que aparezcan Publish y Revoke en el menú SSH.

1. Elige _Setup > Security > SSH > Publish SSH Key to GitHub_ en cada computadora, o ejecuta `omarchy security ssh publish`. Crea la clave si todavía no hay una, la copia y abre la página de GitHub para agregarla. Ponle como título el nombre de la computadora, para que puedas distinguirlas. Eso también es lo que te permite hacer `git push` por SSH.
2. En una computadora en la que quieras iniciar sesión, elige _Setup > Security > SSH > Allow SSH Logins_ y elige tomar tus claves desde GitHub.
3. Cuando agregues o retires una computadora, elige _Setup > Security > SSH > Sync SSH Keys from GitHub_ (o ejecuta `omarchy security ssh sync`) en aquellas en las que inicias sesión. Agrega las claves publicadas desde entonces y quita las que hayas eliminado de GitHub. Las claves que agregaste a mano se dejan en paz. Cada cuenta queda fijada a su ID de cuenta de GitHub, así que si alguna vez otra persona se queda con tu nombre de usuario, la sincronización se niega en lugar de dejar entrar sus claves. Después de cambiar el nombre de tu propia cuenta, sincroniza el nombre nuevo.

Para retirar una computadora, o bloquear una que perdiste, elige _Setup > Security > SSH > Revoke SSH Key on GitHub_ (o ejecuta `omarchy security ssh revoke`). Abre la página de GitHub con tus claves y muestra la huella de esta computadora, para que puedas eliminar la correcta, y luego sincroniza como en el paso 3. Si eliminas la última clave de tu cuenta de GitHub, la sincronización se niega en lugar de dejarte fuera, así que quita su línea `github:` de `~/.ssh/authorized_keys` a mano.

Si cada clave de una cuenta sincronizada ya tiene restricciones locales de SSH, la sincronización registra su ID de cuenta de GitHub en un comentario `# omarchy-ssh-sync` en `~/.ssh/authorized_keys`. Quita ese comentario para dejar de sincronizar y conservar tus claves restringidas.

GitHub elimina las claves que no se han usado con él durante un año. Una computadora que solo inicia sesión en tus otras computadoras desaparecerá de esa manera, y la siguiente sincronización le quitará el acceso.

## Agente SSH

En una computadora con TPM, Omarchy ejecuta un agente SSH desde el primer momento: el agente TPM, que guarda la clave de esta computadora. Las demás claves que agregas con `ssh-add` pasan al propio agente de OpenSSH detrás de él, así que un solo agente sirve para ambos, y escribes la frase de contraseña de una clave una vez por inicio de sesión.

Si antes configuraste el agente gcr anterior, Omarchy lo dejó en paz. Elige _Setup > Security > SSH > Switch SSH to TPM_ para cambiarte, y luego cierra sesión y vuelve a iniciarla. Crea la clave de esta computadora y, si `~/.ssh/config` manda ssh a gcr, apunta esa línea al agente TPM y conserva el archivo anterior como `~/.ssh/config.bak`. Ejecuta `ssh-add path/to/private-key` después de cada inicio de sesión para desbloquear una clave que gcr solía desbloquear desde tu llavero.

Si usas 1Password para SSH, su línea `IdentityAgent` en `~/.ssh/config` manda ssh más allá de la clave de esta computadora, y `omarchy security ssh key` te lo dice. Quita esa línea para usar la clave TPM, o conserva ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` muestra cómo dejar que el agente TPM también llegue a las claves de 1Password.

## El firewall

El firewall está activado por default y bloquea todo el tráfico entrante, con algunas excepciones:

| Permitido entrante | Por qué |
| --- | --- |
| Puerto 53317 | Compartir archivos con [LocalSend](https://localsend.org/) |
| Multicast DNS (puerto 5353) | Permite que las impresoras y otros dispositivos de tu red se encuentren entre sí. También anuncia el nombre de tu computadora ahí. |
| Ping, DHCP y detección UPnP | Los permisos estándar de UFW, incluido obtener una dirección de tu router |
| Consultas DNS desde contenedores Docker | Se aceptan solo en la dirección del puente Docker (172.17.0.1), el resolver de la propia computadora, desde los rangos de direcciones privadas que Docker da a sus contenedores |

Otras dos cosas están bloqueadas aunque quizá esperarías que estuvieran abiertas:

- **SSH está desactivado** hasta que lo activas mediante _Setup > Security > SSH > Allow SSH Logins_, lo que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra fuerza bruta). _Stop SSH Logins_ en el mismo menú lo desactiva otra vez.
- **Docker no puede abrir puertos al mundo por accidente.** Omarchy usa la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos.

## De dónde viene tu software

Por default, Omarchy solo depende de paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Omarchy Package Repository. Puedes instalar software desde AUR, pero la instalación base no lo hace. Solo algunas instalaciones opcionales, como los navegadores de terceros, toman cosas de AUR.

La infraestructura de distribución de Omarchy (las ISO, los paquetes de Omarchy, el mirror de Arch) está alojada en el CDN de Cloudflare, detrás de su protección contra DDoS, lo que la mantiene disponible. Todo está firmado; consulta [claves de firma](#signing-keys).

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a otra persona, no tienes que reinstalarla. Ejecuta _Remove > Factory Reset_ en el menú de Omarchy, escribe `reset` para confirmar, ingresa tu contraseña de cifrado de la unidad si se te pide y reinicia.

Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación y limpia la identidad de la máquina: conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo dueño ingrese su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Tres cosas que debes saber antes:

- Funciona restaurando la [instantánea](48-system-snapshots.md) base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy.
- El restablecimiento de fábrica no es un borrado seguro. En una unidad sin cifrar elimina tus archivos, y en una cifrada cambia la contraseña sin volver a cifrar lo que había ahí. Si los datos eran sensibles, usa el procedimiento de borrado seguro del fabricante de la unidad antes de reinstalar y entregar la máquina.
- Si activaste Secure Boot, [desactívalo](#turn-off-secure-boot) antes del restablecimiento. Una máquina que se cambió a systemd-boot para Secure Boot vuelve a su bootloader original, así que su siguiente dueño configura Secure Boot desde el principio.

## Claves de firma

Cada ISO y paquete de Omarchy está firmado, para que puedas comprobar que lo que descargaste es lo que Omarchy publicó. La clave pública para todas las firmas de las ISO y los paquetes del repo de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene, y es la manera en que cualquier cambio futuro de clave llegará a tu máquina.

Puedes encontrar la firma de cualquier versión ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Las ISO de la edición de China empiezan con `omarchy-cn` en su lugar, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot hace que tu computadora compruebe que el bootloader (el programita que inicia Omarchy) y el kernel están firmados antes de iniciarlos, para que nada manipulado pueda cargarse al arrancar. No lo necesitas para el uso diario, pero algunos juegos sí, como [Fortnite](23-gaming.md#fortnite).

Funciona en la mayoría de las PC Intel y AMD, y en máquinas UEFI ARM64 con TPM 2.0, ARM SMMU y el kernel ARM64 firmado (`linux-omarchy-efi-signed`, como las laptops Snapdragon compatibles). No está disponible en Macs, la Raspberry Pi, la Steam Deck, la HP ZBook Ultra G3a 16, ni en máquinas ARM sin TPM 2.0 o sin gestión de claves UEFI Secure Boot. La ZBook necesita una solución alternativa para la suspensión que entra en conflicto con Secure Boot.

La manera más fácil de configurarlo es _Setup > Security > Secure Boot_ en el menú de Omarchy (`Super + Space`), que te guía por la configuración y se vuelve a abrir después de cada reinicio. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación. Los pasos de abajo son lo mismo hecho a mano. En placas MSI, revisa también el ajuste preestablecido del firmware en el paso 4 de [Activar Secure Boot](#turn-on-secure-boot).

Varios pasos ocurren en tu configuración UEFI, la pantalla de configuración del firmware que antes se llamaba BIOS. `systemctl reboot --firmware-setup` reinicia directo ahí.

### Antes de empezar

Ten claro a qué renuncias:

- La hibernación no funciona mientras Secure Boot está activado.
- Algunas instantáneas más antiguas no se pueden restaurar.

Luego revisa cada uno de estos puntos:

- **¿Windows con BitLocker?** [Suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- **¿Estás al día?** Ejecuta `omarchy update` y reinicia si te lo pide.
- **¿TPM 2.0 e IOMMU están activados?** En tu configuración UEFI, activa **TPM 2.0**, el chip de seguridad de tu computadora (a menudo llamado Intel PTT o AMD fTPM), e **IOMMU**, que delimita a qué pueden acceder los dispositivos en la memoria (Intel VT-d o AMD-Vi).
- **¿Puedes borrar las claves de Secure Boot?** Tu configuración UEFI debe permitírtelo. Algunas laptops, como muchas Razer Blades, no lo permiten y todavía no pueden usar Secure Boot.
- **¿Sigues en Limine con un disco MBR?** Antes de que Omarchy pueda cambiar a systemd-boot para Secure Boot, el disco que contiene tu partición del sistema EFI debe usar GPT. El cambio se detiene antes de hacer cambios si encuentra MBR (`dos`).
- **¿Qué bootloader tienes?** Ejecuta `omarchy boot backend`. Si dice `limine`, tienes que usar el menú en lugar de los pasos de abajo, porque primero cambia tu computadora a systemd-boot, el bootloader que Secure Boot necesita. Eso toma dos reinicios y no se puede deshacer. El cambio elimina tus instantáneas más antiguas, y Windows puede desaparecer del menú de arranque, así que asegúrate de que el propio menú de arranque de tu computadora pueda iniciar Windows antes de empezar.

### Activar Secure Boot

1. Revisa si tu computadora está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si reporta un problema, resuélvelo (consulta [Solución de problemas](#troubleshooting)) y ejecuta la comprobación otra vez.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus claves, o administras tus claves con `sbctl`, salta al paso 3. Si dependes de otras claves personalizadas de Secure Boot, detente aquí y consúltalo con quien administre esas claves. Borrarlas puede impedir que otro sistema operativo arranque. Si no, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las claves de Secure Boot como se muestra en la tabla de abajo, y luego guarda y sal.

3. Ya de vuelta en Omarchy, registra las claves de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En la Snapdragon X2 HP OmniBook Ultra 14, reinicia directo en la configuración UEFI con `systemctl reboot --firmware-setup` y establece **Secure Boot** en **Enabled** antes de arrancar Omarchy. En el primer arranque inmediatamente después de **Clear All Secure Boot Keys**, el firmware de HP puede borrar una vez las claves recién registradas (incluso al entrar directo a UEFI); si UEFI todavía muestra **Platform Key: Not Enrolled**, sal sin guardar, vuelve a registrarlas una vez más y luego activa **Secure Boot** en UEFI. En otros modelos, reinicia de manera normal.

4. La mayoría de las computadoras activan Secure Boot por sí solas después de esto. Si la tuya no lo hace, actívalo en tu configuración UEFI. En placas ASUS, establece también **OS Type** en **Windows UEFI Mode**.

   En placas MSI, si tu configuración UEFI tiene una opción **Secure Boot Preset**, asegúrate de que esté establecida en **Maximum Security**, incluso si Secure Boot se activó automáticamente. Haz esto antes de reanudar BitLocker si lo suspendiste. El ajuste preestablecido **Hardware/OS Compatibility** puede permitir componentes de arranque que no pasan las comprobaciones de firma.

5. Comprueba que está funcionando. Cada línea debe decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las claves de Secure Boot

Elige la opción que borra **todas** las claves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres de los menús varían entre modelos, así que consulta el manual de tu computadora si no la encuentras.

| Marca | Dónde encontrarla |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode** y luego **Delete All Keys**. Deja Custom Mode activado. En modelos con un menú _Security_ de InsydeH2O (como la XPS 13 DX13260), establece **Secure Boot** en **Enabled**, **Select Secure Mode** en **Audit Mode**, y luego en _Expert Key Management_ activa **Custom Mode** y establece **Delete all Keys** en **YES**; acepta cualquier código de confirmación que se muestre al reiniciar. Consulta [Solución de problemas](#troubleshooting). Si después la pantalla se queda en negro al iniciar en una computadora de escritorio con tarjeta gráfica, conecta el monitor a la placa base en su lugar. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, desactiva **Provision Factory Default Keys** y luego _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego _Key Management > Reset to Setup Mode_. Responde que no si te ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, y luego confirma cuando reinicies. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

BitLocker es el cifrado de disco de Windows, y puede exigir su clave de recuperación cuando cambia la configuración de arranque. Así que si también usas Windows con BitLocker, suspéndelo mientras configuras Secure Boot. (Suspenderlo es suficiente aquí. Instalar Omarchy junto a Windows es distinto: para eso, BitLocker tiene que estar [completamente desactivado](04-dual-boot-install.md#bitlocker).)

Primero, guarda tu clave de recuperación de 48 dígitos en algún lugar que no sea esta computadora. Luego, antes de cambiar cualquier configuración UEFI, abre una terminal como administrador en Windows y ejecuta:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Cuando estés listo para volver a activar BitLocker, inicia Windows desde el propio menú de arranque de tu computadora y ejecuta esto en una terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactivar Secure Boot

1. Si usas Windows con BitLocker, [suspéndelo](#windows-and-bitlocker) primero.
2. Reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup` y establece **Secure Boot** en **Disabled**.
3. Ya de vuelta en Omarchy, ejecuta:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Solución de problemas

| Problema | Solución |
|---|---|
| La comprobación menciona módulos DKMS | Los módulos DKMS son drivers que tu propia computadora compiló, y Secure Boot no puede cargarlos. Quita el paquete `-dkms` que nombra y su carpeta sobrante en `/var/lib/dkms`, o reemplázalo con la versión firmada de Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles de Xbox, ejecuta `omarchy install gaming xbox-controllers`. Los drivers firmados necesitan que `linux-omarchy` sea tu único kernel, y que no esté retenido de las actualizaciones. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) en tu configuración UEFI. Si hay una configuración de banco PCR, elige **SHA-256**. |
| IOMMU no está disponible | Activa **Intel VT-d** o **AMD-Vi** en tu configuración UEFI. |
| `iommu.passthrough=0 missing or overridden` | Ejecuta `sudo omarchy boot rebuild` y reinicia. |
| Un error de clave `immutable` durante el registro | Es posible que tu firmware solo haya borrado una clave. Si estás configurando con claves nuevas, usa la opción que borra **todas** las claves de Secure Boot. |
| La configuración te sigue pidiendo que borres las claves, o UEFI solo ofrece **Audit Mode** | En el firmware Dell afectado, borra todas las claves de Secure Boot y selecciona **Audit Mode** en UEFI. En el firmware InsydeH2O de la XPS 13 DX13260 (pestaña _Security_), establece **Secure Boot** en **Enabled**, **Select Secure Mode** en **Audit Mode**, y luego en _Expert Key Management_ establece **Custom Mode** en **Enabled** y **Delete all Keys** en **YES**, y acepta el código de confirmación que se muestra al reiniciar. La aplicación de Secure Boot se queda desactivada mientras el firmware está en Audit Mode. Arranca Omarchy y abre _Setup > Security > Secure Boot_. Elige **Re-enroll Secure Boot keys** si se te ofrece, luego confirma **Enable Secure Boot now?** y sigue las instrucciones de reinicio del asistente. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En placas ASUS, establece también **OS Type** en **Windows UEFI Mode**. |
| Un error de `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta que aparezca en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy boot rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |
