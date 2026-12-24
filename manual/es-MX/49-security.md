# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Está pensado para ser un sistema operativo que puedas usar para hacer _trabajo real_ en el _mundo real_, donde perder una laptop no puede convertirse en una emergencia de seguridad. Desde el primer momento, sin que tengas que configurar nada:

- **La ISO actual de Omarchy cifra tu sistema y tus archivos.** Usa LUKS, el cifrado de disco estándar de Linux. Tu contraseña del disco protege tus archivos si tu computadora se pierde o te la roban. Es posible que las instalaciones más antiguas se hayan configurado sin cifrado.
- **El firewall está activado.** Todo el tráfico entrante está bloqueado, excepto lo poco que necesita una red doméstica. Consulta [el firewall](#the-firewall).
- **Las correcciones de seguridad llegan rápido.** Arch, la distribución en la que se basa Omarchy, es una distribución rolling, así que una corrección para cualquier vulnerabilidad está disponible en cuanto se empaqueta. Ejecuta `omarchy update` y ya la tienes.
- **Tu software viene de una lista corta de fuentes.** Consulta [de dónde viene tu software](#where-your-software-comes-from).

El resto de este capítulo trata de lo que puedes cambiar: tus contraseñas, cuándo te las pide la máquina, cómo entregar una máquina a otra persona y Secure Boot. Para el inicio de sesión con huella dactilar y FIDO2, consulta [autenticación por hardware](38-hardware-authentication.md).

## Cambiar tus contraseñas

Una instalación cifrada tiene dos contraseñas: una desbloquea la unidad al arrancar y la otra es para iniciar sesión y para `sudo`. La configuración inicial hace que ambas sean la misma, y _Actualizar > Contraseña_ en el menú de Omarchy (`Super + Space`) cambia las dos juntas, para que sigan siendo la misma. Te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después ajusta tu contraseña de inicio de sesión para que coincida.

- En una máquina sin cifrado de unidad, cambia solo tu contraseña de inicio de sesión.
- Si un cambio se interrumpe, vuelve a ejecutar _Actualizar > Contraseña_. Te pide la contraseña que desbloquea la unidad ahora, termina el cambio y ajusta tu contraseña de inicio de sesión a esa.
- Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy drive password` en una terminal.

## Sudo sin contraseña

A veces quieres que `sudo` deje de pedirte la contraseña, sobre todo cuando un agente de IA está haciendo un tramo largo de trabajo del sistema por ti. _Configuración > Seguridad > Sudo sin contraseña_ activa esa opción, y permanece activada, también entre reinicios, hasta que la desactivas. Todo ese tiempo hay un icono rojo de advertencia junto a los demás indicadores en la barra superior. Haz clic en él, o vuelve a ejecutar el comando, para desactivar el sudo sin contraseña. Desde una terminal, es `omarchy security passwordless sudo`.

Si el comando informa de un error de autorización o de limpieza, resuélvelo antes de intentarlo de nuevo: un error no significa que el sudo sin contraseña esté desactivado.

Tenlo muy claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que te lo pida. Esa es justo la idea, y también es justo el riesgo.

## Bloqueo de disco

En una computadora con un chip de seguridad TPM 2.0, _Configuración > Seguridad > Bloqueo de disco_ vincula tu disco cifrado a esta computadora. Sigues escribiendo la misma contraseña del disco al arrancar, pero solo funciona junto con el chip, así que quien saque el disco, o lo copie, no podrá abrirlo solo con la contraseña. Una instalación nueva normalmente activa esto por sí sola cuando la computadora lo admite, pero lo deja desactivado en un disco cifrado que preparaste por tu cuenta.

Al activarlo obtienes una clave de recuperación, a menos que el disco ya tenga una. Guárdala en tu gestor de contraseñas: abre el disco si alguna vez se reinicia o se reemplaza el chip. Vuelve a elegir Bloqueo de disco para desactivarlo, algo que deberías hacer antes de mover el disco a otra computadora o reemplazar la tarjeta madre. En una terminal, `omarchy security tpm` hace lo mismo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor casero o una que le entregaste a un agente. _Configuración > Seguridad > Inicio de sesión sin contraseña_ coloca en la imagen de arranque una clave que desbloquea el disco, así que la máquina arranca directo a tu escritorio. Al despertar del modo de suspensión también deja de pedirte tu contraseña. Permanece activado, con un icono rojo de advertencia en la barra superior, hasta que haces clic en ese icono o lo ejecutas de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina frente a quien se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites. (Para instalaciones sin intervención de este tipo de máquinas, consulta [instalaciones desatendidas](06-unattended-installs.md).)

## Claves SSH

Toda computadora con un TPM, el chip de seguridad integrado en la mayoría de las laptops desde 2016, puede tener su propia clave SSH, vinculada a ese chip. Nunca se copia nada secreto entre tus computadoras, y perder una laptop significa eliminar una sola clave. Ejecuta `omarchy security ssh key` para ver la clave pública de esta computadora. La primera vez, crea una.

La clave funciona sin frase de contraseña ni avisos, y su archivo no sirve en ninguna otra máquina, así que no se puede copiar y usar en otro lado. Un programa que se ejecute como tú en esta computadora sí puede usarla mientras se está ejecutando. Las claves TPM son ECDSA, no Ed25519, y tanto GitHub como OpenSSH las aceptan.

Una computadora sin TPM, como una Mac con Apple Silicon, no recibe ninguna clave de Omarchy. Trae la tuya, con frase de contraseña.

Para usar la clave entre tus computadoras, inicia sesión con `gh auth login` para que aparezcan Publicar y Revocar en el menú SSH.

1. Elige _Configuración > Seguridad > SSH > Publicar clave SSH en GitHub_ en cada computadora, o ejecuta `omarchy security ssh publish`. Crea la clave si todavía no hay una, la copia y abre la página de GitHub para agregarla. Ponle como título el nombre de la computadora, para que puedas distinguirlas. Eso también es lo que te permite hacer `git push` por SSH.
2. En una computadora en la que quieras iniciar sesión, elige _Configuración > Seguridad > SSH > Permitir inicios de sesión SSH_ y elige tomar tus claves de GitHub.
3. Cuando agregues o retires una computadora, elige _Configuración > Seguridad > SSH > Sincronizar claves SSH desde GitHub_ (o ejecuta `omarchy security ssh sync`) en aquellas en las que inicies sesión. Agrega las claves publicadas desde entonces y elimina las que borraste de GitHub. Las claves que agregaste a mano se quedan como están. Cada cuenta queda fijada a su ID de cuenta de GitHub, así que si alguna vez otra persona se queda con tu nombre de usuario, la sincronización se niega en lugar de dejar entrar sus claves. Después de cambiar el nombre de tu propia cuenta, sincroniza el nombre nuevo.

Para retirar una computadora, o cortar el acceso a una que perdiste, elige _Configuración > Seguridad > SSH > Revocar clave SSH en GitHub_ (o ejecuta `omarchy security ssh revoke`). Abre la página de GitHub con tus claves y muestra la huella de esta computadora, para que puedas borrar la correcta, y luego sincroniza como en el paso 3. Si borras la última clave de tu cuenta de GitHub, la sincronización se niega en lugar de dejarte fuera, así que elimina a mano su línea `github:` de `~/.ssh/authorized_keys`.

Si cada clave de una cuenta sincronizada ya tiene restricciones SSH locales, la sincronización registra su ID de cuenta de GitHub en un comentario `# omarchy-ssh-sync` en `~/.ssh/authorized_keys`. Elimina ese comentario para dejar de sincronizar y conservar tus claves restringidas.

GitHub elimina las claves que no se han usado con él durante un año. Una computadora que solo inicia sesión en tus otras computadoras desaparecerá de esa forma, y la siguiente sincronización le quitará el acceso.

## Agente SSH

En una computadora con TPM, Omarchy ejecuta un agente SSH desde el primer momento: el agente TPM, que guarda la clave de esta computadora. Las demás claves que agregas con `ssh-add` pasan al propio agente de OpenSSH detrás de él, así que un solo agente atiende a ambos, y escribes la frase de contraseña de una clave una vez por inicio de sesión.

Si antes configuraste el antiguo agente gcr, Omarchy lo dejó como estaba. Elige _Configuración > Seguridad > SSH > Cambiar SSH a TPM_ para pasarte, y luego cierra sesión y vuelve a iniciarla. Crea la clave de esta computadora y, si `~/.ssh/config` envía ssh a gcr, apunta esa línea al agente TPM y conserva el archivo anterior como `~/.ssh/config.bak`. Ejecuta `ssh-add path/to/private-key` después de cada inicio de sesión para desbloquear una clave que gcr solía desbloquear desde tu llavero.

Si usas 1Password para SSH, su línea `IdentityAgent` en `~/.ssh/config` envía ssh más allá de la clave de esta computadora, y `omarchy security ssh key` te lo dice. Elimina esa línea para usar la clave TPM, o conserva ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` muestra cómo permitir que el agente TPM también llegue a las claves de 1Password.

## El firewall

El firewall está activado por defecto y bloquea todo el tráfico entrante, con unas cuantas excepciones:

| Entrante permitido | Motivo |
| --- | --- |
| Puerto 53317 | Uso compartido de archivos con [LocalSend](https://localsend.org/) |
| Multicast DNS (puerto 5353) | Permite que las impresoras y otros dispositivos de tu red se encuentren entre sí. También anuncia ahí el nombre de tu computadora. |
| Ping, DHCP y detección UPnP | Permisos estándar de UFW, incluido obtener una dirección de tu router |
| Consultas DNS desde contenedores Docker | Se aceptan solo en la dirección del puente de Docker (172.17.0.1), el resolvedor propio de la computadora, desde los rangos de direcciones privadas que Docker asigna a sus contenedores |

Hay dos cosas más que están cerradas y que quizá esperarías que estuvieran abiertas:

- **SSH está desactivado** hasta que lo activas mediante _Configuración > Seguridad > SSH > Permitir inicios de sesión SSH_, que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad frente a ataques de fuerza bruta). _Detener inicios de sesión SSH_ en el mismo menú lo vuelve a desactivar.
- **Docker no puede abrir puertos al mundo por accidente.** Omarchy usa la configuración [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos.

## De dónde viene tu software

Por defecto, Omarchy solo depende de paquetes de los propios repositorios core/extra/multilib de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Omarchy Package Repository. Puedes instalar software desde el AUR, pero la instalación base no lo hace. Solo unas cuantas instalaciones opcionales, como los navegadores de terceros, toman cosas del AUR.

La infraestructura de distribución de Omarchy (las ISO, los paquetes de Omarchy, el mirror de Arch) está alojada en el CDN de Cloudflare, detrás de su protección contra DDoS, lo que la mantiene disponible. Todo está firmado; consulta [claves de firma](#signing-keys).

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a otra persona, no tienes que reinstalarla. Ejecuta _Eliminar > Restablecimiento de fábrica_ en el menú de Omarchy, escribe `reset` para confirmar, introduce tu contraseña de cifrado de la unidad si te la pide y reinicia.

Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación y limpia la identidad de la máquina: conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo dueño introduzca su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Tres cosas que debes saber antes:

- Funciona restaurando la [instantánea](48-system-snapshots.md) base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy.
- El restablecimiento de fábrica no es un borrado seguro. En una unidad sin cifrar borra tus archivos, y en una cifrada cambia la contraseña sin volver a cifrar lo que había ahí. Si los datos eran confidenciales, usa el procedimiento de borrado seguro del fabricante de la unidad antes de reinstalar y entregar la máquina.
- Si activaste Secure Boot, [desactívalo](#turn-off-secure-boot) antes del restablecimiento. Una máquina que se pasó a systemd-boot para Secure Boot vuelve a su cargador de arranque original, así que su siguiente dueño configura Secure Boot desde el principio.

## Claves de firma

Cada ISO y cada paquete de Omarchy están firmados, para que puedas comprobar que lo que descargaste es lo que Omarchy publicó. La clave pública para todas las firmas de las ISO y los paquetes del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene, y es la vía por la que cualquier cambio futuro de clave llega a tu máquina.

Puedes encontrar la firma de cualquier versión de la ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Las ISO de la edición para China empiezan con `omarchy-cn` en su lugar, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot hace que tu computadora compruebe que el cargador de arranque (el programita que inicia Omarchy) y el kernel estén firmados antes de iniciarlos, para que nada manipulado pueda cargarse al arrancar. No lo necesitas para el uso diario, pero algunos juegos sí, como [Fortnite](23-gaming.md#fortnite).

Funciona en la mayoría de las PC Intel y AMD, y en máquinas ARM64 con UEFI, TPM 2.0, ARM SMMU y el kernel ARM64 firmado (`linux-omarchy-efi-signed`, como las laptops Snapdragon admitidas). No está disponible en Macs, la Raspberry Pi, la Steam Deck, la HP ZBook Ultra G3a 16 ni en máquinas ARM sin TPM 2.0 o sin gestión de claves de UEFI Secure Boot. La ZBook necesita una solución alternativa para la suspensión que entra en conflicto con Secure Boot.

La forma más fácil de configurarlo es _Configuración > Seguridad > Secure Boot_ en el menú de Omarchy (`Super + Space`), que te guía durante la configuración y se vuelve a abrir después de cada reinicio. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación. Los pasos siguientes son lo mismo hecho a mano. En placas MSI, revisa también el ajuste preestablecido del firmware en el paso 4 de [Activar Secure Boot](#turn-on-secure-boot).

Varios pasos ocurren en tu configuración UEFI, la pantalla de configuración del firmware que antes se llamaba BIOS. `systemctl reboot --firmware-setup` reinicia directo ahí.

### Antes de empezar

Ten claro a qué renuncias:

- La hibernación no funciona mientras Secure Boot está activado.
- Algunas instantáneas más antiguas no se pueden restaurar.

Luego revisa cada uno de estos puntos:

- **¿Windows con BitLocker?** [Suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- **¿Todo actualizado?** Ejecuta `omarchy update` y reinicia si te lo pide.
- **¿TPM 2.0 e IOMMU activados?** En tu configuración UEFI, activa **TPM 2.0**, el chip de seguridad de tu computadora (a menudo llamado Intel PTT o AMD fTPM), e **IOMMU**, que delimita a qué pueden acceder los dispositivos en la memoria (Intel VT-d o AMD-Vi).
- **¿Puedes borrar las claves de Secure Boot?** Tu configuración UEFI debe permitírtelo. Algunas laptops, como muchas Razer Blades, no lo permiten y todavía no pueden usar Secure Boot.
- **¿Sigues en Limine con un disco MBR?** Antes de que Omarchy pueda pasarse a systemd-boot para Secure Boot, el disco que contiene tu partición del sistema EFI debe usar GPT. El cambio se detiene antes de hacer cambios si encuentra MBR (`dos`).
- **¿Qué cargador de arranque?** Ejecuta `omarchy boot backend`. Si dice `limine`, tienes que usar el menú en lugar de los pasos siguientes, porque primero pasa tu computadora a systemd-boot, el cargador de arranque que Secure Boot necesita. Eso lleva dos reinicios y no se puede deshacer. El cambio borra tus instantáneas más antiguas, y es posible que Windows desaparezca del menú de arranque, así que asegúrate de que el propio menú de arranque de tu computadora pueda iniciar Windows antes de empezar.

### Activar Secure Boot

1. Comprueba si tu computadora está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si informa de un problema, arréglalo (consulta [Solución de problemas](#troubleshooting)) y vuelve a ejecutar la comprobación.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus claves, o gestionas tus claves con `sbctl`, salta al paso 3. Si dependes de otras claves personalizadas de Secure Boot, detente aquí y consúltalo con quien gestione esas claves. Borrarlas puede impedir que otro sistema operativo arranque. En caso contrario, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las claves de Secure Boot como se muestra en la tabla siguiente, luego guarda y sal.

3. De vuelta en Omarchy, registra las claves de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En la HP OmniBook Ultra 14 con Snapdragon X2, reinicia directo en la configuración UEFI con `systemctl reboot --firmware-setup` y ajusta **Secure Boot** a **Enabled** antes de arrancar Omarchy. En el primer arranque justo después de **Clear All Secure Boot Keys**, el firmware de HP puede borrar una vez las claves recién registradas (incluso al entrar directo en UEFI); si UEFI sigue mostrando **Platform Key: Not Enrolled**, sal sin guardar, vuelve a registrarlas una vez más y luego activa **Secure Boot** en UEFI. En otros modelos, reinicia normalmente.

4. La mayoría de las computadoras activan Secure Boot por sí solas después de esto. Si la tuya no lo hace, actívalo en tu configuración UEFI. En placas ASUS, ajusta también **OS Type** a **Windows UEFI Mode**.

   En placas MSI, si tu configuración UEFI tiene una opción **Secure Boot Preset**, asegúrate de que esté ajustada a **Maximum Security**, incluso si Secure Boot se activó automáticamente. Haz esto antes de reanudar BitLocker si lo suspendiste. El ajuste preestablecido **Hardware/OS Compatibility** puede permitir componentes de arranque que no pasan las comprobaciones de firma.

5. Comprueba que está funcionando. Cada línea debería decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las claves de Secure Boot

Elige la opción que borra **todas** las claves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres de los menús varían entre modelos, así que revisa el manual de tu computadora si no la encuentras.

| Marca | Dónde encontrarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode** y luego **Delete All Keys**. Deja Custom Mode activado. En modelos con un menú _Security_ de InsydeH2O (como la XPS 13 DX13260), ajusta **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, y luego, en _Expert Key Management_, activa **Custom Mode** y ajusta **Delete all Keys** a **YES**; acepta cualquier código de confirmación que se muestre al reiniciar. Consulta [Solución de problemas](#troubleshooting). Si después la pantalla se queda en negro al arrancar en una computadora de escritorio con tarjeta gráfica, conecta el monitor a la tarjeta madre en su lugar. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: ajusta **Secure Boot Mode** a **Custom**, y luego _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ajusta **Secure Boot Mode** a **Custom**, desactiva **Provision Factory Default Keys**, y luego _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ajusta **Secure Boot Mode** a **Custom**, y luego _Key Management > Reset to Setup Mode_. Responde que no si te ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ajusta **Secure Boot Mode** a **Custom**, y luego _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, y luego confirma al reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

BitLocker es el cifrado de disco de Windows, y puede exigir su clave de recuperación cuando cambia la configuración de arranque. Así que, si también usas Windows con BitLocker, suspéndelo mientras configuras Secure Boot. (Suspenderlo es suficiente aquí. Instalar Omarchy junto a Windows es distinto: para eso, BitLocker tiene que estar [desactivado por completo](04-dual-boot-install.md#bitlocker).)

Primero, guarda tu clave de recuperación de 48 dígitos en algún lugar que no sea esta computadora. Luego, antes de cambiar cualquier ajuste de UEFI, abre una terminal como administrador en Windows y ejecuta:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Cuando estés listo para volver a activar BitLocker, inicia Windows desde el propio menú de arranque de tu computadora y ejecuta esto en una terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desactivar Secure Boot

1. Si usas Windows con BitLocker, [suspéndelo](#windows-and-bitlocker) primero.
2. Reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup` y ajusta **Secure Boot** a **Disabled**.
3. De vuelta en Omarchy, ejecuta:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Solución de problemas

| Problema | Solución |
|---|---|
| La comprobación menciona módulos DKMS | Los módulos DKMS son controladores que tu computadora compiló por sí misma, y Secure Boot no puede cargarlos. Elimina el paquete `-dkms` que nombra y su carpeta sobrante en `/var/lib/dkms`, o reemplázalo con la versión firmada de Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles de Xbox, ejecuta `omarchy install gaming xbox-controllers`. Los controladores firmados necesitan que `linux-omarchy` sea tu único kernel y que no esté retenido sin actualizaciones. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) en tu configuración UEFI. Si hay un ajuste de banco PCR, elige **SHA-256**. |
| IOMMU no está disponible | Activa **Intel VT-d** o **AMD-Vi** en tu configuración UEFI. |
| `iommu.passthrough=0 missing or overridden` | Ejecuta `sudo omarchy boot rebuild` y reinicia. |
| Un error de clave `immutable` durante el registro | Es posible que tu firmware solo haya borrado una clave. Si estás haciendo la configuración con claves nuevas, usa la opción que borra **todas** las claves de Secure Boot. |
| La configuración sigue pidiéndote que borres las claves, o UEFI solo ofrece **Audit Mode** | En el firmware de Dell afectado, borra todas las claves de Secure Boot y selecciona **Audit Mode** en UEFI. En el firmware InsydeH2O de la XPS 13 DX13260 (pestaña _Security_), ajusta **Secure Boot** a **Enabled**, **Select Secure Mode** a **Audit Mode**, y luego, en _Expert Key Management_, ajusta **Custom Mode** a **Enabled** y **Delete all Keys** a **YES**, y acepta el código de confirmación que se muestra al reiniciar. La aplicación de Secure Boot permanece desactivada mientras el firmware está en Audit Mode. Arranca Omarchy y abre _Configuración > Seguridad > Secure Boot_. Elige **Re-enroll Secure Boot keys** si se ofrece, luego confirma **Enable Secure Boot now?** y sigue las instrucciones de reinicio del asistente. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En placas ASUS, ajusta también **OS Type** a **Windows UEFI Mode**. |
| Un error de `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta indicada en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy boot rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |
