# Finestres i espais de treball

Omarchy és un escriptori en mosaic: les finestres s'organitzen per omplir la pantalla en comptes de superposar-se, i et mous entre elles, i entre espais de treball (escriptoris virtuals), des del teclat. Tot a Omarchy passa via el teclat. _TOT!_

Quan el sistema s'inicia per primera vegada, obtens un espai de treball buit amb la barra superior i el dock, i pots fer clic a una aplicació al dock o al logotip d'Omarchy a la barra superior. Però la manera ràpida és prémer `Super + Space` per mostrar el menú d'Omarchy, i des d'aquí pots fer pràcticament de tot.

![Un espai de treball buit amb la barra superior a dalt i el dock d'aplicacions fixades a baix](images/navigation-dock.webp)

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'operar el sistema la major part del temps. Pots anar més ràpid que això! Totes les aplicacions més importants estan assignades directament a tecles d'accés ràpid individuals. Inicies el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Prova de fer una cosa després de l'altra, i veuràs la màgia del mosaic de Hyprland en acció:

![Un navegador i un terminal en mosaic un al costat de l'altre](images/navigation-browser-terminal.webp)

Aleshores pots prémer `Super + J` per apilar-les una sobre l'altra en comptes d'una al costat de l'altra:

![El navegador apilat sobre el terminal](images/navigation-stacked.webp)

Prem `Super + J` de nou per tornar-les a les seves posicions una al costat de l'altra. Després prova `Super + Shift + Arrow Right` mentre ets al navegador per intercanviar les finestres.

Ara prova `Super + Shift + T` per iniciar Activity Monitor. Això apareixerà com a finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la, posar-la en mosaic i tancar-la. Totes les finestres flotants en tenen una, sigui on sigui. Pots posar-la en mosaic fent servir el seu botó de mosaic o `Super + T` (i prem això de nou per tornar-la flotant, perquè una finestra en mosaic no té barra de títol). Ara prem `Super + Shift + F` per obrir el gestor de fitxers. Tindràs una configuració ben ordenada de quatre vies:

![Quatre finestres en mosaic: navegador, terminal, monitor d'activitat i gestor de fitxers](images/navigation-fourway-tiling.webp)

### Desplaçar-se

Aquestes són les tecles d'accés ràpid que faràs servir tot el dia. La llista completa és a [tecles d'accés ràpid](10-hotkeys.md), i `Super + K` la mostra a la pantalla.

| Tecla d'accés ràpid | Funció |
| --- | --- |
| `Super + Arrow` | Mou el focus a la finestra en aquella direcció. El cursor es mou al centre d'aquesta, i a la vora d'una pantalla, el focus continua cap al monitor d'aquell costat |
| `Super + Shift + Arrow` | Intercanvia la finestra amb la d'aquella direcció |
| `Super + 2` | Ves al segon espai de treball |
| `Super + Shift + 2` | Mou la finestra enfocada al segon espai de treball (`Super + Shift + 1` la torna a moure) |
| `Super + Shift + Alt + 2` | Mou la finestra enfocada al segon espai de treball sense canviar-hi |
| `Super + W` o `Super + Q` | Tanca la finestra |
| `Ctrl + Alt + Delete` | Tanca totes les finestres |
| `Super + F` | Pantalla completa |
| `Super + Alt + F` | Amplada completa, mantenint la barra superior |
| `Super + Ctrl + F` | Pantalla completa dins de la finestra (va bé per a YouTube!) |

Si mantens premuda `Super` i fas servir el ratolí per fer clic a una finestra, podràs reorganitzar on se situa. Si mantens `Super` i fas servir el botó dret del ratolí, pots redimensionar la finestra lliurement.

### Més d'un monitor

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant.

- `Super + 2` va al segon espai de treball del monitor on ets.
- `Super + Tab` recorre en cicle els espais de treball del monitor on ets.
- `Super + Shift + Ctrl + Arrows` mou la finestra on ets al monitor en aquella direcció, a l'espai de treball que està mostrant.
- `Super + Shift + Alt + Arrows` mou l'espai de treball on ets al monitor en aquella direcció, on agafa el mateix número si està lliure.

Un monitor conserva els seus espais de treball quan el desconnectes: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen als seus números antics quan el monitor torna.

### Disposició dwindle vs. de desplaçament

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obres en un únic espai de treball visibles en tot moment, encara que hagi d'encongir-les.

![La disposició dwindle amb tres finestres que comparteixen un espai de treball](images/navigation-dwindle-layout.webp)

Però també pots triar convertir un espai de treball en la disposició de desplaçament, on les finestres s'alineen una al costat de l'altra, més enllà de la vora visible de la pantalla. O pots fer-la flotant, on les finestres se superposen lliurement i les col·loques tu mateix.

![La disposició de desplaçament amb dues finestres d'alçada completa i un avís que la disposició de l'espai de treball està establerta com a desplaçament](images/navigation-scrolling-layout.webp)

Prémer `Super + L` fa flotant un únic espai de treball, prémer-ho de nou el fa de desplaçament, i una tercera pressió el torna a dwindle. `Super + Alt + L` els recorre en l'altre sentit.

La barra superior marca l'espai de treball on ets amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant, i un cercle per a desplaçament. Fer clic a aquella marca també recorre en cicle la disposició, i també ho fa la tecla de pantalla als ordinadors portàtils que en tenen una.

L'elecció és per espai de treball, i es manté. Així pots mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 en desplaçament per al codi, i tornaran així després d'un reinici.

Una finestra que flota igualment (una que has tret amb `Super + T`, o una aplicació que sempre s'obre flotant) continua flotant quan l'espai de treball torna a mosaic.

### La disposició per defecte

Els espais de treball nous, i qualsevol al qual no hagis donat una disposició pròpia amb `Super + L`, fan servir la disposició per defecte. Tria-la a _Aparença > Disposició de l'espai de treball_: Mosaic, Flotant, o Desplaçament. `omarchy hyprland workspace layout default scrolling` l'estableix des d'un terminal.

Canviar la disposició per defecte restableix a aquesta tots els espais de treball sense finestres, mentre que un que té finestres manté la disposició que té. Una finestra minimitzada al dock encara compta com a finestra a l'espai de treball que ha deixat.

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les mous i en canvies la mida tu mateix. Cada finestra obté una barra de títol amb els colors del teu tema, amb botons per minimitzar, maximitzar, posar en mosaic i tancar.

![Un espai de treball flotant amb finestres superposades, cadascuna amb una barra de títol i botons per minimitzar, maximitzar, posar en mosaic i tancar](images/navigation-floating-workspace.webp)

- Fes clic a una finestra per portar-la al davant.
- Redimensiona-la des de qualsevol vora o cantonada.
- Fes doble clic a una barra de títol per maximitzar la finestra mantenint la barra superior a la vista, i de nou per recuperar-ne la mida antiga.
- `Super + M` també minimitza la finestra enfocada. Una finestra minimitzada espera al dock; fes clic a la seva aplicació per recuperar-la.

Chrome i altres navegadors basats en Chromium obtenen la mateixa barra de títol, perquè Omarchy els configura perquè facin servir la barra de títol del sistema. Un navegador que hagis tornat a canviar al seu propi marc omet la barra de títol i fa servir la seva pròpia capçalera en canvi; `Super + Alt + F` el maximitza, i `Super + M` el minimitza.

### El dock

Cada espai de treball té un dock, amb les teves aplicacions fixades, tot allò que s'està executant, i un botó d'aplicacions que obre una quadrícula de totes les aplicacions. `Super + Alt + Space` i _Aplicacions_ al menú d'Omarchy també obren aquella quadrícula. El dock es manté fora mentre un espai de treball és buit, i una vegada que l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot.

![El dock mostrat sobre dues finestres en mosaic, el gestor de fitxers i Neovim](images/navigation-dock-windows.webp)

![La quadrícula d'aplicacions amb un camp de cerca i una icona per a cada aplicació instal·lada](images/navigation-apps-grid.webp)

| Fes això | Per a |
| --- | --- |
| Fes clic a una aplicació | Obre-la, o porta la seva finestra al davant. Fes clic de nou per recórrer en cicle les seves finestres |
| Fes clic central a una aplicació | Obre una finestra nova |
| Fes clic dret a una aplicació | Mantén-la al dock, treu-la'n, o tanca-la |
| Arrossega una icona al llarg del dock | Mou-la. Arrossegar una aplicació en execució entre les altres la manté allí |
| Arrossega el botó d'aplicacions cap a una altra vora de la pantalla | Mou el dock allí |
| Fes clic dret al botó d'aplicacions | Estableix _Posició_, _Disposició_, _Visibilitat_ i _Fons_ |
| Fes clic dret a una aplicació a la quadrícula, o prem `Delete` | Desinstal·la-la |

Unes quantes aplicacions responen a un clic de manera diferent. Files només recupera una finestra de l'espai de treball on ets i altrament n'obre una de nova. Terminal i Agent sempre inicien una altra finestra, encara que una finestra minimitzada torna primer. Les aplicacions que mantens al dock estan esvaïdes mentre no s'estan executant.

El menú del botó d'aplicacions, _Aparença_ al menú d'Omarchy, i les ordres en un terminal canvien tots la mateixa configuració:

| Configuració | Què fa | Al menú d'Omarchy | Des d'un terminal |
| --- | --- | --- | --- |
| _Posició_ | Tria la vora de la pantalla on se situa el dock | _Aparença > Dock > Posició_ | `omarchy dock position left` |
| _Disposició_ | Estableix [la disposició per defecte](#the-default-layout) | _Aparença > Disposició de l'espai de treball_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilitat_ | Manté el dock sempre activat, fa que la primera aplicació l'amagui, o el manté sempre amagat | _Aparença > Dock > Visibilitat_ | `omarchy dock visibility always` |
| _Fons_ | Manté les icones _Glassy_ o _Clear_ sempre | _Aparença > Dock > Fons_ | `omarchy dock background glassy` |

Llevat que estableixis un fons, les icones estan soles, sense res, en un espai de treball buit, i sobre un prestatge vidriós que difumina tot el que hi ha darrere un cop l'espai de treball té una finestra.

Per apagar el dock, fes servir _Aparença > Dock > Visibilitat > Desactiva_ o `omarchy dock visibility off`.

### Icones d'escriptori

L'escriptori està buit tal com ve. _Aparença > Icones d'escriptori_ col·loca icones al costat esquerre o dret d'aquest, per a l'ordinador, la carpeta personal, els documents, el disc, la xarxa, el navegador, el terminal, la configuració i la paperera. Fes doble clic a una per obrir-la.

Per tenir-ne només algunes, anomena les que vols, en ordre:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar finestres

Un grup són diverses finestres que comparteixen una cel·la del mosaic, com pestanyes. Agrupes les finestres fent servir `Super + G`. Una vegada que ets en un grup, cada finestra que iniciïs mentre això estigui actiu pertanyerà al grup. Pots moure't entre aquestes finestres agrupades fent servir `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades en ordre.

Pots moure una finestra fora de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup prement `Super + G` de nou. Finalment, pots moure finestres de fora del grup cap a dins amb `Super + Alt + Arrows`.

### Extreure finestres

Pots extreure una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com a finestra flotant que et segueix a qualsevol espai de treball al qual vagis. Ideal per a reproductors de vídeo i similars.

![El monitor d'activitat tret i flotant sobre dues finestres en mosaic](images/navigation-popped-window.webp)

### Espai de treball scratchpad

Hi ha un espai de treball scratchpad especial de mida completa que se superposa a l'espai de treball on ets actualment. Accedeixes a allò que hi ha amb `Super + S`, i hi col·loques finestres amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què vols interactuar ràpidament sense deixar l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre l'espai de treball on ets actualment. Commuta-la amb `Super + the key above Tab` (accent greu a les distribucions dels EUA), i col·loca-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia el teu [agent](32-ai.md) per defecte, o et demana que en triïs un si encara no n'has triat cap. Mentre la consola conté una única finestra, cau com un panell centrat en comptes d'estendre's per tota la pantalla. Posa-hi una segona aplicació i torna a l'amplada completa, perquè totes dues tinguin espai per estar una al costat de l'altra.

Per moure una finestra fora del scratchpad o de la consola, envia-la directament a un altre espai de treball amb alguna cosa com `Super + Shift + 1`.

### Cal acostumar-s'hi una mica!

Triga una mica acostumar-se a navegar pel teu escriptori així, però una vegada que ho fas, serà difícil tornar a una experiència d'escriptori tradicional guiada pel ratolí!
