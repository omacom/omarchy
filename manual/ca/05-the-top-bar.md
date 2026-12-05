# La barra superior

La franja de la part superior de la pantalla és la barra d'Omarchy. No és una barra d'estat afegida a posteriori, sinó part del shell d'Omarchy, l'únic procés de Quickshell de llarga execució que també dibuixa el menú, les notificacions, les finestres emergents OSD i la pantalla de bloqueig. Per això s'adapta perfectament al tema de tota la resta i per això un panell s'obre a l'instant en lloc de llançar una aplicació nova.

També és l'única peça de l'escriptori que és sempre a la pantalla, així que val la pena saber què fan tots aquells petits glifs.

## Què hi ha per defecte

La barra té tres seccions. A l'esquerra hi ha el logotip d'Omarchy (el llançador del menú) i els indicadors d'espais de treball. Al centre tens els indicadors d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy. A la dreta: la safata del sistema, la disposició del teclat (quan hi ha més d'una disposició o mètode d'entrada configurat), els agents, Bluetooth, l'àudio, la xarxa, la pantalla i l'energia.

Alguns d'aquests només apareixen quan tenen alguna cosa a dir. La disposició del teclat només apareix si has configurat més d'una disposició o mètode d'entrada. La insígnia d'actualització només apareix quan hi ha una actualització d'Omarchy esperant. Dos ginys més són a la dreta i només apareixen quan correspon: un giny de càmera mentre la càmera web està en ús, amb gamma, contrast i saturació per a la seva imatge, i un giny Shure MV7+ mentre aquell micròfon està connectat.

## Fer clic arreu

Gairebé tots els ginys fan alguna cosa amb el clic esquerre, dret i central, i diversos responen al desplaçament. Aquesta és la part que la gent passa per alt: els botons dret i central són on s'amaga bona part del que és bo.

| Giny | Esquerre | Dret | Central / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Centra aquell espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Canvia el format de l'etiqueta | Central: selector de fus horari |
| Rellotge mundial | Panell del rellotge mundial | Actualitza | Central: actualitza |
| Temps | Finestra emergent de la previsió | Temps complet com a notificació | Central: actualitza |
| Àudio | Panell d'àudio | Silencia | Central: panell · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Central: panell d'àudio · desplaçament: volum d'entrada |
| Xarxa | Panell de xarxa | — | — |
| Bluetooth | Panell de Bluetooth | Activa/desactiva la ràdio | — |
| Pantalla | Panell de pantalla | — | Desplaçament: brillantor |
| Energia | Panell d'energia | Mostra/amaga el percentatge de bateria | — |
| Multimèdia | Reprodueix/pausa | Finestra emergent de la portada | Central: següent · desplaçament: anterior/següent |
| Agents | Panell d'agents | Llança el teu agent | Central: actualitza l'ús |
| Safata | Passa el cursor per sobre per mostrar el calaix | Fes clic dret al galó per gestionar-lo | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la teva barra de sèrie. El giny multimèdia (MPRIS en reproducció, amb una pista i un artista que es desplacen) i el giny de micròfon estan integrats però desactivats per defecte: afegeix-los si els vols, com es descriu més avall.

## Els panells

Fer clic en una icona de la barra obre un panell, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb teclat, en lloc d'un consell emergent. Cadascun també té una drecera de teclat, així que mai no has d'apuntar a un glif de 16 píxels:

| Drecera de teclat | Panell |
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

Els panells no són lectures de dades. Són on realment fas la cosa:

- **Audio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així que pots abaixar aquella única pestanya del navegador sense tocar tota la resta.
- **Network** cerca Wi-Fi, mostra la intensitat del senyal, es connecta i et permet triar un proveïdor de DNS.
- **Bluetooth** llista els teus dispositius amb la connexió/desconnexió i els nivells de bateria.
- **Power** mostra la càrrega, la mida i la salut de la bateria, fa un gràfic de les últimes 24 hores de nivell de bateria i temps connectat a l'alimentació (passa el cursor per sobre d'una hora per veure què va fer servir) juntament amb el temps amb la pantalla encesa, mostra quanta bateria va fer servir l'última suspensió, limita la càrrega per estalviar bateria (amb una càrrega única fins al 100 % per quan viatges) i canvia els perfils d'energia (recorda una tria separada per a bateria i AC).
- **Display** mostra una pantalla cada vegada, amb la seva brillantor, mida del text, escala, resolució i freqüència d'actualització. Amb més d'una pantalla, un mapa a sota les mostra totes amb les seves mides relatives: arrossega'n una al costat d'una altra per ordenar-les, fes clic dret en una per girar-la o canvia tota la configuració entre Extend i Mirror. Consulta [pantalles](33-monitors.md) per conèixer la història a fons.
- **Clock** obre una quadrícula mensual amb números de setmana ISO i canvi de mes.
- **World clock** manté una fila per ciutat, amb el seu temps i com li va el dia. La cerca troba pobles a més de fusos horaris, així que Fort Lauderdale és Fort Lauderdale i no New York. Si la línia de la part superior anomena la ciutat equivocada, fes-hi clic i digues on ets; tria algun lloc d'un altre fus horari i el rellotge del sistema també s'hi trasllada, cosa que és pràctica quan viatges. Passa el cursor per sobre d'una ciutat i fes clic al botó de la persona per dir qui hi viu: noms normals, o identificadors de GitHub amb `@` per portar també les seves cares.

Tots els panells accepten el teclat a més del ratolí: les fletxes mouen, Return activa, Tab passa al panell veí i Escape tanca.

`Super + Ctrl + 1-9` compta els panells d'esquerra a dreta a la secció dreta, saltant-se la safata perquè no té un panell propi. Així que el número coincideix amb la icona que apuntaries.

### Tailscale i Dropbox

Dos ginys més apareixen a la barra només quan instal·les el servei corresponent des de **Instal·la → Servei**, i val la pena conèixer tots dos perquè fan més que informar de l'estat.

El panell de **Tailscale** connecta i desconnecta la tailnet, canvia entre comptes i tria un node de sortida (tant les teves pròpies màquines com les regions de Mullvad apareixen en aquella llista). També explora les teves màquines, i amb una de seleccionada, `s` hi envia fitxers a través de Taildrop, que és la manera més ràpida de moure un fitxer al teu telèfon o a un altre portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament a cada fila de màquina, si prefereixes fer clic. El mateix des del terminal és `omarchy tailscale send <machine> [file...]`.

El panell de **Dropbox** gestiona l'inici de sessió, mostra quant d'emmagatzematge has fet servir i llista els fitxers sincronitzats recentment.

Eliminar qualsevol dels dos serveis torna a treure el seu giny de la barra.

## Indicadors

El petit grup del centre és el giny d'indicadors. Són glifs d'estat per als modes que has activat: no molestar, llum nocturna, un [recordatori](09-reminders.md) en cua, una gravació de pantalla activa i mantenir despert, a més d'avisos vermells mentre sudo sense contrasenya o l'[inici de sessió sense contrasenya](48-security.md#passwordless-login) està activat. S'il·luminen quan el mode està actiu i, en cas contrari, no molesten: passa el cursor just al seu costat, on serien els inactius, per fer una ullada a aquells. Fer clic en un indicador activa o desactiva aquell mode. Un altre és només d'estat: una sessió remota s'il·lumina en vermell mentre algú està connectat a aquesta màquina a través de gliff.

Si prefereixes que siguin sempre visibles, defineix `alwaysShow` com a `true` al giny. I si només t'interessen alguns d'ells, llista els que vols a `items`: `["Dnd", "Reminder", "NightLight"]`. Pots tenir més d'un giny d'indicadors, així que seccions diferents poden mostrar subconjunts diferents.

## Reorganitzar la barra

La barra es configura sola. No has d'obrir un fitxer de configuració per moure coses.

Agafa un tros buit de la barra al voltant del centre i arrossega'l cap a un altre extrem de la pantalla, i la barra s'hi traslladarà: esquerra, dreta, a dalt o a baix funcionen, i tots els ginys s'adapten (les barres verticals recorren a formes compactes només amb icones). Fer clic i mantenir inicia el mateix arrossegament. Fes doble clic esquerre en aquell mateix espai buit per recórrer el fons de la barra de transparent a vidriós i a opac. I arrossega qualsevol giny per reordenar-lo o llançar-lo a una altra secció; els altres ginys s'aparten per fer espai on aterrarà.

El mig de la barra és una caixa: tot el que hi ha queda centrat com un sol grup, i els ginys de cada costat pengen dels seus extrems. Mentre arrossegues un giny, la caixa es mostra com un contorn, o com una línia a través de la barra quan està buida, i pots deixar-lo anar dins seu o al seu costat. Quan una deixada aterraria dins la caixa, la caixa creix per acollir el giny.

Un giny que vols tenir a prop però no sempre a la vista pot anar al calaix de la safata: arrossega'l sobre la safata i el calaix s'obrirà per acollir-lo. Hi queda després de les icones de les aplicacions, apareix sempre que ho fa el calaix i manté el seu calaix obert mentre el seu panell està obert. Arrossega'l de nou a la barra per tornar-lo a posar.

Si prefereixes triar des d'un menú, **Aparença → Barra de menú** té la posició, i **Fons de la barra** tria com es dibuixa la barra: **Barra opaca**, **Barra vidriosa** (transparent, amb el que hi ha darrere difuminat) o **Barra transparent**.

Les mateixes coses tenen ordres, que és el que vols per a una configuració de [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per afegir o eliminar un giny del tot, fes servir les ordres de connectors. `omarchy plugin list` imprimeix tots els ginys que el shell coneix amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Amagar la barra

`Super + Shift + Space` desactiva la barra i la torna a activar sense matar el shell: els panells i les dreceres de teclat continuen funcionant, simplement recuperes els píxels. També és al menú, a **Aparença → Barra de menú → Amaga la barra**.

## El fitxer de configuració

Tot això es desa a `~/.config/omarchy/shell.json`, sota la clau `bar`. Aquí en tens una versió retallada:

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

Cada giny és una entrada en una de les cinc matrius de disposició, i els seus paràmetres són en línia en aquella entrada: no hi ha cap fitxer de paràmetres separat ni cap subobjecte `config`. El `format`, el `formatAlt` (al qual el clic dret recorre) i el `verticalFormat` del rellotge viuen tots allà mateix a `{ "id": "omarchy.clock" }`.

`center` és la caixa del mig de la barra: tot el que hi ha està centrat a la pantalla com un sol grup. `centerBegin` i `centerEnd` pengen de cada costat de la caixa, que és com el rellotge es manté exactament al centre fins i tot quan el temps i la insígnia d'actualització van i vénen. Posa més d'un giny a `center` i estaran centrats junts; deixa-ho buit i `centerBegin` i `centerEnd` es trobaran al mig de la barra.

Una regla que val la pena interioritzar: **un cop tens el teu propi `shell.json`, és canònic**. Fins que no personalitzes res, el shell llegeix el fitxer per defecte d'Omarchy. En el moment que arrossegues un giny, executes `omarchy bar` o edites el fitxer tu mateix, és teu: no hi ha fusió profunda, així que els ginys nous per defecte de les futures versions d'Omarchy no apareixeran automàticament a la teva barra. `omarchy bar defaults` torna a posar la disposició subministrada sempre que vulguis començar de zero.

El mateix fitxer també conté els teus temps d'inactivitat al nivell superior, fora de la clau `bar`: `idle.screensaver` i `idle.lock`, tots dos en segons des que vas passar a estar inactiu. Així que l'estalvi de pantalla per defecte entra en acció als 150 segons i el bloqueig als 300.
