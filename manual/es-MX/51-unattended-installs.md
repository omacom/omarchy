# Instalaciones desatendidas

La ISO de Omarchy puede instalarse sola, sin nadie frente al teclado. Si el instalador encuentra una segunda unidad con la etiqueta `cidata` que lleve sus archivos de configuración, los copia, se salta por completo el asistente de configuración y reinicia por su cuenta en el sistema ya terminado. No necesitas una compilación especial de la ISO ni una entrada extra en el menú de arranque: sin esa unidad conectada, nada cambia y obtienes el asistente normal.

Esto hace que Omarchy sea excelente como imagen base para entornos de desarrollo desechables: crea una VM en Proxmox o con Packer, arráncala, escribe la contraseña del disco cuando reinicie y entra por SSH. `cidata` es la etiqueta `NoCloud` de cloud-init, así que todas las herramientas de virtualización comunes ya saben cómo conectar una unidad así.

## Los archivos de configuración

Los archivos son exactamente los que escribe el propio asistente del instalador, así que la forma más fácil de obtener un conjunto inicial es hacer una instalación interactiva (en una VM, por ejemplo) y copiar lo que escribió en `/root`:

| Archivo | Obligatorio | Propósito |
|------|----------|---------|
| `user_configuration.json` | Sí | Disco, nombre de host, zona horaria, teclado |
| `user_credentials.json` | Sí | Nombre de usuario y hash de la contraseña, y la frase de contraseña de LUKS |
| `authorized_keys` | No | Claves públicas de SSH, una por línea |
| `tailscale_authkey` | No | Clave de autenticación de Tailscale para unirte a tu tailnet en el primer arranque |

Genera el hash de la contraseña para `user_credentials.json` con `openssl passwd -6 "yourpassword"`.

El nombre y el correo electrónico para los commits de git no forman parte de la instalación. Configúralos una vez que la máquina esté funcionando, por SSH por ejemplo, con `omarchy setup git --name "Jane Doe" --email jane@example.com`.

También puedes poner un archivo vacío llamado `defer-provisioning` en lugar de `user_credentials.json`. Eso ejecuta la misma [instalación para preparar el equipo para otro propietario](02-getting-started.md) que puedes activar de forma interactiva: la máquina se instala sin datos personales, y quien la arranque primero elige su teclado y crea su usuario. Ese es el modo para los equipos de creación de imágenes, donde la unidad no debería llevar las credenciales de nadie.

## Acceso por SSH

Cuando `authorized_keys` está presente, la instalación configura las claves como el `~/.ssh/authorized_keys` del usuario, habilita `sshd` y abre el firewall para él. (Una instalación estándar de Omarchy incluye openssh con el servicio deshabilitado y el puerto cerrado, así que de otro modo una máquina desatendida sería inalcanzable). La instalación solo agrega tus claves: no relaja ninguno de los demás ajustes de autenticación del demonio de SSH.

Cuando `tailscale_authkey` está presente, la máquina se une a tu tailnet en el primer arranque: Tailscale se instala desde los paquetes incluidos en la ISO, el firewall permite la interfaz de la tailnet y un trabajo en segundo plano realiza la unión en cuanto la máquina tiene red de verdad, reintentándolo hasta que lo logra. Usa una clave reutilizable y preautorizada para que una sola imagen de unidad sirva para muchas máquinas.

## Cómo crear la unidad cidata

Funciona cualquier sistema de archivos con la etiqueta correcta. Una ISO diminuta es la forma fácil:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Luego conéctala a la VM junto con la ISO de Omarchy. Aquí va un ejemplo completo de Proxmox:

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

El orden de arranque pone el disco primero a propósito: el disco vacío pasa de largo a la ISO en el primer arranque, y el sistema instalado arranca desde el disco para siempre después.

## Dos advertencias

Todas las instalaciones van cifradas, así que las instalaciones desatendidas no son totalmente desatendidas: alguien todavía tiene que escribir la frase de contraseña de LUKS en cada arranque. Una máquina que debe arrancar sin nadie ahí puede activar el [inicio de sesión sin contraseña](48-security.md#passwordless-login) después de su primer arranque. Con `defer-provisioning`, el primer arranque se desbloquea solo para la configuración, y la contraseña que se elija ahí desbloquea la unidad de ahí en adelante.

La frase de contraseña va en el nivel superior de `user_credentials.json` como `encryption_password` — archinstall la lee ahí, no del bloque `disk_encryption` en `user_configuration.json` — así que trata la unidad cidata como el secreto que es. Sin la frase de contraseña, a menos que se difiera el aprovisionamiento, la instalación se detiene antes de tocar un disco.
