# Navegació

Tot a Omarchy passa pel teclat — _TOT!_ Quan el sistema s'inicia per primera vegada, literalment no pots fer res només amb el ratolí. Però pots prémer `Super + Space` per mostrar el menú d'Omarchy i des d'aquí pots fer pràcticament de tot.

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'utilitzar el sistema la major part del temps. Podem anar més de pressa que això! Totes les aplicacions més importants estan vinculades directament a dreceres de teclat individuals. Inicies el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Prova de fer una cosa rere l'altra, i veuràs la màgia del mosaic de Hyprland en acció:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pots prémer llavors `Super + J` per apilar-les una sobre l'altra en lloc de posar-les una al costat de l'altra:

 ![navigation-stacked](images/navigation-stacked.webp)

Prem `Super + J` de nou per tornar-les a les seves posicions una al costat de l'altra. Després prova `Super + Shift + Arrow Right` mentre ets al navegador per intercanviar les finestres.

Ara prova `Super + Shift + T` per iniciar el monitor d'activitat. Apareixerà com una finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la, posar-la en mosaic i tancar-la. Totes les finestres flotants en tenen una, siguin on siguin. Pots posar-la en mosaic amb el seu botó de mosaic o amb `Super + T` (i prémer-ho de nou perquè torni a ser flotant, ja que una finestra en mosaic no té barra de títol). Ara prem `Super + Shift + F` per obrir el gestor de fitxers. Tindràs una configuració ordenada en quatre parts:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegues entre la finestra que vols que estigui activa amb `Super + Arrow`. Això canviarà el focus i mourà el cursor al centre de la nova aplicació. A la vora d'una pantalla, continua cap al monitor d'aquell costat.

Si prems `Super + Shift + 2`, mouràs l'aplicació enfocada actualment al segon espai de treball. `Super + Shift + 1` la torna a moure. (I `Super + Shift + Alt + 2` mourà l'aplicació enfocada actualment al segon espai de treball sense canviar-hi).

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10. `Super + 2` va al segon espai de treball del monitor on ets, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant. `Super + Tab` recorre en cicle els espais de treball del monitor on ets. `Super + Shift + Ctrl + Arrows` mou la finestra on ets al monitor en aquella direcció, a l'espai de treball que està mostrant, i `Super + Shift + Alt + Arrows` mou l'espai de treball on ets al monitor en aquella direcció, on agafa el mateix número si està lliure. Un monitor conserva els seus espais de treball quan el desconnectes: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen als seus números antics quan el monitor torna.

Si mantens premuda `Super` i fas servir el ratolí per fer clic en una finestra, podràs reorganitzar on està col·locada. Si mantens premuda `Super` i fas servir el botó dret del ratolí, pots redimensionar la finestra lliurement.

Tanques una finestra amb `Super + W` o `Super + Q` (i tanques totes les finestres amb `Ctrl + Alt + Delete`).

També pots anar a pantalla completa amb `Super + F` o fins i tot només a amplada completa (mantenint la barra superior) amb `Super + Alt + F` o a pantalla completa dins d'una finestra amb `Super + Ctrl + F` (ideal per a YouTube!).

### Disposició dwindle vs. de desplaçament

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obres en un sol espai de treball visibles en tot moment, encara que hagi de reduir-les.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Però també pots triar convertir un espai de treball en la disposició de desplaçament, on les finestres s'alineen una al costat de l'altra, més enllà de la vora visible de la pantalla. O pots fer-lo flotant, on les finestres se superposen lliurement i les col·loques tu mateix.

Prémer `Super + L` converteix un sol espai de treball en flotant, prémer-ho de nou el converteix en de desplaçament, i una tercera pulsació el retorna a dwindle. `Super + Alt + L` els recorre en l'ordre contrari. Una finestra que flota de totes maneres — una que has tret amb `Super + T`, o una aplicació que sempre s'obre flotant — continua flotant quan l'espai de treball torna al mosaic. La barra superior marca l'espai de treball on ets amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant i un cercle per a desplaçament. Fer clic en aquesta marca també canvia la disposició en cicle, i també ho fa la tecla de pantalla en els portàtils que en tenen una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La tria és per espai de treball, i es manté. Així pots mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 en desplaçament per al codi, i tornaran d'aquesta manera després d'un reinici.

Si vols utilitzar la disposició de desplaçament com a predeterminada, pots definir-ho a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les mous i les redimensiones tu mateix. Cada finestra té una barra de títol amb els colors del teu tema, amb botons per minimitzar, maximitzar, posar en mosaic i tancar. `Super + M` també minimitza la finestra enfocada. Una finestra minimitzada espera al dock; fes clic a la seva aplicació per recuperar-la. Fes clic en una finestra per portar-la al davant. Redimensiona-la des de qualsevol vora o cantonada. Fes doble clic en una barra de títol per maximitzar la finestra mantenint la barra superior visible, i de nou per recuperar la seva mida antiga. Chrome i altres navegadors basats en Chromium, Disks i Document Viewer ometen la barra de títol i utilitzen la seva pròpia capçalera en lloc d'això; `Super + Alt + F` els maximitza, i `Super + M` els minimitza.

Cada espai de treball té un dock, amb les teves aplicacions fixades, tot el que s'està executant, i una quadrícula de totes les aplicacions darrere del botó d'aplicacions, que `Super + Alt + Space` i _Apps_ al menú d'Omarchy també obren. Fes clic amb el botó dret en una aplicació de la quadrícula, o prem `Delete`, per desinstal·lar-la. Fes clic en una aplicació per obrir-la, o per portar la seva finestra al davant; fes clic de nou per recórrer en cicle les seves finestres. Files només recupera una finestra de l'espai de treball on ets i en cas contrari n'obre una de nova, i Terminal i Agent sempre n'inicien una altra, tot i que una finestra minimitzada torna primer. El clic central obre una finestra nova. Arrossega una icona al llarg del dock per moure-la; arrossegar una aplicació en execució entre les altres la manté allà. Fes clic amb el botó dret per mantenir una aplicació al dock, treure-la'n o sortir-ne. El dock es manté visible mentre un espai de treball està buit, i un cop l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot. Arrossega el botó d'aplicacions cap a una altra vora de la pantalla per moure-hi el dock. Fes-hi clic amb el botó dret per a _Position_, per triar una vora, _Layout_, per definir la disposició per defecte com fa _Appearance > Workspace Layout_, i _Visibility_, per mantenir el dock sempre activat, fer que la primera aplicació l'amagui, o mantenir-lo sempre amagat. `omarchy dock visibility always` ho defineix des d'un terminal. Les icones queden nues en un espai de treball buit, i en un prestatge vitri que difumina tot el que hi ha darrere d'elles un cop l'espai de treball té una finestra; _Background_ al mateix menú les manté _Glassy_ o _Clear_ sempre en lloc d'això, com fan _Appearance > Dock > Dock Background_ i `omarchy dock background glassy`. La posició també és a _Appearance > Dock > Dock Position_, i `omarchy dock position left` la defineix des d'un terminal. Les aplicacions que mantens al dock apareixen atenuades mentre no s'estan executant. Per desactivar el dock, utilitza _Appearance > Dock > Dock Visibility > Disable Dock_ o `omarchy dock visibility off`.

Els espais de treball nous, i qualsevol al qual no hagis donat una disposició pròpia amb `Super + L`, utilitzen la disposició per defecte. Canviar la predeterminada restableix a aquesta tots els espais de treball sense finestres, mentre que un que hi té finestres manté la disposició que té. Una finestra minimitzada al dock encara compta com a finestra a l'espai de treball que va deixar. Tria-la a _Appearance > Workspace Layout_: Tiling, Floating o Scrolling. `omarchy hyprland workspace layout default scrolling` ho defineix des d'un terminal.

### Agrupació de finestres

Les finestres es poden agrupar amb `Super + G`. Un cop ets en un grup, cada finestra que iniciïs mentre aquest estigui actiu pertanyerà al grup. Pots moure't entre aquestes finestres agrupades amb `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades en ordre.

Pots moure una finestra fora de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup prement `Super + G` de nou. Finalment, pots moure finestres de fora del grup cap a dins amb `Super + Alt + Arrows`.

### Treure finestres

Pots treure una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com una finestra flotant que et segueix a qualsevol espai de treball on vagis. Ideal per a reproductors de vídeo i similars.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espai de treball d'esborrany

Hi ha un espai de treball d'esborrany especial a mida completa que se superposa a qualsevol espai de treball on siguis actualment. Accedeixes al que hi ha amb `Super + S`, i hi col·loques finestres amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què vols interactuar ràpidament sense deixar l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre qualsevol espai de treball on siguis actualment. Activa-la i desactiva-la amb `Super + the key above Tab` (accent greu en les disposicions dels EUA), i col·loca-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia el teu agent per defecte, o et demana que en triïs un si encara no n'has triat cap. Mentre la consola conté una sola finestra, cau com un panell centrat en lloc d'abastar la pantalla. Posa-hi una segona aplicació i torna a l'amplada completa, perquè totes dues tinguin espai per estar una al costat de l'altra.

Per treure una finestra tant de l'espai de treball d'esborrany com de la consola, envia-la directament a un altre espai de treball amb una cosa com `Super + Shift + 1`.

### Cal acostumar-s'hi!

Cal una mica de temps per acostumar-se a navegar per l'escriptori d'aquesta manera, però un cop ho facis, serà difícil tornar a una experiència d'escriptori tradicional guiada pel ratolí!
