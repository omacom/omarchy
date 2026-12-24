# La barra superior

La franja a la part superior de la pantalla és la barra superior. Mostra els espais de treball, el rellotge i l'estat del so, la xarxa, la bateria i la resta, i cada icona que hi ha obre un panell on canvies aquestes coses. És l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquests petits glifs.

La barra superior forma part de la shell d'Omarchy, l'únic programa que també dibuixa el menú, les notificacions, les finestres emergents de volum i brillantor, i la pantalla de bloqueig. Per això el seu tema encaixa perfectament amb tota la resta i per això un panell s'obre a l'instant en lloc d'iniciar una aplicació nova.

## Què hi ha per defecte

La barra superior té tres seccions:

- **Esquerra:** el logotip d'Omarchy (que obre el menú d'Omarchy) i els indicadors d'espais de treball.
- **Centre:** els [indicadors](#indicators) d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy.
- **Dreta:** la safata del sistema (icones de les aplicacions en execució), la disposició del teclat, els agents, el bluetooth, l'àudio, la xarxa, la pantalla i l'energia.

![La part esquerra de la barra superior: el logotip d'Omarchy i els números dels espais de treball](images/top-bar-left.webp)
![La part central de la barra superior: els indicadors d'estat, el rellotge, el rellotge mundial i el temps](images/top-bar-center.webp)

![La part dreta de la barra superior: la safata, i després els agents, el bluetooth, l'àudio, la pantalla, la xarxa i l'energia](images/top-bar-right.webp)

Alguns d'aquests només apareixen quan tenen alguna cosa a dir:

- La disposició del teclat només apareix si has configurat més d'una disposició o mètode d'entrada.
- La insígnia d'actualització només apareix quan hi ha una actualització d'Omarchy esperant.
- Un widget de càmera apareix a la dreta mentre la càmera web està en ús, amb gamma, contrast i saturació per a la seva imatge.
- Un widget Shure MV7+ apareix a la dreta mentre aquest micròfon està connectat.

## Fer clic

Gairebé cada widget fa alguna cosa amb el clic esquerre, dret i del mig, i diversos responen al desplaçament. Aquesta és la part que la gent passa per alt: els botons dret i del mig són on s'amaga gran part de les coses bones.

| Widget | Esquerra | Dreta | Mig / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Centra aquest espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Recorre els formats de l'etiqueta | Mig: selector de zona horària |
| Rellotge mundial | Panell del rellotge mundial | Actualitza | Mig: actualitza |
| Temps | Finestra emergent de la previsió | Temps complet com a notificació | Mig: actualitza |
| Àudio | Panell d'àudio | Silencia | Mig: panell · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Mig: panell d'àudio · desplaçament: volum d'entrada |
| Xarxa | Panell de xarxa | — | — |
| Bluetooth | Panell de Bluetooth | Activa/desactiva la ràdio | — |
| Pantalla | Panell de pantalla | — | Desplaçament: brillantor |
| Energia | Panell d'energia | Activa/desactiva el percentatge de bateria | — |
| Multimèdia | Reprodueix/posa en pausa | Finestra emergent de la portada | Mig: següent · desplaçament: anterior/següent |
| Agents | Panell d'agents | Inicia el teu agent | Mig: actualitza l'ús |
| Safata | Passa el cursor per revelar el calaix | Clic dret a la fletxa per gestionar-lo | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la teva barra superior de sèrie. El widget multimèdia (què s'està reproduint ara, amb una pista i un artista que es desplacen) i el widget del micròfon estan integrats però desactivats per defecte. Afegeix-los si els vols, tal com es descriu a [reordenar la barra](#rearranging-the-bar).

## Els panells

Fer clic en una icona de la barra superior obre un panell, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb el teclat, en lloc d'una descripció emergent. Cadascun també té una drecera de teclat, així que mai has d'apuntar a un glif de 16 píxels:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Els panells no són lectures. Són on fas realment la cosa:

- **Audio** has a master volume slider, an output-device picker, and a per-app mixer, so you can turn down that one browser tab without touching everything else.
- **Network** scans for Wi-Fi, shows signal strength, connects, and lets you pick a DNS provider.
- **Bluetooth** lists your devices with connect/disconnect and battery levels. Pairing a new one is covered under [sound and Bluetooth](#sound-and-bluetooth).
- **Power** shows your battery's charge, size, and health, and how much battery the last sleep used. It charts the last 24 hours of battery level and time on power (hover an hour to see what it used) alongside your screen-on time. It also limits charging to spare the battery (with a one-time top-up to 100% for when you travel), and switches power profiles (it remembers a separate choice for battery and AC).
- **Display** shows one display at a time, with its brightness, text size, scale, resolution, and refresh rate. With more than one screen, a map below shows them all at their relative sizes: drag one next to another to arrange them, right-click one to rotate it, or switch the whole setup between Extend and Mirror. See [monitors](34-monitors.md) for more.
- **Clock** opens a month grid with ISO week numbers and month stepping.
- **World clock** keeps a row per city, with its weather and how its day is going. Search finds towns as well as time zones, so Fort Lauderdale is Fort Lauderdale and not New York. If the line at the top names the wrong city, click it and say where you are. Pick somewhere on another time zone and the system clock moves there too, which is handy when you travel. Hover a city and click the person button to say who lives there: plain names, or `@` GitHub handles to bring their faces along.

Every panel takes the keyboard as well as the mouse: the arrows move, `Return` activates, `Tab` steps to the neighbouring panel, and `Esc` closes.

`Super + Ctrl + 1-9` counts panels left to right in the right section, skipping the tray since it has no panel of its own. So the number matches the icon you'd point at.

### Tailscale and Dropbox

Two more widgets appear on the top bar only once you install the matching service from _Install > Service_, and both do more than report status. See [commercial apps & services](22-commercial-apps-services.md) for the services themselves.

The **Tailscale** panel connects and disconnects your tailnet (the private network Tailscale makes of your machines), switches between accounts, and picks an exit node, a machine your internet traffic leaves through (your own machines and Mullvad regions both show up in that list).

It also browses your machines. With one selected, `s` sends files to it over Taildrop, Tailscale's file transfer, which is the fastest way to move a file to your phone or another laptop. `c` copies the machine's IP, `n` its name, and `d` its full DNS name. There's a send button on each machine row too, if you'd rather click. The same thing from the terminal is `omarchy tailscale send <machine> [file...]`. See [networking](36-networking.md) for more.

The **Dropbox** panel handles login, shows how much storage you've used, and lists recently synced files.

Removing either service takes its widget back off the top bar.

## Sound and Bluetooth

Two panels cover everything about what you hear and what hears you: Audio on `Super + Ctrl + A` and Bluetooth on `Super + Ctrl + B`. Both also open from their icons in the top bar.

### Connecting Bluetooth headphones, speakers, mice, and keyboards

1. Put the device in pairing mode. That's usually a long press on its power or Bluetooth button until a light blinks.
2. Open the Bluetooth panel with `Super + Ctrl + B`. It scans as soon as it opens. If Bluetooth is off, turn it on in the panel first.
3. Find the device under _AVAILABLE_ and hit _Pair_.

That's it. The device moves up to _CONNECTED_, and from then on it reconnects by itself when it's switched on nearby. It stays in the panel under _PAIRED_ while it's away, where you can _Connect_ it by hand, _Disconnect_ it, or _Forget_ it to start over.

If sound keeps coming out of the laptop after headphones connect, pick them as the output in the Audio panel.

### Picking where sound comes out and goes in

The Audio panel has three parts:

- _OUTPUT_ has the volume, and every place sound can go: laptop speakers, headphones, a monitor over HDMI, a Bluetooth speaker. Click one to send everything there, including what's already playing.
- _INPUT_ does the same for microphones.
- _SOURCES_ lists each app that's making sound right now with a volume of its own, so you can turn down one browser tab or a game without touching the rest. It only shows up while something is playing.

On the keyboard, the volume and mute keys do what you'd expect, and `Alt` with volume up or down moves in finer steps. `Shift + Mute` jumps to the next output, which is the quick way to flip between speakers and headphones. The microphone mute key mutes the mic.

### From the terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Whether Bluetooth is on, and what's connected |
| `omarchy bluetooth on`, `off`, `toggle` | The Bluetooth radio, remembered across reboots |
| `omarchy bluetooth scan` | Look for nearby devices |
| `omarchy bluetooth pair "AirPods Pro"` | Pair, trust, and connect a device, by name or address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | The same as the panel's buttons |
| `omarchy audio output switch` | Jump to the next output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, or `+1` and `-1` for fine steps |
| `omarchy audio input mute` | Mute or unmute the microphone |

If sound or Bluetooth stops working altogether, see [troubleshooting](50-troubleshooting.md).

## Indicators

The little cluster in the center is the indicators widget. These are status glyphs for modes you've turned on: do not disturb, night light, a queued [reminder](13-reminders.md), an active screen recording, and stay awake, plus red warnings while passwordless sudo or [passwordless login](49-security.md#passwordless-login) is on. They light up when the mode is active and otherwise stay out of the way. Hover just beside them, where the inactive ones would sit, and those fade in dimmed, so you can click one to turn it on without knowing its hotkey. Clicking an active one turns it back off. One more is status only: a remote session lights up red while someone is connected to this machine through gliff. The modes themselves are covered in [toggles](16-toggles-idle-screensaver.md).

If you'd rather they were always visible, set `alwaysShow` to `true` on the `omarchy.indicators` entry in [the config file](#the-config-file). And if you only care about some of them, list the ones you want in `items`: `["Dnd", "Reminder", "NightLight"]`. You can have more than one indicators widget, so different sections can show different subsets.

## Rearranging the bar

You don't have to open a config file to move things. You do it with the mouse:

- **Move the bar.** Grab an empty patch of the bar around the center and drag it toward another screen edge, and the bar moves there. Left, right, top, or bottom all work, and every widget adapts (vertical bars fall back to compact icon-only forms). A click-and-hold starts the same drag.
- **Change its background.** Double-left-click that same empty space to cycle the bar background from clear to glassy to opaque.
- **Move a widget.** Drag any widget to reorder it or throw it into another section. The other widgets slide apart to make room where it will land.

The middle of the bar is a box: whatever is in it stays centered as one group, and the widgets either side of it hang off its edges. While you drag a widget the box shows as an outline, or a line across the bar when it's empty, and you can drop into it or beside it. When a drop would land in the box, the box grows to take the widget in.

A widget you want around but not always in view can go in the tray's drawer: drag it onto the tray, and the drawer opens to take it. It sits there after the app icons, shows up whenever the drawer does, and keeps its drawer open while its panel is up. Drag it back out onto the bar to put it back.

If you'd rather pick from a menu, _Appearance > Menu Bar_ has the position, and _Background_ picks how the bar is drawn: _Opaque_, _Glassy_ (see-through, with what's behind it blurred), or _Clear_.

The same things have commands, which is what you want for a [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

To add or remove a widget entirely, use the plugin commands. `omarchy plugin list` prints every widget the shell knows about with its id, and then:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Hiding the bar

`Super + Shift + Space` toggles the bar off and back on. Panels and hotkeys keep working, you just get the pixels back. It's also in the menu under _Appearance > Menu Bar > Hide_.

## The config file

All of it is stored in `~/.config/omarchy/shell.json`, under the `bar` key. Here's a trimmed version:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Every widget is one entry in one of the five layout arrays, and its settings sit inline on that entry. There's no separate settings file and no `config` sub-object. The clock's `format`, `formatAlt` (what right-click cycles to), and `verticalFormat` all live right there on `{ "id": "omarchy.clock" }`.

`center` is the box in the middle of the bar: everything in it is centered on the screen as one group. `centerBegin` and `centerEnd` hang off either side of the box, which is how the clock stays dead center even as the weather and update badge come and go. Put more than one widget in `center` and they're centered together; leave it empty and `centerBegin` and `centerEnd` meet in the middle of the bar.

One rule worth internalizing: **once you have your own `shell.json`, it's the one that counts**. Until you customize anything, the shell reads Omarchy's default file. The moment you drag a widget, run `omarchy bar`, or edit the file yourself, you own it. Omarchy doesn't merge its defaults into your file, so new default widgets in future Omarchy releases won't appear on your bar automatically. `omarchy bar defaults` puts the shipped layout back whenever you want a clean slate.

The same file also holds your idle timings at the top level, outside the `bar` key. See [idle](16-toggles-idle-screensaver.md#idle).
