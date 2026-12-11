# Instalaciones desatendidas

Este capítulo es para quienes instalan Omarchy en muchas máquinas o máquinas virtuales (VMs) y no quieren responder las preguntas del instalador cada vez. Si vas a instalar tu propia computadora, puedes saltártelo.

La ISO de Omarchy puede instalarse sola sin nadie frente al teclado. Tú le das sus respuestas como unos cuantos archivos en una segunda unidad pequeña. Si el instalador encuentra una segunda unidad con la etiqueta `cidata` que contenga esos archivos, los copia, se salta por completo el asistente de configuración y reinicia por su cuenta en el sistema ya terminado. No hay una compilación especial de la ISO ni una entrada extra en el menú de arranque: sin esa unidad conectada, nada cambia y obtienes el asistente normal.

Esto hace que Omarchy sea excelente como imagen base para entornos de desarrollo desechables: crea una VM en Proxmox o con Packer, arráncala, escribe la contraseña del disco en cuanto reinicie y entra por SSH. La etiqueta `cidata` no es un invento de Omarchy. Es la que usa cloud-init, la herramienta estándar para configurar máquinas en la nube, para sus unidades `NoCloud`, así que todas las herramientas comunes de virtualización ya saben cómo conectar una unidad así.

## Los archivos de configuración

Los archivos son exactamente los que escribe el propio asistente del instalador, así que la forma más fácil de obtener un conjunto inicial es hacer una instalación interactiva (en una VM, por ejemplo) y copiar lo que escribió en `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Yes | Username and password hash, and the disk encryption password |
| `authorized_keys` | No | SSH public keys, one per line |
| `tailscale_authkey` | No | Tailscale auth key for joining your tailnet (your private Tailscale network) on first boot |

Algunos detalles para llenarlos:

- Genera el hash de la contraseña para `user_credentials.json` con `openssl passwd -6 "yourpassword"`.
- La contraseña de cifrado del disco va en el nivel superior de `user_credentials.json` como `encryption_password`. Ahí es donde la lee el instalador, no desde el bloque `disk_encryption` en `user_configuration.json`. Sin ella, a menos que el aprovisionamiento esté diferido, la instalación se detiene antes de tocar un disco.
- El nombre y el correo electrónico para los commits de git no forman parte de la instalación. Configúralos una vez que la máquina esté funcionando, por SSH por ejemplo, con `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Como contiene la contraseña del disco, trata la unidad cidata como el secreto que es.

### Instalar sin propietario todavía

También puedes poner un archivo vacío llamado `defer-provisioning` en lugar de `user_credentials.json`. Eso ejecuta la misma [instalación para preparar la máquina para otro propietario](02-getting-started.md) que puedes activar de forma interactiva: la máquina se instala sin datos personales, y quien la arranque primero elige su teclado y crea su usuario. Ese es el modo para equipos de creación de imágenes, donde la unidad no debería llevar las credenciales de nadie.

## Acceso por SSH

Cuando `authorized_keys` está presente, la instalación configura las claves como el `~/.ssh/authorized_keys` del usuario, habilita `sshd` (el servicio que acepta inicios de sesión por SSH) y abre el firewall para él. Una instalación estándar de Omarchy viene con ese servicio deshabilitado y el puerto cerrado, así que una máquina desatendida sería inalcanzable de otro modo. La instalación solo agrega tus claves. No relaja ninguna otra configuración de autenticación del daemon SSH.

Cuando `tailscale_authkey` está presente, la máquina se une en cambio a tu tailnet en el primer arranque: Tailscale se instala desde los paquetes incluidos en la ISO, el firewall permite la interfaz de la tailnet y un trabajo en segundo plano ejecuta la unión en cuanto la máquina tenga red de verdad, reintentándolo hasta que lo logra. Usa una clave reutilizable y preautorizada para que una sola imagen de unidad sirva para muchas máquinas.

## Cómo crear la unidad cidata

Cualquier sistema de archivos con la etiqueta correcta funciona. Una ISO diminuta es la forma fácil:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Luego conéctala a la VM junto con la ISO de Omarchy. Aquí tienes un ejemplo completo para Proxmox:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

El orden de arranque pone el disco primero a propósito: el disco vacío pasa de largo hasta la ISO en el primer arranque, y el sistema instalado arranca desde el disco para siempre después.

## La contraseña del disco al arrancar

Todas las instalaciones están cifradas, así que las instalaciones desatendidas no son totalmente desatendidas: alguien todavía tiene que escribir la contraseña del disco en cada arranque.

- Una máquina que debe arrancar sin nadie presente puede activar el [inicio de sesión sin contraseña](49-security.md#passwordless-login) después de su primer arranque.
- Con `defer-provisioning`, el primer arranque se desbloquea solo para la configuración, y la contraseña elegida ahí desbloquea la unidad de ahí en adelante.
