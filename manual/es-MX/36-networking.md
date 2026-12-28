# Redes

Para conectarte a Wi-Fi, haz clic en el icono de red en la [barra superior](09-the-top-bar.md) o presiona `Super + Ctrl + N`. Ese panel busca redes Wi-Fi, muestra la intensidad de la señal y se conecta. Ethernet no necesita nada en absoluto: conéctalo y funciona.

Si prefieres quedarte en la terminal, `nmtui` te da los mismos controles, y también hay un grupo de comandos `omarchy network`, cubierto [abajo](#networking-from-the-terminal). Detrás de todo está NetworkManager, el servicio de redes estándar de Linux.

## Iniciar sesión en Wi-Fi de hoteles y aeropuertos

Los hoteles, aeropuertos y cafeterías suelen permitirte unirte a su Wi-Fi pero bloquean internet hasta que hayas iniciado sesión o aceptado sus términos en una página web. Omarchy detecta cuando una red hace esto.

1. Conéctate a la red como siempre desde el panel de red (`Super + Ctrl + N`).
2. La red aparece marcada como _Se requiere inicio de sesión_, y el panel muestra un botón _Iniciar sesión en la red_. Haz clic en él.
3. La página de inicio de sesión de la red se abre en una pequeña ventana flotante. Inicia sesión o acepta los términos.
4. La ventana se cierra sola una vez que estás en línea.

Si usas un nodo de salida de [Tailscale](#tailscale), Omarchy lo pausa mientras inicias sesión, ya que no se puede acceder a la página de inicio de sesión a través del túnel, y vuelve a activar el mismo nodo de salida una vez que estás en línea. Una notificación te avisa cuando hace ambas cosas.

Si el panel dice _Acceso limitado a internet_ en su lugar, la red no tiene una página de inicio de sesión para ofrecer. Está conectada, pero el internet detrás de ella no está respondiendo.

## Compartir tu Wi-Fi

En lugar de leer una contraseña larga en voz alta, ejecuta _Configuración > Red > Código QR_ en el menú de Omarchy (`Super + Space`) mientras estás en Wi-Fi. Eso pone un código QR en pantalla que cualquier cámara de teléfono puede escanear para unirse. Es una de esas cosas que usarás más de lo que esperas una vez que sabes que está ahí.

Si de verdad necesitas la contraseña en sí, `omarchy network password <interface>` la imprime.

## Wi-Fi del trabajo y la universidad

Para eduroam o el Wi-Fi del trabajo, sigue las instrucciones de configuración para Linux de tu institución. Usa el perfil de conexión que proporciona, o configura el método de autenticación, el certificado de confianza y el nombre del servidor que especifique en NetworkManager.

El panel de red de Omarchy y su comando de Wi-Fi pueden crear un perfil PEAP/MSCHAPv2 a partir de un nombre de usuario y una frase de contraseña. Ambos dejan en blanco los ajustes del certificado del servidor, por lo que tu computadora no puede verificar que la red pertenece a tu institución.

## Redes ocultas

Una red que no transmite su nombre no aparecerá en la lista, así que te unes a ella por nombre desde la terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Si te lo pide, ingresa la contraseña de Wi-Fi. NetworkManager guarda la conexión para la próxima vez.

## Una IP estática en Ethernet

Ethernet obtiene su dirección automáticamente. Si necesitas una fija, digamos para un servidor o una red sin DHCP, configúrala desde la terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restablece el direccionamiento automático, y `omarchy network ethernet status` muestra la velocidad del enlace y la dirección actual. Si configuras DNS con `--dns`, el perfil cableado conserva ese ajuste. Para restablecer el DNS automático en todo el sistema, elige _Configuración > Red > DNS > DHCP_.

## Redes desde la terminal

Todo lo que hace el panel de red tiene un comando, que también es lo que usa tu agente:

| Comando | Qué hace |
| --- | --- |
| `omarchy network wifi status` | Radio, conexión, señal, banda e IP |
| `omarchy network wifi list --rescan` | Redes cercanas (`--known` para las guardadas) |
| `omarchy network wifi connect <ssid>` | Unirse a una red |
| `omarchy network wifi disconnect` | Abandonar la red actual |
| `omarchy network wifi forget <ssid>` | Eliminar una red guardada |
| `omarchy network wifi on`, `off`, `toggle` | La radio de Wi-Fi |
| `omarchy network ethernet status` | Interfaces cableadas, velocidad del enlace e IP |
| `omarchy network ethernet static`, `dhcp` | Dirección fija o automática |

Agrega `--json` a la mayoría de ellos para obtener una salida que un script pueda leer.

## DNS

Omarchy usa el DNS que tu red le entrega por DHCP. Puedes cambiar eso para toda la máquina en _Configuración > Red > DNS_, donde Cloudflare y Google están a un clic de distancia. Elige _Personalizado_ para escribir tus propios servidores.

Desde la terminal, `omarchy dns` imprime el proveedor actual y `omarchy dns Cloudflare` establece uno.

## Fijar la banda de Wi-Fi

Si tu router pone 2.4GHz, 5GHz y 6GHz con el mismo nombre de red, tu laptop a veces se aferrará a la lenta. `omarchy network band` muestra en qué banda estás, y `omarchy network band 5` la fija. Usa `auto` para dejar que elija de nuevo.

Esto fija la banda en lugar de un punto de acceso específico, así que sigues moviéndote entre APs con normalidad.

## ¿Qué tan rápido es?

_Activar > Prueba de velocidad > Red_ mide tu velocidad real de subida y bajada con un par de medidores. Desde la terminal es `omarchy network speedtest down` o `up`. Mide contra el propio servicio de Omarchy y cuenta solo sus propias transferencias de prueba, por lo que otras descargas que se ejecuten al mismo tiempo pueden hacer más lento el resultado, pero no se suman a él. (Hay una prueba de velocidad de disco junto a ella en ese menú, si estás probando el otro cuello de botella.)

## Cambiar el nombre de tu computadora

El nombre de tu computadora es lo que otras máquinas ven en la red y en Tailscale. Lo elegiste durante la configuración, y lo cambias con _Configuración > Red > Hostname_ en el menú de Omarchy, o `omarchy setup hostname workshop` en una terminal.

Un nombre puede usar letras, números y guiones, hasta 63 caracteres, y no puede empezar ni terminar con un guión.

## El firewall

El firewall está activado por defecto y bloquea todo el tráfico entrante, con una excepción: el puerto 53317, para que el uso compartido de archivos con LocalSend (consulta [GUIs](20-guis.md)) funcione desde el primer momento.

SSH, para iniciar sesión en esta máquina de forma remota, está desactivado hasta que lo activas con _Configuración > Seguridad > SSH > Permitir inicios de sesión_, que inicia el servicio, abre el puerto 22 con límite de velocidad contra ataques de fuerza bruta y autoriza una clave. Docker también está restringido, para que los contenedores no puedan exponerse accidentalmente al mundo. Consulta [seguridad](49-security.md#the-firewall) para conocer la historia completa.

## Tailscale

[Tailscale](https://tailscale.com/) es una VPN en malla que hace que acceder a todas tus computadoras y servidores por internet sea simple y seguro. Instálala con _Instalar > Servicio > Tailscale_.

Eso te da un panel de Tailscale en la barra superior, que conecta y desconecta tu tailnet (el nombre que Tailscale da a tu red privada de máquinas), cambia de cuenta y elige un nodo de salida. Tus propias máquinas y las regiones de Mullvad aparecen en esa lista.

El panel también explora tus máquinas, y ahí es donde vive Taildrop, el envío de archivos de Tailscale:

| Tecla | En la máquina seleccionada |
| --- | --- |
| `s` | Enviarle archivos |
| `c` | Copiar su IP |
| `n` | Copiar su nombre |
| `d` | Copiar su nombre DNS completo |

El equivalente en la terminal es `omarchy tailscale send <machine> [file...]`. Los archivos que te envían llegan a `~/Downloads` automáticamente, y la notificación que anuncia una llegada espera hasta que haces clic para abrirla o la descartas, así que un archivo que llega mientras no estás sigue ahí cuando regresas.

Instalarlo también agrega una aplicación web para la consola de administración de Tailscale.

### Acceder a otra tailnet

Tailscale está en una tailnet a la vez, por lo que acceder a las máquinas del trabajo desde tu tailnet de casa significa cambiar de una a otra. Un puente te evita eso. Elige la otra conexión en el panel de Tailscale y presiona `b` (o su botón de puente), inicia sesión en ella en el navegador, y sus máquinas responden por ssh en `<machine>.<tailnet>.local` mientras Tailscale se queda donde está:

```
ssh server.example.com.local
```

Eso cubre todo lo que pasa por ssh, como git, rsync, scp y terminales remotas. Los remotos de Git como `https://server.example.com/app.git` también funcionan, en el puerto estándar. Sus sitios web se abren en Chromium, Chrome y Brave por sus propios nombres, como `https://server.example.com` o el nombre `ts.net` de la máquina, una vez que el navegador se reinicia después de crear el puente, cosa que Omarchy se ofrece a hacer por ti. Mientras el puente está caído, esos sitios se conectan directamente, por lo que siguen abriéndose cuando Tailscale mismo está en esa tailnet. El puente aparece en la otra tailnet como una máquina propia, nombrada como esta con `-bridge` al final, y se inicia de nuevo en cada inicio de sesión hasta que presionas `b` una vez más. Eso lo desconecta, lo que lo deja en la lista de máquinas de la otra tailnet como desconectado hasta que alguien lo elimina en la consola de administración. Sus máquinas también aparecen en Máquinas en el panel, con el nombre con el que ssh las alcanza, y Taildrop funciona con tus propios dispositivos ahí en ambas direcciones: envíales archivos desde el panel, y lo que envíen al puente llega a `~/Downloads` como cualquier otro. El equivalente en la terminal es `omarchy tailscale bridge add|remove|list`.

## Otras VPN

Tailscale y NordVPN tienen instaladores en _Instalar > Servicio_ (consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md)). Para una VPN que tu empleador o proveedor te entrega como archivo de configuración, usa NetworkManager directamente desde la terminal. El panel de red no enumera las conexiones VPN, así que activarlas y desactivarlas también ocurre ahí.

**WireGuard** no necesita nada instalado. Con el archivo `.conf` que te dieron:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La conexión recibe el nombre del archivo. NetworkManager habilita la conexión automática para el túnel importado. Para una conexión que quieras iniciar manualmente, ejecuta `nmcli connection modify work connection.autoconnect no`. Mantén privado el archivo de configuración original porque contiene tu clave privada.

**OpenVPN** necesita primero el plugin de NetworkManager, que no viene preinstalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pide el nombre de usuario y la contraseña si la VPN los requiere. `nmtui` también puede activar o desactivar cualquiera de los dos tipos, en _Activar una conexión_.

## Cuando deja de funcionar

Antes de reiniciar, intenta reiniciar la pieza problemática por sí sola: _Actualizar > Hardware > Wi-Fi_ en el menú de Omarchy. Consulta [solución de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para comprobar si el hardware de Wi-Fi y Bluetooth funciona en absoluto, ejecuta `omarchy rollcall`. Consulta [¿funciona todo mi hardware?](50-troubleshooting.md#is-all-my-hardware-working).
