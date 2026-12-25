# Redes

Para conectarte a Wi-Fi, haz clic en el icono de red en la [barra superior](09-the-top-bar.md) o presiona `Super + Ctrl + N`. Ese panel busca redes Wi-Fi, muestra la intensidad de la señal y se conecta. Ethernet no necesita nada en absoluto: solo conéctalo y funciona.

Si prefieres quedarte en la terminal, `nmtui` te da los mismos controles, y también hay un grupo de comandos `omarchy network`, que se explica [abajo](#networking-from-the-terminal). Detrás de todo está NetworkManager, el servicio estándar de redes de Linux.

## Iniciar sesión en el Wi-Fi de hoteles y aeropuertos

Los hoteles, aeropuertos y cafeterías suelen permitirte unirte a su Wi-Fi, pero bloquean internet hasta que inicias sesión o aceptas sus términos en una página web. Omarchy detecta cuando una red hace esto.

1. Conéctate a la red como siempre desde el panel de red (`Super + Ctrl + N`).
2. La red aparece marcada como _Sign-in required_, y el panel muestra un botón _Sign into network_. Haz clic en él.
3. La página de inicio de sesión de la red se abre en una pequeña ventana flotante. Inicia sesión o acepta los términos.
4. La ventana se cierra sola una vez que estás en línea.

Si usas un nodo de salida de [Tailscale](#tailscale), Omarchy lo pausa mientras inicias sesión, porque no se puede llegar a la página de inicio de sesión a través del túnel, y vuelve a activar el mismo nodo de salida una vez que estás en línea. Una notificación te avisa cuando hace ambas cosas.

Si en cambio el panel dice _Limited internet access_, la red no tiene ninguna página de inicio de sesión que ofrecer. Está conectada, pero el internet detrás de ella no está respondiendo.

## Compartir tu Wi-Fi

En lugar de dictar una contraseña larga en voz alta, ejecuta _Setup > Network > QR Code_ en el menú de Omarchy (`Super + Space`) mientras estás en Wi-Fi. Eso pone en pantalla un código QR que cualquier cámara de teléfono puede escanear para unirse. Es una de esas cosas que vas a usar más de lo que esperas una vez que sabes que está ahí.

Si de verdad necesitas la contraseña en sí, `omarchy network password <interface>` la imprime.

## Wi-Fi del trabajo y la universidad

Para eduroam o el Wi-Fi del trabajo, sigue las instrucciones de configuración para Linux de tu institución. Usa el perfil de conexión que te proporcione, o configura en NetworkManager el método de autenticación, el certificado de confianza y el nombre del servidor que especifique.

El panel de red de Omarchy y su comando de Wi-Fi pueden crear un perfil PEAP/MSCHAPv2 a partir de un nombre de usuario y una frase de contraseña. Ambos dejan en blanco la configuración del certificado del servidor, así que tu computadora no puede verificar que la red pertenece a tu institución.

## Redes ocultas

Una red que no transmite su nombre no aparecerá en la lista, así que te unes a ella por nombre desde la terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Si te lo pide, ingresa la contraseña de Wi-Fi. NetworkManager guarda la conexión para la próxima vez.

## Una IP estática en Ethernet

Ethernet obtiene su dirección automáticamente. Si necesitas una fija, por ejemplo para un servidor o para una red sin DHCP, configúrala desde la terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restablece el direccionamiento automático, y `omarchy network ethernet status` muestra la velocidad del enlace y la dirección actual. Si configuras DNS con `--dns`, el perfil cableado conserva ese ajuste. Para restablecer el DNS automático en todo el sistema, elige _Setup > Network > DNS > DHCP_.

## Redes desde la terminal

Todo lo que hace el panel de red tiene un comando, que también es lo que usa tu agent:

| Comando | Qué hace |
| --- | --- |
| `omarchy network wifi status` | Radio, conexión, señal, banda e IP |
| `omarchy network wifi list --rescan` | Redes cercanas (`--known` para las guardadas) |
| `omarchy network wifi connect <ssid>` | Unirse a una red |
| `omarchy network wifi disconnect` | Salir de la red actual |
| `omarchy network wifi forget <ssid>` | Borrar una red guardada |
| `omarchy network wifi on`, `off`, `toggle` | El radio de Wi-Fi |
| `omarchy network ethernet status` | Interfaces cableadas, velocidad del enlace e IP |
| `omarchy network ethernet static`, `dhcp` | Dirección fija o automática |

Agrega `--json` a la mayoría de ellos para obtener una salida que un script pueda leer.

## DNS

Omarchy usa el DNS que tu red te entrega por DHCP. Puedes cambiar eso para toda la máquina en _Setup > Network > DNS_, donde Cloudflare y Google están a un clic de distancia. Elige _Custom_ para escribir tus propios servidores.

Desde la terminal, `omarchy dns` imprime el proveedor actual y `omarchy dns Cloudflare` configura uno.

## Fijar la banda de Wi-Fi

Si tu router pone 2.4GHz, 5GHz y 6GHz bajo el mismo nombre de red, tu laptop a veces se va a aferrar a la lenta. `omarchy network band` muestra en qué banda estás, y `omarchy network band 5` la fija. Usa `auto` para dejar que elija de nuevo.

Esto fija la banda y no un punto de acceso específico, así que sigues moviéndote entre APs con normalidad.

## ¿Qué tan rápido es?

_Trigger > Speed Test > Network Speed Test_ mide tu velocidad real de subida y bajada con un par de medidores. Desde la terminal es `omarchy network speedtest down` o `up`. Mide contra el propio servicio de Omarchy y solo cuenta sus propias transferencias de prueba, así que otras descargas que estén corriendo al mismo tiempo pueden hacer más lento el resultado, pero no se suman a él. (Hay una prueba de velocidad de disco junto a esa en ese menú, por si estás midiendo el otro cuello de botella.)

## Cambiar el nombre de tu computadora

El nombre de tu computadora es lo que ven las demás máquinas en la red y en Tailscale. Lo elegiste durante la configuración, y lo cambias con _Setup > Network > Hostname_ en el menú de Omarchy, o con `omarchy setup hostname workshop` en una terminal.

Un nombre puede usar letras, números y guiones, hasta 63 caracteres, y no puede empezar ni terminar con un guion.

## El firewall

El firewall está activado por defecto y bloquea todo el tráfico entrante, con una excepción: el puerto 53317, para que el uso compartido de archivos con LocalSend (consulta [GUIs](20-guis.md)) funcione desde el primer momento.

SSH, para iniciar sesión en esta máquina de forma remota, está desactivado hasta que lo activas con _Setup > Security > SSH > Allow SSH Logins_, lo que inicia el servicio, abre el puerto 22 con límite de velocidad contra ataques de fuerza bruta y autoriza una clave. Docker también está restringido, para que los contenedores no puedan exponerse al mundo por accidente. Consulta [security](49-security.md#the-firewall) para conocer toda la historia.

## Tailscale

[Tailscale](https://tailscale.com/) es una VPN en malla que hace que llegar a todas tus computadoras y servidores por internet sea simple y seguro. Instálala con _Install > Service > Tailscale_.

Eso te da un panel de Tailscale en la barra superior, que conecta y desconecta tu tailnet (el nombre que Tailscale le da a tu red privada de máquinas), cambia de cuenta y elige un nodo de salida. Tanto tus propias máquinas como las regiones de Mullvad aparecen en esa lista.

El panel también explora tus máquinas, y ahí es donde vive Taildrop, el envío de archivos de Tailscale:

| Tecla | En la máquina seleccionada |
| --- | --- |
| `s` | Enviarle archivos |
| `c` | Copiar su IP |
| `n` | Copiar su nombre |
| `d` | Copiar su nombre DNS completo |

El equivalente en la terminal es `omarchy tailscale send <machine> [file...]`. Los archivos que te envían llegan automáticamente a `~/Downloads`, y la notificación que anuncia una llegada espera hasta que haces clic en ella para abrirla o la descartas, así que un archivo que llega mientras no estás sigue ahí cuando regresas.

Al instalarlo también se agrega una aplicación web para la consola de administración de Tailscale.

### Acceder a otro tailnet

Tailscale está en un tailnet a la vez, así que llegar a las máquinas del trabajo desde tu tailnet de casa significa estar cambiando de uno a otro. Un puente te ahorra eso. Elige la otra conexión en el panel de Tailscale y presiona `b` (o su botón de puente), inicia sesión en ella en el navegador, y sus máquinas responden por ssh en `<machine>.<tailnet>.local` mientras Tailscale se queda donde está:

```
ssh server.example.com.local
```

Eso cubre todo lo que pasa por ssh, como git, rsync, scp y terminales remotas. Los remotos de Git como `https://server.example.com/app.git` también funcionan, en el puerto estándar. Sus sitios web se abren en Chromium, Chrome y Brave por sus propios nombres, como `https://server.example.com` o el nombre `ts.net` de la máquina, una vez que el navegador se reinicia después de crear el puente, cosa que Omarchy se ofrece a hacer por ti. Mientras el puente está caído, esos sitios se conectan directamente, así que siguen abriéndose cuando el propio Tailscale está en ese tailnet. El puente aparece en el otro tailnet como una máquina propia, con el nombre de esta más `-bridge` al final, y vuelve a iniciarse en cada inicio de sesión hasta que presionas `b` una vez más. Eso cierra su sesión, lo que la deja en la lista de máquinas del otro tailnet como fuera de línea hasta que alguien la elimina en la consola de administración. Sus máquinas también aparecen en Machines en el panel, con el nombre con el que ssh llega a ellas, y Taildrop funciona con tus propios dispositivos ahí en ambos sentidos: envíales archivos desde el panel, y lo que ellos le envíen al puente llega a `~/Downloads` como cualquier otro. El equivalente en la terminal es `omarchy tailscale bridge add|remove|list`.

## Otras VPN

Tailscale y NordVPN tienen instaladores en _Install > Service_ (consulta [commercial apps and services](22-commercial-apps-services.md)). Para una VPN que tu empleador o proveedor te entregue como archivo de configuración, usas NetworkManager directamente desde la terminal. El panel de red no muestra las conexiones VPN, así que activarlas y desactivarlas también sucede ahí.

**WireGuard** no necesita nada instalado. Con el archivo `.conf` que te dieron:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La conexión toma el nombre del archivo. NetworkManager activa la conexión automática para el túnel importado. Para una conexión que quieras iniciar a mano, ejecuta `nmcli connection modify work connection.autoconnect no`. Mantén privado el archivo de configuración original porque contiene tu clave privada.

**OpenVPN** primero necesita el plugin de NetworkManager, que no viene preinstalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` te pide el nombre de usuario y la contraseña si la VPN los requiere. `nmtui` también puede activar y desactivar cualquiera de los dos tipos, en _Activate a connection_.

## Cuando deja de funcionar

Antes de reiniciar, prueba reiniciar por separado la pieza que está fallando: _Update > Hardware > Wi-Fi_ en el menú de Omarchy. Consulta [troubleshooting](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para comprobar si el hardware de Wi-Fi y Bluetooth está funcionando siquiera, ejecuta `omarchy rollcall`. Consulta [is all my hardware working?](50-troubleshooting.md#is-all-my-hardware-working).
