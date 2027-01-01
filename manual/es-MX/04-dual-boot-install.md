# Arranque dual con Windows

Puedes instalar Omarchy junto a Windows (u otro sistema operativo) en la misma unidad y elegir entre ellos cuando arranca la computadora. Omarchy solo necesita espacio no asignado, que obtienes al reducir Windows. El lado de Omarchy está cifrado exactamente igual que en una instalación en todo el disco, con LUKS, el cifrado de disco estándar de Linux.

Todo consta de cuatro pasos:

1. Desactiva [BitLocker](#bitlocker) en Windows, si está activado.
2. [Haz espacio](#making-space-on-windows) reduciendo la partición de Windows.
3. [Instala Omarchy](#installing-omarchy) en el espacio libre.
4. [Elige tu sistema operativo](#choosing-your-os-at-boot) al arrancar.

Respalda todo lo que no puedas darte el lujo de perder antes de empezar. Redimensionar particiones es algo rutinario, pero sigue siendo cirugía en tu disco.

## BitLocker

BitLocker es el cifrado de disco de Windows, y el instalador de Omarchy se detiene si el disco todavía lo usa. Así que primero desactívalo:

1. En Windows, desactiva BitLocker para todas las unidades de ese disco en **Panel de control > Cifrado de unidad BitLocker**, o desactiva **Configuración > Privacidad y seguridad > Cifrado de dispositivo**.
2. Espera hasta que termine de descifrar antes de reducir el volumen.

Suspender BitLocker no es suficiente en este caso. (Suspender es lo que haces antes de [configurar Secure Boot](49-security.md#windows-and-bitlocker), que es una tarea distinta).

![Configuración de Windows con el Cifrado de dispositivo desactivado](images/dual-boot-7.webp)

## Cómo hacer espacio en Windows

1. Escribe `disk management` en el menú Inicio y selecciona la opción **Crear y formatear particiones del disco duro**.

   ![Búsqueda de "disk management" en el menú Inicio de Windows](images/dual-boot-1.webp)

2. Haz clic derecho en la partición de Windows y elige **Reducir volumen**.

   ![Clic derecho en la partición C: en Administración de discos y selección de Reducir volumen](images/dual-boot-2.webp)

3. Ingresa la cantidad en la que quieres reducir el volumen. Ese será el tamaño de tu futura instalación de Omarchy, incluida su partición de arranque.

   ![El cuadro de diálogo Reducir con 51200 MB ingresados como la cantidad a reducir](images/dual-boot-3.webp)

Cuando termines, deberías ver algo como esto, donde la sección de 50GB es donde se instalará Omarchy en este ejemplo.

![Administración de discos mostrando 50 GB de espacio no asignado después de la partición C:](images/dual-boot-4.webp)

## Cómo instalar Omarchy

Arranca desde la memoria USB de Omarchy y sigue el instalador como en [Cómo instalar Omarchy](02-getting-started.md). La única diferencia viene después de que seleccionas tu disco: te da la opción de **Free space install**. Selecciónala para evitar que el instalador borre todo el disco.

![El instalador con "Free space install (alongside existing data)" seleccionado](images/dual-boot-5.webp)

Confirma que todo se vea bien y espera a que la instalación termine como siempre.

![El instalador pidiendo confirmar la instalación de Omarchy en los 50 GB de espacio libre](images/dual-boot-6.webp)

## Cómo elegir tu sistema operativo al arrancar

Cómo eliges entre Omarchy y Windows depende de tu gestor de arranque, el pequeño programa que inicia el sistema operativo. Ejecuta `omarchy boot backend` para ver cuál tienes:

| Esto imprime | Cómo llegar a Windows |
| --- | --- |
| `systemd-boot` | Windows aparece solo en el menú de arranque. Si el menú no aparece, mantén presionada `Space` mientras arranca la computadora. Si Windows no aparece en la lista, elige Windows Boot Manager desde el propio menú de arranque de tu computadora. |
| `limine` | Ejecuta `limine-scan` para agregar Windows al menú. Presiona cualquier tecla en cuanto arranque Limine para abrir el menú. |

## Cómo volver a activar BitLocker

Si vuelves a activar BitLocker más adelante, inicia Windows desde el propio menú de arranque de tu computadora en lugar de desde el de Omarchy. Si se inicia desde el menú de Omarchy, Windows pide su clave de recuperación de BitLocker.

Y si después configuras Secure Boot, [suspende BitLocker](49-security.md#windows-and-bitlocker) antes de hacerlo.

## Cómo reinstalar Windows

Si esta computadora venía con Windows, su clave de producto está guardada en el firmware. Ejecuta `omarchy windows key` para imprimirla, para que puedas activar Windows otra vez si alguna vez lo reinstalas en esta máquina.
