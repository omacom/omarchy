# Máquina virtual de Windows

Cuando hay un programa de Windows que sí o sí necesitas, como Microsoft Office, puedes ejecutar Windows 11 en una máquina virtual (VM) directamente en tu escritorio de Omarchy. Está pensada para aplicaciones normales: no hay GPU passthrough, así que no sirve para jugar ni para editar vídeo. Está disponible en máquinas x86_64 y aarch64 (instala Windows 11 on Arm en aarch64, incluidas las Mac con Apple Silicon que ejecutan Omarchy).

## Instalación

Antes de empezar, revisa dos cosas:

- **Virtualización.** Tu máquina necesita KVM, la virtualización integrada en Linux, que la mayoría de las máquinas admite. En x86_64 a veces está desactivada en el BIOS; en aarch64, Linux debe arrancar con acceso al modo hipervisor (EL2). El instalador te avisará si KVM no está disponible.
- **Espacio en disco.** Necesitas lo que le asignes a Windows, más unos 10GB para la imagen en sí.

Después:

1. Elige _Instalar > Windows_ en el menú de Omarchy (`Super + Space`).
2. Responde cuánta RAM, cuántos núcleos de CPU y cuánto disco quieres asignarle (64GB o más es el mínimo sensato).
3. Elige un nombre de usuario y una contraseña para Windows. Déjalos en blanco y obtendrás `docker` / `admin`.
4. Espera a que termine la descarga. Lo normal es de 10 a 15 minutos, y puedes seguir el progreso en el navegador en `http://127.0.0.1:8006`. El navegador te pedirá el mismo nombre de usuario y contraseña antes de abrir la consola.

![Un escritorio de Windows con Outlook abierto, ejecutándose en una ventana en Omarchy](images/windows-vm.webp)

## Usarla

Una vez instalada, abre _Windows_ desde el menú de Omarchy (`Super + Space`). Eso inicia la VM si aún no está en marcha y te conecta a ella en pantalla completa mediante RDP, el protocolo de escritorio remoto propio de Windows. Dale de 15 a 30 segundos en un arranque en frío.

La sesión incluye sonido, tu micrófono y un portapapeles compartido, así que copiar texto entre Linux y Windows simplemente funciona. La resolución se adapta a tu ventana y Omarchy transmite la escala de tu pantalla, así que no se ve todo borroso en una pantalla HiDPI.

Cuando cierras la ventana, la VM se apaga automáticamente. Si prefieres dejarla encendida, digamos porque tienes algo trabajando ahí dentro, iníciala mejor con `omarchy windows vm launch --keep-alive`.

El resto de los controles están en el mismo comando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Compartir archivos

El directorio `~/Windows` en tu carpeta personal se comparte automáticamente con la VM. Pon ahí los archivos que quieras que estén accesibles para Windows. El disco virtual de la VM vive en `~/.windows`.

Windows no puede acceder a nada más en tu sistema de archivos, así que estás a salvo de cualquier cosa desagradable del lado de Windows. Nada en tu red puede llegar a Windows tampoco: sus puertos solo responden en localhost y la consola web en el puerto 8006 pide el nombre de usuario y la contraseña de Windows, así que otra cuenta local no puede controlar la VM.

Ambas carpetas pueden ser symlinks a directorios de tu propiedad, lo que es práctico cuando quieres tener el disco virtual en una unidad más grande. El instalador mide el espacio libre en el sistema de archivos que realmente contiene `~/.windows`. Mantén las dos como directorios separados y no pongas una dentro de la otra: al eliminar, se vacía el directorio del disco y se conserva el compartido, y Omarchy se niega a eliminar nada si no puede distinguirlas.

## Licencia

La versión instalada es Windows 11 Pro, sin activar. Necesitarás tu propia clave de licencia para usar las funciones restringidas.

Si este ordenador venía con Windows, la clave OEM sigue en el firmware incluso después de instalar Omarchy. Imprímela con `omarchy windows key`. Esa clave está vinculada a esta máquina. Activará Windows reinstalado en este hardware, pero normalmente no activará la VM.

## Cambiarla o eliminarla

Para cambiar la asignación de recursos después, ejecuta `omarchy windows vm install` en una terminal; eso reescribe la configuración de la VM a partir de tus respuestas.

El archivo de Docker Compose de la VM está en `/var/lib/omarchy/windows/docker-compose.yml` y pertenece a root, así que un proceso ejecutado como tú no puede reescribirlo. Si necesitas editarlo a mano (por ejemplo, para montar un dispositivo USB), edítalo con `sudo` y consulta todas las opciones en [el proyecto Dockur Windows](https://github.com/dockur/windows).

Para deshacerte de todo, usa _Quitar > Windows_ desde el menú de Omarchy. Eso elimina el disco de la VM en `~/.windows` y todo lo instalado dentro de Windows, así que primero copia fuera de la VM cualquier cosa que necesites. Tu carpeta compartida `~/Windows` se queda intacta.
