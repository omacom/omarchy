# La barra superior

La franja que hi ha a la part superior de la pantalla és la barra superior. Mostra els espais de treball, el rellotge i l'estat del so, la xarxa, la bateria i la resta, i cada icona que hi ha obre un panell on pots canviar aquestes coses. És l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquests petits glifs.

La barra superior forma part de la shell d'Omarchy, el programa únic que també dibuixa el menú, les notificacions, les finestres emergents de volum i brillantor, i la pantalla de bloqueig. Per això combina perfectament amb tota la resta i per això un panell s'obre a l'instant en lloc d'iniciar una aplicació nova.

## Què hi ha per defecte

La barra superior té tres seccions:

- **Esquerra:** el logotip d'Omarchy (que obre el menú d'Omarchy) i els indicadors d'espais de treball.
- **Centre:** els [indicadors](#indicators) d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy.
- **Dreta:** la safata del sistema (icones de les aplicacions en execució), la disposició del teclat, els agents, el bluetooth, l'àudio, la xarxa, la pantalla i l'energia. Quan diverses persones [comparteixen l'ordinador](49-security.md#sharing-a-computer), hi ha una icona al final per canviar entre elles.

![La part esquerra de la barra superior: el logotip d'Omarchy i els números dels espais de treball](images/top-bar-left.webp)
![La part central de la barra superior: els indicadors d'estat, el rellotge, el rellotge mundial i el temps](images/top-bar-center.webp)

![La part dreta de la barra superior: la safata, després els agents, el bluetooth, l'àudio, la pantalla, la xarxa i l'energia](images/top-bar-right.webp)

Alguns d'aquests només apareixen quan tenen alguna cosa a dir:

- La disposició del teclat apareix només si has configurat més d'una disposició o mètode d'entrada.
- La insígnia d'actualització apareix només quan hi ha una actualització d'Omarchy esperant.
- Un widget de càmera apareix a la dreta mentre la càmera web està en ús, amb gamma, contrast i saturació per a la seva imatge.
- Un widget Shure MV7+ apareix a la dreta mentre aquest micròfon està connectat.

## Clicar per aquí i per allà

Gairebé tots els widgets fan alguna cosa amb el clic esquerre, dret i central, i diversos responen al desplaçament. Aquesta és la part que la gent es perd: els botons dret i central són on s'amaga gran part del millor.

| Widget | Esquerre | Dret | Central / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Centra aquest espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Recorre els formats de l'etiqueta | Central: selector de zona horària |
| Rellotge mundial | Panell del rellotge mundial | Actualitza | Central: actualitza |
| Temps | Finestra emergent de la previsió | Temps complet com a notificació | Central: actualitza |
| Àudio | Panell d'àudio | Silencia | Central: panell · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Central: panell d'àudio · desplaçament: volum d'entrada |
| Xarxa | Panell de xarxa | — | — |
| Bluetooth | Panell de Bluetooth | Activa/desactiva la ràdio | — |
| Pantalla | Panell de pantalla | — | Desplaçament: brillantor |
| Energia | Panell d'energia | Activa/desactiva el percentatge de bateria | — |
| Multimèdia | Reprodueix/pausa | Finestra emergent de la portada | Central: següent · desplaçament: anterior/següent |
| Agents | Panell d'agents | Inicia el teu agent | Central: actualitza l'ús |
| Safata | Passa el cursor per damunt per revelar el calaix | Clic dret sobre el marcador en V per gestionar-ho | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la barra superior de sèrie. El widget multimèdia (el que sona ara, amb una pista i un artista que es desplacen) i el widget de micròfon estan integrats, però estan desactivats per defecte. Afegeix-los si els vols, tal com es descriu a [reordenar la barra](#rearranging-the-bar).

## Els panells

En fer clic a una icona de la barra superior s'obre un panell, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb el teclat, en lloc d'un consell emergent. Cadascun també té una drecera de teclat, així que mai no has d'apuntar a un glif de 16 píxels:

| Drecera | Panell |
| --- | --- |
| `Super + Ctrl + A` | Àudio |
| `Super + Ctrl + N` | Xarxa |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Pantalla |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Calendari |
| `Super + Ctrl + Alt + E` | Rellotge mundial |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Activa/desactiva l'enèsim panell de la secció dreta |

Bluetooth, Àudio, Pantalla i Energia també són al menú d'Omarchy, a _Setup > Hardware_, i Wi-Fi a _Setup > Network_, cadascun mentre la seva icona sigui a la barra.

Els panells no són simples lectures. Són on fas la cosa de debò:

- **Àudio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així que pots abaixar aquella pestanya del navegador sense tocar tota la resta.
- **Xarxa** cerca xarxes Wi-Fi, mostra la intensitat del senyal, s'hi connecta i et permet triar un proveïdor de DNS.
- **Bluetooth** enumera els teus dispositius amb connexió/desconnexió i nivells de bateria. L'aparellament d'un de nou es tracta a [so i Bluetooth](#sound-and-bluetooth).
- **Energia** mostra la càrrega, la mida i la salut de la bateria, i quanta bateria ha consumit l'última suspensió. Representa les últimes 24 hores de nivell de bateria i temps connectat a la corrent (passa el cursor per damunt d'una hora per veure què ha fet servir) juntament amb el temps amb la pantalla encesa. També limita la càrrega per estalviar bateria (amb una càrrega única fins al 100% per quan viatges), i canvia els perfils d'energia (recorda una tria separada per a la bateria i per a AC).
- **Pantalla** mostra una pantalla cada vegada, amb la seva brillantor, mida del text, escala, resolució i freqüència d'actualització. Amb més d'una pantalla, un mapa a sota les mostra totes amb les seves mides relatives: arrossega'n una al costat d'una altra per ordenar-les, fes clic dret en una per girar-la, o canvia tota la configuració entre Extend i Mirror. Consulta [monitors](34-monitors.md) per a més informació.
- **Rellotge** obre una quadrícula mensual amb números de setmana ISO i canvi de mes.
- **Rellotge mundial** manté una fila per ciutat, amb el seu temps i com li va el dia. La cerca troba pobles a més de zones horàries, així que Fort Lauderdale és Fort Lauderdale i no Nova York. Si la línia de dalt indica la ciutat equivocada, fes-hi clic i digues on ets. Tria un lloc en una altra zona horària i el rellotge del sistema també s'hi trasllada, cosa que va bé quan viatges. Passa el cursor per damunt d'una ciutat i fes clic al botó de la persona per dir qui hi viu: noms simples, o identificadors de GitHub amb `@` per portar també les seves cares.

Tots els panells accepten el teclat a més del ratolí: les fletxes mouen, `Return` activa, `Tab` passa al panell veí i `Esc` tanca.

`Super + Ctrl + 1-9` compta els panells d'esquerra a dreta a la secció dreta, i omet la safata perquè no té un panell propi. Així, el número coincideix amb la icona a la qual apuntaries.

### Tailscale i Dropbox

Dos widgets més apareixen a la barra superior només quan instal·les el servei corresponent des d'_Install > Service_, i tots dos fan més que informar de l'estat. Consulta [aplicacions i serveis comercials](22-commercial-apps-services.md) per als serveis en si.

El panell de **Tailscale** connecta i desconnecta la teva tailnet (la xarxa privada que Tailscale crea amb les teves màquines), canvia entre comptes i tria un node de sortida, una màquina per on surt el teu trànsit d'internet (tant les teves pròpies màquines com les regions de Mullvad apareixen en aquesta llista).

També explora les teves màquines. Amb una de seleccionada, `s` li envia fitxers mitjançant Taildrop, la transferència de fitxers de Tailscale, que és la manera més ràpida de traslladar un fitxer al telèfon o a un altre portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament a cada fila de màquina, si prefereixes fer clic. El mateix des del terminal és `omarchy tailscale send <machine> [file...]`. Consulta [xarxes](36-networking.md) per a més informació.

El panell de **Dropbox** gestiona l'inici de sessió, mostra quant d'emmagatzematge has fet servir i enumera els fitxers sincronitzats recentment.

Si elimines qualsevol dels dos serveis, el seu widget desapareix de la barra superior.

## So i Bluetooth

Dos panells cobreixen tot el que fa referència al que escoltes i al que t'escolta: Àudio amb `Super + Ctrl + A` i Bluetooth amb `Super + Ctrl + B`. Tots dos també s'obren des de les seves icones a la barra superior.

### Connectar auriculars, altaveus, ratolins i teclats Bluetooth

1. Posa el dispositiu en mode d'aparellament. Normalment això és una pressió llarga al botó d'engegada o de Bluetooth fins que un llum parpelleja.
2. Obre el panell de Bluetooth amb `Super + Ctrl + B`. Cerca tan bon punt s'obre. Si el Bluetooth està desactivat, activa'l primer al panell.
3. Troba el dispositiu a _AVAILABLE_ i prem _Pair_.

Ja està. El dispositiu puja a _CONNECTED_, i a partir d'aleshores es reconnecta sol quan s'engega a prop. Roman al panell a _PAIRED_ mentre és lluny, on el pots connectar manualment amb _Connect_, desconnectar-lo amb _Disconnect_ o oblidar-lo amb _Forget_ per començar de nou.

Si el so continua sortint del portàtil després que els auriculars es connectin, tria'ls com a sortida al panell d'Àudio.

### Triar d'on surt el so i per on entra

El panell d'Àudio té tres parts:

- _OUTPUT_ té el volum, i tots els llocs on pot anar el so: altaveus del portàtil, auriculars, un monitor per HDMI, un altaveu Bluetooth. Fes clic en un per enviar-hi tot, inclòs el que ja sona. Els AirPods amb cancel·lació de soroll també mostren aquí la seva bateria i tres modes d'escolta: _Noiseless_ bloqueja el món exterior, _Adaptive_ s'hi adapta i _Transparent_ el deixa entrar.
- _INPUT_ fa el mateix amb els micròfons.
- _SOURCES_ enumera cada aplicació que està fent so ara mateix amb un volum propi, així que pots abaixar una pestanya del navegador o un joc sense tocar la resta. Només apareix mentre alguna cosa sona.

Al teclat, les tecles de volum i silenci fan el que esperaries, i `Alt` amb volum amunt o avall es mou en passos més fins. `Shift + Mute` salta a la sortida següent, que és la manera ràpida de canviar entre altaveus i auriculars. La tecla de silenci del micròfon silencia el micròfon.

### Des del terminal

| Ordre | Què fa |
| --- | --- |
| `omarchy bluetooth status` | Si el Bluetooth està activat, i què hi ha connectat |
| `omarchy bluetooth on`, `off`, `toggle` | La ràdio Bluetooth, recordada entre reinicis |
| `omarchy bluetooth scan` | Cerca dispositius propers |
| `omarchy bluetooth pair "AirPods Pro"` | Aparellar, confiar i connectar un dispositiu, pel nom o l'adreça |
| `omarchy bluetooth connect`, `disconnect`, `forget` | El mateix que els botons del panell |
| `omarchy audio output switch` | Salta a la sortida següent |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, o `+1` i `-1` per a passos fins |
| `omarchy audio input mute` | Silencia o reactiva el micròfon |

Si el so o el Bluetooth deixen de funcionar del tot, consulta [resolució de problemes](50-troubleshooting.md).

## Indicadors

El petit grup del centre és el widget d'indicadors. Són glifs d'estat per als modes que has activat: no molestar, llum nocturna, un [recordatori](13-reminders.md) en cua, una gravació de pantalla activa i mantenir-se despert, a més d'avisos, vermells en la majoria de temes, mentre el sudo sense contrasenya o l'[inici de sessió sense contrasenya](49-security.md#passwordless-login) estan activats. S'il·luminen quan el mode està actiu i, si no, no fan nosa. Passa el cursor just al costat, on serien els inactius, i aquests apareixen atenuats, així que pots fer clic en un per activar-lo sense conèixer-ne la drecera. Si fas clic en un d'actiu, es torna a desactivar. Un més és només d'estat: una sessió remota s'il·lumina en vermell mentre algú està connectat a aquesta màquina mitjançant gliff. Els modes en si es tracten a [commutadors](16-toggles-idle-screensaver.md).

Mentre [Omarchy Dictation](15-text-extraction-dictation.md) escolta, apareix un micròfon a la barra. Fes-hi clic per aturar la gravació i enganxar el text.

Si prefereixes que sempre siguin visibles, estableix `alwaysShow` en `true` a l'entrada `omarchy.indicators` de [el fitxer de configuració](#the-config-file). I si només t'interessen alguns, enumera els que vols a `items`: `["Dnd", "Reminder", "NightLight"]`. Pots tenir més d'un widget d'indicadors, així que seccions diferents poden mostrar subconjunts diferents.

## Reordenar la barra

No has d'obrir un fitxer de configuració per moure coses. Ho fas amb el ratolí:

- **Moure la barra.** Agafa un tros buit de la barra al voltant del centre i arrossega'l cap a una altra vora de la pantalla, i la barra s'hi trasllada. Esquerra, dreta, dalt o baix, tot funciona, i cada widget s'hi adapta (les barres verticals recorren a formes compactes només amb icones). Un clic mantingut inicia el mateix arrossegament.
- **Canviar-ne el fons.** Fes doble clic esquerre en aquest mateix espai buit per recórrer el fons de la barra de transparent a vidriós a opac.
- **Moure un widget.** Arrossega qualsevol widget per reordenar-lo o llançar-lo a una altra secció. Els altres widgets se separen lliscant per fer espai on aterrarà.

El mig de la barra és una caixa: tot el que hi ha s'hi manté centrat com un sol grup, i els widgets a banda i banda pengen de les seves vores. Mentre arrossegues un widget, la caixa es mostra com un contorn, o com una línia que travessa la barra quan és buida, i pots deixar-lo anar dins o al costat. Quan una deixada aniria a parar a la caixa, la caixa creix per acollir el widget.

Un widget que vols tenir a mà però no sempre a la vista pot anar al calaix de la safata: arrossega'l sobre la safata, i el calaix s'obre per acollir-lo. S'hi queda després de les icones de les aplicacions, apareix sempre que ho fa el calaix i manté el seu calaix obert mentre el seu panell és obert. Arrossega'l de nou a la barra per tornar-lo a posar.

Si prefereixes triar des d'un menú, _Appearance > Menu Bar_ té la posició, i _Background_ tria com es dibuixa la barra: _Opaque_, _Glassy_ (transparent, amb el que hi ha darrere difuminat) o _Clear_.

Les mateixes coses tenen ordres, que és el que vols per a una configuració de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per afegir o eliminar un widget del tot, fes servir les ordres de complements. `omarchy plugin list` imprimeix cada widget que la shell coneix amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra de tasques o una barra de menú

Tres widgets més estan integrats i desactivats per defecte, per a una barra que funciona com la de l'ordinador d'on véns. Es mostren en una barra a la part superior o inferior.

| Widget | Què és | Com activar-lo |
| --- | --- | --- |
| Llista de finestres | Les finestres de l'espai de treball per icona i títol. Fes clic en una per centrar-la, o per minimitzar aquella en què ets; el clic central la tanca | `omarchy plugin enable omarchy.window-list` |
| Barra de menú | Menús per a l'aplicació en què ets i les seves finestres, i un per al sistema quan el menú d'Omarchy no és a la barra | `omarchy plugin enable omarchy.menu-bar` |
| Títol de pantalla | La versió d'Omarchy i la memòria lliure | `omarchy plugin enable omarchy.screen-title` |

La llista de finestres i la barra de menú també recuperen les finestres minimitzades. Sense cap de les dues, un dock desactivat apareix mentre una finestra està minimitzada.

El menú d'Omarchy pot portar una paraula al costat del seu logotip, com ara Start:

```bash
omarchy bar set omarchy.menu label Start
```

El menú s'obre al mig de la pantalla. Per fer que s'obri contra el seu botó, com fa un menú d'inici:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Amagar la barra

`Super + Shift + Space` desactiva la barra i la torna a activar. Els panells i les dreceres continuen funcionant, simplement recuperes els píxels. També és al menú, a _Appearance > Menu Bar > Hide_.

## El fitxer de configuració

Tot s'emmagatzema a `~/.config/omarchy/shell.json`, sota la clau `bar`. Aquí en tens una versió retallada:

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

Cada widget és una entrada en una de les cinc matrius de disposició, i els seus ajustaments són a la mateixa entrada. No hi ha cap fitxer d'ajustaments separat ni cap subobjecte `config`. El `format`, el `formatAlt` (allò a què passa el clic dret) i el `verticalFormat` del rellotge viuen tots allà mateix, a `{ "id": "omarchy.clock" }`.

`center` és la caixa del mig de la barra: tot el que hi ha està centrat a la pantalla com un sol grup. `centerBegin` i `centerEnd` pengen a banda i banda de la caixa, que és com el rellotge es manté ben bé al centre encara que el temps i la insígnia d'actualització vénen i van. Posa més d'un widget a `center` i estaran centrats junts; deixa'l buit i `centerBegin` i `centerEnd` es troben al mig de la barra.

Una regla que val la pena interioritzar: **un cop tens el teu propi `shell.json`, és el que compta**. Fins que no personalitzes res, la shell llegeix el fitxer per defecte d'Omarchy. En el moment que arrossegues un widget, executes `omarchy bar` o edites el fitxer tu mateix, és teu. Omarchy no fusiona els seus valors per defecte amb el teu fitxer, així que els nous widgets per defecte de futures versions d'Omarchy no apareixeran a la teva barra automàticament. `omarchy bar defaults` restaura la disposició de fàbrica sempre que vulguis començar de zero.

El mateix fitxer també conté els teus temps d'inactivitat al nivell superior, fora de la clau `bar`. Consulta [inactivitat](16-toggles-idle-screensaver.md#idle).
