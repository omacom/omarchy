# Instalación con arranque dual

Puedes instalar Omarchy en una sola partición junto a Windows u otras instalaciones.

Este método de instalación sigue incluyendo cifrado LUKS para la partición por defecto, así que en la práctica no es diferente de usar el disco completo y simplemente requiere que haya espacio libre disponible en el disco.

## Liberar espacio en Windows

Para instalar junto a Windows, escribe `disk management` en el menú de inicio y selecciona la opción **Crear y formatear particiones del disco duro**.

 ![dual-boot-1](images/dual-boot-1.webp)

Encuentra la partición adecuada, haz clic derecho y elige **Reducir volumen**.

![dual-boot-2](images/dual-boot-2.webp)

 Ingresa la cantidad que quieres reducir del volumen. Ten en cuenta que este será el tamaño de tu futura instalación de Omarchy, incluida la partición de arranque.

 ![dual-boot-3](images/dual-boot-3.webp)

Cuando termines, deberías ver algo como esto, donde la sección de 50GB es donde instalaremos Omarchy en este ejemplo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalar Omarchy

El proceso de instalación de Omarchy es en la práctica el mismo de siempre. Después de seleccionar tu disco, tendrás la opción **Instalación en espacio libre**. Selecciona esa opción para evitar borrar todo el disco.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirma que todo se ve bien y espera a que la instalación termine como de costumbre.
 ![dual-boot-6](images/dual-boot-6.webp)

## Agregar otras instalaciones al cargador de arranque

Cuando termines tu instalación de Omarchy, notarás que el cargador de arranque Limine ahora es el predeterminado. Con esto, también puedes agregar opciones a Limine para tus otras instalaciones, como Windows.

Para agregar otros sistemas operativos, ejecuta `limine-scan` y sigue las indicaciones para agregar las entradas que quieras a tu configuración de Limine. El menú de arranque permanece oculto por defecto e inicia Omarchy después de un segundo. Para elegir Windows u otra entrada, presiona cualquier tecla en cuanto inicie Limine; cuando aparezca el menú, usa las teclas de flecha para seleccionar una entrada y presiona Enter. Si Omarchy inicia antes de que presiones una tecla, reinicia e inténtalo de nuevo.

## Bitlocker

Es importante tener en cuenta que este método de instalación no es compatible con Bitlocker, ya que cifra todo el disco, no solo la partición. Si te aparece un error que indica que Bitlocker está activado, inicia en Windows, ve a **Configuración -> Privacidad y seguridad -> Cifrado del dispositivo** y desactiva Bitlocker. Puede tardar un poco en descifrar el disco.

 ![dual-boot-7](images/dual-boot-7.webp)

## Reinstalar Windows

Si esta computadora vino con Windows de fábrica, su clave de producto está almacenada en el firmware. Ejecuta `omarchy windows key` para mostrarla, para que puedas activar Windows de nuevo si alguna vez lo reinstalas en esta máquina.
