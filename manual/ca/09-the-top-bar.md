# La barra superior

La franja de la part superior de la pantalla és la barra superior. Mostra els espais de treball, el rellotge i l'estat del so, la xarxa, la bateria i la resta, i cada icona que hi ha obre un panell on podeu canviar aquestes coses. És l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquests glifs petits.

La barra superior forma part de la shell d'Omarchy, l'únic programa que també dibuixa el menú, les notificacions, les finestres emergents de volum i brillantor, i la pantalla de bloqueig. Per això el tema combina perfectament amb tota la resta i per això un panell s'obre a l'instant en lloc d'iniciar una aplicació nova.

## Què hi ha per defecte

La barra superior té tres seccions:

- **Esquerra:** el logotip d'Omarchy (que obre el menú d'Omarchy) i els indicadors d'espais de treball.
- **Centre:** els [indicadors](#indicators) d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy.
- **Dreta:** la safata del sistema (icones de les aplicacions en execució), la disposició del teclat, els agents, el bluetooth, l'àudio, la xarxa, la pantalla i l'energia.

![La part esquerra de la barra superior: el logotip d'Omarchy i els números dels espais de treball](images/top-bar-left.webp)
![La part central de la barra superior: indicadors d'estat, el rellotge, el rellotge mundial i el temps](images/top-bar-center.webp)

![La part dreta de la barra superior: la safata, després els agents, el bluetooth, l'àudio, la pantalla, la xarxa i l'energia](images/top-bar-right.webp)

Alguns només apareixen quan tenen alguna cosa a dir:

- La disposició del teclat només apareix si heu configurat més d'una disposició o mètode d'entrada.
- La insígnia d'actualització només apareix quan hi ha una actualització d'Omarchy pendent.
- Un giny de càmera apareix a la dreta mentre la càmera web està en ús, amb gamma, contrast i saturació per a la seva imatge.
- Un giny Shure MV7+ apareix a la dreta mentre aquest micròfon està connectat.

## Els clics

Gairebé tots els ginys fan alguna cosa amb el clic esquerre, dret i central, i diversos responen al desplaçament. Aquesta és la part que la gent passa per alt: els botons dret i central són on s'amaga gran part del més interessant.

| Giny | Esquerre | Dret | Central / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Centra aquest espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Recorre els formats de l'etiqueta | Central: selector de fus horari |
| Rellotge mundial | Panell del rellotge mundial | Actualitza | Central: actualitza |
| Temps | Finestra emergent de la previsió | El temps complet com a notificació | Central: actualitza |
| Àudio | Panell d'àudio | Silencia | Central: panell · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Central: panell d'àudio · desplaçament: volum d'entrada |
| Xarxa | Panell de xarxa | — | — |
| Bluetooth | Panell de Bluetooth | Activa/desactiva la ràdio | — |
| Pantalla | Panell de pantalla | — | Desplaçament: brillantor |
| Energia | Panell d'energia | Activa/desactiva el percentatge de bateria | — |
| Multimèdia | Reprodueix/posa en pausa | Finestra emergent de la portada | Central: següent · desplaçament: anterior/següent |
| Agents | Panell d'agents | Inicia el vostre agent | Central: actualitza l'ús |
| Safata | Passeu el cursor per damunt per revelar el calaix | Clic dret a la fletxa per gestionar-lo | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la barra superior d'entrada. El giny multimèdia (el que sona ara, amb una pista i un artista que es desplacen) i el giny de micròfon estan integrats, però estan desactivats per defecte. Afegiu-los si els voleu, com es descriu a [reorganitzar la barra](#rearranging-the-bar).

## Els panells

Fer clic en una icona de la barra superior obre un panell, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb teclat, en lloc d'una descripció emergent. Cadascun també té una drecera de teclat, així que mai no heu d'apuntar a un glif de 16 píxels:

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
| `Super + Ctrl + 1-9` | Activa/desactiva el panell número n de la secció dreta |

Bluetooth, Àudio, Pantalla i Energia també són al menú d'Omarchy a _Setup > Hardware_, i el Wi-Fi a _Setup > Network_, cadascun mentre la seva icona sigui a la barra.

Els panells no són lectures. Són on realment feu la cosa:

- **Àudio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així que podeu baixar aquella pestanya del navegador sense tocar tota la resta.
- **Xarxa** cerca xarxes Wi-Fi, mostra la intensitat del senyal, s'hi connecta i us deixa triar un proveïdor de DNS.
- **Bluetooth** llista els vostres dispositius amb connectar/desconnectar i nivells de bateria. L'aparellament d'un de nou es tracta a [so i Bluetooth](#sound-and-bluetooth).
- **Energia** mostra la càrrega, la mida i l'estat de salut de la bateria, i quanta bateria ha consumit l'última suspensió. Representa gràficament les últimes 24 hores de nivell de bateria i temps connectat a l'alimentació (passeu el cursor per damunt d'una hora per veure què ha consumit) juntament amb el temps amb la pantalla encesa. També limita la càrrega per estalviar la bateria (amb una càrrega única fins al 100% per quan viatgeu) i canvia els perfils d'energia (recorda una tria separada per a bateria i AC).
- **Pantalla** mostra una pantalla cada vegada, amb la seva brillantor, mida del text, escala, resolució i freqüència d'actualització. Amb més d'una pantalla, un mapa a sota les mostra totes amb les seves mides relatives: arrossegueu-ne una al costat d'una altra per organitzar-les, feu clic amb el botó dret en una per girar-la, o canvieu tota la configuració entre Extend i Mirror. Consulteu [monitors](34-monitors.md) per a més informació.
- **Rellotge** obre una quadrícula mensual amb números de setmana ISO i pas de mes.
- **Rellotge mundial** manté una fila per ciutat, amb el seu temps i com li va el dia. La cerca troba pobles a més de fusos horaris, així que Fort Lauderdale és Fort Lauderdale i no Nova York. Si la línia de dalt anomena la ciutat equivocada, feu-hi clic i digueu on sou. Trieu un lloc en un altre fus horari i el rellotge del sistema també s'hi trasllada, cosa que va bé quan viatgeu. Passeu el cursor per damunt d'una ciutat i feu clic al botó de la persona per dir qui hi viu: noms normals, o identificadors de GitHub amb `@` per portar també les seves cares.

Tots els panells accepten el teclat a més del ratolí: les fletxes mouen, `Return` activa, `Tab` passa al panell veí i `Esc` tanca.

`Super + Ctrl + 1-9` compta els panells d'esquerra a dreta a la secció dreta, saltant-se la safata perquè no té un panell propi. Així que el número coincideix amb la icona a què apuntaríeu.

### Tailscale i Dropbox

Dos ginys més apareixen a la barra superior només quan instal·leu el servei corresponent des de _Install > Service_, i tots dos fan més que informar de l'estat. Consulteu [aplicacions i serveis comercials](22-commercial-apps-services.md) per als serveis mateixos.

El panell de **Tailscale** connecta i desconnecta la vostra tailnet (la xarxa privada que Tailscale fa amb les vostres màquines), canvia entre comptes i tria un node de sortida, una màquina per on surt el vostre trànsit d'internet (tant les vostres màquines com les regions de Mullvad apareixen en aquesta llista).

També explora les vostres màquines. Amb una de seleccionada, `s` li envia fitxers mitjançant Taildrop, la transferència de fitxers de Tailscale, que és la manera més ràpida de traslladar un fitxer al vostre telèfon o a un altre portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament a cada fila de màquina, si preferiu fer clic. El mateix des del terminal és `omarchy tailscale send <machine> [file...]`. Consulteu [xarxes](36-networking.md) per a més informació.

El panell de **Dropbox** gestiona l'inici de sessió, mostra quant emmagatzematge heu utilitzat i llista els fitxers sincronitzats recentment.

Eliminar qualsevol dels dos serveis torna a treure el seu giny de la barra superior.

## So i Bluetooth

Dos panells cobreixen tot el que fa referència a què escolteu i a què us escolta: Àudio amb `Super + Ctrl + A` i Bluetooth amb `Super + Ctrl + B`. Tots dos també s'obren des de les seves icones a la barra superior.

### Connectar auriculars, altaveus, ratolins i teclats Bluetooth

1. Poseu el dispositiu en mode d'aparellament. Normalment és una pressió llarga al botó d'encesa o de Bluetooth fins que una llum parpelleja.
2. Obriu el panell de Bluetooth amb `Super + Ctrl + B`. Escaneja tan bon punt s'obre. Si el Bluetooth està desactivat, activeu-lo primer al panell.
3. Trobeu el dispositiu a _AVAILABLE_ i premeu _Pair_.

Això és tot. El dispositiu puja a _CONNECTED_, i a partir d'aleshores es reconnecta sol quan s'encén a prop. Es queda al panell a _PAIRED_ mentre és lluny, on podeu _Connect_-lo manualment, _Disconnect_-lo o _Forget_-lo per començar de nou.

Si el so continua sortint del portàtil després que els auriculars es connectin, trieu-los com a sortida al panell d'Àudio.

### Triar d'on surt el so i per on entra

El panell d'Àudio té tres parts:

- _OUTPUT_ té el volum i tots els llocs per on pot anar el so: altaveus del portàtil, auriculars, un monitor per HDMI, un altaveu Bluetooth. Feu clic en un per enviar-hi tot, inclòs el que ja sona. Els AirPods amb cancel·lació de soroll també mostren aquí la seva bateria i tres modes d'escolta: _Noiseless_ bloqueja el món, _Adaptive_ s'hi adapta i _Transparent_ el deixa entrar.
- _INPUT_ fa el mateix per als micròfons.
- _SOURCES_ llista cada aplicació que fa so ara mateix amb un volum propi, així que podeu baixar una pestanya del navegador o un joc sense tocar la resta. Només apareix mentre alguna cosa sona.

Al teclat, les tecles de volum i silenci fan el que esperaríeu, i `Alt` amb pujar o baixar el volum es mou en passos més fins. `Shift + Mute` salta a la següent sortida, que és la manera ràpida de passar dels altaveus als auriculars. La tecla de silenci del micròfon silencia el micròfon.

### Des del terminal

| Ordre | Què fa |
| --- | --- |
| `omarchy bluetooth status` | Si el Bluetooth està activat i què està connectat |
| `omarchy bluetooth on`, `off`, `toggle` | La ràdio de Bluetooth, que es recorda després de reiniciar |
| `omarchy bluetooth scan` | Cerca dispositius propers |
| `omarchy bluetooth pair "AirPods Pro"` | Aparellar, confiar i connectar un dispositiu, per nom o adreça |
| `omarchy bluetooth connect`, `disconnect`, `forget` | El mateix que els botons del panell |
| `omarchy audio output switch` | Salta a la següent sortida |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, o `+1` i `-1` per a passos fins |
| `omarchy audio input mute` | Silencia o deixa de silenciar el micròfon |

Si el so o el Bluetooth deixen de funcionar del tot, consulteu [resolució de problemes](50-troubleshooting.md).

## Indicadors

El petit grup del centre és el giny d'indicadors. Són glifs d'estat per als modes que heu activat: no molestis, llum nocturna, un [recordatori](13-reminders.md) en cua, una gravació de pantalla activa i mantenir despert, a més d'avisos vermells mentre sudo sense contrasenya o [l'inici de sessió sense contrasenya](49-security.md#passwordless-login) està activat. S'il·luminen quan el mode està actiu i, si no, no fan nosa. Passeu el cursor just al costat, on serien els inactius, i aquests apareixen atenuats, així que podeu fer clic en un per activar-lo sense conèixer la seva drecera. Fer clic en un d'actiu el torna a desactivar. N'hi ha un altre que només és d'estat: una sessió remota s'il·lumina en vermell mentre algú està connectat a aquesta màquina mitjançant gliff. Els modes mateixos es tracten a [commutadors](16-toggles-idle-screensaver.md).

Si preferiu que sempre fossin visibles, poseu `alwaysShow` a `true` a l'entrada `omarchy.indicators` de [el fitxer de configuració](#the-config-file). I si només us importen alguns, llisteu els que voleu a `items`: `["Dnd", "Reminder", "NightLight"]`. Podeu tenir més d'un giny d'indicadors, així que seccions diferents poden mostrar subconjunts diferents.

## Reorganitzar la barra

No heu d'obrir un fitxer de configuració per moure coses. Ho feu amb el ratolí:

- **Moure la barra.** Agafeu un tros buit de la barra al voltant del centre i arrossegueu-lo cap a una altra vora de la pantalla, i la barra s'hi trasllada. Esquerra, dreta, dalt o baix funcionen, i tots els ginys s'adapten (les barres verticals recorren a formes compactes només amb icones). Un clic i mantenir premut inicia el mateix arrossegament.
- **Canviar-ne el fons.** Feu doble clic esquerre en aquest mateix espai buit per recórrer el fons de la barra de clar a vidriós a opac.
- **Moure un giny.** Arrossegueu qualsevol giny per reordenar-lo o llançar-lo a una altra secció. Els altres ginys se separen per fer lloc on anirà a parar.

El mig de la barra és una caixa: el que hi ha es queda centrat com un sol grup, i els ginys de cada costat pengen de les seves vores. Mentre arrossegueu un giny, la caixa es mostra com un contorn, o com una línia a través de la barra quan és buida, i podeu deixar-lo anar dins o al costat. Quan una deixada aniria a parar a la caixa, la caixa creix per acollir el giny.

Un giny que voleu tenir a mà però no sempre a la vista pot anar al calaix de la safata: arrossegueu-lo a la safata i el calaix s'obre per acollir-lo. Es queda allà després de les icones de les aplicacions, apareix sempre que ho fa el calaix i manté el calaix obert mentre el seu panell està obert. Arrossegueu-lo de nou a la barra per tornar-lo a posar.

Si preferiu triar des d'un menú, _Appearance > Menu Bar_ té la posició, i _Background_ tria com es dibuixa la barra: _Opaque_, _Glassy_ (transparent, amb el que hi ha darrere difuminat) o _Clear_.

Les mateixes coses tenen ordres, que és el que voleu per a una configuració de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per afegir o eliminar un giny del tot, utilitzeu les ordres de connectors. `omarchy plugin list` imprimeix tots els ginys que la shell coneix amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra de tasques o una barra de menú

Tres ginys més estan integrats i desactivats per defecte, per a una barra que funciona com la de l'ordinador d'on veniu. Es mostren en una barra a dalt o a baix.

| Giny | Què és | Com activar-lo |
| --- | --- | --- |
| Llista de finestres | Les finestres de l'espai de treball per icona i títol. Feu clic en una per centrar-la, o per minimitzar aquella on sou; el clic central la tanca | `omarchy plugin enable omarchy.window-list` |
| Barra de menú | Menús per a l'aplicació on sou i les seves finestres, i un per al sistema quan el menú d'Omarchy no és a la barra | `omarchy plugin enable omarchy.menu-bar` |
| Títol de pantalla | La versió d'Omarchy i la memòria lliure | `omarchy plugin enable omarchy.screen-title` |

La llista de finestres i la barra de menú també fan tornar les finestres minimitzades. Sense cap de les dues, un dock desactivat surt mentre una finestra està minimitzada.

El menú d'Omarchy pot portar una paraula al costat del seu logotip, com ara Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Amagar la barra

`Super + Shift + Space` amaga la barra i la torna a mostrar. Els panells i les dreceres continuen funcionant, simplement recupereu els píxels. També és al menú a _Appearance > Menu Bar > Hide_.

## El fitxer de configuració

Tot s'emmagatzema a `~/.config/omarchy/shell.json`, sota la clau `bar`. Aquí en teniu una versió retallada:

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

Cada giny és una entrada en una de les cinc matrius de disposició, i els seus paràmetres són en línia en aquesta entrada. No hi ha cap fitxer de configuració separat ni cap subobjecte `config`. El `format`, el `formatAlt` (a què passa el clic dret) i el `verticalFormat` del rellotge viuen tots allà mateix a `{ "id": "omarchy.clock" }`.

`center` és la caixa del mig de la barra: tot el que hi ha està centrat a la pantalla com un sol grup. `centerBegin` i `centerEnd` pengen de cada costat de la caixa, que és com el rellotge es manté ben bé al centre encara que el temps i la insígnia d'actualització vagin i vinguin. Poseu més d'un giny a `center` i estaran centrats junts; deixeu-lo buit i `centerBegin` i `centerEnd` es troben al mig de la barra.

Una regla que val la pena interioritzar: **un cop teniu el vostre propi `shell.json`, és el que compta**. Fins que no personalitzeu res, la shell llegeix el fitxer per defecte d'Omarchy. En el moment que arrossegueu un giny, executeu `omarchy bar` o editeu el fitxer vosaltres mateixos, és vostre. Omarchy no fusiona els seus valors per defecte al vostre fitxer, així que els ginys per defecte nous de futures versions d'Omarchy no apareixeran automàticament a la vostra barra. `omarchy bar defaults` torna a posar la disposició de fàbrica sempre que vulgueu començar de zero.

El mateix fitxer també conté els vostres temps d'inactivitat al nivell superior, fora de la clau `bar`. Consulteu [inactivitat](16-toggles-idle-screensaver.md#idle).
