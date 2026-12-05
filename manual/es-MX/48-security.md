# Seguridad

Omarchy se toma la seguridad extremadamente en serio. Esto está pensado para ser un sistema operativo que puedas usar para hacer _Trabajo Real_ en el _Mundo Real_. Donde perder una laptop no puede convertirse en una emergencia de seguridad. Así que esto es lo que hacemos:

1. *El cifrado completo de disco siempre está activado*: Este es el paso más importante para asegurar la protección física de tus datos. Si pierdes tu computadora o te la roban, los datos están completamente cifrados con LUKS (Linux Unified Key Setup) estándar.
2. *El firewall está activado por defecto*: Todo el tráfico entrante está bloqueado por defecto, con algunas excepciones: el puerto 53317 para [LocalSend](https://localsend.org/); las consultas DNS al resolver propio de la computadora en la dirección del puente de Docker (172.17.0.1), aceptadas desde los rangos de direcciones privadas que Docker asigna a sus contenedores; y DNS multicast (puerto 5353), que permite que las impresoras y otros dispositivos de tu red se encuentren entre sí y también anuncia ahí el nombre de tu computadora. Además de eso, el firewall mantiene los permisos estándar de UFW para ping, obtener una dirección de tu router (DHCP) y descubrimiento UPnP. Incluso ssh está desactivado hasta que lo actives en _Configuración > Seguridad > SSHD_, lo que autoriza tu clave SSH, desactiva los inicios de sesión con contraseña y solo entonces abre el puerto 22 (con límite de velocidad contra ataques de fuerza bruta). Incluso restringimos el acceso a Docker con la configuración de [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que tus contenedores queden expuestos accidentalmente al mundo.
3. *Arch siempre tiene las actualizaciones más recientes*: Arch, la distribución subyacente sobre la que está construido Omarchy, es una distribución rolling. Esto significa que cualquier vulnerabilidad de seguridad que se descubra y se corrija en cualquier paquete queda disponible rápidamente para instalarla con `omarchy-update`. De esa manera, siempre estás usando las versiones más recientes y seguras de todo.
4. *Omarchy mantiene sus propios paquetes y su propio mirror*: Por defecto, Omarchy solo depende de paquetes de los repositorios core/extra/multilib propios de Arch (los de Arch Linux ARM en máquinas ARM) y de su propio Omarchy Package Repository. Puedes instalar software directamente desde AUR, pero la instalación base no lo hace; solo algunas instalaciones opcionales, como los navegadores de terceros, obtienen paquetes de AUR.
5. *Cloudflare nos protege contra DDoS*: La infraestructura de distribución de Omarchy (las ISO, los paquetes de Omarchy y el mirror de Arch) está protegida detrás del formidable escudo contra DDoS de Cloudflare y alojada en su CDN. Esto ofrece una disponibilidad excelente.

## Cambiar tus contraseñas

En una instalación cifrada tienes dos contraseñas: la que desbloquea el disco al arrancar y la que usas para iniciar sesión y para `sudo`. La configuración inicial hace que sean la misma. _Actualizar > Contraseña_ en el menú de Omarchy cambia ambas a la vez, para que sigan siendo la misma: te pide la contraseña actual del disco, luego la nueva, cambia la del disco y después establece tu contraseña de inicio de sesión para que coincida. Sin cifrado de disco, solo cambia tu contraseña de inicio de sesión. Si un cambio se interrumpe, ejecuta _Actualizar > Contraseña_ de nuevo: te pedirá la contraseña que desbloquea el disco ahora, terminará el cambio y establecerá tu contraseña de inicio de sesión con esa misma. Para cambiar la contraseña de otro disco cifrado, ejecuta `omarchy-drive-password` en una terminal.

## Entregar una máquina que ya usaste

Si vas a entregar tu máquina a otra persona, no tienes que reinstalarla. Ejecuta _Eliminar > Restablecimiento de fábrica_ en el menú de Omarchy, escribe `reset` para confirmar, introduce tu contraseña de cifrado del disco si te la pide y reinicia. Eso borra todas las cuentas de usuario y todo lo que hay en `/home`, descarta todos los paquetes y cambios del sistema que hiciste desde la instalación y borra la identidad de la máquina: conexiones de red, claves de host y todo. Lo que vuelve a arrancar es el asistente de configuración del primer arranque, listo para que su nuevo propietario introduzca su propio nombre y una contraseña, que también desbloquea el disco si está cifrado.

Funciona restaurando la instantánea base que toma el instalador, así que solo está disponible en máquinas instaladas desde la ISO de Omarchy. Y en un disco instalado sin cifrado, como permitían los instaladores más antiguos, un restablecimiento es un borrado en lugar de un borrado seguro, así que si los datos eran sensibles, haz una instalación limpia en su lugar. Si activaste Secure Boot, [desactívalo](#turn-off-secure-boot) antes del restablecimiento. Una máquina que se movió a systemd-boot para Secure Boot vuelve a su cargador de arranque original, así que su siguiente propietario configura Secure Boot desde el principio.

## sudo sin contraseña

A veces quieres que `sudo` deje de pedir la contraseña, sobre todo cuando un agente de IA está haciendo una larga tanda de trabajo del sistema por ti. _Configuración > Seguridad > Sudo sin contraseña_ te pregunta durante cuánto tiempo permitir el acceso: **15 minutos**, **1 hora**, **1 día** o **Permanentemente**. Mientras el acceso esté activo, aparece un icono rojo de advertencia junto a los demás indicadores de la barra de menús. Haz clic en él o ejecuta el comando de nuevo para desactivar el acceso. También puedes pasar tu propio número de minutos (de 1 a 1440) con `omarchy-sudo-passwordless 30`, o usar `omarchy-sudo-passwordless permanent`.

El acceso temporal caduca automáticamente, incluso inmediatamente después de reanudar desde una suspensión que haya cruzado la fecha límite. Reiniciar la computadora lo termina antes de tiempo. El acceso permanente sobrevive a los reinicios y permanece activado hasta que lo desactives.

Actualizar o eliminar el paquete de configuración de Omarchy termina cualquier concesión temporal antes de que cambie su soporte de caducidad. Si el comando informa de un error de autorización o de limpieza, resuélvelo antes de intentar activar otra concesión; un error no significa que el acceso sin contraseña esté inactivo.

Tenlo muy claro: mientras esté activado, cualquier cosa que se ejecute como tu usuario puede hacer cualquier cosa como root sin que se le pregunte. Esa es toda la intención, y también todo el riesgo.

## Inicio de sesión sin contraseña

Algunas máquinas tienen que arrancar sin que haya nadie ahí para escribir la contraseña del disco: una máquina remota, un servidor doméstico o una que le entregaste a un agente. _Configuración > Seguridad > Inicio de sesión sin contraseña_ coloca una clave que desbloquea el disco en la imagen de arranque, para que la máquina arranque directamente a tu escritorio, para el **Siguiente arranque**, los **Siguientes 3 arranques** o **Siempre**. Al despertar de la suspensión también deja de pedirte la contraseña. Ejecútalo de nuevo para desactivarlo, lo que elimina la clave del disco.

Mientras esté activado, el cifrado ya no protege la máquina contra alguien que se la lleve: la clave viaja con ella. Actívalo solo durante el tiempo que lo necesites.

## Secure Boot

Secure Boot hace que tu computadora compruebe que el cargador de arranque y el kernel estén firmados antes de iniciarlos. Algunos juegos lo necesitan, como [Fortnite](26-gaming.md#fortnite). Funciona en la mayoría de las PC Intel y AMD. No está disponible en máquinas ARM (laptops RTX Spark, el DGX Spark, laptops Snapdragon, la Raspberry Pi), Macs, la Steam Deck ni la HP ZBook Ultra G3a 16. La ZBook necesita una solución alternativa para la suspensión que entra en conflicto con Secure Boot.

### Antes de empezar

- Si también usas Windows con BitLocker, [suspende BitLocker](#windows-and-bitlocker) antes de cambiar cualquier cosa en tu configuración UEFI.
- Ejecuta `omarchy update` y reinicia si te lo pide.
- En tu configuración UEFI, activa **TPM 2.0** (a menudo llamado Intel PTT o AMD fTPM) e **IOMMU** (Intel VT-d o AMD-Vi).
- Tu configuración UEFI debe permitirte borrar las claves de Secure Boot. Algunas laptops, como muchas Razer Blades, no lo permiten y todavía no pueden usar Secure Boot.
- La forma más fácil es _Configuración > Seguridad > Secure Boot_ en el menú de Omarchy (`Super + Space`), que te guía por todo lo siguiente y se vuelve a abrir después de cada reinicio. Si ese elemento del menú no está ahí, Secure Boot no está disponible en esta instalación.
- Ejecuta primero `omarchy-boot-backend`. Si dice `limine`, tienes que usar el menú, porque primero mueve tu computadora a systemd-boot, el cargador de arranque que necesita Secure Boot. Eso requiere dos reinicios y no se puede deshacer. El cambio elimina tus instantáneas más antiguas y es posible que Windows desaparezca del menú de arranque, así que asegúrate de que el propio menú de arranque de tu computadora pueda iniciar Windows antes de empezar.
- La hibernación no funciona mientras Secure Boot está activado, y algunas instantáneas más antiguas no se pueden restaurar.

### Activar Secure Boot

1. Comprueba si tu computadora está lista.

   ```bash
   sudo omarchy boot secure --check
   ```

   Si no imprime nada, estás listo. Si informa de un problema, arréglalo (consulta [Solución de problemas](#troubleshooting)) y ejecuta la comprobación de nuevo.

2. Si ya configuraste Omarchy Secure Boot y conservaste sus claves, o si gestionas tus claves con `sbctl`, salta al paso 3. Si dependes de otras claves personalizadas de Secure Boot, detente aquí y consúltalo con quien gestione esas claves. Borrarlas puede impedir que arranque otro sistema operativo. En caso contrario, reinicia en tu configuración UEFI con `systemctl reboot --firmware-setup`, borra todas las claves de Secure Boot como se muestra en la tabla siguiente, y luego guarda y sal.

3. De vuelta en Omarchy, activa Secure Boot y reinicia:

   ```bash
   sudo omarchy boot secure enable
   ```

4. La mayoría de las computadoras activan Secure Boot por sí solas después de esto. Si la tuya no lo hace, actívalo en tu configuración UEFI. En placas ASUS, establece también **OS Type** en **Windows UEFI Mode**.

5. Comprueba que funciona. Cada línea debe decir `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Si suspendiste BitLocker, arranca en Windows y [vuelve a activarlo](#windows-and-bitlocker).

### Borrar las claves de Secure Boot

Elige la opción que borre **todas** las claves. No elijas **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Los nombres de los menús varían entre modelos, así que consulta el manual de tu computadora si no la encuentras.

| Marca | Dónde encontrarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activa **Custom Mode** y luego **Delete All Keys**. Deja Custom Mode activado. Si después la pantalla permanece en negro al arrancar en una computadora de escritorio con tarjeta gráfica, conecta el monitor a la placa base en su lugar. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. En algunos modelos, **Reset to Setup Mode** no las borra todas. |
| **ASUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego ve a _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: establece **Secure Boot Mode** en **Custom**, desactiva **Provision Factory Default Keys** y luego ve a _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego ve a _Key Management > Reset to Setup Mode_. Responde que no si ofrece **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: establece **Secure Boot Mode** en **Custom** y luego ve a _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys** y luego confirma cuando reinicies. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deja **Enforce Secure Boot** activado. |

### Windows y BitLocker

Si también usas Windows con BitLocker, guarda tu clave de recuperación de 48 dígitos en un lugar distinto de esta computadora. Antes de cambiar cualquier configuración UEFI, abre una terminal como administrador en Windows y ejecuta:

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
| La comprobación menciona módulos DKMS | Secure Boot no puede cargar controladores que tu computadora haya compilado por sí misma. Elimina el paquete `-dkms` que nombra y su carpeta sobrante en `/var/lib/dkms`, o sustitúyelo por la versión firmada de Omarchy, como `linux-omarchy-nvidia-open` en lugar de `nvidia-open-dkms`. Para mandos de Xbox, ejecuta `omarchy install gaming xbox-controllers`. Los controladores firmados necesitan que `linux-omarchy` sea tu único kernel y que no esté retenido sin actualizaciones. |
| Falta TPM 2.0 | Activa **TPM 2.0** (Intel PTT o AMD fTPM) en tu configuración UEFI. Si hay una configuración de banco PCR, elige **SHA-256**. |
| IOMMU no está disponible | Activa **Intel VT-d** o **AMD-Vi** en tu configuración UEFI. |
| `iommu.passthrough=0 missing or overridden` | Ejecuta `sudo omarchy-boot-rebuild` y reinicia. |
| Un error de clave `immutable` durante la inscripción | Es posible que tu firmware solo haya borrado una clave. Si estás haciendo la configuración con claves nuevas, usa la opción que borre **todas** las claves de Secure Boot. |
| `SecureBoot=0` después de reiniciar | Activa **Secure Boot** en tu configuración UEFI. En placas ASUS, establece también **OS Type** en **Windows UEFI Mode**. |
| Un error de `extra signature` | Otra herramienta, como `sbctl sign`, volvió a firmar los archivos de arranque de Omarchy. Ejecuta `sudo omarchy boot secure status` y usa `sudo sbctl remove-file <path>` para cada ruta indicada en la línea `sbctl tracking`. Si el error nombra el kernel, reinstálalo con `sudo pacman -S linux-omarchy`. Si nombra el cargador, ejecuta `sudo pacman -S systemd-boot-omarchy-signed`. Luego ejecuta `sudo omarchy-boot-rebuild`. No uses `sbctl sign` en los archivos de Omarchy. |
| El restablecimiento de fábrica o la restauración de una instantánea se niega a ejecutarse | [Desactiva Secure Boot](#turn-off-secure-boot) primero. |

## Claves de firma

La clave pública para todas las firmas de las ISO y el paquete del repositorio de Omarchy es `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifícala en openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). El paquete `omarchy/omarchy-keyring` también la contiene y se usará para distribuir sin problemas cualquier posible actualización.

Puedes encontrar la firma de cualquier versión ISO agregando `.sig` a su URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Las ISO de la edición de China empiezan con `omarchy-cn` en su lugar, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
