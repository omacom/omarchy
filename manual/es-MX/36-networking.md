# Redes

Para conectarte al Wi-Fi, haz clic en el ícono de red en la [barra superior](09-the-top-bar.md) o presiona `Super + Ctrl + N`. Ese panel busca redes Wi-Fi, muestra la intensidad de la señal y se conecta. Con Ethernet no necesitas nada en absoluto: conéctalo y funciona.

Si prefieres quedarte en la terminal, `nmtui` te da los mismos controles, y también hay un grupo de comandos `omarchy network`, cubierto [abajo](#networking-from-the-terminal). Detrás de todo está NetworkManager, el servicio de redes estándar de Linux.

## Iniciar sesión en el Wi-Fi de hoteles y aeropuertos

Los hoteles, aeropuertos y cafeterías suelen dejarte unirte a su Wi-Fi, pero bloquean internet hasta que inicias sesión o aceptas sus términos en una página web. Omarchy detecta cuando una red hace esto.

1. Conéctate a la red como siempre desde el panel de red (`Super + Ctrl + N`).
2. La red aparece marcada como _Inicio de sesión requerido_, y el panel muestra un botón _Iniciar sesión en la red_. Haz clic en él.
3. La página de inicio de sesión de la red se abre en una ventana flotante pequeña. Inicia sesión o acepta los términos.
4. La ventana se cierra sola una vez que estás en línea.

Si usas un nodo de salida de [Tailscale](#tailscale), Omarchy lo pausa mientras inicias sesión, ya que no se puede llegar a la página de inicio de sesión a través del túnel, y vuelve a activar el mismo nodo de salida una vez que estás en línea. Una notificación te avisa cuando hace ambas cosas.

Si el panel dice _Acceso limitado a internet_ en su lugar, la red no tiene una página de inicio de sesión para ofrecer. Está conectada, pero el internet detrás de ella no responde.

## Compartir tu Wi-Fi

En lugar de leer una contraseña larga en voz alta, ejecuta _Configuración > Red > Código QR_ en el menú de Omarchy (`Super + Space`) mientras estás en Wi-Fi. Eso pone en pantalla un código QR que cualquier cámara de teléfono puede escanear para unirse. Es una de esas cosas que usarás más de lo que esperas una vez que sabes que está ahí.

Si de verdad necesitas la contraseña en sí, `omarchy network password <interface>` la imprime.

## Wi-Fi del trabajo y la universidad

Para eduroam o el Wi-Fi del trabajo, sigue las instrucciones de configuración para Linux de tu institución. Usa el perfil de conexión que proporciona, o configura en NetworkManager el método de autenticación, el certificado de confianza y el nombre del servidor que especifique.

El panel de red de Omarchy y su comando de Wi-Fi pueden crear un perfil PEAP/MSCHAPv2 a partir de un nombre de usuario y una frase de contraseña. Ambos dejan en blanco los ajustes del certificado del servidor, así que tu computadora no puede verificar que la red pertenece a tu institución.

## Redes ocultas

Una red que no transmite su nombre no aparecerá en la lista, así que te unes a ella por nombre desde la terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Si te lo pide, ingresa la contraseña del Wi-Fi. NetworkManager guarda la conexión para la próxima vez.

## Una IP estática en Ethernet

Ethernet obtiene su dirección automáticamente. Si necesitas una fija, digamos para un servidor o una red sin DHCP, configúrala desde la terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restaura el direccionamiento automático, y `omarchy network ethernet status` muestra la velocidad del enlace y la dirección actual. Si configuras DNS con `--dns`, el perfil cableado conserva ese ajuste. Para restaurar el DNS automático en todo el sistema, elige _Configuración > Red > DNS > DHCP_.

## Redes desde la terminal

Todo lo que hace el panel de red tiene un comando, que también es lo que usa tu agente:

| Comando | Qué hace |
| --- | --- |
| `omarchy network wifi status` | Radio, conexión, señal, banda e IP |
| `omarchy network wifi list --rescan` | Redes cercanas (`--known` para las guardadas) |
| `omarchy network wifi connect <ssid>` | Unirse a una red |
| `omarchy network wifi disconnect` | Salir de la red actual |
| `omarchy network wifi forget <ssid>` | Eliminar una red guardada |
| `omarchy network wifi on`, `off`, `toggle` | El radio Wi-Fi |
| `omarchy network ethernet status` | Interfaces cableadas, velocidad del enlace e IP |
| `omarchy network ethernet static`, `dhcp` | Dirección fija o automática |

Agrega `--json` a la mayoría de ellos para obtener una salida que un script pueda leer.

## DNS

Omarchy usa el DNS que tu red entrega por DHCP. Puedes anularlo para toda la máquina en _Configuración > Red > DNS_, donde Cloudflare y Google están a un clic de distancia. Elige _Personalizado_ para escribir tus propios servidores.

Desde la terminal, `omarchy dns` imprime el proveedor actual y `omarchy dns Cloudflare` establece uno.

## Fijar la banda de Wi-Fi

Si tu router pone 2.4GHz, 5GHz y 6GHz con el mismo nombre de red, tu laptop a veces se aferrará a la lenta. `omarchy network band` muestra en qué banda estás, y `omarchy network band 5` la fija. Usa `auto` para dejar que elija de nuevo.

Esto fija la banda en lugar de un punto de acceso específico, así que sigues moviéndote entre APs con normalidad.

## ¿Qué tan rápido es?

_Disparador > Prueba de velocidad > Prueba de velocidad de red_ mide tu velocidad real de subida y bajada con un par de indicadores. Desde la terminal es `omarchy network speedtest down` o `up`. Mide contra el propio servicio de Omarchy y cuenta solo sus propias transferencias de prueba, así que otras descargas que se estén ejecutando al mismo tiempo pueden hacer más lento el resultado, pero no se suman a él. (Ahí al lado en ese menú hay una prueba de velocidad de disco, por si estás midiendo el otro cuello de botella).

## Renombrar tu computadora

El nombre de tu computadora es lo que otras máquinas ven en la red y en Tailscale. Lo elegiste durante la configuración, y lo cambias con _Configuración > Red > Nombre de host_ en el menú de Omarchy, o `omarchy setup hostname workshop` en una terminal.

Un nombre puede usar letras, números y guiones, hasta 63 caracteres, y no puede empezar ni terminar con un guion.

## El firewall

El firewall está activado por defecto y bloquea todo el tráfico entrante, con una excepción: el puerto 53317, para que el uso compartido de archivos con LocalSend (consulta [GUIs](20-guis.md)) funcione desde el primer momento.

SSH, para iniciar sesión en esta máquina de forma remota, está desactivado hasta que lo activas con _Configuración > Seguridad > SSHD_, que inicia el servicio, abre el puerto 22 con limitación de velocidad contra la fuerza bruta y autoriza una clave. Docker también está restringido, para que los contenedores no puedan exponerse accidentalmente al mundo. Consulta [seguridad](49-security.md#the-firewall) para conocer toda la historia.

## Tailscale

[Tailscale](https://tailscale.com/) es una VPN en malla que hace que llegar a todas tus computadoras y servidores por internet sea simple y seguro. Instálalo con _Instalar > Servicio > Tailscale_.

Eso te da un panel de Tailscale en la barra superior, que conecta y desconecta tu tailnet (el nombre que Tailscale da a tu red privada de máquinas), cambia de cuenta y elige un nodo de salida. Tanto tus propias máquinas como las regiones de Mullvad aparecen en esa lista.

El panel también explora tus máquinas, y ahí es donde vive Taildrop, el envío de archivos de Tailscale:

| Tecla | En la máquina seleccionada |
| --- | --- |
| `s` | Enviarle archivos |
| `c` | Copiar su IP |
| `n` | Copiar su nombre |
| `d` | Copiar su nombre DNS completo |

El equivalente en la terminal es `omarchy tailscale send <machine> [file...]`. Los archivos que te envían llegan a `~/Downloads` automáticamente, y la notificación que anuncia una llegada espera hasta que haces clic para abrirla o la descartas, así que un archivo que aparece mientras no estás sigue ahí cuando regresas.

Al instalarlo también se agrega una aplicación web para la consola de administración de Tailscale.

## Otras VPNs

Tailscale y NordVPN tienen instaladores en _Instalar > Servicio_ (consulta [aplicaciones y servicios comerciales](22-commercial-apps-services.md)). Para una VPN que tu empleador o proveedor te entrega como archivo de configuración, usas NetworkManager directamente desde la terminal. El panel de red no enumera las conexiones VPN, así que activarlas y desactivarlas también ocurre ahí.

**WireGuard** no necesita nada instalado. Con el archivo `.conf` que te dieron:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La conexión recibe el nombre del archivo. NetworkManager habilita la conexión automática para el túnel importado. Para una conexión que quieres iniciar manualmente, ejecuta `nmcli connection modify work connection.autoconnect no`. Mantén privado el archivo de configuración original porque contiene tu clave privada.

**OpenVPN** necesita primero el complemento de NetworkManager, que no viene preinstalado:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pide el nombre de usuario y la contraseña si la VPN los quiere. `nmtui` también puede activar o desactivar cualquiera de los dos tipos, en _Activar una conexión_.

## Cuando deja de funcionar

Antes de reiniciar, prueba reiniciar solo la parte que falla: _Actualizar > Hardware > Wi-Fi_ en el menú de Omarchy. Consulta [solución de problemas](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Para comprobar si el hardware de Wi-Fi y Bluetooth funciona siquiera, ejecuta `omarchy rollcall`. Consulta [¿funciona todo mi hardware?](50-troubleshooting.md#is-all-my-hardware-working).
