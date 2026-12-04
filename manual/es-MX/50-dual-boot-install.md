# Instalación con arranque dual

Puedes instalar Omarchy en una sola partición junto a Windows u otras instalaciones.

Este método de instalación sigue incluyendo cifrado LUKS para la partición de forma predeterminada, así que en la práctica no es diferente a usar todo el disco y simplemente requiere que haya espacio libre disponible en el disco.

## Hacer espacio en Windows

Para instalarlo junto a Windows, escribe `disk management` en el menú Inicio y selecciona la opción **Crear y formatear particiones del disco duro**.

 ![dual-boot-1](images/dual-boot-1.webp)

Si Windows usa BitLocker, primero [desactívalo](#bitlocker). Luego haz clic derecho en la partición y elige **Reducir volumen**.

![dual-boot-2](images/dual-boot-2.webp)

 Ingresa la cantidad en la que quieres reducir el volumen. Ten en cuenta que ese será el tamaño de tu futura instalación de Omarchy, incluida la partición de arranque.

 ![dual-boot-3](images/dual-boot-3.webp)

Cuando termines, deberías ver algo como esto, donde la sección de 50GB es donde instalaremos Omarchy en este ejemplo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalar Omarchy

El proceso de instalación de Omarchy es en la práctica el mismo de siempre. Después de seleccionar tu disco, tendrás la opción **Instalación en espacio libre**. Selecciona esa opción para evitar borrar todo el disco.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirma que todo se vea bien y espera a que la instalación termine como de costumbre.
 ![dual-boot-6](images/dual-boot-6.webp)

## Elegir tu sistema operativo al arrancar

Ejecuta `omarchy-boot-backend` para ver qué menú de arranque tienes:

- **`systemd-boot`:** Windows aparece en el menú por sí solo. Si el menú no aparece, mantén presionada `Space` mientras la computadora arranca. Si Windows no aparece en la lista, elige Windows Boot Manager desde el menú de arranque propio de tu computadora.
- **`limine`:** Ejecuta `limine-scan` para agregar Windows al menú. Presiona cualquier tecla en cuanto arranque Limine para abrir el menú.

## BitLocker

El instalador se detiene si el disco todavía usa BitLocker. En Windows, desactiva BitLocker para todas las unidades de ese disco en **Panel de control > Cifrado de unidad BitLocker**, o desactiva **Configuración > Privacidad y seguridad > Cifrado del dispositivo**. Espera hasta que termine de descifrar antes de reducir el volumen. Suspender BitLocker no es suficiente.

 ![dual-boot-7](images/dual-boot-7.webp)

Si vuelves a activar BitLocker más adelante, [suspéndelo](48-security.md#windows-and-bitlocker) antes de configurar Secure Boot.

## Reinstalar Windows

Si esta computadora venía con Windows, su clave de producto está almacenada en el firmware. Ejecuta `omarchy windows key` para imprimirla, para que puedas activar Windows de nuevo si alguna vez lo reinstalas en esta máquina.
