# La barra superior

La franja al llarg de la part superior de la pantalla és la barra superior. Mostra els espais de treball, el rellotge i l'estat del so, la xarxa, la bateria i la resta, i cada icona hi obre un panell on canvies aquestes coses. És l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquells glifs petits.

La barra superior forma part de la shell d'Omarchy, l'únic programa que també dibuixa el menú, les notificacions, les finestres emergents de volum i brillantor i la pantalla de bloqueig. Per això té un tema perfectament acord amb tota la resta i per això un panell s'obre a l'instant en lloc d'iniciar una aplicació nova.

## Què hi ha per defecte

La barra superior té tres seccions:

- **Esquerra:** el logotip d'Omarchy (que obre el menú d'Omarchy) i els indicadors d'espais de treball.
- **Centre:** els [indicadors](#indicators) d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy.
- **Dreta:** la safata del sistema (icones de les aplicacions en execució), la disposició del teclat, els agents, bluetooth, àudio, xarxa, pantalla i energia.

![La part esquerra de la barra superior: el logotip d'Omarchy i els números dels espais de treball](images/top-bar-left.webp)
![La part central de la barra superior: indicadors d'estat, el rellotge, el rellotge mundial i el temps](images/top-bar-center.webp)

![La part dreta de la barra superior: la safata i després agents, bluetooth, àudio, pantalla, xarxa i energia](images/top-bar-right.webp)

Alguns d'aquests només apareixen quan tenen alguna cosa a dir:

- La disposició del teclat només apareix si has configurat més d'una disposició o mètode d'entrada.
- La insígnia d'actualització només apareix quan hi ha una actualització d'Omarchy esperant.
- Un giny de càmera apareix a la dreta mentre la càmera web està en ús, amb gamma, contrast i saturació per a la seva imatge.
- Un giny Shure MV7+ apareix a la dreta mentre aquell micròfon està connectat.

## Fer clic aquí i allà

Gairebé cada giny fa alguna cosa amb el clic esquerre, dret i central, i diversos responen al desplaçament. Aquesta és la part que la gent es perd: els botons dret i central són on s'amaga gran part de les coses bones.

| Giny | Esquerre | Dret | Central / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Enfoca aquell espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Canvia cíclicament el format de l'etiqueta | Central: selector de zona horària |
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
| Safata | Passa el cursor per revelar el calaix | Clic dret al xebró per gestionar | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquella taula és a la teva barra superior de sèrie. El giny multimèdia (què està sonant ara, amb una pista i un artista que es desplacen) i el giny del micròfon estan integrats però desactivats per defecte. Afegeix-los si els vols, com es descriu a [reordenar la barra](#rearranging-the-bar).

## Els panells

Fer clic en una icona de la barra superior obre un panell, que és una finestra emergent com cal amb controls lliscants, llistes i navegació amb teclat en lloc d'una descripció emergent. Cadascun també té una drecera de teclat, així que mai no has d'apuntar a un glif de 16 píxels:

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

Bluetooth, Àudio, Pantalla i Energia també són al menú d'Omarchy a _Setup > Hardware_, i Wi-Fi a _Setup > Network_, cadascun mentre la seva icona sigui a la barra.

Els panells no són lectures. Són on realment fas la cosa:

- **Àudio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així que pots abaixar aquella pestanya del navegador sense tocar tota la resta.
- **Xarxa** cerca Wi-Fi, mostra la intensitat del senyal, connecta i et deixa triar un proveïdor de DNS.
- **Bluetooth** llista els teus dispositius amb connexió/desconnexió i nivells de bateria. L'aparellament d'un de nou es tracta a [so i Bluetooth](#sound-and-bluetooth).
- **Energia** mostra la càrrega, la mida i la salut de la bateria, i quanta bateria va gastar l'última suspensió. Representa les últimes 24 hores de nivell de bateria i temps connectat a la corrent (passa el cursor per una hora per veure què va utilitzar) juntament amb el teu temps de pantalla encesa. També limita la càrrega per estalviar la bateria (amb una càrrega única fins al 100% per a quan viatges), i canvia els perfils d'energia (recorda una tria separada per a bateria i AC).
- **Pantalla** mostra una pantalla cada vegada, amb la seva brillantor, mida del text, escala, resolució i freqüència de refresc. Amb més d'una pantalla, un mapa a sota les mostra totes amb les seves mides relatives: arrossega'n una al costat d'una altra per organitzar-les, fes clic dret en una per girar-la, o canvia tota la configuració entre Extend i Mirror. Consulta [monitors](34-monitors.md) per a més informació.
- **Rellotge** obre una quadrícula mensual amb números de setmana ISO i salts de mes.
- **Rellotge mundial** manté una fila per ciutat, amb el seu temps i com li va el dia. La cerca troba pobles així com zones horàries, així que Fort Lauderdale és Fort Lauderdale i no New York. Si la línia de dalt anomena la ciutat equivocada, fes-hi clic i digues on ets. Tria algun lloc en una altra zona horària i el rellotge del sistema també s'hi trasllada, cosa que és pràctica quan viatges. Passa el cursor per una ciutat i fes clic al botó de la persona per dir qui hi viu: noms normals, o identificadors de GitHub amb `@` per portar-ne també les cares.

Cada panell accepta el teclat així com el ratolí: les fletxes mouen, `Return` activa, `Tab` passa al panell veí i `Esc` tanca.

`Super + Ctrl + 1-9` compta els panells d'esquerra a dreta en la secció dreta, saltant-se la safata perquè no té panell propi. Així doncs, el número coincideix amb la icona a la qual apuntaries.

### Tailscale i Dropbox

Dos ginys més apareixen a la barra superior només quan instal·les el servei corresponent des d'_Install > Service_, i tots dos fan més que informar de l'estat. Consulta [aplicacions i serveis comercials](22-commercial-apps-services.md) per als serveis mateixos.

El panell de **Tailscale** connecta i desconnecta la teva tailnet (la xarxa privada que Tailscale fa amb les teves màquines), canvia entre comptes i tria un node de sortida, una màquina per on surt el teu trànsit d'internet (tant les teves pròpies màquines com les regions de Mullvad apareixen en aquella llista).

També explora les teves màquines. Amb una de seleccionada, `s` hi envia fitxers per Taildrop, la transferència de fitxers de Tailscale, que és la manera més ràpida de passar un fitxer al telèfon o a un altre portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament en cada fila de màquina, si prefereixes fer clic. La mateixa cosa des del terminal és `omarchy tailscale send <machine> [file...]`. Consulta [xarxes](36-networking.md) per a més informació.

El panell de **Dropbox** gestiona l'inici de sessió, mostra quant emmagatzematge has utilitzat i llista els fitxers sincronitzats recentment.

Eliminar qualsevol dels dos serveis treu el seu giny de la barra superior.

## So i Bluetooth

Dos panells cobreixen tot sobre què sents i què et sent: Àudio amb `Super + Ctrl + A` i Bluetooth amb `Super + Ctrl + B`. Tots dos també s'obren des de les seves icones a la barra superior.

### Connectar auriculars, altaveus, ratolins i teclats Bluetooth

1. Posa el dispositiu en mode d'aparellament. Normalment és una pressió llarga al seu botó d'encesa o de Bluetooth fins que una llum parpelleja.
2. Obre el panell de Bluetooth amb `Super + Ctrl + B`. Cerca tan bon punt s'obre. Si Bluetooth està desactivat, activa'l primer al panell.
3. Troba el dispositiu a _AVAILABLE_ i prem _Pair_.

Això és tot. El dispositiu puja a _CONNECTED_, i a partir d'aleshores es reconnecta sol quan està encès a prop. Es queda al panell a _PAIRED_ mentre és lluny, on pots _Connect_ manualment, _Disconnect_ o _Forget_ per tornar a començar.

Si el so continua sortint del portàtil després que els auriculars es connectin, tria'ls com a sortida al panell d'Àudio.

### Triar d'on surt el so i per on entra

El panell d'Àudio té tres parts:

- _OUTPUT_ té el volum i tots els llocs on pot anar el so: altaveus del portàtil, auriculars, un monitor per HDMI, un altaveu Bluetooth. Fes clic en un per enviar-hi tot, inclòs el que ja està sonant. Els AirPods amb cancel·lació de soroll també mostren aquí la seva bateria i tres modes d'escolta: _Noiseless_ bloqueja el món, _Adaptive_ s'hi ajusta i _Transparent_ el deixa entrar.
- _INPUT_ fa el mateix per als micròfons.
- _SOURCES_ llista cada aplicació que està fent so ara mateix amb un volum propi, així que pots abaixar una pestanya del navegador o un joc sense tocar la resta. Només apareix mentre alguna cosa està sonant.

Al teclat, les tecles de volum i silenci fan el que esperaries, i `Alt` amb pujar o baixar el volum es mou en passos més fins. `Shift + Mute` salta a la sortida següent, que és la manera ràpida de canviar entre altaveus i auriculars. La tecla de silenci del micròfon silencia el micròfon.

### Des del terminal

| Ordre | Què fa |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth està activat i què hi ha connectat |
| `omarchy bluetooth on`, `off`, `toggle` | La ràdio Bluetooth, recordada entre reinicis |
| `omarchy bluetooth scan` | Cerca dispositius propers |
| `omarchy bluetooth pair "AirPods Pro"` | Aparellar, confiar i connectar un dispositiu, per nom o adreça |
| `omarchy bluetooth connect`, `disconnect`, `forget` | El mateix que els botons del panell |
| `omarchy audio output switch` | Salta a la sortida següent |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, o `+1` i `-1` per a passos fins |
| `omarchy audio input mute` | Silencia o reactiva el micròfon |

Si el so o Bluetooth deixen de funcionar completament, consulta [resolució de problemes](50-troubleshooting.md).

## Indicadors

El petit grup del centre és el giny d'indicadors. Són glifs d'estat per als modes que has activat: no molestis, llum nocturna, un [recordatori](13-reminders.md) en cua, una gravació de pantalla activa i mantenir-se despert, a més d'avisos vermells mentre sudo sense contrasenya o l'[inici de sessió sense contrasenya](49-security.md#passwordless-login) estigui activat. S'il·luminen quan el mode està actiu i, altrament, es mantenen fora de vista. Passa el cursor just al seu costat, on serien els inactius, i aquells apareixen atenuats, així que pots fer clic en un per activar-lo sense saber-ne la drecera. Fer clic en un d'actiu el desactiva de nou. Un més és només d'estat: una sessió remota s'il·lumina en vermell mentre algú està connectat a aquesta màquina mitjançant gliff. Els modes mateixos es tracten a [interruptors](16-toggles-idle-screensaver.md).

Si prefereixes que sempre siguin visibles, estableix `alwaysShow` a `true` a l'entrada `omarchy.indicators` de [el fitxer de configuració](#the-config-file). I si només t'interessen alguns, llista els que vulguis a `items`: `["Dnd", "Reminder", "NightLight"]`. Pots tenir més d'un giny d'indicadors, així que diferents seccions poden mostrar diferents subconjunts.

## Reordenar la barra

No has d'obrir un fitxer de configuració per moure coses. Ho fas amb el ratolí:

- **Mou la barra.** Agafa un tros buit de la barra al voltant del centre i arrossega'l cap a una altra vora de la pantalla, i la barra s'hi mourà. Esquerra, dreta, dalt o baix funcionen, i cada giny s'adapta (les barres verticals tornen a formes compactes només amb icones). Mantenir premut el clic inicia el mateix arrossegament.
- **Canvia'n el fons.** Fes doble clic esquerre en el mateix espai buit per canviar cíclicament el fons de la barra de transparent a vidriós a opac.
- **Mou un giny.** Arrossega qualsevol giny per reordenar-lo o llançar-lo en una altra secció. Els altres ginys se separen lliscant per fer espai on aterrarà.

El mig de la barra és una caixa: tot el que hi ha es manté centrat com un grup, i els ginys a banda i banda pengen de les seves vores. Mentre arrossegues un giny, la caixa es mostra com un contorn, o com una línia a través de la barra quan està buida, i pots deixar-lo anar dins o al seu costat. Quan una caiguda aterraria dins la caixa, la caixa creix per acollir el giny.

Un giny que vulguis tenir a prop però no sempre a la vista pot anar al calaix de la safata: arrossega'l sobre la safata, i el calaix s'obre per acollir-lo. Es queda allà després de les icones de les aplicacions, apareix sempre que el calaix ho fa i manté el calaix obert mentre el seu panell és obert. Arrossega'l de nou cap a la barra per tornar-lo a posar.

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

Per afegir o eliminar un giny completament, utilitza les ordres de complements. `omarchy plugin list` imprimeix cada giny que la shell coneix amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Amagar la barra

`Super + Shift + Space` amaga la barra i la torna a mostrar. Els panells i les dreceres continuen funcionant, simplement recuperes els píxels. També és al menú a _Appearance > Menu Bar > Hide_.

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

Cada giny és una entrada en una de les cinc matrius de disposició, i la seva configuració és a la mateixa entrada. No hi ha cap fitxer de configuració separat ni cap subobjecte `config`. El `format`, `formatAlt` (al que passa cíclicament el clic dret) i `verticalFormat` del rellotge viuen tots allà mateix a `{ "id": "omarchy.clock" }`.

`center` és la caixa del mig de la barra: tot el que hi ha està centrat a la pantalla com un grup. `centerBegin` i `centerEnd` pengen de cada costat de la caixa, que és com el rellotge es manté ben bé al centre fins i tot quan el temps i la insígnia d'actualització van i venen. Posa més d'un giny a `center` i estaran centrats junts; deixa-ho buit i `centerBegin` i `centerEnd` es troben al mig de la barra.

Una regla que val la pena interioritzar: **quan tens el teu propi `shell.json`, és el que compta**. Fins que no personalitzis res, la shell llegeix el fitxer per defecte d'Omarchy. En el moment que arrossegues un giny, executes `omarchy bar` o edites el fitxer tu mateix, és teu. Omarchy no fusiona els seus valors per defecte en el teu fitxer, així que els ginys per defecte nous en futures versions d'Omarchy no apareixeran automàticament a la teva barra. `omarchy bar defaults` restaura la disposició de fàbrica sempre que vulguis començar de zero.

El mateix fitxer també guarda els teus temps d'inactivitat al nivell superior, fora de la clau `bar`. Consulta [inactivitat](16-toggles-idle-screensaver.md#idle).
