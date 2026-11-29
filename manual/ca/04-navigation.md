# Navegació

Tot a Omarchy passa pel teclat — _TOT!_ Quan el sistema s'inicia per primera vegada, literalment no pots fer res només amb el ratolí. Però pots prémer `Super + Space` per mostrar el menú d'Omarchy i des d'aquí pots fer pràcticament de tot.

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'operar el sistema la major part del temps. Podem anar més ràpid que això! Totes les aplicacions més importants estan lligades directament a dreceres de teclat individuals. Inicies el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Prova de fer una cosa després de l'altra, i veuràs la màgia del mosaic de Hyprland en acció:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Llavors pots prémer `Super + J` per apilar-les una sobre l'altra en lloc de costat a costat:

 ![navigation-stacked](images/navigation-stacked.webp)

Torna a prémer `Super + J` per tornar-les a les seves posicions de costat a costat. Llavors prova `Super + Shift + Arrow Right` mentre ets al navegador per intercanviar les finestres.

Ara prova `Super + Shift + T` per iniciar el monitor Activity. Apareixerà com una finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la i tancar-la. Tota finestra flotant en té una, sigui on sigui. Pots posar-la en mosaic amb `Super + T` (i tornar a prémer-ho per fer-la flotant de nou). Ara prem `Super + Shift + F` per obrir el gestor de fitxers. Tindràs una configuració ben ordenada de quatre vies:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegues entre la finestra que vols que estigui activa amb `Super + Arrow`. Això canviarà el focus i mourà el cursor al centre de la nova aplicació. A la vora d'una pantalla, continua cap al monitor d'aquell costat.

Si prems `Super + Shift + 2`, mouràs l'aplicació enfocada actualment a l'espai de treball 2. `Super + Shift + 1` la torna a moure. (I `Super + Shift + Alt + 2` mourà l'aplicació enfocada actualment a l'espai de treball 2 sense canviar-hi).

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10. `Super + 2` va al segon espai de treball del monitor on ets, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant. `Super + Tab` recorre els espais de treball del monitor on ets. `Super + Shift + Ctrl + Arrows` mou la finestra on ets al monitor en aquella direcció, a l'espai de treball que està mostrant, i `Super + Shift + Alt + Arrows` mou l'espai de treball on ets cap al monitor en aquella direcció, on agafa el mateix número si està lliure. Un monitor conserva els seus espais de treball quan el desconnectes: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen amb els seus números antics quan el monitor torna.

Si mantens premut `Super` i uses el ratolí per fer clic en una finestra, podràs reordenar on està situada. Si mantens `Super` i uses el botó dret del ratolí, pots redimensionar la finestra lliurement.

Tanques una finestra amb `Super + W` o `Super + Q` (i tanques totes les finestres amb `Ctrl + Alt + Delete`).

També pots anar a pantalla completa amb `Super + F` o fins i tot només a tota l'amplada (mantenint la barra superior) amb `Super + Alt + F` o a pantalla completa dins d'una finestra amb `Super + Ctrl + F` (molt bo per a YouTube!).

### Disposició dwindle contra disposició amb desplaçament

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obres en un sol espai de treball visibles en tot moment, encara que les hagi d'encongir.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Però també pots triar convertir un espai de treball en la disposició amb desplaçament, on les finestres estan alineades de costat a costat, més enllà de la vora visible de la pantalla. O pots fer-la flotant, on les finestres se superposen lliurement i les col·loques tu mateix.

Prémer `Super + L` fa que un sol espai de treball sigui flotant, tornar-lo a prémer el fa amb desplaçament, i una tercera pressió el torna a dwindle. `Super + Alt + L` els recorre en l'altre sentit. Una finestra que flota de totes maneres — una que has tret amb `Super + T`, o una aplicació que sempre s'obre flotant — continua flotant quan l'espai de treball torna al mosaic. La barra superior marca l'espai de treball on ets amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant, i un cercle per a desplaçament. Fer clic en aquella marca també recorre la disposició, i també ho fa la tecla de pantalla dels portàtils que en tenen una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

L'elecció és per espai de treball, i es manté. Així pots mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 amb desplaçament per a codi, i tornaran així després d'un reinici.

Si vols usar la disposició amb desplaçament com a predeterminada, pots establir-ho a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les mous i els canvies la mida tu mateix. Cada finestra rep una barra de títol amb els colors del teu tema, amb botons per minimitzar, maximitzar i tancar. `Super + M` també minimitza la finestra enfocada. Una finestra minimitzada espera al dock; fes clic a la seva aplicació per recuperar-la. Fes clic en una finestra per portar-la al davant. Canvia'n la mida des de qualsevol vora o cantonada. Fes doble clic en una barra de títol per maximitzar la finestra mantenint la barra superior a la vista, i de nou per recuperar la seva mida antiga. Chrome i altres navegadors basats en Chromium, Disks i Document Viewer se salten la barra de títol i usen la seva pròpia capçalera en lloc d'això; `Super + Alt + F` els maximitza, i `Super + M` els minimitza.

Cada espai de treball té un dock, amb les teves aplicacions fixades, tot allò que s'està executant, i una quadrícula de totes les aplicacions darrere del botó d'aplicacions, que `Super + Alt + Space` i _Apps_ al menú d'Omarchy també obren. Fes clic amb el botó dret en una aplicació de la quadrícula, o prem `Delete`, per desinstal·lar-la. Fes clic en una aplicació per obrir-la, o per portar-ne la finestra al davant; fes clic de nou per recórrer les seves finestres. Files només recupera una finestra de l'espai de treball on ets i, si no, n'obre una de nova, i Terminal i Agent sempre en inicien una altra, tot i que una finestra minimitzada torna primer. El clic de botó central obre una finestra nova. Arrossega una icona al llarg del dock per moure-la; arrossegar una aplicació en execució entre les altres la manté allà. Fes clic amb el botó dret per mantenir una aplicació al dock, treure-la'n, o sortir-ne. El dock es manté visible mentre un espai de treball és buit, i un cop l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot. Arrossega el botó d'aplicacions cap a una altra vora de la pantalla per moure-hi el dock. Fes-hi clic amb el botó dret per a _Position_, per triar una vora, _Layout_, per establir la disposició per defecte com fa _Appearance > Workspace Layout_, i _Visibility_, per mantenir el dock sempre visible, fer que la primera aplicació l'amagui, o mantenir-lo sempre amagat. `omarchy dock visibility always` ho estableix des d'un terminal. La posició també és a _Appearance > Dock > Dock Position_, i `omarchy dock position left` ho estableix des d'un terminal. Les aplicacions que mantens al dock estan atenuades mentre no s'estan executant. Per limitar el dock als espais de treball flotants, usa _Appearance > Dock > Dock Only on Floating_ o `omarchy dock tiling off`.

Els espais de treball nous, i qualsevol al qual no hagis donat una disposició pròpia amb `Super + L`, usen la disposició per defecte. Canviar la predeterminada restableix a aquesta tots els espais de treball sense finestres, mentre que un que té finestres manté la disposició que té. Una finestra minimitzada al dock continua comptant com a finestra a l'espai de treball que va deixar. Tria-la a _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. `omarchy hyprland workspace layout default scrolling` ho estableix des d'un terminal.

### Agrupació de finestres

Les finestres es poden agrupar amb `Super + G`. Un cop ets en un grup, cada finestra que iniciïs mentre estigui actiu pertanyerà al grup. Pots moure't entre aquestes finestres agrupades amb `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades per ordre.

Pots moure una finestra fora de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup tornant a prémer `Super + G`. Finalment, pots moure finestres de fora del grup cap a dins amb `Super + Alt + Arrows`.

### Treure finestres

Pots treure una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com una finestra flotant que et segueix a qualsevol espai de treball on vagis. Molt bona per a reproductors de vídeo i similars.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espai de treball Scratchpad

Hi ha un espai de treball scratchpad especial de mida completa que se superposa a qualsevol espai de treball on siguis actualment. Accedeixes al que hi ha amb `Super + S`, i col·loques finestres allà amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què vols interactuar ràpidament sense deixar l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre qualsevol espai de treball on siguis actualment. Activa-la i desactiva-la amb `Super + the key above Tab` (greu en les distribucions US), i col·loca-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia el teu agent per defecte, o et demana que en triïs un si encara no n'has triat cap. Mentre la consola conté una sola finestra, cau com un panell centrat en lloc d'abastar tota la pantalla. Col·loca-hi una segona aplicació i torna a l'amplada completa, perquè totes dues tinguin espai per estar costat a costat.

Per moure una finestra fora del scratchpad o de la consola, envia-la directament a un altre espai de treball amb alguna cosa com `Super + Shift + 1`.

### Cal acostumar-s'hi una mica!

Cal una mica de temps per acostumar-se a navegar pel teu escriptori d'aquesta manera, però un cop ho fas, serà difícil tornar a una experiència d'escriptori tradicional controlada amb el ratolí!
