# La barra superior

La franja de la part superior de la pantalla és la barra superior. Mostra els espais de treball, el rellotge i l'estat del so, la xarxa, la bateria i la resta, i cada icona que hi ha obre un tauler on canvies aquestes coses. És l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquests petits glifs.

La barra superior forma part de la shell d'Omarchy, el programa únic que també dibuixa el menú, les notificacions, les finestres emergents de volum i brillantor, i la pantalla de bloqueig. Per això combina perfectament amb tot la resta i per això un tauler s'obre a l'instant en lloc d'iniciar una aplicació nova.

## Què hi ha per defecte

La barra superior té tres seccions:

- **Esquerra:** el logotip d'Omarchy (que obre el menú d'Omarchy) i els indicadors d'espais de treball.
- **Centre:** els [indicadors](#indicators) d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps meteorològic i una insígnia d'actualització d'Omarchy.
- **Dreta:** la safata del sistema (icones de les aplicacions en execució), la disposició del teclat, els agents, el bluetooth, l'àudio, la xarxa, la pantalla i l'energia.

![L'esquerra de la barra superior: el logotip d'Omarchy i els números d'espai de treball](images/top-bar-left.webp)
![El centre de la barra superior: indicadors d'estat, el rellotge, el rellotge mundial i el temps meteorològic](images/top-bar-center.webp)

![La dreta de la barra superior: la safata i després els agents, el bluetooth, l'àudio, la pantalla, la xarxa i l'energia](images/top-bar-right.webp)

Alguns d'aquests només apareixen quan tenen alguna cosa a dir:

- La disposició del teclat apareix només si has configurat més d'una disposició o mètode d'entrada.
- La insígnia d'actualització apareix només quan hi ha una actualització d'Omarchy esperant.
- Un giny de càmera apareix a la dreta mentre la càmera web està en ús, amb gamma, contrast i saturació per a la seva imatge.
- Un giny Shure MV7+ apareix a la dreta mentre aquest micròfon està connectat.

## Fer clic per tot arreu

Gairebé cada giny fa alguna cosa amb el clic esquerre, dret i del mig, i diversos responen al desplaçament. Aquesta és la part que la gent es perd: els botons dret i del mig són on s'amaga bona part del millor.

| Giny | Esquerre | Dret | Mig / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Centra aquest espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Canvia cíclicament el format de l'etiqueta | Mig: selector de zona horària |
| Rellotge mundial | Tauler del rellotge mundial | Actualitza | Mig: actualitza |
| Temps meteorològic | Finestra emergent de la previsió | Temps complet com a notificació | Mig: actualitza |
| Àudio | Tauler d'àudio | Silencia | Mig: tauler · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Mig: tauler d'àudio · desplaçament: volum d'entrada |
| Xarxa | Tauler de xarxa | — | — |
| Bluetooth | Tauler de Bluetooth | Activa/desactiva la ràdio | — |
| Pantalla | Tauler de pantalla | — | Desplaçament: brillantor |
| Energia | Tauler d'energia | Activa/desactiva el percentatge de bateria | — |
| Contingut multimèdia | Reprodueix/atura | Finestra emergent de la caràtula | Mig: següent · desplaçament: anterior/següent |
| Agents | Tauler d'agents | Inicia el teu agent | Mig: actualitza l'ús |
| Safata | Passa el cursor per revelar el calaix | Clic dret al galó per gestionar-lo | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la teva barra superior de sèrie. El giny multimèdia (el que sona ara, amb una pista i un artista que es desplacen) i el giny del micròfon estan integrats però desactivats per defecte. Afegeix-los si els vols, tal com es descriu a [reorganitzar la barra](#rearranging-the-bar).

## Els taulers

Fer clic en una icona de la barra superior obre un tauler, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb teclat, i no una simple descripció emergent. Cadascun també té una drecera de teclat, així que mai no has d'apuntar a un glif de 16 píxels:

| Drecera de teclat | Tauler |
| --- | --- |
| `Super + Ctrl + A` | Àudio |
| `Super + Ctrl + N` | Xarxa |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Pantalla |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Calendari |
| `Super + Ctrl + Alt + E` | Rellotge mundial |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Activa/desactiva l'enèsim tauler de la secció dreta |

Bluetooth, Audio, Display i Power també són al menú d'Omarchy a _Setup > Hardware_, i Wi-Fi a _Setup > Network_, cadascun mentre la seva icona sigui a la barra.

Els taulers no són lectures de dades. Són on realment fas la cosa:

- **Audio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així que pots abaixar aquella pestanya del navegador sense tocar tota la resta.
- **Network** escaneja Wi-Fi, mostra la intensitat del senyal, es connecta i et deixa triar un proveïdor de DNS.
- **Bluetooth** enumera els teus dispositius amb connectar/desconnectar i nivells de bateria. Vincular-ne un de nou es tracta a [so i Bluetooth](#sound-and-bluetooth).
- **Power** mostra la càrrega, la mida i la salut de la bateria, i quanta bateria ha gastat l'última suspensió. Representa gràficament les últimes 24 hores de nivell de bateria i temps connectat a l'alimentació (passa el cursor sobre una hora per veure què ha utilitzat) al costat del teu temps de pantalla encesa. També limita la càrrega per estalviar la bateria (amb una recàrrega única fins al 100% per a quan viatges) i canvia els perfils d'energia (recorda una elecció separada per a bateria i AC).
- **Display** mostra una pantalla cada vegada, amb la seva brillantor, mida del text, escala, resolució i freqüència d'actualització. Amb més d'una pantalla, un mapa a sota les mostra totes amb les seves mides relatives: arrossega'n una al costat d'una altra per disposar-les, fes clic dret en una per girar-la, o canvia tota la configuració entre Extend i Mirror. Consulta [pantalles](34-monitors.md) per a més informació.
- **Clock** obre una quadrícula mensual amb números de setmana ISO i navegació per mesos.
- **World clock** manté una fila per ciutat, amb el seu temps meteorològic i com li va el dia. La cerca troba pobles i ciutats, a més de zones horàries, així que Fort Lauderdale és Fort Lauderdale i no Nova York. Si la línia de dalt indica la ciutat equivocada, fes-hi clic i digues on ets. Tria algun lloc en una altra zona horària i el rellotge del sistema també s'hi traslladarà, la qual cosa és pràctica quan viatges. Passa el cursor sobre una ciutat i fes clic al botó de persona per dir qui hi viu: noms simples, o identificadors de GitHub amb `@` per incloure també les seves cares.

Cada tauler també accepta el teclat, a més del ratolí: les fletxes es mouen, `Return` activa, `Tab` passa al tauler veí i `Esc` tanca.

`Super + Ctrl + 1-9` compta els taulers d'esquerra a dreta a la secció dreta, saltant-se la safata perquè no té un tauler propi. Així, el número coincideix amb la icona que assenyalaries.

### Tailscale i Dropbox

Dos ginys més apareixen a la barra superior només quan instal·les el servei corresponent des d'_Install > Service_, i tots dos fan més que informar de l'estat. Consulta [aplicacions i serveis comercials](22-commercial-apps-services.md) per als serveis en si.

El tauler de **Tailscale** connecta i desconnecta la teva tailnet (la xarxa privada que Tailscale fa amb les teves màquines), canvia entre comptes i tria un node de sortida, una màquina per on surt el teu trànsit d'internet (tant les teves màquines com les regions de Mullvad apareixen en aquesta llista).

També explora les teves màquines. Amb una de seleccionada, `s` hi envia fitxers mitjançant Taildrop, la transferència de fitxers de Tailscale, que és la manera més ràpida de traslladar un fitxer al teu telèfon o a un altre portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament a cada fila de màquina, si prefereixes fer clic. El mateix des del terminal és `omarchy tailscale send <machine> [file...]`. Consulta [xarxes](36-networking.md) per a més informació.

El tauler de **Dropbox** gestiona l'inici de sessió, mostra quant emmagatzematge has utilitzat i enumera els fitxers sincronitzats recentment.

Treure qualsevol dels dos serveis fa que el seu giny desaparegui de la barra superior.

## So i Bluetooth

Dos taulers cobreixen tot el que fa referència al que escoltes i al que t'escolta: Audio amb `Super + Ctrl + A` i Bluetooth amb `Super + Ctrl + B`. Tots dos també s'obren des de les seves icones a la barra superior.

### Connectar auriculars, altaveus, ratolins i teclats Bluetooth

1. Posa el dispositiu en mode de vinculació. Normalment és una pressió llarga al seu botó d'encesa o de Bluetooth fins que un llum parpelleja.
2. Obre el tauler de Bluetooth amb `Super + Ctrl + B`. Escaneja tant bon punt s'obre. Si Bluetooth està desactivat, activa'l primer al tauler.
3. Troba el dispositiu a _AVAILABLE_ i prem _Pair_.

Això és tot. El dispositiu puja a _CONNECTED_, i des d'aleshores es reconnecta sol quan està engegat a prop. Roman al tauler a _PAIRED_ mentre és lluny, on pots _Connect_-ar-lo manualment, _Disconnect_-ar-lo o _Forget_-lo per començar de nou.

Si el so continua sortint del portàtil després que els auriculars es connectin, tria'ls com a sortida al tauler d'Audio.

### Triar d'on surt el so i per on entra

El tauler d'Audio té tres parts:

- _OUTPUT_ té el volum i tots els llocs on pot anar el so: altaveus del portàtil, auriculars, un monitor per HDMI, un altaveu Bluetooth. Fes clic en un per enviar-hi tot, inclòs el que ja sona. Els AirPods amb cancel·lació de soroll també mostren aquí la seva bateria i tres modes d'escolta: _Noiseless_ bloqueja el món, _Adaptive_ s'hi adapta i _Transparent_ el deixa entrar.
- _INPUT_ fa el mateix per als micròfons.
- _SOURCES_ enumera cada aplicació que està fent so ara mateix amb un volum propi, així que pots abaixar una pestanya del navegador o un joc sense tocar la resta. Només apareix mentre alguna cosa sona.

Al teclat, les tecles de volum i de silenci fan el que esperaries, i `Alt` amb pujar o baixar el volum es mou en passos més fins. `Shift + Mute` salta a la sortida següent, que és la manera ràpida de canviar entre altaveus i auriculars. La tecla de silenci del micròfon silencia el micròfon.

### Des del terminal

| Ordre | Què fa |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth està activat i què està connectat |
| `omarchy bluetooth on`, `off`, `toggle` | La ràdio Bluetooth, recordada entre reinicis |
| `omarchy bluetooth scan` | Cerca dispositius propers |
| `omarchy bluetooth pair "AirPods Pro"` | Vincula, confia i connecta un dispositiu, per nom o adreça |
| `omarchy bluetooth connect`, `disconnect`, `forget` | El mateix que els botons del tauler |
| `omarchy audio output switch` | Salta a la sortida següent |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, o `+1` i `-1` per a passos fins |
| `omarchy audio input mute` | Silencia o reactiva el micròfon |

Si el so o el Bluetooth deixen de funcionar del tot, consulta [resolució de problemes](50-troubleshooting.md).

## Indicadors

El petit grup del centre és el giny d'indicadors. Són glifs d'estat per als modes que has activat: no molestar, llum nocturna, un [recordatori](13-reminders.md) en cua, una gravació de pantalla activa i mantenir-se despert, més avisos vermells mentre sudo sense contrasenya o l'[inici de sessió sense contrasenya](49-security.md#passwordless-login) està activat. S'il·luminen quan el mode està actiu i, en cas contrari, no destorben. Passa el cursor just al seu costat, on serien els inactius, i aquests apareixeran atenuats, així que pots fer clic en un per activar-lo sense conèixer-ne la drecera. Fer clic en un d'actiu el torna a desactivar. Un altre és només d'estat: una sessió remota s'il·lumina en vermell mentre algú està connectat a aquesta màquina mitjançant gliff. Els modes en si es tracten a [commutadors](16-toggles-idle-screensaver.md).

Mentre [Omarchy Dictation](15-text-extraction-dictation.md) està escoltant, apareix un micròfon a la barra. Fes-hi clic per aturar la gravació i enganxar el text.

Si prefereixes que sempre siguin visibles, estableix `alwaysShow` a `true` a l'entrada `omarchy.indicators` de [el fitxer de configuració](#the-config-file). I si només t'interessen alguns, enumera els que vols a `items`: `["Dnd", "Reminder", "NightLight"]`. Pots tenir més d'un giny d'indicadors, així que diferents seccions poden mostrar subconjunts diferents.

## Reorganitzar la barra

No has d'obrir un fitxer de configuració per moure les coses. Ho fas amb el ratolí:

- **Mou la barra.** Agafa un tros buit de la barra al voltant del centre i arrossega'l cap a una altra vora de la pantalla, i la barra s'hi mourà. Esquerra, dreta, dalt o baix funcionen, i cada giny s'adapta (les barres verticals recorren a formes compactes només amb icona). Un clic i mantenir inicia el mateix arrossegament.
- **Canvia'n el fons.** Fes doble clic esquerre en aquest mateix espai buit per canviar cíclicament el fons de la barra de transparent a vidriós a opac.
- **Mou un giny.** Arrossega qualsevol giny per reordenar-lo o llançar-lo a una altra secció. Els altres ginys s'aparten per fer lloc on anirà a parar.

El mig de la barra és una caixa: tot el que hi ha es manté centrat com un sol grup, i els ginys de cada costat pengen de les seves vores. Mentre arrossegues un giny, la caixa es mostra com un contorn, o com una línia a través de la barra quan és buida, i pots deixar-lo anar dins o al costat. Quan una deixada aniria a parar a la caixa, la caixa creix per acollir el giny.

Un giny que vols tenir a mà però no sempre a la vista pot anar al calaix de la safata: arrossega'l a la safata i el calaix s'obrirà per acollir-lo. Hi queda després de les icones de les aplicacions, apareix sempre que ho fa el calaix i manté el calaix obert mentre el seu tauler és actiu. Arrossega'l de nou a la barra per tornar-lo a posar.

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

Per afegir o treure un giny del tot, utilitza les ordres de connectors. `omarchy plugin list` imprimeix cada giny que la shell coneix amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra de tasques o una barra de menú

Tres ginys més estan integrats i desactivats per defecte, per a una barra que funciona com la de l'ordinador d'on vens. Es mostren en una barra a la part superior o inferior.

| Giny | Què és | Com activar-lo |
| --- | --- | --- |
| Llista de finestres | Les finestres de l'espai de treball per icona i títol. Fes clic en una per centrar-la, o per minimitzar aquella en què ets; el clic del mig la tanca | `omarchy plugin enable omarchy.window-list` |
| Barra de menú | Menús per a l'aplicació en què ets i les seves finestres, i un per al sistema quan el menú d'Omarchy no és a la barra | `omarchy plugin enable omarchy.menu-bar` |
| Títol de pantalla | La versió d'Omarchy i la memòria lliure | `omarchy plugin enable omarchy.screen-title` |

La llista de finestres i la barra de menú també fan tornar les finestres minimitzades. Sense cap de les dues, un dock desactivat surt mentre una finestra està minimitzada.

El menú d'Omarchy pot portar una paraula al costat del seu logotip, com ara Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Amagar la barra

`Super + Shift + Space` activa i desactiva la barra. Els taulers i les dreceres continuen funcionant, simplement recuperes els píxels. També és al menú a _Appearance > Menu Bar > Hide_.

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

Cada giny és una entrada en una de les cinc matrius de disposició, i la seva configuració és en línia en aquesta entrada. No hi ha cap fitxer de configuració separat i cap subobjecte `config`. El `format`, el `formatAlt` (allò a què el clic dret canvia cíclicament) i el `verticalFormat` del rellotge viuen tots allà mateix a `{ "id": "omarchy.clock" }`.

`center` és la caixa del mig de la barra: tot el que hi ha està centrat a la pantalla com un sol grup. `centerBegin` i `centerEnd` pengen de cada costat de la caixa, que és com el rellotge es manté ben bé al centre encara que el temps meteorològic i la insígnia d'actualització vagin i vinguin. Posa més d'un giny a `center` i es centraran junts; deixa-ho buit i `centerBegin` i `centerEnd` es trobaran al mig de la barra.

Una regla que val la pena interioritzar: **un cop tens el teu propi `shell.json`, és el que compta**. Fins que no personalitzes res, la shell llegeix el fitxer per defecte d'Omarchy. En el moment en què arrossegues un giny, executes `omarchy bar` o edites el fitxer tu mateix, és teu. Omarchy no fusiona els seus valors per defecte al teu fitxer, així que els nous ginys per defecte de futures versions d'Omarchy no apareixeran automàticament a la teva barra. `omarchy bar defaults` torna a posar la disposició subministrada sempre que vulguis començar de zero.

El mateix fitxer també conté els teus temps d'inactivitat al nivell superior, fora de la clau `bar`. Consulta [inactivitat](16-toggles-idle-screensaver.md#idle).
