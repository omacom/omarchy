# Seguridad

Omarchy se toma la seguridad sumamente en serio. Está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_. Donde perder una laptop no pueda derivar en una emergencia de seguridad. Así que esto es lo que hacemos:

1. *El cifrado de disco completo siempre está activado*: Este es el paso más importante para asegurar la protección física de tus datos. Si tu computadora se pierde o te la roban, los datos están totalmente cifrados usando LUKS estándar (Linux Unified Key Setup).
2. *El firewall está activado por defecto*: Todo el tráfico entrante está bloqueado por defecto, con algunas excepciones: el puerto 53317 para [LocalSend](https://localsend.org/); las consultas DNS al resolver propio de la computadora en la dirección del puente de Docker (172.17.0.1), aceptadas desde los rangos de direcciones privadas que Docker asigna a sus contenedores; y DNS multicast (puerto 5353), que permite que las impresoras y otros dispositivos de tu red se encuentren entre sí y también anuncia el nombre de tu computadora ahí. Además de eso, el firewall mantiene los permisos estándar de UFW para ping, obtener una dirección de tu router (DHCP) y descubrimiento UPnP. Incluso ssh está desactivado hasta que lo actives mediante _Setup > Security > SSHD_, que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra fuerza bruta). Incluso restringimos el acceso a Docker usando la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos accidentalmente al mundo.
3. *Arch siempre tiene las actualizaciones más recientes*: Arch, la distro subyacente sobre la que está construido Omarchy, es una distribución rolling. Esto significa que cualquier vulnerabilidad de seguridad que se descubra y se corrija en cualquier paquete está disponible rápidamente para instalar usando `omarchy-update`. Así siempre ejecutas las versiones más recientes y seguras de todo.
4. *Omarchy mantiene sus propios paquetes y mirror*: Omarchy solo depende por defecto de paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Repositorio de Paquetes de Omarchy. Puedes instalar software directamente desde AUR, pero la instalación base no lo hace — solo algunas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes de AUR.
5. *Cloudflare nos protege de DDoS*: La infraestructura de distribución de Omarchy — las ISO, los paquetes de Omarchy, el mirror de Arch — está protegida detrás del formidable escudo contra DDoS de Cloudflare y alojada en su CDN. Esto proporciona una disponibilidad excelente.

## Cambiar tus contraseñas

Tienes dos contraseñas en una instalación cifrada: la que desbloquea la unidad al arrancar y la que usas para iniciar sesión y para `sudo`. La configuración inicial hace que sean la misma. _Update > Password_ en el menú de Omarchy cambia ambas a la vez, para que sigan siendo la misma: te pide la contraseña actual de la unidad, luego la nueva, cambia la de la unidad y luego establece tu contraseña de inicio de sesión para que coincida. Sin cifrado de unidad solo cambia tu contraseña de inicio de sesión. Si un cambio se interrumpe, ejecuta _Update > Password_ de nuevo: te pide la contraseña que desbloquea la unidad ahora, termina el cambio y establece tu contraseña de inicio de sesión con esa. Para cambiar la contraseña de otra unidad cifrada, ejecuta `omarchy-drive-password` en una terminal.

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a alguien más, no tienes que reinstalarla. Ejecuta _Remove > Factory Reset_ en el menú de Omarchy, escribe `reset` para confirmar, ingresa tu contraseña de cifrado de la unidad si te la pide y reinicia. Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, desecha todos los paquetes y cambios del sistema que hiciste desde la instalación y borra la identidad de la máquina — conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo dueño ingrese su propio nombre y una contraseña, que también desbloquea la unidad si está cifrada.

Funciona restaurando la instantánea base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy. Y en una unidad instalada sin cifrado, como permitían los instaladores más antiguos, un restablecimiento es una eliminación en lugar de un borrado seguro, así que si los datos eran sensibles, haz una instalación limpia en su lugar.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedirla, la mayoría de las veces cuando un agente de IA está haciendo un tramo largo de trabajo del sistema por ti. _Setup > Security > Passwordless Sudo_ te pregunta cuánto tiempo permitir el acceso: **15 minutos**, **1 hora**, **1 día** o **Permanentemente**. Aparece un icono rojo de advertencia junto a los demás indicadores de la barra de menú mientras el acceso está activo. Haz clic en él o ejecuta el comando de nuevo para desactivar el acceso. También puedes pasar tu propio número de minutos (de 1 a 1440) con `omarchy-sudo-passwordless 30`, o usar `omarchy-sudo-passwordless permanent`.

El acceso con tiempo definido expira automáticamente, incluso inmediatamente después de reanudar de una suspensión que cruzó la fecha límite. Reiniciar la computadora lo termina antes. El acceso permanente sobrevive a los reinicios y permanece activado hasta que lo desactives.

Actualizar o eliminar el paquete de configuración de Omarchy termina cualquier concesión temporal antes de que cambie su soporte de expiración. Si el comando reporta un error de autorización o de limpieza, resuélvelo antes de intentar activar otra concesión; un error no significa que el acceso sin contraseña esté inactivo.

Tenlo muy claro: mientras está activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pregunte. Ese es todo el punto, y también es todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor en casa o una que le entregaste a un agente. _Setup > Security > Passwordless Login_ coloca una clave que desbloquea el disco en la imagen de arranque, para que la máquina arranque directo a tu escritorio, para el **Próximo arranque**, los **Próximos 3 arranques** o **Siempre**. Al despertar del modo de suspensión también deja de pedirte tu contraseña. Ejecútalo de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras está activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites.

## Secure Boot

Secure Boot hace que tu computadora verifique que el bootloader y el kernel estén firmados antes de iniciarlos. Algunos juegos lo necesitan, como [Fortnite](26-gaming.md#fortnite). Funciona en la mayoría de las PC Intel y AMD. Las Mac, la Steam Deck y la HP ZBook Ultra G3a 16 están excluidas. La ZBook necesita una solución alternativa para la suspensión que entra en conflicto con Secure Boot.

### Antes de empezar

- Si también usas Windows con BitLocker, [suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- Ejecuta `omarchy update` y reinicia si te lo pide.
- En tu configuración UEFI, activa **TPM 2.0** (a menudo llamado Intel PTT o AMD fTPM) e **IOMMU** (Intel VT-d o AMD-Vi).
- Tu configuración UEFI debe permitirte borrar las claves de Secure Boot. Algunas laptops, como muchas Razer Blades, no lo permiten y aún no pueden usar Secure Boot.
- Ejecuta `omarchy-boot-backend`. Si dice `limine`, usa _Setup > Security > Secure Boot_ en el menú de Omarchy (`Super + Space`) en lugar de los pasos siguientes. Primero mueve tu computadora a systemd-boot, el cargador de arranque que necesita Secure Boot, lo que toma dos reinicios y no se puede deshacer, y luego te guía para activar Secure Boot. El cambio borra tus instantáneas más antiguas y Windows puede desaparecer del menú de arranque, así que asegúrate de que el propio menú de arranque de tu computadora pueda iniciar Windows antes de empezar. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación.
- La hibernación no funciona mientras Secure Boot está activado y algunas instantáneas más antiguas no se pueden restaurar.

### Activar Secure Boot

1. Verifica si tu computadora está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si reporta un problema, arréglalo (consulta [Solución de problemas](#troubleshooting)) y ejecuta la verificación de nuevo.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus claves, o administras tus claves con `sbctl`, salta al paso 3. Si dependes de otras claves personalizadas de Secure Boot, detente aquí y consúltalo con quien administre esas claves. Borrarlas puede impedir que otro sistema operativo arranque. En caso contrario, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las claves de Secure Boot como se muestra en la tabla siguiente y luego guarda y sal.

3. De vuelta en Omarchy, activa Secure Boot y reinicia:

   ```bash
   sudo omarchy boot secure enable
   ```

4. La mayoría de las computadoras activan Secure Boot por sí solas después de esto. Si la tuya no lo hace, actívalo en tu configuración UEFI. En placas ASUS, establece también **OS Type** en **Windows UEFI Mode**.

5. Verifica que esté funcionando. Cada línea debe decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las claves de Secure Boot

Elige la opción que borre **todas** las claves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres de los menús varían entre modelos, así que consulta el manual de tu computadora si no la encuentras.

| Marca | Dónde encontrarla |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode** y luego **Delete All Keys**. Deja Custom Mode activado. Si después la pantalla permanece en negro al arrancar en una computadora de escritorio con tarjeta gráfica, conecta el monitor a la placa base en su lugar. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, desactiva **Provision Factory Default Keys** y luego _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego _Key Management > Reset to Setup Mode_. Responde no si te ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys** y luego confirma cuando reinicies. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

Si también usas Windows con BitLocker, guarda tu clave de recuperación de 48 dígitos en algún lugar que no sea esta computadora. Antes de cambiar cualquier configuración UEFI, abre una terminal como administrador en Windows y ejecuta:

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
| La verificación menciona módulos DKMS | Secure Boot no puede cargar controladores que tu computadora compiló por sí misma. Elimina el paquete `-dkms` que nombra y su carpeta restante en `/var/lib/dkms`, o reemplázalo con la versión firmada de Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles de Xbox, ejecuta `omarchy install gaming xbox-controllers`. Los controladores firmados necesitan que `linux-omarchy` sea tu único kernel y que no esté retenido de las actualizaciones. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) en tu configuración UEFI. Si hay una configuración de banco PCR, elige **SHA-256**. |
| IOMMU no está disponible | Activa **Intel VT-d** o **AMD-Vi** en tu configuración UEFI. |
| `iommu.passthrough=0 missing or overridden` | Ejecuta `sudo omarchy-boot-rebuild` y reinicia. |
| Un error de clave `immutable` durante el registro | Es posible que tu firmware haya borrado solo una clave. Si estás configurando con claves nuevas, usa la opción que borra **todas** las claves de Secure Boot. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En placas ASUS, establece también **OS Type** en **Windows UEFI Mode**. |
| Un error de `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta indicada en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy-boot-rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |

## Claves de firma

La clave pública para todas las firmas de las ISO y el paquete del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene y se usará para desplegar sin problemas cualquier actualización potencial.

Puedes encontrar la firma de cualquier versión de la ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
