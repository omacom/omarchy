# Compatibilidad con Mac

Omarchy funciona en los dos tipos de Mac, pero las dos instalaciones tienen poco en común:

- **[Macs con Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 y la MacBook Neo) se instalan desde macOS, y Omarchy convive junto a macOS.
- **[Macs Intel](#intel-macs)** se instalan desde una memoria USB como una PC, y Omarchy reemplaza a macOS.

¿Te llegó un aviso sobre Omarchy Mac? Ve a [Si vienes de Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy para Apple Silicon

Omarchy para Apple Silicon es una solución oficial de Omacom. Se instala junto a macOS, y eliges entre los dos cuando tu Mac arranca.

Funciona en estas Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Las Macs con M4 y posteriores aún no son compatibles. La compatibilidad con M4 está en pruebas en el canal edge y es lo que sigue. El instalador revisa tu Mac antes de cambiar cualquier cosa.

En cualquier Mac con Apple Silicon, incluidas las que tienen M4 y posteriores, puedes ejecutar Omarchy en una máquina virtual con [Try Omarchy](https://github.com/omacom/try-omarchy).

### Qué necesitas

- macOS 15 Sequoia o posterior, y una cuenta de administrador
- Espacio libre en disco para Omarchy. El instalador sugiere un tamaño y te deja cambiarlo.
- Una copia de seguridad de tu Mac, conexión a la corriente y conexión a internet. La instalación descarga varios gigabytes.

### Instalación

Instalas desde macOS. macOS permanece en el disco y no necesitas una unidad USB.

1. Consigue el Omarchy Installer. Instálalo con [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   O descárgalo de [omarchy.org](https://omarchy.org/#install) y ábrelo.

2. Ejecuta el instalador. Revisa tu Mac, te muestra el plan y hace espacio para Omarchy reduciendo la partición de macOS.
3. Cuando termine la primera etapa, completa la configuración en macOS Recovery, mientras el instalador te guía: apaga la Mac, mantén presionado el botón de encendido hasta que aparezca "Loading startup options", elige Omarchy y sigue los pasos.
4. En el primer arranque, elige la contraseña que cifra el disco de Omarchy. No hay clave de recuperación: si olvidas la contraseña, tus archivos de Omarchy no se podrán recuperar.

### Cambiar entre Omarchy y macOS

Apaga la Mac, luego mantén presionado el botón de encendido hasta que aparezcan las opciones de inicio y elige una.

### Lo que debes saber

- En las MacBooks con M1 y M2, despierta del reposo abriendo la tapa o presionando el botón de encendido.
- Las instalaciones nuevas empiezan en el [canal](47-updates.md#four-channels) edge. Hay un canal stable como en cualquier otra máquina con Omarchy: cámbialo en _Update > Channel_ en el menú de Omarchy.
- La hibernación y Secure Boot no están disponibles en las Macs con Apple Silicon.
- Preguntas o problemas: pregunta en el [Discord](https://discord.gg/tXFUdasqhY).

El [README del instalador](https://github.com/omacom/omarchy-mac-installer#readme) cubre los canales de lanzamiento, cómo actualizar el instalador y cómo quitar Omarchy.

## Macs Intel

En una prueba sencilla, una MacBook Pro de 2019 ganó 36% de rendimiento solo por instalar Omarchy.

![La misma suite de pruebas termina en 396 segundos en macOS y en 253 segundos en Omarchy](images/macbook-omarchy.webp)

En una Mac Intel, Omarchy tiene que ser el **único** sistema operativo instalado. Durante la instalación, el disco se borra por completo y macOS ya no podrá arrancar. Si quieres, aún puedes restaurar macOS después mediante Internet Recovery.

### Instalar en una Mac Intel

Primero lee [Instalar Omarchy](02-getting-started.md) y ten lista tu memoria USB con la ISO x86. Después hay dos partes específicas de Mac: permitir que la Mac arranque desde USB y arrancar desde la memoria.

#### 1. Desactiva Secure Boot

Secure Boot de Apple tiene que estar apagado para arrancar tanto la memoria USB como el propio Omarchy:

1. Apaga tu Mac.
2. Enciéndela e _inmediatamente_ mantén presionado `Cmd + R` hasta que veas aparecer la pantalla de carga.
3. Selecciona tu usuario e ingresa tu contraseña si te la pide.
4. Una vez en la pantalla de recuperación, elige _Utilities > Startup Security Utility_ en la barra de menús.
5. Ingresa tu contraseña cuando te la pida para autenticarte.
6. Elige **No Security** entre las opciones de Secure Boot.
7. Elige **Allow booting from external or removable media** entre las opciones de External Boot.

#### 2. Inicia la instalación

1. Inserta la memoria USB.
2. Reinicia tu Mac e _inmediatamente_ mantén presionada `Option` hasta que veas una pantalla con los dispositivos de arranque.
3. Selecciona el dispositivo EFI Boot naranja.
4. Continúa con la [instalación normal](02-getting-started.md).

El instalador detecta el hardware de la Mac y aplica automáticamente las correcciones necesarias:

- Controladores y firmware de Wi-Fi Broadcom.
- El controlador de la cámara FaceTime HD en las máquinas con un Broadcom 1570. Su firmware se descarga de Apple una vez que la Mac está en línea, porque el instalador funciona sin conexión.
- El controlador del teclado SPI en los modelos de MacBook que lo necesitan, y una corrección de suspensión NVMe para esos mismos modelos.

### Qué Macs Intel funcionan y qué tan bien

Lo que funciona depende sobre todo del chip de seguridad de Apple que tenga la Mac.

| Mac | Modelo | Chip | Qué esperar |
| --- | --- | --- | --- |
| MacBook Pro de 13 pulgadas (2011) | A1278 (MacBookPro8,1) | None | Se configura automáticamente |
| MacBook Pro de 13 pulgadas (2016, dos puertos Thunderbolt 3) | A1706 | T1 | La Touch Bar y el sonido no funcionan |
| MacBook Pro de 13 pulgadas (2016, cuatro puertos Thunderbolt 3) | A1708 | T1 | La Touch Bar y el sonido no funcionan |
| MacBook Pro de 15 pulgadas (2016) | A1707 | T1 | La Touch Bar y el sonido no funcionan |
| iMac (Retina 5K, 27 pulgadas, 2017) | A1419 | None | Consulta [abajo](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Se configura automáticamente |
| MacBook Pro de 13 pulgadas (2018, cuatro puertos Thunderbolt 3) | A1989 | T2 | Se configura automáticamente |
| MacBook Pro de 15 pulgadas (2018) | A1990 | T2 | Se configura automáticamente |
| MacBook Air (Retina, 13 pulgadas, 2018) | A1932 | T2 | Se configura automáticamente |
| Mac mini (2018) | A1998 | T2 | Se configura automáticamente |
| MacBook Pro de 13 pulgadas (2019, dos puertos Thunderbolt 3) | A2159 | T2 | Se configura automáticamente |
| MacBook Pro de 13 pulgadas (2019, cuatro puertos Thunderbolt 3) | A2178 | T2 | Se configura automáticamente |
| MacBook Pro de 15 pulgadas (2019) | A1990 | T2 | Se configura automáticamente |
| iMac (Retina 5K, 27 pulgadas, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Se configura automáticamente |
| MacBook Pro de 13 pulgadas (2020, dos puertos Thunderbolt 3) | A2265 | T2 | Se configura automáticamente |
| MacBook Pro de 15 pulgadas (2020) | A1990 | T2 | Se configura automáticamente |

El chip T1 se usó solo en los modelos de MacBook Pro con Touch Bar de primera generación, de finales de 2016. El chip T2 llegó en 2017 y duró hasta el cambio a Apple Silicon en 2020.

En los modelos con T2, el instalador configura automáticamente el kernel `linux-t2` parcheado, la configuración de audio del T2, el firmware Wi-Fi/Bluetooth Broadcom de Apple y el control de ventiladores mediante `t2fanrd`. La Touch Bar funciona con la compatibilidad integrada estilo Boot Camp del kernel.

La comunidad trabaja constantemente en los huecos que quedan, así que si alguno te causa problemas, únete a #omarchy-on-other en el [Discord](https://discord.gg/tXFUdasqhY) y revisa si hay una corrección actualizada.

#### iMac Retina 5K (2017)

La iMac de 27 pulgadas de 2017 no tiene chip T2, así que el instalador la configura como las demás Macs Intel. Tiene estos problemas conocidos:

- La pantalla no funciona a su resolución nativa de 5120×2880: el panel tiene dos mosaicos y el controlador de serie solo enciende uno.
- El sonido no funciona.
- El control de brillo no tiene ningún efecto.
- El reposo cuelga la máquina y solo se recupera apagándola y encendiéndola de nuevo.

Un parcheador de la comunidad para este modelo corrige la pantalla, el sonido y el brillo: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### La cámara FaceTime HD

Dos cosas que debes saber sobre la cámara integrada en las Macs Intel:

**Solo funciona una vez que la Mac estuvo en línea.** El firmware de la cámara se descarga de Apple. La descarga empieza al arrancar y se reintenta cada 15 minutos mientras el problema sea la red; si el archivo de Apple cambió, se detiene y espera una actualización de Omarchy. Si la cámara no aparece:

| Comando | Qué hace |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Indica por qué falló la descarga |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Intenta la descarga otra vez |

Si la descarga terminó pero la cámara sigue sin aparecer, reinicia para cargar el controlador.

**Cierra las apps de la cámara antes de hibernar.** El controlador de la cámara cuelga la máquina si está cargado cuando la Mac hiberna, así que Omarchy lo descarga antes, y no puede descargarlo mientras una app tenga la cámara abierta. En ese caso, la hibernación se cancela con una notificación que nombra la app: ciérrala e hiberna de nuevo. Eso incluye hibernar automáticamente con batería crítica, y suspender y luego hibernar, que se rechaza antes de suspender. La suspensión normal la rechaza el propio controlador mientras la cámara esté abierta, sin notificación.

## Si vienes de Omarchy Mac

Omarchy Mac, el Omarchy anterior para Macs con Apple Silicon, ahora forma parte de Omarchy para Apple Silicon, y todas las Macs que lo ejecutaron son compatibles. Tu instalación actual sigue funcionando y sus paquetes del sistema aún se actualizan, pero ya no recibe más actualizaciones de Omarchy.

No hay fecha límite ni actualización en el lugar: haces una copia de seguridad, quitas la instalación anterior, instalas desde cero y restauras. Los pasos del 2 al 5 suceden en macOS, así que abre esta página en tu teléfono antes de reiniciar.

1. **Haz una copia de seguridad desde Omarchy, fuera de la Mac.** Quitar la instalación anterior la borra, y macOS no puede leer el disco de Omarchy. Copia tu carpeta personal a una unidad externa o a otra computadora, incluidas tus claves SSH y GPG, los perfiles del navegador y el trabajo sin subir. Guarda tu lista de paquetes con `pacman -Qqe > ~/packages.txt`. Haz también una copia de seguridad de macOS, porque tanto quitar como instalar redimensionan su disco.
2. **Inicia tu Mac en macOS.** Apágala, mantén presionado el botón de encendido hasta que aparezcan las opciones de inicio y elige macOS.
3. **Instala el Omarchy Installer** como se muestra en [Instalación](#installing).
4. **Quita la instalación anterior.** Abre el Omarchy Installer y elige _Installation > Remove Omarchy_. Te muestra qué va a borrar y devuelve el espacio a macOS. Si no reconoce tu instalación, se detiene sin cambiar el disco. Pide ayuda en el [Discord](https://discord.gg/tXFUdasqhY) en lugar de borrar particiones a mano, porque eso puede borrar macOS.
5. **Instala Omarchy para Apple Silicon** con el instalador.
6. **Restaura tus archivos.** Recupera tus ajustes poco a poco en lugar de copiar todo `~/.config` sobre los valores predeterminados nuevos, porque los ajustes viejos pueden sobrescribirlos.
