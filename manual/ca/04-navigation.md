# Navegació

Tot a Omarchy passa pel teclat — _TOT!_ Quan el sistema s'inicia per primera vegada, literalment no pots fer res només amb el ratolí. Però pots prémer `Super + Space` per revelar el menú d'Omarchy i des d'aquí pots fer pràcticament de tot.

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'operar el sistema la major part del temps. Podem anar més ràpid que això! Totes les aplicacions més importants estan lligades directament a dreceres individuals. Inicies el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Prova de fer una cosa rere l'altra, i veuràs la màgia del mosaic de Hyprland en acció:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pots prémer llavors `Super + J` per apilar-les una sobre l'altra en comptes de costat a costat:

 ![navigation-stacked](images/navigation-stacked.webp)

Prem `Super + J` de nou per tornar-les a les seves posicions costat a costat. Després prova `Super + Shift + Arrow Right` mentre ets al navegador per intercanviar les finestres.

Ara prova `Super + Shift + T` per iniciar el monitor Activity. Això apareixerà com una finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la, posar-la en mosaic i tancar-la. Totes les finestres flotants en tenen una, sigui on sigui. Pots posar-la en mosaic amb el seu botó de mosaic o `Super + T` (i torna a prémer-ho per fer-la flotant de nou, ja que una finestra en mosaic no té barra de títol). Ara prem `Super + Shift + F` per obrir el gestor de fitxers. Tindràs una configuració ben ordenada de quatre vies:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegues entre la finestra que vols que estigui activa amb `Super + Arrow`. Això canviarà el focus i mourà el cursor al centre de la nova aplicació. A la vora d'una pantalla, continua cap al monitor d'aquell costat.

Si prems `Super + Shift + 2`, mouràs l'aplicació enfocada actualment al segon espai de treball. `Super + Shift + 1` la torna a moure. (I `Super + Shift + Alt + 2` mourà l'aplicació enfocada actualment al segon espai de treball sense canviar-hi).

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10. `Super + 2` va al segon espai de treball del monitor on ets, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant. `Super + Tab` recorre els espais de treball del monitor on ets. `Super + Shift + Ctrl + Arrows` mou la finestra on ets al monitor en aquella direcció, a l'espai de treball que està mostrant, i `Super + Shift + Alt + Arrows` mou l'espai de treball on ets cap al monitor en aquella direcció, on pren el mateix número si està lliure. Un monitor conserva els seus espais de treball quan el desconnectes: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen als seus números antics quan el monitor torna.

Si mantens premut `Super` i uses el ratolí per fer clic en una finestra, podràs reordenar on se situa. Si mantens `Super` i uses el botó dret del ratolí, pots redimensionar lliurement la finestra.

Tanques una finestra amb `Super + W` o `Super + Q` (i tanques totes les finestres amb `Ctrl + Alt + Delete`).

També pots anar a pantalla completa amb `Super + F` o fins i tot només a amplada completa (mantenint la barra superior) amb `Super + Alt + F` o a pantalla completa dins d'una finestra amb `Super + Ctrl + F` (bo per a YouTube!).

### Disposició dwindle enfront de la disposició scrolling

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obres en un únic espai de treball visibles en tot moment, encara que hagi d'encongir-les.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Però també pots triar convertir un espai de treball en la disposició scrolling, on les finestres s'alineen costat a costat, més enllà de la vora visible de la pantalla. O pots fer-lo flotant, on les finestres se superposen lliurement i les col·loques tu mateix.

Prémer `Super + L` fa flotant un únic espai de treball, prémer-ho de nou el fa scrolling, i una tercera pulsació el torna a dwindle. `Super + Alt + L` els recorre en l'altre sentit. Una finestra que flota de totes maneres — una que vas treure amb `Super + T`, o una aplicació que sempre s'obre flotant — continua flotant quan l'espai de treball torna al mosaic. La barra superior marca l'espai de treball on ets amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant, i un cercle per a scrolling. Fer clic en aquesta marca també recorre la disposició, i també ho fa la tecla de pantalla dels portàtils que en tenen una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La tria és per espai de treball, i es manté. Així pots mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 en scrolling per al codi, i tornaran d'aquesta manera després d'un reinici.

Si vols usar la disposició scrolling com a predeterminada, pots establir-ho a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les mous i en canvies la mida tu mateix. Cada finestra rep una barra de títol amb els colors del teu tema, amb botons per minimitzar, maximitzar, posar en mosaic i tancar. `Super + M` també minimitza la finestra enfocada. Una finestra minimitzada espera al dock; fes clic a la seva aplicació per recuperar-la. Fes clic en una finestra per portar-la al davant. Redimensiona-la des de qualsevol vora o cantonada. Fes doble clic en una barra de títol per maximitzar la finestra mantenint la barra superior a la vista, i de nou per recuperar la seva mida antiga. Chrome i altres navegadors basats en Chromium, Disks i Document Viewer ometen la barra de títol i usen la seva pròpia capçalera en comptes d'això; `Super + Alt + F` els maximitza, i `Super + M` els minimitza.

Cada espai de treball té un dock, amb les teves aplicacions fixades, tot el que s'està executant, i una graella de totes les aplicacions darrere del botó d'aplicacions, que `Super + Alt + Space` i _Aplicacions_ al menú d'Omarchy també obren. Fes clic amb el botó dret en una aplicació de la graella, o prem `Delete`, per desinstal·lar-la. Fes clic en una aplicació per obrir-la, o per portar la seva finestra al davant; fes clic de nou per recórrer les seves finestres. Files només recupera una finestra de l'espai de treball on ets i en cas contrari n'obre una de nova, i Terminal i Agent sempre n'inicien una altra, tot i que una finestra minimitzada torna primer. El clic amb el botó central obre una finestra nova. Arrossega una icona al llarg del dock per moure-la; arrossegar una aplicació en execució entre les altres la manté allà. Fes clic amb el botó dret per mantenir una aplicació al dock, treure-la'n, o sortir-ne. El dock es manté visible mentre un espai de treball està buit, i una vegada que l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot. Arrossega el botó d'aplicacions cap a una altra vora de la pantalla per moure el dock allà. Fes-hi clic amb el botó dret per a _Posició_, per triar una vora, _Disposició_, per establir la disposició per defecte com fa _Aparença > Disposició de l'espai de treball_, i _Visibilitat_, per mantenir el dock sempre visible, fer que la primera aplicació l'amagui, o mantenir-lo sempre amagat. `omarchy dock visibility always` ho estableix des d'un terminal. La posició també és a _Aparença > Dock > Posició del dock_, i `omarchy dock position left` l'estableix des d'un terminal. Les aplicacions que mantens al dock estan esvaïdes mentre no s'estan executant. Per limitar el dock als espais de treball flotants, usa _Aparença > Dock > Dock només en flotant_ o `omarchy dock tiling off`.

Els espais de treball nous, i qualsevol al qual no hagis donat una disposició pròpia amb `Super + L`, usen la disposició per defecte. Canviar la predeterminada restableix tots els espais de treball sense finestres a aquesta, mentre que un amb finestres manté la disposició que té. Una finestra minimitzada al dock continua comptant com una finestra a l'espai de treball que va deixar. Tria-la a _Aparença > Disposició de l'espai de treball_: Mosaic, Flotant, o Scrolling. `omarchy hyprland workspace layout default scrolling` ho estableix des d'un terminal.

### Agrupar finestres

Les finestres es poden agrupar amb `Super + G`. Una vegada que ets en un grup, cada finestra que iniciïs mentre aquest estigui actiu pertanyerà al grup. Pots moure't entre aquestes finestres agrupades amb `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades en ordre.

Pots treure una finestra de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup prement `Super + G` de nou. Finalment, pots moure finestres de fora del grup cap a dins amb `Super + Alt + Arrows`.

### Treure finestres

Pots treure una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com una finestra flotant que et segueix a qualsevol espai de treball on vagis. Genial per a reproductors de vídeo i similars.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espai de treball scratchpad

Hi ha un espai de treball scratchpad especial de mida completa que se superposa a qualsevol espai de treball on siguis actualment. Accedeixes al que hi ha amb `Super + S`, i hi col·loques finestres amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què vols interactuar ràpidament sense deixar l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre qualsevol espai de treball on siguis actualment. Commuta-la amb `Super + the key above Tab` (greu en les disposicions dels EUA), i col·loca-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia el teu agent per defecte, o et demana que en triïs un si encara no n'has triat cap. Mentre la consola conté una única finestra, cau com un panell centrat en comptes d'ocupar tota la pantalla. Posa-hi una segona aplicació i torna a l'amplada completa, perquè totes dues tinguin espai per estar costat a costat.

Per treure una finestra tant del scratchpad com de la consola, envia-la directament a un altre espai de treball amb alguna cosa com `Super + Shift + 1`.

### Costa acostumar-s'hi!

Costa una mica acostumar-se a navegar per l'escriptori d'aquesta manera, però una vegada que ho fas, serà difícil tornar a una experiència d'escriptori tradicional impulsada pel ratolí!
