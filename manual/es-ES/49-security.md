# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Esto está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_, donde perder un portátil no puede convertirse en una emergencia de seguridad. De fábrica, sin que tengas que configurar nada:

- **La ISO actual de Omarchy cifra tu sistema y tus archivos.** Usa LUKS, el cifrado de disco estándar de Linux. Tu contraseña del disco protege tus archivos si tu ordenador se pierde o te la roban. Las instalaciones más antiguas pueden haberse configurado sin cifrado.
- **El firewall está activado.** Todo el tráfico entrante está bloqueado, excepto lo poco que necesita una red doméstica. Consulta [el firewall](#the-firewall).
- **Las correcciones de seguridad llegan rápido.** Arch, la distribución en la que se basa Omarchy, es una distribución rolling, así que una corrección para cualquier vulnerabilidad está disponible en cuanto se empaqueta. Ejecuta `omarchy update` y ya la tienes.
- **Tu software proviene de una lista corta de fuentes.** Consulta [de dónde proviene tu software](#where-your-software-comes-from).

El resto de este capítulo es lo que puedes cambiar: tus contraseñas, cuándo la máquina te las pide, cómo entregar una máquina a otra persona y Secure Boot. Para el inicio de sesión con huella digital y FIDO2, consulta [autenticación por hardware](38-hardware-authentication.md).

## Cambiar tus contraseñas

Una instalación cifrada tiene dos contraseñas: una desbloquea la unidad al arrancar, la otra es para iniciar sesión y `sudo`. La configuración inicial hace que sean la misma, y _Actualizar > Contraseña_ en el menú de Omarchy (`Super + Space`) cambia ambas juntas, para que sigan siendo la misma. Te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y después establece tu contraseña de inicio de sesión para que coincida.

- En una máquina sin cifrado de unidad, cambia solo tu contraseña de inicio de sesión.
- Si un cambio se interrumpe, ejecuta _Actualizar > Contraseña_ otra vez. Te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con esa.
- Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy drive password` en una terminal.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedirla, con mayor frecuencia cuando un agente de IA está haciendo un tramo largo de trabajo del sistema por ti. _Configurar > Seguridad > Sudo sin contraseña_ lo activa, y permanece activado, también entre reinicios, hasta que lo desactives. Un icono rojo de advertencia se muestra junto a los demás indicadores en la barra superior todo el tiempo. Haz clic en él, o ejecuta el comando otra vez, para desactivar sudo sin contraseña. Desde una terminal, es `omarchy security passwordless sudo`.

Si el comando informa de un error de autorización o de limpieza, resuélvelo antes de intentarlo otra vez: un error no significa que sudo sin contraseña esté desactivado.

Tenlo claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pregunte. Ese es todo el punto, y también es todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa o una que le entregaste a un agente. _Configurar > Seguridad > Inicio de sesión sin contraseña_ coloca una llave que desbloquea el disco dentro de la imagen de arranque, para que la máquina arranque directo a tu escritorio. Al despertar de la suspensión también deja de pedirte tu contraseña. Permanece activado, con un icono rojo de advertencia en la barra superior, hasta que hagas clic en ese icono o lo ejecutes otra vez para desactivarlo, lo que elimina la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina contra alguien que se la lleva: la clave viaja con ella. Actívalo solo por el tiempo que lo necesites. (Para instalaciones sin intervención de este tipo de máquinas, consulta [instalaciones desatendidas](06-unattended-installs.md).)

## Claves SSH

Cada ordenador con un TPM, el chip de seguridad integrado en la mayoría de los portátiles desde 2016, puede tener una llave SSH propia, vinculada a ese chip. Nunca se copia nada secreto entre tus ordenadores, y perder un portátil significa eliminar una sola llave. Ejecuta `omarchy security ssh key` para ver la clave pública de este ordenador. La primera vez, crea una.

La clave funciona sin frase de contraseña ni solicitud, y su archivo es inútil en cualquier otra máquina, así que no se puede copiar y usar en otro lugar. Un programa que se ejecuta como tú en este ordenador aún puede usarla mientras se ejecuta. Las llaves TPM son ECDSA, no Ed25519, y tanto GitHub como OpenSSH las aceptan.

Un ordenador sin un TPM, como una Mac con Apple Silicon, no recibe una llave de Omarchy. Trae la tuya, con una frase de contraseña.

Para usar la clave entre tus ordenadores, inicia sesión con `gh auth login` para mostrar Publish y Revoke en el menú SSH.

1. Elige _Configurar > Seguridad > SSH > Publicar clave SSH en GitHub_ en cada ordenador, o ejecuta `omarchy security ssh publish`. Crea la clave si aún no hay una, la copia y abre la página de GitHub para añadirla. Ponle como título el nombre del ordenador, para que puedas distinguirlas. Eso también es lo que te permite hacer `git push` por SSH.
2. En un ordenador en la que quieras iniciar sesión, elige _Configurar > Seguridad > SSH > Permitir accesos SSH_ y elige tomar tus llaves de GitHub.
3. Cuando añadas o retires un ordenador, elige _Configurar > Seguridad > SSH > Sincronizar claves SSH de GitHub_ (o ejecuta `omarchy security ssh sync`) en aquellas en las que inicias sesión. Añade las llaves publicadas desde entonces y elimina las que borraste de GitHub. Las llaves que añadiste a mano se quedan como están. Cada cuenta está fijada a su ID de cuenta de GitHub, así que si alguien más llega a tomar tu nombre de usuario, la sincronización se niega en lugar de dejar entrar sus llaves. Después de cambiar el nombre de tu propia cuenta, sincroniza el nuevo nombre.

Para retirar un ordenador, o bloquear una que perdiste, elige _Configurar > Seguridad > SSH > Revocar clave SSH en GitHub_ (o ejecuta `omarchy security ssh revoke`). Abre la página de GitHub con tus llaves y muestra la huella digital de este ordenador, para que puedas borrar la correcta, y luego sincroniza como en el paso 3. Si borras la última llave en tu cuenta de GitHub, la sincronización se niega en lugar de dejarte fuera, así que elimina su línea `github:` de `~/.ssh/authorized_keys` a mano.

Si cada llave en una cuenta sincronizada ya tiene restricciones locales de SSH, la sincronización registra su ID de cuenta de GitHub en un comentario `# omarchy-ssh-sync` en `~/.ssh/authorized_keys`. Elimina ese comentario para dejar de sincronizar manteniendo tus llaves con restricciones.

GitHub elimina las llaves que no se han usado con él durante un año. Un ordenador que solo inicia sesión en tus otras ordenadores desaparecerá de esa manera, y la siguiente sincronización eliminará su acceso.

## Agente SSH

En un ordenador con un TPM, Omarchy ejecuta un agente SSH de fábrica: el agente TPM, que guarda la clave de este ordenador. Las demás llaves que añades con `ssh-add` van al agente propio de OpenSSH detrás de él, así que un solo agente atiende a ambos, y escribes la frase de contraseña de una llave una vez por inicio de sesión.

Si antes configuraste el agente gcr anterior, Omarchy lo dejó como estaba. Elige _Configurar > Seguridad > SSH > Cambiar SSH a TPM_ para cambiarte, y luego cierra sesión y vuelve a iniciarla. Crea la clave de este ordenador, y si `~/.ssh/config` envía ssh a gcr, apunta esa línea al agente TPM y conserva el archivo anterior como `~/.ssh/config.bak`. Ejecuta `ssh-add path/to/private-key` después de cada inicio de sesión para desbloquear una llave que gcr solía desbloquear desde tu llavero.

Si usas 1Password para SSH, su línea `IdentityAgent` en `~/.ssh/config` envía ssh más allá de la clave de este ordenador, y `omarchy security ssh key` así lo indica. Elimina esa línea para usar la clave TPM, o conserva ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` muestra cómo permitir que el agente TPM también llegue a las llaves de 1Password.

## El firewall

El firewall está activado de forma predeterminada y bloquea todo el tráfico entrante, con algunas excepciones:

| Permitido entrante | Por qué |
| --- | --- |
| Puerto 53317 | Compartir archivos con [LocalSend](https://localsend.org/) |
| Multicast DNS (puerto 5353) | Permite que las impresoras y otros dispositivos en tu red se encuentren entre sí. También anuncia el nombre de tu ordenador ahí. |
| Ping, DHCP y descubrimiento UPnP | Los permisos estándar de UFW, incluido obtener una dirección de tu router |
| Consultas DNS desde contenedores Docker | Aceptadas solo en la dirección del puente Docker (172.17.0.1), el resolvedor propio del ordenador, desde los rangos de direcciones privadas que Docker da a sus contenedores |

Dos cosas más están bloqueadas que quizá esperarías que estuvieran abiertas:

- **SSH está desactivado** hasta que lo actives mediante _Configurar > Seguridad > SSH > Permitir accesos SSH_, que autoriza tu llave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra fuerza bruta). _Detener accesos SSH_ en el mismo menú lo desactiva otra vez.
- **Docker no puede abrir puertos al mundo por accidente.** Omarchy usa la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos.

## De dónde proviene tu software

De forma predeterminada, Omarchy solo depende de paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Repositorio de Paquetes de Omarchy. Puedes instalar software desde el AUR, pero la instalación base no lo hace. Solo algunas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes del AUR.

La infraestructura de distribución de Omarchy (las ISO, los paquetes de Omarchy, el espejo de Arch) está alojada en el CDN de Cloudflare, detrás de su protección contra DDoS, lo que la mantiene disponible. Todo está firmado; consulta [llaves de firma](#signing-keys).

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a alguien más, no tienes que reinstalarla. Ejecuta _Quitar > Restablecer de fábrica_ en el menú de Omarchy, escribe `reset` para confirmar, introduce tu contraseña de cifrado de unidad si te la pide, y reinicia.

Eso borra cada cuenta de usuario y todo en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación, y borra la identidad de la máquina: conexiones de red, llaves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo dueño introduzca su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Tres cosas que debes saber primero:

- Funciona restaurando la [instantánea](48-system-snapshots.md) base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy.
- El restablecimiento de fábrica no es un borrado seguro. En una unidad sin cifrar borra tus archivos, y en una cifrada cambia la contraseña sin volver a cifrar lo que había ahí. Si los datos eran sensibles, usa el procedimiento de borrado seguro del fabricante de la unidad antes de reinstalar y entregar la máquina.
- Si activaste Secure Boot, [desactívalo](#turn-off-secure-boot) antes del restablecimiento. Una máquina que se cambió a systemd-boot para Secure Boot vuelve a su cargador de arranque original, así que su siguiente dueño configura Secure Boot desde el principio.

## Claves de firma

Cada ISO y paquete de Omarchy está firmado, así que puedes comprobar que lo que descargaste es lo que Omarchy publicó. La clave pública para todas las firmas de ISO y paquetes del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene, y es la forma en que cualquier cambio futuro de llave llega a tu máquina.

Puedes encontrar la firma de cualquier versión ISO añadiendo `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Las ISO de la edición de China empiezan con `omarchy-cn` en su lugar, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot hace que tu ordenador compruebe que el cargador de arranque (el programa pequeño que inicia Omarchy) y el kernel están firmados antes de iniciarlos, así que nada alterado puede cargarse al arrancar. No lo necesitas para el uso diario, pero algunos juegos sí, como [Fortnite](23-gaming.md#fortnite).

Funciona en la mayoría de las PC con Intel y AMD, y en máquinas ARM64 con UEFI con TPM 2.0, ARM SMMU y el kernel ARM64 firmado (`linux-omarchy-efi-signed`, como los portátiles Snapdragon compatibles). No está disponible en Mac, la Raspberry Pi, la Steam Deck, la HP ZBook Ultra G3a 16, ni en máquinas ARM sin TPM 2.0 o sin gestión de llaves de Secure Boot UEFI. La ZBook necesita una solución alternativa para la suspensión que entra en conflicto con Secure Boot.

La forma más fácil de configurarlo es _Configurar > Seguridad > Arranque seguro_ en el menú de Omarchy (`Super + Space`), que te guía por la configuración y se reabre después de cada reinicio. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación. Los pasos siguientes son lo mismo hecho a mano. En placas MSI, comprueba también el ajuste predefinido del firmware en el paso 4 de [Activar Secure Boot](#turn-on-secure-boot).

Varios pasos ocurren en tu configuración UEFI, la pantalla de configuración del firmware que antes se llamaba BIOS. `systemctl reboot --firmware-setup` reinicia directo ahí.

### Antes de empezar

Sabe a qué renuncias:

- La hibernación no funciona mientras Secure Boot está activado.
- Algunas instantáneas más antiguas no se pueden restaurar.

Luego revisa cada uno de estos puntos:

- **¿Windows con BitLocker?** [Suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- **¿Está actualizado?** Ejecuta `omarchy update` y reinicia si te lo pide.
- **¿TPM 2.0 e IOMMU activados?** En tu configuración UEFI, activa **TPM 2.0**, el chip de seguridad en tu ordenador (a menudo llamado Intel PTT o AMD fTPM), e **IOMMU**, que delimita a qué pueden acceder los dispositivos en la memoria (Intel VT-d o AMD-Vi).
- **¿Puedes borrar las llaves de Secure Boot?** Tu configuración UEFI debe permitirlo. Algunas portátiles, como muchas Razer Blade, no lo permiten y aún no pueden usar Secure Boot.
- **¿Sigues en Limine con un disco MBR?** Antes de que Omarchy pueda cambiar a systemd-boot para Secure Boot, el disco que contiene tu partición del sistema EFI debe usar GPT. El cambio se detiene antes de hacer modificaciones si encuentra MBR (`dos`).
- **¿Qué cargador de arranque?** Ejecuta `omarchy boot backend`. Si dice `limine`, tienes que usar el menú en lugar de los pasos siguientes, porque primero cambia tu ordenador a systemd-boot, el cargador de arranque que Secure Boot necesita. Eso toma dos reinicios y no se puede deshacer. El cambio borra tus instantáneas más antiguas, y Windows puede desaparecer del menú de arranque, así que asegúrate de que el menú de arranque propio de tu ordenador pueda iniciar Windows antes de empezar.

### Activar Secure Boot

1. Revisa si tu ordenador está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si reporta un problema, arréglalo (consulta [Solución de problemas](#troubleshooting)) y ejecuta la comprobación otra vez.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus llaves, o gestionas tus llaves con `sbctl`, salta al paso 3. Si dependes de otras llaves personalizadas de Secure Boot, detente aquí y consulta con quien gestione esas llaves. Borrarlas puede impedir que otro sistema operativo arranque. De lo contrario, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las llaves de Secure Boot como se muestra en la tabla siguiente, luego guarda y sal.

3. De vuelta en Omarchy, inscribe las llaves de Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   En la Snapdragon X2 HP OmniBook Ultra 14, reinicia directo en la configuración UEFI con `systemctl reboot --firmware-setup` y establece **Secure Boot** en **Enabled** antes de arrancar Omarchy. En el primer arranque inmediatamente después de **Clear All Secure Boot Keys**, el firmware de HP puede borrar una vez las llaves recién inscritas (incluso cuando entras directo a UEFI); si UEFI aún muestra **Platform Key: Not Enrolled**, sal sin guardar, inscríbelas una vez más, y luego activa **Secure Boot** en UEFI. En otros modelos, reinicia normalmente.

4. La mayoría de los ordenadores activan Secure Boot por sí solas después de esto. Si la tuya no, actívalo en tu configuración UEFI. En tarjetas madre ASUS, también establece **OS Type** en **Windows UEFI Mode**.

   En placas MSI, si tu configuración UEFI tiene una opción **Secure Boot Preset**, asegúrate de que esté en **Maximum Security**, incluso si Secure Boot se activó solo. Hazlo antes de reanudar BitLocker si lo suspendiste. El ajuste **Hardware/OS Compatibility** puede permitir componentes de arranque que no superan la comprobación de firma.

5. Comprueba que funciona. Cada línea debe decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las llaves de Secure Boot

Elige la opción que borra **todas** las llaves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres del menú varían entre modelos, así que consulta el manual de tu ordenador si no lo encuentras.

| Marca | Dónde encontrarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode**, luego **Delete All Keys**. Deja Custom Mode activado. En modelos con un menú _Security_ de InsydeH2O (como el XPS 13 DX13260), establece **Secure Boot** en **Enabled**, **Select Secure Mode** en **Audit Mode**, y luego, en _Expert Key Management_, activa **Custom Mode** y pon **Delete all Keys** en **YES**; acepta cualquier código de confirmación que aparezca al reiniciar. Consulta [Solución de problemas](#troubleshooting). Si después la pantalla se queda en negro al iniciar en un ordenador de escritorio con una tarjeta gráfica, conecta el monitor a la tarjeta madre en su lugar. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, desactiva **Provision Factory Default Keys**, luego _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Reset to Setup Mode_. Responde no si ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, luego _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ en OmniBook): **Clear All Secure Boot Keys**, luego confirma cuando reinicies. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

BitLocker es el cifrado de disco de Windows, y puede exigir su llave de recuperación cuando cambia la configuración de arranque. Así que si también usas Windows con BitLocker, suspéndelo mientras configuras Secure Boot. (Suspenderlo es suficiente aquí. Instalar Omarchy junto a Windows es diferente: para eso, BitLocker tiene que estar [completamente desactivado](04-dual-boot-install.md#bitlocker).)

Primero, guarda tu llave de recuperación de 48 dígitos en algún lugar que no sea este ordenador. Luego, antes de cambiar cualquier configuración UEFI, abre una terminal como administrador en Windows y ejecuta:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Cuando estés listo para volver a activar BitLocker, inicia Windows desde el menú de arranque propio de tu ordenador y ejecuta esto en una terminal de administrador.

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
| La comprobación menciona módulos DKMS | Los módulos DKMS son controladores que tu ordenador compiló por sí misma, y Secure Boot no puede cargarlos. Elimina el paquete `-dkms` que nombra y su carpeta sobrante en `/var/lib/dkms`, o reemplázalo con la versión firmada de Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles de Xbox, ejecuta `omarchy install gaming xbox-controllers`. Los controladores firmados necesitan que `linux-omarchy` sea tu único kernel, y que no esté retenido de las actualizaciones. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) en tu configuración UEFI. Si hay una configuración de banco PCR, elige **SHA-256**. |
| IOMMU no está disponible | Activa **Intel VT-d** o **AMD-Vi** en tu configuración UEFI. |
| `iommu.passthrough=0 missing or overridden` | Ejecuta `sudo omarchy boot rebuild` y reinicia. |
| Un error de llave `immutable` durante la inscripción | Tu firmware puede haber borrado solo una llave. Si estás configurando con llaves nuevas, usa la opción que borra **todas** las llaves de Secure Boot. |
| Que la configuración siga pidiéndote borrar las llaves, o que la UEFI solo ofrezca **Audit Mode** | En el firmware Dell afectado, borra todas las llaves de Secure Boot y elige **Audit Mode** en la UEFI. En el firmware InsydeH2O del XPS 13 DX13260 (pestaña _Security_), establece **Secure Boot** en **Enabled**, **Select Secure Mode** en **Audit Mode**, y luego, en _Expert Key Management_, pon **Custom Mode** en **Enabled** y **Delete all Keys** en **YES**; acepta el código de confirmación que se muestra al reiniciar. La aplicación de Secure Boot sigue desactivada mientras el firmware está en Audit Mode. Arranca Omarchy y abre _Configurar > Seguridad > Arranque seguro_. Elige **Re-enroll Secure Boot keys** si se ofrece, confirma después **Enable Secure Boot now?** y sigue las instrucciones de reinicio del asistente. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En tarjetas madre ASUS, también establece **OS Type** en **Windows UEFI Mode**. |
| Un error `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta listada en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy boot rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |
