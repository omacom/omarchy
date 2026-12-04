# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Esto está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_. Donde perder una laptop no pueda derivar en una emergencia de seguridad. Así que esto es lo que hacemos:

1. *Cifrado completo de disco siempre activado*: Este es el paso más importante para asegurar la protección física de tus datos. Si tu computadora se pierde o te la roban, los datos están completamente cifrados usando LUKS estándar (Linux Unified Key Setup).
2. *Firewall activado por defecto*: Todo el tráfico entrante está bloqueado por defecto, con algunas excepciones: el puerto 53317 para [LocalSend](https://localsend.org/); las consultas DNS al resolver propio de la computadora en la dirección del puente de Docker (172.17.0.1), aceptadas desde los rangos de direcciones privadas que Docker asigna a sus contenedores; y el DNS multicast (puerto 5353), que permite que las impresoras y otros dispositivos de tu red se encuentren entre sí y también anuncia el nombre de tu computadora ahí. Además de esas, el firewall mantiene los permisos estándar de UFW para ping, obtener una dirección de tu router (DHCP) y el descubrimiento UPnP. Incluso ssh está desactivado hasta que lo actives vía _Setup > Security > SSHD_, que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra ataques de fuerza bruta). Incluso restringimos el acceso a Docker usando la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos accidentalmente al mundo.
3. *Arch siempre tiene las últimas actualizaciones*: Arch, la distribución subyacente sobre la que está construido Omarchy, es una distribución rolling. Esto significa que cualquier vulnerabilidad de seguridad que se descubra y se parchee en cualquier paquete estará disponible rápidamente para instalarse usando `omarchy-update`. De esa manera siempre ejecutas las versiones más recientes y más seguras de todo.
4. *Omarchy mantiene sus propios paquetes y su propio mirror*: Omarchy solo depende por defecto de paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Repositorio de Paquetes de Omarchy. Puedes instalar software directamente desde AUR, pero la instalación base no lo hace — solo algunas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes de AUR.
5. *Cloudflare nos protege de DDoS*: La infraestructura de distribución de Omarchy — las ISO, los paquetes de Omarchy, el mirror de Arch — está protegida detrás del formidable escudo contra DDoS de Cloudflare y alojada en su CDN. Esto proporciona una disponibilidad excelente.

## Cambiar tus contraseñas

Tienes dos contraseñas en una instalación cifrada: la que desbloquea la unidad al arrancar y la que usas para iniciar sesión y para `sudo`. La configuración hace que sean la misma. _Update > Password_ en el menú de Omarchy cambia ambas a la vez, para que se mantengan iguales: te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y luego establece tu contraseña de inicio de sesión para que coincida. Sin cifrado de unidad, cambia solo tu contraseña de inicio de sesión. Si un cambio se interrumpe, ejecuta _Update > Password_ de nuevo: te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión en esa. Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy-drive-password` en una terminal.

## Entregar una máquina que ya usaste

Si le vas a entregar tu máquina a alguien más, no tienes que reinstalarla. Ejecuta _Remove > Factory Reset_ en el menú de Omarchy, escribe `reset` para confirmar, ingresa tu contraseña de cifrado de la unidad si se te pide y reinicia. Eso borra cada cuenta de usuario y todo lo que hay en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación y borra la identidad de la máquina — conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo propietario ingrese su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Funciona restaurando la instantánea base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy. Y en una unidad instalada sin cifrado, como lo permitían los instaladores más antiguos, un restablecimiento es una eliminación en lugar de un borrado seguro, así que si los datos eran sensibles, haz en su lugar una instalación limpia.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedirla, con mayor frecuencia cuando un agente de IA está haciendo una larga tanda de trabajo del sistema por ti. _Setup > Security > Passwordless Sudo_ te pregunta durante cuánto tiempo quieres permitir el acceso: **15 minutos**, **1 Hora**, **1 Día** o **Permanentemente**. Aparece un icono rojo de advertencia junto a los demás indicadores de la barra de menú mientras el acceso está activo. Haz clic en él o ejecuta el comando de nuevo para desactivar el acceso. También puedes pasar tu propio número de minutos (de 1 a 1440) con `omarchy-sudo-passwordless 30`, o usar `omarchy-sudo-passwordless permanent`.

El acceso con tiempo limitado expira automáticamente, incluso inmediatamente después de reanudar de una suspensión que haya cruzado la fecha límite. Reiniciar la computadora lo termina antes de tiempo. El acceso permanente sobrevive a los reinicios y permanece habilitado hasta que lo desactives.

Actualizar o eliminar el paquete de configuración de Omarchy termina cualquier concesión temporal antes de que cambie su soporte de expiración. Si el comando reporta un error de autorización o de limpieza, resuélvelo antes de intentar habilitar otra concesión; un error no significa que el acceso sin contraseña esté inactivo.

Ten esto muy claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pregunte. Ese es todo el punto, y también es todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa o una que le entregaste a un agente. _Setup > Security > Passwordless Login_ pone en la imagen de arranque una clave que desbloquea el disco, para que la máquina arranque directo a tu escritorio, para el **Siguiente arranque**, los **Siguientes 3 arranques** o **Siempre**. Al despertar de la suspensión también deja de pedir tu contraseña. Ejecútalo de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites.

## Secure Boot

Omarchy ofrece UEFI Secure Boot opcional en x86_64 con cargadores de arranque y kernels firmados por Omarchy. No generas, almacenas ni rotas claves de firma del kernel en tu máquina: Omarchy firma el cargador de arranque y el kernel de forma centralizada, y `omarchy-boot-secure` inscribe la CA raíz pública de Omarchy junto con las claves de Microsoft.

Antes de habilitar Secure Boot, confirma que tu máquina cumple estos requisitos:

- **Firmware UEFI x86_64** con **TPM 2.0** y **IOMMU por hardware** (Intel VT-d o AMD-Vi) habilitado en la configuración UEFI. BIOS/arranque legacy, Mac con Intel y T2, Steam Deck, HP ZBook Ultra G3a 16 y ARM (`aarch64`) no son compatibles hoy.
- **`systemd-boot` activo:** verifícalo con `omarchy-boot-backend`. Si tu máquina usa Limine, cambia primero con _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), que requiere dos arranques exitosos para completarse, y confirma `Switch: active` con `omarchy-boot-switch status`. El cambio elimina las instantáneas de Limine y puede quitar otras entradas de SO del menú de arranque.
- **Sin módulos DKMS activos:** bajo el bloqueo del kernel, los módulos DKMS sin firmar compilados localmente no pueden cargarse. Elimina cualquier paquete `*-dkms` y los árboles sobrantes bajo `/var/lib/dkms`, o cambia a paquetes de controladores precompilados de Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (o claves `sbctl` existentes):** tu firmware debe permitirte borrar las claves de Secure Boot para entrar en Setup Mode, para que `omarchy-boot-secure` pueda inscribir la CA raíz de Omarchy. Las laptops cuyo firmware oculta la gestión de claves de Secure Boot (como muchos modelos Razer Blade) no pueden inscribir CA personalizadas hasta que Omarchy distribuya un shim firmado por Microsoft.
- **Concesión en la hibernación:** el bloqueo del kernel impide reanudar imágenes de hibernación no verificadas, así que la hibernación no está disponible mientras Secure Boot está habilitado.

### Habilitar Secure Boot

1. Ejecuta `omarchy update` y reinicia si se instaló un nuevo kernel.

2. Instala la herramienta de configuración y revisa tu máquina antes de tocar la configuración UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Si arrancas en dual-boot con Windows y **BitLocker**, suspende BitLocker en un PowerShell de Windows elevado **antes** de cambiar cualquier clave o configuración de Secure Boot (incluidas las actualizaciones de claves de User Mode), y ten a la mano tu clave de recuperación de BitLocker de 48 dígitos:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Entra en UEFI Setup Mode (paso único en el BIOS).** Omite este paso si ya gestionas claves con `sbctl` en User Mode o si la CA raíz de Omarchy ya está inscrita. Respalda cualquier clave personalizada que quieras conservar, reinicia en la configuración UEFI con `systemctl reboot --firmware-setup` y borra **todas** las claves de Secure Boot (no elijas _Restore Factory Keys_, el _Reset All Keys_ de Dell ni _Reset BIOS Defaults_):

   | Firmware / Proveedor | Dónde entrar en Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (mantén _Enforce Secure Boot_ habilitado). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Deja _Custom Mode_ habilitado y evita _Reset All Keys_. En computadoras de escritorio Dell XPS con GPU discretas (como las XPS 8950/8960), cambia el monitor a la salida de pantalla integrada si el POST se queda en blanco después de borrar las claves. |
   | **ThinkPad / Lenovo** | Usa la opción específica del modelo bajo _Security > Secure Boot_ que borre **todas** las claves de Secure Boot. Borrar solo `PK` puede dejar `KEK` y `db` inmutables. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, computadoras de escritorio)** | _Security_ o _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (o _Delete all Secure Boot variables_). |

5. Vuelve a arrancar en Omarchy y habilita Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reinicia. Muchas placas activan Secure Boot automáticamente después de la inscripción; si la tuya lo deja desactivado, abre la configuración UEFI y establece **Secure Boot** en **Enabled**. Después de volver a arrancar en Omarchy, verifica que pasen las 14 comprobaciones:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Si arrancas en dual-boot con Windows, arranca Windows desde el menú de arranque de tu firmware para confirmar que inicia sin problemas. Si BitLocker fue suspendido en el paso 3, verifica que `Confirm-SecureBootUEFI` devuelva `True` en un PowerShell elevado y reanuda BitLocker para que se vuelva a sellar contra la base de datos actualizada de Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nunca ejecutes `sbctl sign` sobre el kernel de Omarchy ni sobre `systemd-boot` — ambos llegan prefirmados por Omarchy, y `omarchy-boot-secure` rechaza las copias refirmadas localmente.

### Deshabilitar Secure Boot

1. Si arrancas en dual-boot con Windows y BitLocker, suspende BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) antes de cambiar la configuración de UEFI Secure Boot o de restaurar las claves de fábrica.
2. Reinicia en la configuración del firmware UEFI y establece **Secure Boot** en **Disabled**.
3. Vuelve a arrancar en Omarchy y ejecuta:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` se niega a ejecutarse mientras el firmware siga reportando Secure Boot habilitado, para que no puedas dejar tu máquina accidentalmente sin capacidad de arrancar. Una vez desactivado, opcionalmente puedes restaurar las claves de fábrica en el BIOS y luego arrancar Windows para reanudar BitLocker.

### Solución de problemas

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Elimina el paquete `*-dkms` indicado y el directorio sobrante bajo `/var/lib/dkms`, o cambia a un paquete precompilado y firmado como `linux-omarchy-nvidia-open` o `linux-omarchy-nvidia-580xx`, y luego vuelve a ejecutar `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` o `db-...`:** Solo se borró `PK`. Usa la opción del firmware que borre **todas** las claves de Secure Boot, reinicia y vuelve a intentar `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` o `Signed systemd-boot loader has an extra signature`:** Deja de rastrear la ruta reportada con `sudo sbctl remove-file <path>`, reinstala `linux-omarchy` o `systemd-boot-omarchy-signed`, ejecuta `sudo omarchy-boot-rebuild` y vuelve a intentarlo.
- **`Omarchy Secure Boot is enabled` durante un restablecimiento de fábrica o la restauración de una instantánea antigua:** Desactiva Secure Boot en el firmware y ejecuta primero `sudo omarchy-boot-secure disable`.

## Claves de firma

La clave pública para todas las firmas de las ISO y los paquetes del repo de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también contiene esta clave y se usará para desplegar cualquier actualización potencial sin problemas.

Puedes encontrar la firma de cualquier lanzamiento de ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
