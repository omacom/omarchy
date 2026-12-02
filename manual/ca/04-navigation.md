# Navegació

Tot a Omarchy passa pel teclat — _TOT!_ Quan el sistema s'inicia per primera vegada, literalment no pots fer res només amb el ratolí. Però pots prémer `Super + Space` per mostrar el menú d'Omarchy i des d'aquí pots fer pràcticament de tot.

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'utilitzar el sistema la major part del temps. Podem anar més de pressa que això! Totes les aplicacions més importants estan vinculades directament a dreceres de teclat individuals. Inicies el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Prova de fer-ne una darrere l'altra, i veuràs la màgia de l'enrajolat de Hyprland en acció:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pots prémer llavors `Super + J` per apilar-les l'una sobre l'altra en lloc de tenir-les de costat:

 ![navigation-stacked](images/navigation-stacked.webp)

Torna a prémer `Super + J` per tornar-les a les seves posicions de costat. Després prova `Super + Shift + Arrow Right` mentre ets al navegador per intercanviar les finestres.

Ara prova `Super + Shift + T` per iniciar el monitor d'activitat. Apareixerà com una finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la, enrajolar-la i tancar-la. Cada finestra flotant en té una, sigui on sigui. Pots enrajolar-la amb el seu botó d'enrajolar o amb `Super + T` (i torna a prémer-ho per fer-la flotant de nou, perquè una finestra enrajolada no té barra de títol). Ara prem `Super + Shift + F` per obrir el gestor de fitxers. Tindràs una bonica disposició de quatre vies:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navigues entre la finestra que vols que estigui activa amb `Super + Arrow`. Això canviarà el focus i mourà el cursor al centre de la nova aplicació. A la vora d'una pantalla, continua cap al monitor d'aquell costat.

Si prems `Super + Shift + 2`, mouràs l'aplicació enfocada actual al segon espai de treball. `Super + Shift + 1` la torna a moure. (I `Super + Shift + Alt + 2` mourà l'aplicació enfocada actual al segon espai de treball sense canviar-hi).

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10. `Super + 2` va al segon espai de treball del monitor on ets, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant. `Super + Tab` recorre en cicle els espais de treball del monitor on ets. `Super + Shift + Ctrl + Arrows` mou la finestra on ets al monitor en aquella direcció, a l'espai de treball que està mostrant, i `Super + Shift + Alt + Arrows` mou l'espai de treball on ets cap al monitor en aquella direcció, on agafa el mateix número si està lliure. Un monitor conserva els seus espais de treball quan el desconnectes: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen als seus números antics quan el monitor torna.

Si mantens premut `Super` i fas servir el ratolí per fer clic en una finestra, podràs reorganitzar on està situada. Si mantens `Super` i fas servir el botó dret del ratolí, pots redimensionar la finestra lliurement.

Tanques una finestra amb `Super + W` o `Super + Q` (i tanques totes les finestres amb `Ctrl + Alt + Delete`).

També pots anar a pantalla completa amb `Super + F` o fins i tot només a amplada completa (mantenint la barra superior) amb `Super + Alt + F` o a pantalla completa dins d'una finestra amb `Super + Ctrl + F` (va bé per a YouTube!).

### Disposició dwindle enfront de disposició de desplaçament

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obres en un sol espai de treball visibles en tot moment, encara que hagi d'encongir-les.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Però també pots triar convertir un espai de treball en la disposició de desplaçament, on les finestres s'alineen de costat, més enllà de la vora visible de la pantalla. O pots fer-lo flotant, on les finestres se superposen lliurement i les col·loques tu mateix.

Prémer `Super + L` fa flotant un sol espai de treball, prémer-ho de nou el fa de desplaçament, i una tercera pulsació el torna a dwindle. `Super + Alt + L` els recorre en l'altra direcció. Una finestra que de totes maneres flota — una que has fet sortir amb `Super + T`, o una aplicació que sempre s'obre flotant — continua flotant quan l'espai de treball torna a l'enrajolat. La barra superior marca l'espai de treball on ets amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant, i un cercle per a de desplaçament. Fer clic en aquella marca també recorre en cicle la disposició, i també ho fa la tecla de pantalla als portàtils que en tenen una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La tria és per espai de treball, i es manté. Així pots mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 en de desplaçament per al codi, i tornaran d'aquesta manera després d'un reinici.

Si vols fer servir la disposició de desplaçament com a predeterminada, pots configurar-ho a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les mous i els canvies la mida tu mateix. Cada finestra rep una barra de títol amb els colors del teu tema, amb botons per minimitzar, maximitzar, enrajolar i tancar. `Super + M` també minimitza la finestra enfocada. Una finestra minimitzada espera al dock; fes clic a la seva aplicació per recuperar-la. Fes clic en una finestra per portar-la al davant. Canvia-li la mida des de qualsevol vora o cantonada. Fes doble clic en una barra de títol per maximitzar la finestra mantenint la barra superior visible, i de nou per recuperar la seva mida antiga. Chrome i altres navegadors basats en Chromium, Disks i Document Viewer ometen la barra de títol i fan servir la seva pròpia capçalera en lloc d'això; `Super + Alt + F` els maximitza, i `Super + M` els minimitza.

Cada espai de treball té un dock, amb les aplicacions fixades, tot el que s'està executant, i una graella de totes les aplicacions darrere del botó d'aplicacions, que `Super + Alt + Space` i _Aplicacions_ al menú d'Omarchy també obren. Fes clic amb el botó dret en una aplicació de la graella, o prem `Delete`, per desinstal·lar-la. Fes clic en una aplicació per obrir-la, o per portar la seva finestra al davant; torna a fer clic per recórrer en cicle les seves finestres. Files només recupera una finestra de l'espai de treball on ets i, en cas contrari, n'obre una de nova, i Terminal i Agent sempre n'inicien una altra, tot i que una finestra minimitzada torna primer. El clic amb el botó central obre una finestra nova. Arrossega una icona al llarg del dock per moure-la; arrossegar una aplicació en execució entre les altres la manté allà. Fes clic amb el botó dret per mantenir una aplicació al dock, treure-la'n, o tancar-la. El dock es manté visible mentre un espai de treball està buit, i un cop l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot. Arrossega el botó d'aplicacions cap a una altra vora de la pantalla per moure-hi el dock. Fes-hi clic amb el botó dret per a _Posició_, per triar una vora, _Disposició_, per establir la disposició per defecte com fa _Aparença > Disposició de l'espai de treball_, i _Visibilitat_, per mantenir el dock sempre activat, fer que la primera aplicació l'amagui, o mantenir-lo sempre amagat. `omarchy dock visibility always` ho estableix des d'un terminal. Les icones s'aguanten sobre una prestatgeria vidriosa que difumina el que hi ha darrere seu; _Fons > Transparent_ al mateix menú les deixa nues en lloc d'això, com fan _Aparença > Dock > Fons del Dock > Dock Transparent_ i `omarchy dock background none`. La posició també és a _Aparença > Dock > Posició del Dock_, i `omarchy dock position left` l'estableix des d'un terminal. Les aplicacions que mantens al dock estan atenuades mentre no s'estan executant. Per desactivar el dock, fes servir _Aparença > Dock > Visibilitat del Dock > Desactiva el Dock_ o `omarchy dock visibility off`.

Els espais de treball nous, i qualsevol al qual no hagis donat una disposició pròpia amb `Super + L`, fan servir la disposició per defecte. Canviar la predeterminada restableix a ella cada espai de treball sense finestres, mentre que un que té finestres manté la disposició que té. Una finestra minimitzada al dock continua comptant com una finestra a l'espai de treball que va deixar. Tria-la a _Aparença > Disposició de l'espai de treball_: Enrajolat, Flotant, o de Desplaçament. `omarchy hyprland workspace layout default scrolling` ho estableix des d'un terminal.

### Agrupació de finestres

Les finestres es poden agrupar amb `Super + G`. Un cop ets en un grup, cada finestra que iniciïs mentre allò estigui actiu pertanyerà al grup. Pots moure't entre aquestes finestres agrupades amb `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades en ordre.

Pots moure una finestra fora de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup tornant a prémer `Super + G`. Finalment, pots moure finestres de fora del grup a dins amb `Super + Alt + Arrows`.

### Fer sortir finestres

Pots fer sortir una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com una finestra flotant que et segueix a qualsevol espai de treball on vagis. Perfecte per a reproductors de vídeo i similars.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espai de treball scratchpad

Hi ha un espai de treball scratchpad especial de mida completa que se superposa a qualsevol espai de treball on et trobis. Accedeixes al que hi ha amb `Super + S`, i hi col·loques finestres amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què vols interactuar ràpidament sense deixar l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre qualsevol espai de treball on et trobis. Activa-la i desactiva-la amb `Super + the key above Tab` (accent greu en les disposicions dels Estats Units), i col·loca-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia el teu agent per defecte, o et demana que en triïs un si encara no n'has triat cap. Mentre la consola conté una sola finestra, cau com un panell centrat en lloc d'estendre's per tota la pantalla. Posa-hi una segona aplicació i torna a l'amplada completa, perquè totes dues tinguin espai per estar de costat.

Per moure una finestra fora tant del scratchpad com de la consola, envia-la directament a un altre espai de treball amb alguna cosa com `Super + Shift + 1`.

### Costa acostumar-s'hi!

Costa una mica acostumar-se a navegar per l'escriptori d'aquesta manera, però un cop ho facis, et costarà tornar a una experiència d'escriptori tradicional impulsada pel ratolí!
