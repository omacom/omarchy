# Finestres i espais de treball

Omarchy és un escriptori en mosaic: les finestres s'organitzen soles per omplir la pantalla en lloc de superposar-se, i et mous entre elles, i entre espais de treball (escriptoris virtuals), des del teclat. Tot a Omarchy passa via el teclat. _TOT!_

La manera més ràpida d'aprendre'n és deixar que l'Omi t'ho ensenyi: tria _Aprèn > Visita guiada amb l'Omi_ al menú d'Omarchy, o fes clic a la notificació que reps en una instal·lació nova. Ella obre unes quantes aplicacions, les mou d'una banda a l'altra i després fa que provis tu mateix les tecles d'accés ràpid. Triga un parell de minuts, t'activa el so si està silenciat i s'atura amb `Super + D`.

Quan el sistema s'inicia per primera vegada, reps un espai de treball buit amb la barra superior i el dock, i pots fer clic a una aplicació del dock o al logotip d'Omarchy de la barra superior. Però la manera ràpida és prémer `Super + Space` per mostrar el menú d'Omarchy, i des d'aquí pots fer pràcticament de tot.

![Un espai de treball buit amb la barra superior a dalt i el dock d'aplicacions fixades a baix](images/navigation-dock.webp)

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'operar el sistema la major part del temps. Pots anar més ràpid que això! Totes les aplicacions més importants estan vinculades directament a tecles d'accés ràpid individuals. Inicies el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Prova de fer una cosa després de l'altra i veuràs la màgia del mosaic de Hyprland en acció:

![Un navegador i un terminal en mosaic un al costat de l'altre](images/navigation-browser-terminal.webp)

A continuació pots prémer `Super + J` per apilar-les una sobre l'altra en lloc de posar-les una al costat de l'altra:

![El navegador apilat sobre el terminal](images/navigation-stacked.webp)

Prem `Super + J` una altra vegada per tornar-les a les posicions una al costat de l'altra. A continuació prova `Super + Shift + Arrow Right` mentre ets al navegador per intercanviar les finestres.

Ara prova `Super + Shift + T` per iniciar l'Activity Monitor. Apareixerà com una finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la, posar-la en mosaic i tancar-la. Totes les finestres flotants en tenen una, siguin on siguin. Pots posar-la en mosaic amb el seu botó de mosaic o amb `Super + T` (i prem-ho una altra vegada per fer que torni a ser flotant, perquè una finestra en mosaic no té barra de títol). Ara prem `Super + Shift + F` per obrir el gestor de fitxers. Tindràs una disposició ben ordenada de quatre finestres:

![Quatre finestres en mosaic: navegador, terminal, monitor d'activitat i gestor de fitxers](images/navigation-fourway-tiling.webp)

### Moure's per l'escriptori

Aquestes són les tecles d'accés ràpid que faràs servir tot el dia. La llista completa és a [tecles d'accés ràpid](10-hotkeys.md), i `Super + K` la mostra a la pantalla.

| Tecla d'accés ràpid | Funció |
| --- | --- |
| `Super + Arrow` | Mou el focus a la finestra en aquella direcció. El cursor es mou al centre d'aquesta finestra, i a la vora d'una pantalla, el focus continua cap al monitor d'aquell costat |
| `Super + Shift + Arrow` | Intercanvia la finestra amb la que hi ha en aquella direcció |
| `Super + 2` | Ves al segon espai de treball |
| `Super + Shift + 2` | Mou la finestra amb el focus al segon espai de treball (`Super + Shift + 1` la torna) |
| `Super + Shift + Alt + 2` | Mou la finestra amb el focus al segon espai de treball sense canviar a aquest espai |
| `Super + W` or `Super + Q` | Tanca la finestra |
| `Ctrl + Alt + Delete` | Tanca totes les finestres |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Amplada completa, mantenint la barra superior |
| `Super + Ctrl + F` | Pantalla completa dins de la finestra (ideal per a YouTube!) |

Si mantens premuda `Super` i fas servir el ratolí per fer clic a una finestra, podràs reorganitzar on se situa. Si mantens premuda `Super` i fas servir el botó dret del ratolí, pots redimensionar la finestra lliurement.

### Més d'un monitor

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant.

- `Super + 2` va al segon espai de treball del monitor on et trobes.
- `Super + Tab` recorre els espais de treball del monitor on et trobes.
- `Super + Shift + Ctrl + Arrows` mou la finestra on et trobes al monitor en aquella direcció, a l'espai de treball que està mostrant.
- `Super + Shift + Alt + Arrows` mou l'espai de treball on et trobes al monitor en aquella direcció, on agafa el mateix número si està lliure.

Un monitor conserva els seus espais de treball quan el desconnectes: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen als seus números antics quan el monitor torna.

### Disposició dwindle enfront de disposició amb desplaçament

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obres en un sol espai de treball visibles en tot moment, encara que les hagi d'encongir.

![La disposició dwindle amb tres finestres que comparteixen un espai de treball](images/navigation-dwindle-layout.webp)

Però també pots triar convertir un espai de treball en la disposició amb desplaçament, on les finestres s'alineen una al costat de l'altra, més enllà de la vora visible de la pantalla. O pots fer-la flotant, on les finestres se superposen lliurement i les col·loques tu mateix.

![La disposició amb desplaçament amb dues finestres d'alçada completa i un avís que la disposició de l'espai de treball està definida com a amb desplaçament](images/navigation-scrolling-layout.webp)

Prémer `Super + L` fa que un sol espai de treball sigui flotant, prémer-ho una altra vegada el fa amb desplaçament, i una tercera pulsació el torna a dwindle. `Super + Alt + L` les recorre en l'altre sentit.

La barra superior marca l'espai de treball on et trobes amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant i un cercle per a amb desplaçament. Fer clic a aquella marca també recorre les disposicions, i també ho fa la tecla de pantalla dels portàtils que en tenen una.

La tria és per espai de treball, i es manté. Així pots mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 en amb desplaçament per programar, i tornaran així després d'un reinici.

Una finestra que flota de totes maneres (una que has extret amb `Super + T`, o una aplicació que sempre s'obre flotant) continua flotant quan l'espai de treball torna al mosaic.

### La disposició per defecte

Els espais de treball nous, i qualsevol al qual no hagis donat una disposició pròpia amb `Super + L`, fan servir la disposició per defecte. Tria-la a _Aparença > Disposició de l'espai de treball_: Mosaic, Flotant o Amb desplaçament. `omarchy hyprland workspace layout default scrolling` la defineix des d'un terminal.

Canviar la disposició per defecte restableix a aquesta disposició tots els espais de treball sense finestres, mentre que un que té finestres manté la disposició que té. Una finestra minimitzada al dock encara compta com una finestra a l'espai de treball que va deixar.

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les mous i en canvies la mida tu mateix. Cada finestra rep una barra de títol amb els colors del teu tema, amb botons per minimitzar, maximitzar, posar en mosaic i tancar.

![Un espai de treball flotant amb finestres superposades, cadascuna amb una barra de títol i botons per minimitzar, maximitzar, posar en mosaic i tancar](images/navigation-floating-workspace.webp)

- Fes clic a una finestra per portar-la al davant.
- Redimensiona-la des de qualsevol vora o cantonada.
- Fes doble clic a una barra de títol per maximitzar la finestra mantenint la barra superior a la vista, i una altra vegada per recuperar-ne la mida antiga.
- `Super + M` també minimitza la finestra amb el focus. Una finestra minimitzada espera al dock; fes clic a la seva aplicació per recuperar-la.

Chrome i altres navegadors basats en Chromium reben la mateixa barra de títol, perquè Omarchy els configura per fer servir la barra de títol del sistema. Un navegador que hagis tornat al seu propi marc se salta la barra de títol i fa servir la seva pròpia capçalera en lloc d'això; `Super + Alt + F` el maximitza, i `Super + M` el minimitza.

### El dock

Cada espai de treball té un dock, amb les teves aplicacions fixades, tot el que s'està executant i un botó d'aplicacions que obre una graella de totes les aplicacions. `Super + Alt + Space` i _Aplicacions_ al menú d'Omarchy també obren aquella graella. El dock es manté visible mentre un espai de treball és buit, i un cop l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot.

![El dock mostrat sobre dues finestres en mosaic, el gestor de fitxers i Neovim](images/navigation-dock-windows.webp)

![La graella d'aplicacions amb un camp de cerca i una icona per a cada aplicació instal·lada](images/navigation-apps-grid.webp)

| Fes això | Per a |
| --- | --- |
| Fes clic a una aplicació | Obre-la, o porta la seva finestra al davant. Fes clic una altra vegada per recórrer les seves finestres |
| Fes clic amb el botó del mig a una aplicació | Obre una finestra nova |
| Fes clic amb el botó dret a una aplicació | Mantén-la al dock, treu-la'n o surt-ne |
| Arrossega una icona al llarg del dock | Mou-la. Arrossegar una aplicació en execució entre les altres la manté allà |
| Arrossega el botó d'aplicacions cap a una altra vora de la pantalla | Mou el dock allà |
| Fes clic amb el botó dret al botó d'aplicacions | Defineix _Posició_, _Disposició_, _Visibilitat_ i _Fons_ |
| Fes clic amb el botó dret a una aplicació de la graella, o prem `Delete` | Desinstal·la-la |

Unes quantes aplicacions responen a un clic de manera diferent. Files només recupera una finestra de l'espai de treball on et trobes i, en cas contrari, n'obre una de nova. Terminal i Agent sempre inicien una altra finestra, tot i que una finestra minimitzada torna primer. Les aplicacions que mantens al dock apareixen atenuades mentre no s'estan executant.

El menú del botó d'aplicacions, _Aparença_ al menú d'Omarchy i les ordres en un terminal canvien tots els mateixos paràmetres:

| Paràmetre | Què fa | Al menú d'Omarchy | Des d'un terminal |
| --- | --- | --- | --- |
| _Posició_ | Tria la vora de la pantalla on se situa el dock | _Aparença > Dock > Posició_ | `omarchy dock position left` |
| _Disposició_ | Defineix [la disposició per defecte](#the-default-layout) | _Aparença > Disposició de l'espai de treball_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilitat_ | Manté el dock sempre visible, fa que la primera aplicació l'amagui o el manté sempre amagat | _Aparença > Dock > Visibilitat_ | `omarchy dock visibility always` |
| _Fons_ | Manté les icones _Glassy_ o _Clear_ sempre | _Aparença > Dock > Fons_ | `omarchy dock background glassy` |

Llevat que defineixis un fons, les icones queden soles sobre un espai de treball buit, i sobre una prestatgeria vidriosa que difumina el que hi ha darrere un cop l'espai de treball té una finestra.

Per desactivar el dock, fes servir _Aparença > Dock > Visibilitat > Desactiva_ o `omarchy dock visibility off`. Aleshores només apareix mentre una finestra està minimitzada, perquè puguis recuperar aquella finestra, llevat que la barra tingui una [llista de finestres o barra de menús](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Icones d'escriptori

L'escriptori ve buit tal com ve. _Aparença > Icones d'escriptori_ col·loca icones al costat esquerre o dret d'aquest, per a l'ordinador, la carpeta d'inici, els documents, el disc, la xarxa, el navegador, el terminal, la configuració i la paperera. Fes doble clic a una per obrir-la.

Per tenir-ne només algunes, anomena les que vols, en ordre:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar finestres

Un grup són diverses finestres que comparteixen una sola cel·la del mosaic, com pestanyes. Agrupes finestres amb `Super + G`. Un cop ets en un grup, cada finestra que iniciïs mentre aquell grup estigui actiu pertanyerà al grup. Pots moure't entre aquestes finestres agrupades amb `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades en ordre.

Pots moure una finestra fora de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup prement `Super + G` una altra vegada. Finalment, pots moure finestres de fora del grup cap a dins amb `Super + Alt + Arrows`.

### Extreure finestres

Pots extreure una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com una finestra flotant que et segueix a qualsevol espai de treball on vagis. Ideal per a reproductors de vídeo i similars.

![El monitor d'activitat extret i flotant sobre dues finestres en mosaic](images/navigation-popped-window.webp)

### Espai de treball scratchpad

Hi ha un espai de treball scratchpad especial de mida completa que se superposa a qualsevol espai de treball on et trobis en aquell moment. Accedeixes al que hi ha amb `Super + S`, i hi col·loques finestres amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què vols interactuar ràpidament sense sortir de l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre qualsevol espai de treball on et trobis en aquell moment. Activa-la i desactiva-la amb `Super + the key above Tab` (accent greu en les distribucions dels EUA), i col·loca-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia un terminal. Si prefereixes tenir-hi el teu [agent](32-ai.md) per defecte, tria'l a _Configuració > Teclat > Qconsole_. Les màquines instal·lades abans que existís aquest paràmetre es mantenen amb l'agent fins que el canviïs.

Mentre la consola conté una sola finestra, cau com un panell centrat en lloc d'ocupar tota la pantalla. Posa-hi una segona aplicació i tornarà a l'amplada completa, perquè les dues tinguin espai per estar una al costat de l'altra.

Per moure una finestra fora tant del scratchpad com de la consola, envia-la directament a un altre espai de treball amb alguna cosa com `Super + Shift + 1`.

### Cal acostumar-s'hi una mica!

Triga una mica acostumar-se a navegar per l'escriptori així, però un cop ho facis, et costarà tornar a una experiència d'escriptori tradicional controlada amb el ratolí!
