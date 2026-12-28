# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Esto está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo de verdad_ en el _Mundo real_, donde perder una laptop no pueda convertirse en una emergencia de seguridad. Desde el primer momento, sin que tengas que configurar nada:

- **La ISO actual de Omarchy cifra tu sistema y tus archivos.** Utiliza LUKS, el cifrado de disco estándar de Linux. La contraseña de tu disco protege tus archivos si tu computadora se pierde o te la roban. Las instalaciones más antiguas pueden haberse configurado sin cifrado.
- **El firewall está activado.** Todo el tráfico entrante está bloqueado excepto lo poco que necesita una red doméstica. Consulta [el firewall](#the-firewall).
- **Las correcciones de seguridad llegan rápido.** Arch, la distribución en la que se basa Omarchy, es una distribución rolling, así que una corrección para cualquier vulnerabilidad está disponible en cuanto se empaqueta. Ejecuta `omarchy update` y ya la tienes.
- **Tu software viene de una lista corta de fuentes.** Consulta [de dónde viene tu software](#where-your-software-comes-from).

El resto de este capítulo es lo que puedes cambiar: tus contraseñas, cuándo te las pide la máquina, cómo entregar una máquina y Secure Boot. Para el inicio de sesión con huella digital y FIDO2, consulta [autenticación por hardware](38-hardware-authentication.md).

## Cambiar tus contraseñas

Una instalación cifrada tiene dos contraseñas: una desbloquea la unidad al arrancar, la otra es para iniciar sesión y para `sudo`. La configuración inicial hace que sean la misma, y _Update > Password_ en el menú de Omarchy (`Super + Space`) cambia ambas a la vez, para que sigan siendo la misma. Te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después establece tu contraseña de inicio de sesión para que coincida.

- En una máquina sin cifrado de unidad, cambia solo tu contraseña de inicio de sesión.
- Si un cambio se interrumpe, ejecuta _Update > Password_ de nuevo. Te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con esa.
- Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy drive password` en una terminal.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedirla, sobre todo cuando un agente de IA está haciendo un tramo largo de trabajo de sistema por ti. _Setup > Security > Passwordless Sudo_ activa eso, y permanece activo, también entre reinicios, hasta que lo desactivas. Un ícono de advertencia, rojo en la mayoría de los temas, permanece junto a los demás indicadores en la barra superior todo el tiempo. Haz clic en él, o ejecuta el comando de nuevo, para desactivar sudo sin contraseña. Desde una terminal, es `omarchy security passwordless sudo`.

Si el comando informa un error de autorización o de limpieza, resuélvelo antes de intentarlo de nuevo: un error no significa que sudo sin contraseña esté desactivado.

Ten esto muy claro: mientras está activo, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pida nada. Esa es justamente la idea, y también es justamente el riesgo.

## Bloqueo de disco

En una computadora con un chip de seguridad TPM 2.0, _Setup > Security > Disk Lock_ vincula tu disco cifrado a esta computadora. Sigues escribiendo la misma contraseña del disco al arrancar, pero solo funciona junto con el chip, así que alguien que saque el disco, o lo copie, no puede abrirlo solo con la contraseña. Una instalación nueva normalmente activa esto por sí misma cuando la computadora lo admite, pero lo deja desactivado en un disco cifrado que preparaste tú.

Al activarlo recibes una clave de recuperación, a menos que el disco ya tenga una. Guárdala en tu gestor de contraseñas: abre el disco si el chip alguna vez se reinicia o se reemplaza. Elige Disk Lock de nuevo para desactivarlo, lo que debes hacer antes de mover el disco a otra computadora o reemplazar la tarjeta madre. En una terminal, `omarchy security tpm` hace lo mismo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa, o una que le entregaste a un agente. _Setup > Security > Passwordless Login_ coloca una clave que desbloquea el disco en la imagen de arranque, así que la máquina arranca directo a tu escritorio. Al despertar del modo de suspensión también deja de pedirte tu contraseña. Permanece activo, con un ícono de advertencia en la barra superior, hasta que haces clic en ese ícono o lo ejecutas de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras está activo, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites. (Para instalaciones sin intervención en ese tipo de máquinas, consulta [instalaciones desatendidas](06-unattended-installs.md).)

## Claves SSH

Cada computadora con un TPM, el chip de seguridad integrado en la mayoría de las laptops desde 2016, puede tener una clave SSH propia, vinculada a ese chip. Nunca se copia nada secreto entre tus computadoras, y perder una laptop significa eliminar una sola clave. Ejecuta `omarchy security ssh key` para ver la clave pública de esta computadora. La primera vez, crea una.

La clave funciona sin frase de contraseña ni solicitud, y su archivo es inútil en cualquier otra máquina, así que no puede copiarse y usarse en otro lugar. Un programa que se ejecute como tú en esta computadora sí puede seguir usándola mientras se ejecuta. Las claves TPM son ECDSA, no Ed25519, y tanto GitHub como OpenSSH las aceptan.

Una computadora sin TPM, como una Mac con Apple Silicon, no recibe una clave de Omarchy. Trae la tuya, con frase de contraseña.

Para usar la clave entre tus computadoras, inicia sesión con `gh auth login` para mostrar Publish y Revoke en el menú SSH.

1. Elige _Setup > Security > SSH > Publish Key to GitHub_ en cada computadora, o ejecuta `omarchy security ssh publish`. Crea la clave si todavía no hay una, la copia y abre la página de GitHub para agregarla. Ponle como título el nombre de la computadora, para que puedas distinguirlas. Eso también es lo que te permite hacer `git push` por SSH.
2. En una computadora en la que quieras iniciar sesión, elige _Setup > Security > SSH > Allow Logins_ y elige tomar tus claves de GitHub.
3. Cuando agregues o retires una computadora, elige _Setup > Security > SSH > Sync Keys from GitHub_ (o ejecuta `omarchy security ssh sync`) en aquellas en las que inicias sesión. Agrega las claves publicadas desde entonces y elimina las que borraste de GitHub. Las claves que agregaste a mano se dejan como están. Cada cuenta está fijada a su ID de cuenta de GitHub, así que si alguien más llega a apoderarse de tu nombre de usuario, la sincronización se niega en lugar de dejar entrar sus claves. Después de renombrar tu propia cuenta, sincroniza el nuevo nombre.

Para retirar una computadora, o cortar el acceso a una que perdiste, elige _Setup > Security > SSH > Revoke Key on GitHub_ (o ejecuta `omarchy security ssh revoke`). Abre la página de GitHub con tus claves y muestra la huella de esta computadora, para que puedas borrar la correcta, y luego sincroniza como en el paso 3. Si borras la última clave de tu cuenta de GitHub, la sincronización se niega en lugar de dejarte fuera, así que elimina su línea `github:` de `~/.ssh/authorized_keys` a mano.

Si cada clave de una cuenta sincronizada ya tiene restricciones SSH locales, la sincronización registra su ID de cuenta de GitHub en un comentario `# omarchy-ssh-sync` en `~/.ssh/authorized_keys`. Elimina ese comentario para dejar de sincronizar manteniendo tus claves restringidas.

GitHub elimina las claves que no se han usado con él durante un año. Una computadora que solo inicia sesión en tus otras computadoras desaparecerá de esa manera, y la siguiente sincronización eliminará su acceso.

## Agente SSH

En una computadora con TPM, Omarchy ejecuta un agente SSH desde el primer momento: el agente TPM, que guarda la clave de esta computadora. Las demás claves que agregas con `ssh-add` pasan al propio agente de OpenSSH detrás de él, así que un solo agente atiende ambas, y escribes la frase de contraseña de una clave una vez por inicio de sesión.

Si antes configuraste el agente gcr anterior, Omarchy lo dejó como estaba. Elige _Setup > Security > SSH > Switch to TPM_ para cambiarte, y luego cierra sesión y vuelve a iniciarla. Crea la clave de esta computadora, y si `~/.ssh/config` envía ssh a gcr, apunta esa línea al agente TPM y conserva el archivo anterior como `~/.ssh/config.bak`. Ejecuta `ssh-add path/to/private-key` después de cada inicio de sesión para desbloquear una clave que gcr solía desbloquear desde tu llavero.

Si usas 1Password para SSH, su línea `IdentityAgent` en `~/.ssh/config` hace que ssh pase de largo la clave de esta computadora, y `omarchy security ssh key` lo dice. Elimina esa línea para usar la clave TPM, o conserva ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` muestra cómo permitir que el agente TPM también llegue a las claves de 1Password.

## El firewall

El firewall está activado de forma predeterminada y bloquea todo el tráfico entrante, con algunas excepciones:

| Entrada permitida | Motivo |
| --- | --- |
| Puerto 53317 | Intercambio de archivos con [LocalSend](https://localsend.org/) |
| Multicast DNS (puerto 5353) | Permite que las impresoras y otros dispositivos de tu red se encuentren entre sí. También anuncia el nombre de tu computadora ahí. |
| Ping, DHCP y detección UPnP | Los permisos estándar de UFW, incluido obtener una dirección de tu router |
| Consultas DNS de contenedores Docker | Se aceptan solo en la dirección del puente de Docker (172.17.0.1), el resolvedor propio de la computadora, desde los rangos de direcciones privadas que Docker asigna a sus contenedores |

Hay dos cosas más bloqueadas que quizá esperarías que estuvieran abiertas:

- **SSH está desactivado** hasta que lo activas mediante _Setup > Security > SSH > Allow Logins_, que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña, y solo entonces abre el puerto 22 (con límite de velocidad contra fuerza bruta). _Stop Logins_ en el mismo menú lo desactiva de nuevo.
- **Docker no puede abrir puertos al mundo por accidente.** Omarchy utiliza la configuración [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos.

## De dónde viene tu software

De forma predeterminada, Omarchy solo se apoya en paquetes de los propios repositorios core/extra/multilib de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Omarchy Package Repository. Puedes instalar software desde el AUR, pero la instalación base no lo hace. Solo unas pocas instalaciones opcionales, como los navegadores de terceros, toman cosas del AUR.

La infraestructura de distribución de Omarchy (las ISO, los paquetes de Omarchy, el mirror de Arch) está alojada en el CDN de Cloudflare, detrás de su protección contra DDoS, lo que la mantiene disponible. Todo está firmado, consulta [claves de firma](#signing-keys).

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a otra persona, no tienes que reinstalarla. Ejecuta _Remove > Factory Reset_ en el menú de Omarchy, escribe `reset` para confirmar, ingresa tu contraseña de cifrado de unidad si te la pide, y reinicia.

Eso borra cada cuenta de usuario y todo lo que hay en `/home`, descarta todos los paquetes y cambios del sistema que hiciste desde la instalación, y borra la identidad de la máquina: conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo propietario ingrese su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Tres cosas que debes saber antes:

- Funciona restaurando la [instantánea](48-system-snapshots.md) base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy.
- El restablecimiento de fábrica no es un borrado seguro. En una unidad sin cifrar borra tus archivos, y en una cifrada cambia la contraseña sin volver a cifrar lo que había ahí. Si los datos eran sensibles, usa el procedimiento de borrado seguro del fabricante de la unidad antes de reinstalar y entregar la máquina.
- Si activaste Secure Boot, [desactívalo](#turn-off-secure-boot) antes del restablecimiento. Una máquina que se cambió a systemd-boot para Secure Boot regresa a su cargador de arranque original, así que su siguiente propietario configura Secure Boot desde el principio.

## Claves de firma

Cada ISO y paquete de Omarchy está firmado, así que puedes comprobar que lo que descargaste es lo que Omarchy publicó. La clave pública para todas las firmas de ISO y los paquetes del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene, y es la forma en que cualquier cambio futuro de clave llega a tu máquina.

Puedes encontrar la firma de cualquier versión de ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Las ISO de la edición de China empiezan con `omarchy-cn` en su lugar, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot hace que tu computadora compruebe que el cargador de arranque (el programa pequeño que inicia Omarchy) y el kernel están firmados antes de iniciarlos, así que nada manipulado puede cargarse al arrancar. No lo necesitas para el uso diario, pero algunos juegos sí, como [Fortnite](23-gaming.md#fortnite).

Funciona en la mayoría de las PC Intel y AMD, y en máquinas UEFI ARM64 con TPM 2.0, ARM SMMU y el kernel ARM64 firmado (`linux-omarchy-efi-signed`, como las laptops Snapdragon admitidas). No está disponible en Macs, la Raspberry Pi, la Steam Deck, ni en máquinas ARM sin TPM 2.0 o sin gestión de claves UEFI Secure Boot.

La forma más fácil de configurarlo es _Setup > Security > Secure Boot_ en el menú de Omarchy (`Super + Space`), que te guía por la configuración y se vuelve a abrir después de cada reinicio. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación. Los pasos siguientes son lo mismo hecho a mano. En tarjetas MSI, revisa también el preset de firmware en el paso 4 de [Activar Secure Boot](#turn-on-secure-boot).

Varios pasos ocurren en tu configuración UEFI, la pantalla de configuración del firmware que antes se llamaba BIOS. `systemctl reboot --firmware-setup` reinicia directo ahí.

### Antes de empezar

Ten presente a qué renuncias:

- La hibernación no funciona mientras Secure Boot está activado.
- Algunas instantáneas más antiguas no pueden restaurarse.

Luego revisa cada una de estas cosas:

- **¿Windows con BitLocker?** [Suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- **¿Está actualizado?** Ejecuta `omarchy update` y reinicia si te lo pide.
- **¿TPM 2.0 e IOMMU activados?** En tu configuración UEFI, activa **TPM 2.0**, el chip de seguridad de tu computadora (a menudo llamado Intel PTT o AMD fTPM), e **IOMMU**, que delimita a qué pueden llegar los dispositivos en la memoria (Intel VT-d o AMD-Vi).
- **¿Puedes borrar las claves de Secure Boot?** Tu configuración UEFI debe permitirte hacerlo. Algunas laptops, como muchas Razer Blades, no lo permiten, y todavía no pueden usar Secure Boot.
- **¿Sigues en Limine con un disco MBR?** Antes de que Omarchy pueda cambiar a systemd-boot para Secure Boot, el disco que contiene tu partición del sistema EFI debe usar GPT. El cambio se detiene antes de hacer modificaciones si encuentra MBR (`dos`).
- **¿Qué cargador de arranque?** Ejecuta `omarchy boot backend`. Si dice `limine`, tienes que usar el menú en lugar de los pasos siguientes, porque primero cambia tu computadora a systemd-boot, el cargador de arranque que necesita Secure Boot. Eso toma dos reinicios y no puede deshacerse. El cambio borra tus instantáneas más antiguas, y Windows puede desaparecer del menú de arranque, así que asegúrate de que el propio menú de arranque de tu computadora pueda iniciar Windows antes de empezar.

### Activar Secure Boot

1. Revisa si tu computadora está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si informa un problema, arréglalo (consulta [Solución de problemas](#troubleshooting)) y ejecuta la comprobación de nuevo.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus claves, o gestionas tus claves con `sbctl`, salta al paso 3. Si dependes de otras claves personalizadas de Secure Boot, detente aquí y consúltalo con quien gestione esas claves. Borrarlas puede impedir que otro sistema operativo arranque. Si no, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las claves de Secure Boot como se muestra en la tabla siguiente, y luego guarda y sal.

3. De vuelta en Omarchy, inscribe las claves de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En la Snapdragon X2 HP OmniBook Ultra 14, reinicia directo en la configuración UEFI con `systemctl reboot --firmware-setup` y establece **Secure Boot** en **Enabled** antes de arrancar Omarchy. En el primer arranque inmediatamente después de **Clear All Secure Boot Keys**, el firmware de HP puede borrar una vez las claves recién inscritas (incluso al entrar directo a UEFI); si UEFI sigue mostrando **Platform Key: Not Enrolled**, sal sin guardar, inscribe una vez más, y luego activa **Secure Boot** en UEFI. En otros modelos, reinicia normalmente.

4. La mayoría de las computadoras activan Secure Boot por sí mismas después de esto. Si la tuya no lo hace, actívalo en tu configuración UEFI. En tarjetas ASUS, establece también **OS Type** en **Windows UEFI Mode**.

   En tarjetas MSI, si tu configuración UEFI tiene una opción **Secure Boot Preset**, asegúrate de que esté establecida en **Maximum Security**, incluso si Secure Boot se activó automáticamente. Haz esto antes de reanudar BitLocker si lo suspendiste. El preset **Hardware/OS Compatibility** puede permitir componentes de arranque que no pasan las comprobaciones de firma.

5. Comprueba que está funcionando. Cada línea debe decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las claves de Secure Boot

Elige la opción que borra **todas** las claves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres de los menús varían entre modelos, así que revisa el manual de tu computadora si no la encuentras.

| Marca | Dónde encontrarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, luego **Delete All Keys**. Deja Custom Mode activado. En modelos con un menú _Security_ de InsydeH2O (como la XPS 13 DX13260), establece **Secure Boot** en **Enabled**, **Select Secure Mode** en **Audit Mode**, luego en _Expert Key Management_ activa **Custom Mode** y establece **Delete all Keys** en **YES**; acepta cualquier código de confirmación que se muestre al reiniciar. Consulta [Solución de problemas](#troubleshooting). Si después la pantalla se queda en negro al arrancar en una computadora de escritorio con tarjeta gráfica, conecta el monitor a la tarjeta madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, desactiva **Provision Factory Default Keys**, luego _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Reset to Setup Mode_. Responde no si ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, luego confirma cuando reinicies. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

BitLocker es el cifrado de disco de Windows, y puede exigir su clave de recuperación cuando cambia la configuración de arranque. Así que si también usas Windows con BitLocker, suspéndelo mientras configuras Secure Boot. (Suspenderlo es suficiente aquí. Instalar Omarchy junto a Windows es distinto: para eso, BitLocker tiene que estar [desactivado por completo](04-dual-boot-install.md#bitlocker).)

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
| Un error de clave `immutable` durante la inscripción | Tu firmware puede haber borrado solo una clave. Si estás configurando con claves nuevas, usa la opción que borra **todas** las claves de Secure Boot. |
| La configuración sigue pidiendo que borres las claves, o UEFI solo ofrece **Audit Mode** | En el firmware Dell afectado, borra todas las claves de Secure Boot y selecciona **Audit Mode** en UEFI. En el firmware InsydeH2O de la XPS 13 DX13260 (pestaña _Security_), establece **Secure Boot** en **Enabled**, **Select Secure Mode** en **Audit Mode**, luego en _Expert Key Management_ establece **Custom Mode** en **Enabled** y **Delete all Keys** en **YES**, y acepta el código de confirmación que se muestra al reiniciar. La imposición de Secure Boot permanece desactivada mientras el firmware está en Audit Mode. Arranca Omarchy y abre _Setup > Security > Secure Boot_. Elige **Re-enroll Secure Boot keys** si se ofrece, luego confirma **Enable Secure Boot now?** y sigue las instrucciones de reinicio del asistente. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En tarjetas ASUS, establece también **OS Type** en **Windows UEFI Mode**. |
| Un error `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta listada en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy boot rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |
