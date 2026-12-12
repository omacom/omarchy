# La barra superior

La franja de la part superior de la pantalla és la barra superior. Mostra els espais de treball, el rellotge i l'estat del so, la xarxa, la bateria i la resta, i cada icona que hi ha obre un panell on pots canviar aquestes coses. És l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquests glifs petits.

La barra superior forma part de la shell d'Omarchy, el programa únic que també dibuixa el menú, les notificacions, les finestres emergents de volum i brillantor i la pantalla de bloqueig. Per això combina perfectament amb tota la resta i per això un panell s'obre a l'instant en lloc d'iniciar una aplicació nova.

## Què hi ha per defecte

La barra superior té tres seccions:

- **Esquerra:** el logotip d'Omarchy (que obre el menú d'Omarchy) i els indicadors d'espais de treball.
- **Centre:** els [indicadors](#indicators) d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy.
- **Dreta:** la safata del sistema (icones de les aplicacions en execució), la distribució del teclat, els agents, el Bluetooth, l'àudio, la xarxa, la pantalla i l'energia.

![L'esquerra de la barra superior: el logotip d'Omarchy i els números dels espais de treball](images/top-bar-left.webp)
![El centre de la barra superior: els indicadors d'estat, el rellotge, el rellotge mundial i el temps](images/top-bar-center.webp)

![La dreta de la barra superior: la safata, i després els agents, el Bluetooth, l'àudio, la pantalla, la xarxa i l'energia](images/top-bar-right.webp)

Algunes d'aquestes coses només apareixen quan tenen alguna cosa a dir:

- La distribució del teclat només apareix si has configurat més d'una distribució o mètode d'entrada.
- La insígnia d'actualització només apareix quan hi ha una actualització d'Omarchy esperant.
- A la dreta apareix un widget de càmera mentre la càmera web està en ús, amb el gamma, el contrast i la saturació de la seva imatge.
- A la dreta apareix un widget Shure MV7+ mentre aquest micròfon està connectat.

## Fer clics

Gairebé tots els widgets fan alguna cosa amb el clic esquerre, el dret i el del mig, i diversos responen al desplaçament. Aquesta és la part que la gent es perd: els botons dret i del mig són on s'amaga gran part de les coses bones.

| Widget | Esquerre | Dret | Mig / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Enfoca aquell espai de treball en aquest monitor | — | Desplaçament: espai de treball anterior/següent |
| Rellotge | Finestra emergent del calendari | Cicleja el format de l'etiqueta | Mig: selector de fus horari |
| Rellotge mundial | Panell del rellotge mundial | Actualitza | Mig: actualitza |
| Temps | Finestra emergent de la previsió | Temps complet com a notificació | Mig: actualitza |
| Àudio | Panell d'àudio | Silencia | Mig: panell · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Mig: panell d'àudio · desplaçament: volum d'entrada |
| Xarxa | Panell de xarxa | — | — |
| Bluetooth | Panell de Bluetooth | Activa o desactiva la ràdio | — |
| Pantalla | Panell de pantalla | — | Desplaçament: brillantor |
| Energia | Panell d'energia | Activa o desactiva el percentatge de bateria | — |
| Multimèdia | Reprodueix/pausa | Finestra emergent de la caràtula | Mig: següent · desplaçament: anterior/següent |
| Agents | Panell d'agents | Inicia el teu agent | Mig: actualitza l'ús |
| Safata | Passa el cursor per damunt per revelar el calaix | Clic dret a la fletxa per gestionar-lo | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la barra superior d'entrada. El widget multimèdia (què està sonant ara, amb una pista i un artista que es desplacen) i el widget del micròfon estan integrats, però estan desactivats per defecte. Afegeix-los si els vols, tal com es descriu a [reordenar la barra](#rearranging-the-bar).

## Els panells

Si fas clic en una icona de la barra superior, s'obre un panell, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb el teclat, i no una simple descripció emergent. Cadascun també té una drecera de teclat, així que mai has d'apuntar a un glif de 16 píxels:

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
| `Super + Ctrl + 1-9` | Activa o desactiva l'enèsim panell de la secció dreta |

Els panells no són lectures de dades. Són on fas la cosa de veritat:

- **Àudio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així que pots abaixar aquella pestanya del navegador sense tocar tota la resta.
- **Xarxa** cerca xarxes Wi-Fi, mostra la intensitat del senyal, s'hi connecta i et deixa triar un proveïdor DNS.
- **Bluetooth** enumera els teus dispositius amb la connexió/desconnexió i els nivells de bateria. L'aparellament d'un dispositiu nou es tracta a [so i Bluetooth](#sound-and-bluetooth).
- **Energia** mostra la càrrega, la mida i la salut de la bateria, i quanta bateria ha consumit l'última suspensió. Representa les últimes 24 hores de nivell de bateria i temps connectat a la corrent (passa el cursor per damunt d'una hora per veure què ha fet servir) al costat del teu temps amb la pantalla encesa. També limita la càrrega per cuidar la bateria (amb una càrrega única fins al 100% per quan viatges) i canvia els perfils d'energia (recorda una tria diferent per a la bateria i per a l'AC).
- **Pantalla** mostra una pantalla cada vegada, amb la seva brillantor, la mida del text, l'escala, la resolució i la freqüència de refresc. Amb més d'una pantalla, un mapa a sota les mostra totes amb les seves mides relatives: arrossega'n una al costat d'una altra per ordenar-les, fes clic dret en una per girar-la o canvia tota la configuració entre Amplia i Duplica. Vés a [monitors](34-monitors.md) per saber-ne més.
- **Rellotge** obre una quadrícula mensual amb els números de setmana ISO i el pas entre mesos.
- **Rellotge mundial** manté una fila per ciutat, amb el seu temps i com li va el dia. La cerca troba pobles a més de fusos horaris, així que Fort Lauderdale és Fort Lauderdale i no Nova York. Si la línia de dalt de tot anomena la ciutat equivocada, fes-hi clic i digues on ets. Tria un lloc d'un altre fus horari i el rellotge del sistema també s'hi trasllada, cosa que va molt bé quan viatges. Passa el cursor per damunt d'una ciutat i fes clic al botó de la persona per dir qui hi viu: noms normals, o identificadors de GitHub amb `@` per portar també les seves cares.

Tots els panells accepten tant el teclat com el ratolí: les fletxes mouen, `Return` activa, `Tab` passa al panell veí i `Esc` tanca.

`Super + Ctrl + 1-9` compta els panells d'esquerra a dreta a la secció dreta, saltant-se la safata perquè no té panell propi. Així, el número coincideix amb la icona a la qual apuntaries.

### Tailscale i Dropbox

Apareixen dos widgets més a la barra superior només quan instal·les el servei corresponent des d'_Instal·la > Servei_, i tots dos fan més que informar de l'estat. Vés a [aplicacions i serveis comercials](22-commercial-apps-services.md) per als serveis mateixos.

El panell de **Tailscale** connecta i desconnecta la teva tailnet (la xarxa privada que Tailscale fa amb les teves màquines), canvia entre comptes i tria un node de sortida, una màquina per on surt el teu trànsit d'internet (tant les teves màquines com les regions de Mullvad apareixen en aquella llista).

També explora les teves màquines. Amb una de seleccionada, `s` li envia fitxers per Taildrop, la transferència de fitxers de Tailscale, que és la manera més ràpida de passar un fitxer al telèfon o a un altre portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament a cada fila de màquina, si prefereixes fer clic. El mateix des del terminal és `omarchy tailscale send <machine> [file...]`. Vés a [xarxa](36-networking.md) per saber-ne més.

El panell de **Dropbox** gestiona l'inici de sessió, mostra quant emmagatzematge has fet servir i enumera els fitxers sincronitzats recentment.

Si elimines qualsevol dels dos serveis, el seu widget també desapareix de la barra superior.

## So i Bluetooth

Dos panells cobreixen tot el que fa referència al que escoltes i al que t'escolta: Àudio amb `Super + Ctrl + A` i Bluetooth amb `Super + Ctrl + B`. Tots dos també s'obren des de les seves icones a la barra superior.

### Connectar auriculars, altaveus, ratolins i teclats Bluetooth

1. Posa el dispositiu en mode d'aparellament. Normalment això és una pulsació llarga del seu botó d'encesa o de Bluetooth fins que una llum parpelleja.
2. Obre el panell de Bluetooth amb `Super + Ctrl + B`. Fa una cerca tan bon punt s'obre. Si el Bluetooth està desactivat, activa'l primer al panell.
3. Troba el dispositiu a _DISPONIBLE_ i prem _Aparella_.

I ja està. El dispositiu puja a _CONNECTAT_ i, a partir d'aleshores, es reconnecta sol quan està encès a prop. Mentre és lluny, continua al panell a _APARELLAT_, on el pots _Connecta_ manualment, _Desconnecta_ o _Oblida_ per tornar a començar.

Si el so continua sortint del portàtil després que els auriculars s'hagin connectat, tria'ls com a sortida al panell d'Àudio.

### Triar d'on surt el so i per on entra

El panell d'Àudio té tres parts:

- _SORTIDA_ té el volum i tots els llocs per on pot anar el so: els altaveus del portàtil, els auriculars, un monitor per HDMI, un altaveu Bluetooth. Fes clic en un per enviar-hi tot, inclòs el que ja està sonant.
- _ENTRADA_ fa el mateix per als micròfons.
- _FONTS_ enumera cada aplicació que està fent so ara mateix amb un volum propi, així que pots abaixar una pestanya del navegador o un joc sense tocar la resta. Només apareix mentre alguna cosa està sonant.

Al teclat, les tecles de volum i silenci fan el que esperaries, i `Alt` amb el volum amunt o avall es mou en passos més fins. `Shift + Mute` salta a la sortida següent, que és la manera ràpida de canviar entre els altaveus i els auriculars. La tecla de silenci del micròfon silencia el micròfon.

### Des del terminal

| Ordre | Què fa |
| --- | --- |
| `omarchy bluetooth status` | Si el Bluetooth està activat i què hi ha connectat |
| `omarchy bluetooth on`, `off`, `toggle` | La ràdio Bluetooth, recordada entre reinicis |
| `omarchy bluetooth scan` | Cerca dispositius propers |
| `omarchy bluetooth pair "AirPods Pro"` | Aparelia, fa confiança i connecta un dispositiu, per nom o adreça |
| `omarchy bluetooth connect`, `disconnect`, `forget` | El mateix que els botons del panell |
| `omarchy audio output switch` | Salta a la sortida següent |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, o `+1` i `-1` per a passos fins |
| `omarchy audio input mute` | Silencia o deixa de silenciar el micròfon |

Si el so o el Bluetooth deixen de funcionar del tot, vés a [resolució de problemes](50-troubleshooting.md).

## Indicadors

El petit conjunt del centre és el widget d'indicadors. Són glifs d'estat per als modes que has activat: no molestar, llum nocturna, un [recordatori](13-reminders.md) en cua, una gravació de pantalla activa i mantenir-se despert, a més d'avisos vermells mentre sudo sense contrasenya o [inici de sessió sense contrasenya](49-security.md#passwordless-login) està activat. S'il·luminen quan el mode està actiu i, en cas contrari, no fan nosa. Passa el cursor just al seu costat, on hi hauria els inactius, i aquests apareixen atenuats, així que pots fer clic en un per activar-lo sense saber-ne la drecera. Si fas clic en un d'actiu, es torna a desactivar. N'hi ha un altre que només és d'estat: una sessió remota s'il·lumina en vermell mentre algú està connectat a aquesta màquina a través de gliff. Els modes mateixos es tracten a [commutadors](16-toggles-idle-screensaver.md).

Si prefereixes que sempre estiguin visibles, estableix `alwaysShow` a `true` a l'entrada `omarchy.indicators` del [fitxer de configuració](#the-config-file). I si només t'interessen alguns, enumera els que vols a `items`: `["Dnd", "Reminder", "NightLight"]`. Pots tenir més d'un widget d'indicadors, així que seccions diferents poden mostrar subconjunts diferents.

## Reordenar la barra

No has d'obrir cap fitxer de configuració per moure coses. Ho fas amb el ratolí:

- **Mou la barra.** Agafa un tros buit de la barra al voltant del centre i arrossega'l cap a un altre cantó de la pantalla, i la barra s'hi trasllada. Esquerra, dreta, a dalt o a baix, tot funciona, i cada widget s'hi adapta (les barres verticals recorren a formes compactes només d'icones). Fer clic i mantenir comença el mateix arrossegament.
- **Canvia'n el fons.** Fes doble clic esquerre en aquell mateix espai buit per recórrer el fons de la barra de transparent a vidriós a opac.
- **Mou un widget.** Arrossega qualsevol widget per reordenar-lo o llançar-lo a una altra secció. Els altres widgets s'obren per fer espai on aterrarà.

El mig de la barra és una caixa: tot el que hi ha a dins continua centrat com un sol grup, i els widgets de cada costat pengen dels seus cantons. Mentre arrossegues un widget, la caixa es mostra com un contorn, o com una línia que travessa la barra quan està buida, i pots deixar-lo anar a dins o al seu costat. Quan una deixada aniria a parar a la caixa, la caixa creix per acollir el widget.

Un widget que vols tenir a prop però no sempre a la vista pot anar al calaix de la safata: arrossega'l a la safata i el calaix s'obrirà per acollir-lo. Es queda allà després de les icones de les aplicacions, apareix sempre que ho fa el calaix i manté el calaix obert mentre el seu panell està obert. Arrossega'l de nou a la barra per tornar-lo a posar.

Si prefereixes triar-ho des d'un menú, _Aparença > Barra de menú_ té la posició, i _Fons de la barra_ tria com es dibuixa la barra: _Barra opaca_, _Barra vidriosa_ (transparent, amb el que hi ha darrere desenfocat) o _Barra transparent_.

Les mateixes coses tenen ordres, que és el que vols per a una configuració de [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per afegir o eliminar un widget completament, fes servir les ordres de complements. `omarchy plugin list` imprimeix cada widget que la shell coneix amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Amagar la barra

`Super + Shift + Space` desactiva la barra i la torna a activar. Els panells i les dreceres continuen funcionant, només recuperes els píxels. També és al menú a _Aparença > Barra de menú > Amaga la barra_.

## El fitxer de configuració

Tot això es desa a `~/.config/omarchy/shell.json`, a la clau `bar`. Aquí n'hi ha una versió retallada:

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

Cada widget és una entrada en una de les cinc matrius de disposició, i els seus paràmetres es troben en línia en aquella entrada. No hi ha cap fitxer de configuració separat ni cap subobjecte `config`. El `format`, el `formatAlt` (allò a què el clic dret fa cíclicament) i el `verticalFormat` del rellotge viuen tots allà mateix, a `{ "id": "omarchy.clock" }`.

`center` és la caixa del mig de la barra: tot el que conté se centra a la pantalla com un sol grup. `centerBegin` i `centerEnd` pengen de cada costat de la caixa, i així és com el rellotge es manté exactament al centre encara que el temps i la insígnia d'actualització vinguin i vagin. Posa més d'un widget a `center` i se centraran junts; deixa-ho buit i `centerBegin` i `centerEnd` es trobaran al mig de la barra.

Una regla que val la pena interioritzar: **tan bon punt tens el teu propi `shell.json`, és aquest el que compta**. Fins que no personalitzes res, la shell llegeix el fitxer per defecte d'Omarchy. En el moment que arrossegues un widget, executes `omarchy bar` o edites el fitxer tu mateix, és teu. Omarchy no fusiona els seus valors per defecte al teu fitxer, així que els widgets per defecte nous de les futures versions d'Omarchy no apareixeran automàticament a la teva barra. `omarchy bar defaults` torna a posar la disposició de fàbrica sempre que vulguis començar de zero.

El mateix fitxer també guarda els teus temps d'inactivitat al nivell superior, fora de la clau `bar`. Vés a [inactivitat](16-toggles-idle-screensaver.md#idle).
