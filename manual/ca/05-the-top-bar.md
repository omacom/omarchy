# La barra superior

La franja de la part superior de la pantalla és la barra d'Omarchy. No és una barra d'estat enganxada com un afegit, sinó part de l'intèrpret d'Omarchy, l'únic procés Quickshell de llarga durada que també dibuixa el menú, les notificacions, les finestres emergents de l'OSD i la pantalla de bloqueig. Per això el tema hi encaixa perfectament amb tot la resta i un panell s'obre a l'instant en lloc d'engegar una aplicació nova.

També és l'única peça de l'escriptori que sempre és a la pantalla, així que val la pena saber què fan tots aquells petits glifs.

## Què hi ha per defecte

La barra té tres seccions. A l'esquerra hi ha el logotip d'Omarchy (el llançador del menú) i els indicadors d'espais de treball. Al centre hi tens els indicadors d'estat, el rellotge, Elsewhen (un rellotge mundial), el temps i una insígnia d'actualització d'Omarchy. A la dreta: la safata del sistema, la disposició del teclat (quan hi ha més d'una disposició o mètode d'entrada configurat), els agents, el bluetooth, la xarxa, l'àudio, la pantalla i l'energia.

Alguns d'aquests només apareixen quan tenen alguna cosa a dir. La disposició del teclat només apareix si has configurat més d'una disposició o mètode d'entrada. La insígnia d'actualització només apareix quan hi ha una actualització d'Omarchy pendent.

## Fer clic per aquí i per allà

Gairebé tots els components fan alguna cosa amb el clic esquerre, dret i del mig, i diversos responen al desplaçament. Aquesta és la part que la gent es perd: als botons dret i del mig s'hi amaga bona part del millor.

| Component | Esquerre | Dret | Botó del mig / desplaçament |
| --- | --- | --- | --- |
| Menú | Menú d'Omarchy | Terminal nou | — |
| Espais de treball | Centra aquell espai de treball en aquest monitor | — | Desplaçament: espai de treball següent/anterior |
| Rellotge | Finestra emergent del calendari | Canvia el format de l'etiqueta | Botó del mig: selector de fus horari |
| Rellotge mundial | Panell del rellotge mundial | Actualitza | Botó del mig: actualitza |
| Temps | Finestra emergent de la previsió | Temps complet com una notificació | Botó del mig: actualitza |
| Àudio | Panell d'àudio | Silencia | Botó del mig: panell · desplaçament: volum |
| Micròfon | Silencia el micròfon | — | Botó del mig: panell d'àudio · desplaçament: volum d'entrada |
| Xarxa | Panell de xarxa | — | — |
| Bluetooth | Panell de Bluetooth | Activa/desactiva la ràdio | — |
| Pantalla | Panell de pantalla | — | Desplaçament: brillantor |
| Energia | Panell d'energia | Mostra/amaga el percentatge de bateria | — |
| Multimèdia | Reprodueix/pausa | Finestra emergent de la caràtula | Botó del mig: següent · desplaçament: anterior/següent |
| Agents | Panell d'agents | Obre el teu agent | Botó del mig: actualitza l'ús |
| Safata | Passa el cursor per damunt per mostrar el calaix | Clic dret al galó per gestionar-lo | — |
| Actualització d'Omarchy | Executa l'actualització | — | — |

No tot el que hi ha en aquesta taula és a la teva barra de sèrie. El component multimèdia (MPRIS en reproducció, amb una pista i un artista que es desplacen) i el component del micròfon són integrats però estan desactivats per defecte: afegeix-los si els vols, tal com es descriu més avall.

## Els panells

Fer clic a una icona de la barra obre un panell, que és una finestra emergent com cal, amb controls lliscants, llistes i navegació amb el teclat, en lloc d'una descripció emergent. Cadascun també té una drecera, així que mai no has d'apuntar a un glif de 16 píxels:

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
| `Super + Ctrl + 1-9` | Mostra/amaga l'enèsim panell de la secció dreta |

Els panells no són lectures. Hi fas les coses de debò:

- **Àudio** té un control lliscant de volum principal, un selector de dispositiu de sortida i un mesclador per aplicació, així pots abaixar aquella pestanya del navegador sense tocar res més.
- **Xarxa** cerca xarxes Wi-Fi, mostra la intensitat del senyal, s'hi connecta i et deixa triar un proveïdor de DNS.
- **Bluetooth** llista els teus dispositius amb connexió/desconnexió i nivells de bateria.
- **Energia** mostra estadístiques de la bateria, representa gràficament les últimes 24 hores de nivell de bateria i temps connectat a l'alimentació (passa el cursor per damunt d'una hora per veure què va fer servir) juntament amb el teu temps de pantalla encesa, limita la càrrega per cuidar la bateria, canvia de perfil d'energia (recorda una tria diferent per a bateria i per a AC) i imprimeix una mica d'informació del sistema.
- **Pantalla** inclou un control lliscant de brillantor, la mida del text, ajustos predefinits d'escala del monitor i, quan tens més d'una pantalla, controls per monitor. Consulta [pantalles](33-monitors.md) per a la història completa.
- **Rellotge** obre una quadrícula mensual amb nombres de setmana ISO i canvi de mes pas a pas.
- **Rellotge mundial** manté una fila per ciutat, amb el seu temps i com li va el dia. La cerca troba pobles a més de fusos horaris, així Fort Lauderdale és Fort Lauderdale i no New York. Si la línia de la part superior anomena la ciutat equivocada, fes-hi clic i digues on ets; tria un lloc d'un altre fus horari i el rellotge del sistema també s'hi trasllada, cosa ben pràctica quan viatges. Passa el cursor per damunt d'una ciutat i fes clic al botó de la persona per dir qui hi viu: noms normals, o identificadors de GitHub amb `@` per portar-ne també les cares.

Tots els panells accepten el teclat a més del ratolí: les fletxes mouen, Return activa, Tab passa al panell veí i Escape tanca.

`Super + Ctrl + 1-9` compta els panells d'esquerra a dreta a la secció dreta, saltant-se la safata perquè no té panell propi. Així el nombre coincideix amb la icona a què apuntaries.

### Tailscale i Dropbox

Apareixen dos components més a la barra només quan instal·les el servei corresponent des d'**Instal·la → Servei**, i tots dos val la pena conèixer-los perquè fan més que informar de l'estat.

El panell de **Tailscale** connecta i desconnecta la tailnet, canvia entre comptes i tria un node de sortida (les teves màquines pròpies i les regions de Mullvad apareixen les unes i les altres en aquesta llista). També explora les teves màquines, i amb una de seleccionada, `s` li envia fitxers per Taildrop, que és la manera més ràpida de traslladar un fitxer al teu telèfon o a un altre ordinador portàtil. `c` copia la IP de la màquina, `n` el seu nom i `d` el seu nom DNS complet. També hi ha un botó d'enviament a cada fila de màquina, si prefereixes fer clic. La mateixa cosa des del terminal és `omarchy tailscale send <machine> [file...]`.

El panell de **Dropbox** gestiona l'inici de sessió, mostra quant emmagatzematge has fet servir i llista els fitxers sincronitzats recentment.

Treure qualsevol dels dos serveis fa que el seu component surti de la barra.

## Indicadors

El petit grup del centre és el component d'indicadors. Són glifs d'estat per als modes que has activat: no molestis, llum nocturna, un [recordatori](09-reminders.md) en cua, una gravació de pantalla activa i mantenir-se despert, a més d'avisos mentre el sudo sense contrasenya és actiu o algú està connectat a una sessió remota. S'il·luminen quan el mode és actiu i, en cas contrari, es fan a un costat: passa el cursor just al costat d'ells, on estarien els inactius, per fer-hi una ullada. Fer clic a un indicador activa o desactiva aquell mode. N'hi ha un més que és només d'estat: una sessió remota s'encén en vermell mentre algú està connectat a aquesta màquina mitjançant gliff.

Si prefereixes que sempre estiguin visibles, ajusta `alwaysShow` a `true` al component. I si només t'interessen alguns d'ells, llista els que vols a `items`: `["Dnd", "Reminder", "NightLight"]`. Pots tenir més d'un component d'indicadors, així diferents seccions poden mostrar subconjunts diferents.

## Reordenar la barra

La barra es configura sola. No has d'obrir un fitxer de configuració per moure coses.

Agafa un tros buit de la barra al voltant del centre i arrossega'l cap a una altra vora de la pantalla, i la barra s'hi trasllada: esquerra, dreta, superior o inferior funcionen totes, i cada component s'hi adapta (les barres verticals recorren a formes compactes només d'icones). Un clic amb retenció inicia el mateix arrossegament. Fes doble clic esquerre en aquell mateix espai buit per fer cíclic el fons de la barra de transparent a vidriós a opac. I arrossega qualsevol component per reordenar-lo o llançar-lo a una altra secció; els altres components s'aparten per fer espai on aterrarà.

El centre de la barra és una caixa: tot el que hi ha dins queda centrat com un sol grup, i els components d'un costat i de l'altre pengen de les seves vores. Mentre arrossegues un component, la caixa es mostra com un contorn, o com una línia que travessa la barra quan és buida, i pots deixar-lo anar dins seu o al costat. Quan deixar-lo anar faria que caigués dins la caixa, la caixa creix per acollir el component.

Un component que vols tenir a prop però no sempre a la vista pot anar al calaix de la safata: arrossega'l damunt la safata i el calaix s'obrirà per acollir-lo. Es queda allà després de les icones de les aplicacions, apareix sempre que el calaix ho fa i manté el calaix obert mentre el seu panell és actiu. Arrossega'l cap enfora, cap a la barra, per tornar-lo a posar.

Si prefereixes triar d'un menú, **Aparença → Barra de menú** té la posició, i **Fons de la barra** tria com es dibuixa la barra: **Barra opaca**, **Barra vidriosa** (transparent, amb el que hi ha darrere difuminat) o **Barra transparent**.

Aquestes mateixes coses tenen ordres, que és el que vols per a una configuració de [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per afegir o treure un component del tot, fes servir les ordres de complements. `omarchy plugin list` imprimeix tots els components que coneix l'intèrpret amb el seu id, i després:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Amagar la barra

`Super + Shift + Space` apaga la barra i la torna a encendre sense matar l'intèrpret: els panells i les dreceres continuen funcionant, només recuperes els píxels. També és al menú, a **Aparença → Barra de menú → Amaga la barra**.

## El fitxer de configuració

Tot es desa a `~/.config/omarchy/shell.json`, sota la clau `bar`. N'aquí una versió retallada:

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

Cada component és una entrada en un dels cinc arranjaments de distribució, i els seus ajustos hi són en línia en aquella entrada: no hi ha cap fitxer d'ajustos a part i cap subobjecte `config`. El `format` del rellotge, `formatAlt` (a què passa cíclicament el clic dret) i `verticalFormat` viuen tots allà mateix, a `{ "id": "omarchy.clock" }`.

`center` és la caixa del centre de la barra: tot el que hi ha dins està centrat a la pantalla com un sol grup. `centerBegin` i `centerEnd` pengen de tots dos costats de la caixa, que és com el rellotge es manté exactament centrat fins i tot mentre el temps i la insígnia d'actualització van i vénen. Posa més d'un component a `center` i estaran centrats junts; deixa-ho buit i `centerBegin` i `centerEnd` es trobaran al centre de la barra.

Una regla que val la pena interioritzar: **una vegada que tens el teu propi `shell.json`, és canònic**. Fins que no personalitzes res, l'intèrpret llegeix el fitxer per defecte d'Omarchy. En el moment que arrossegues un component, executes `omarchy bar` o edites el fitxer tu mateix, és teu: no hi ha fusió profunda, així que els components nous per defecte de les versions futures d'Omarchy no apareixeran automàticament a la teva barra. `omarchy bar defaults` torna a posar la distribució subministrada sempre que vulguis partir de zero.

El mateix fitxer també desa els teus temps d'inactivitat al nivell superior, fora de la clau `bar`: `idle.screensaver` i `idle.lock`, tots dos en segons des que vas quedar inactiu. Així, l'estalvi de pantalla per defecte entra en acció als 150 segons i el bloqueig als 300.
