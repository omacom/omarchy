# Navegació

Tot a Omarchy passa pel teclat — _TOT!_ Quan el sistema s'inicia per primera vegada, obteniu un espai de treball buit amb la barra superior i el dock, i podeu fer clic a una aplicació del dock o al logotip d'Omarchy de la barra. Però la manera ràpida és prémer `Super + Space` per mostrar el menú d'Omarchy, i des d'aquí podeu fer gairebé de tot.

Però el menú d'Omarchy ni tan sols està pensat per ser la manera principal d'utilitzar el sistema la major part del temps. Podem anar encara més ràpid! Totes les aplicacions més importants estan vinculades directament a tecles d'accés ràpid individuals. Inicieu el terminal amb `Super + Return` i un navegador amb `Super + Shift + Return`. Proveu de fer una cosa després de l'altra, i veureu la màgia del mosaic de Hyprland en acció:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Llavors podeu prémer `Super + J` per apilar-les una sobre l'altra en lloc de posar-les una al costat de l'altra:

 ![navigation-stacked](images/navigation-stacked.webp)

Premeu `Super + J` de nou per tornar-les a les seves posicions una al costat de l'altra. Llavors proveu `Super + Shift + Arrow Right` mentre sou al navegador per intercanviar les finestres.

Ara proveu `Super + Shift + T` per iniciar el monitor d'activitat. Això apareixerà com una finestra flotant, amb una barra de títol per arrossegar-la i botons per minimitzar-la, maximitzar-la, posar-la en mosaic i tancar-la. Totes les finestres flotants en tenen una, sigui on sigui. Podeu posar-la en mosaic amb el seu botó de mosaic o amb `Super + T` (i prémer-ho de nou perquè torni a ser flotant, ja que una finestra en mosaic no té barra de títol). Ara premeu `Super + Shift + F` per obrir el gestor de fitxers. Tindreu una configuració ordenada de quatre vies:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegueu entre la finestra que voleu que estigui activa amb `Super + Arrow`. Això canviarà el focus i mourà el cursor al centre de la nova aplicació. A la vora d'una pantalla, continua fins al monitor d'aquell costat.

Si premeu `Super + Shift + 2`, moureu l'aplicació enfocada actualment al segon espai de treball. `Super + Shift + 1` la torna a moure. (I `Super + Shift + Alt + 2` mourà l'aplicació enfocada actualment al segon espai de treball sense canviar-hi).

Amb més d'un monitor, cada monitor té els seus propis espais de treball de l'1 al 10. `Super + 2` va al segon espai de treball del monitor on sou, i la barra superior de cada monitor mostra els seus propis espais de treball i el que està mostrant. `Super + Tab` recorre els espais de treball del monitor on sou. `Super + Shift + Ctrl + Arrows` mou la finestra on sou al monitor en aquella direcció, a l'espai de treball que està mostrant, i `Super + Shift + Alt + Arrows` mou l'espai de treball on sou al monitor en aquella direcció, on agafa el mateix número si està lliure. Un monitor conserva els seus espais de treball quan el desconnecteu: s'uneixen als d'una altra pantalla, numerats després dels que ja té, i tornen als seus números antics quan el monitor torna.

Si manteniu premuda `Super` i feu servir el ratolí per fer clic en una finestra, podreu reordenar on se situa. Si manteniu premuda `Super` i feu servir el botó dret del ratolí, podeu redimensionar la finestra lliurement.

Tanqueu una finestra amb `Super + W` o `Super + Q` (i tanqueu totes les finestres amb `Ctrl + Alt + Delete`).

També podeu anar a pantalla completa amb `Super + F` o fins i tot només a amplada completa (mantenint la barra superior) amb `Super + Alt + F` o a pantalla completa dins d'una finestra amb `Super + Ctrl + F` (bo per a YouTube!).

### Dwindle enfront de la disposició de desplaçament

La disposició per defecte d'Omarchy s'anomena dwindle. Manté totes les finestres que obriu en un únic espai de treball visibles en tot moment, encara que hagi de reduir-les.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Però també podeu triar convertir un espai de treball a la disposició de desplaçament, on les finestres s'alineen una al costat de l'altra, més enllà de la vora visible de la pantalla. O podeu fer-la flotant, on les finestres se superposen lliurement i les col·loqueu vosaltres mateixos.

Prémer `Super + L` fa que un únic espai de treball sigui flotant, prémer-ho de nou el fa de desplaçament, i una tercera pulsació el torna a dwindle. `Super + Alt + L` els recorre en l'altra direcció. Una finestra que flota de totes maneres — una que heu tret amb `Super + T`, o una aplicació que sempre s'obre flotant — continua flotant quan l'espai de treball torna al mosaic. La barra superior marca l'espai de treball on sou amb la seva disposició: un quadrat per a dwindle, un triangle per a flotant, i un cercle per a desplaçament. Fer clic en aquesta marca també recorre la disposició, i també ho fa la tecla de pantalla dels portàtils que en tenen una.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

L'elecció és per espai de treball, i es manté. Així podeu mantenir l'espai de treball 1 en dwindle per navegar i l'espai de treball 2 en desplaçament per a codi, i tornaran d'aquesta manera després d'un reinici.

Si voleu utilitzar la disposició de desplaçament com a predeterminada, podeu configurar-ho a `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espais de treball flotants

Un espai de treball flotant funciona com un escriptori tradicional: les finestres se superposen, i les moveu i en canvieu la mida vosaltres mateixos. Cada finestra rep una barra de títol amb els colors del vostre tema, amb botons per minimitzar, maximitzar, posar en mosaic i tancar. `Super + M` també minimitza la finestra enfocada. Una finestra minimitzada espera al dock; feu clic a la seva aplicació per recuperar-la. Feu clic en una finestra per portar-la al davant. Redimensioneu-la des de qualsevol vora o cantonada. Feu doble clic en una barra de títol per maximitzar la finestra mantenint la barra superior a la vista, i de nou per recuperar la seva mida antiga. Chrome i altres navegadors basats en Chromium reben la mateixa barra de títol, perquè Omarchy els configura perquè utilitzin la barra de títol del sistema. Un navegador que heu tornat a canviar al seu propi marc omet la barra de títol i utilitza la seva pròpia capçalera en el seu lloc; `Super + Alt + F` el maximitza, i `Super + M` el minimitza.

Cada espai de treball té un dock, amb les vostres aplicacions fixades, tot el que s'està executant, i una graella de totes les aplicacions darrere del botó d'aplicacions, que `Super + Alt + Space` i _Apps_ al menú d'Omarchy també obren. Feu clic amb el botó dret en una aplicació de la graella, o premeu `Delete`, per desinstal·lar-la. Feu clic en una aplicació per obrir-la, o per portar la seva finestra al davant; feu clic de nou per recórrer les seves finestres. Files només recupera una finestra de l'espai de treball on sou i, en cas contrari, n'obre una de nova, i Terminal i Agent sempre n'inicien una altra, tot i que una finestra minimitzada torna primer. Fer clic amb el botó del mig obre una finestra nova. Arrossegueu una icona al llarg del dock per moure-la; arrossegar una aplicació en execució entre les altres la manté allà. Feu clic amb el botó dret per mantenir una aplicació al dock, treure-la'n o sortir-ne. El dock roman visible mentre un espai de treball és buit, i un cop l'espai de treball té una finestra s'amaga fins que el punter arriba a la seva vora. Una finestra a pantalla completa l'amaga del tot. Arrossegueu el botó d'aplicacions cap a una altra vora de la pantalla per moure-hi el dock. Feu-hi clic amb el botó dret per a _Position_, per triar una vora, _Layout_, per establir la disposició per defecte com fa _Appearance > Workspace Layout_, i _Visibility_, per mantenir el dock sempre activat, fer que la primera aplicació l'amagui, o mantenir-lo sempre amagat. `omarchy dock visibility always` ho configura des d'un terminal. Les icones queden nues en un espai de treball buit, i en una prestatgeria vidriosa que difumina el que hi ha darrere un cop l'espai de treball té una finestra; _Background_ al mateix menú les manté _Glassy_ o _Clear_ sempre en el seu lloc, com fan _Appearance > Dock > Dock Background_ i `omarchy dock background glassy`. La posició també és a _Appearance > Dock > Dock Position_, i `omarchy dock position left` la configura des d'un terminal. Les aplicacions que manteniu al dock estan atenuades mentre no s'estan executant. Per desactivar el dock, utilitzeu _Appearance > Dock > Dock Visibility > Disable Dock_ o `omarchy dock visibility off`.

Els espais de treball nous, i qualsevol al qual no hàgiu donat una disposició pròpia amb `Super + L`, utilitzen la disposició per defecte. Canviar la predeterminada restableix a aquesta tots els espais de treball sense finestres, mentre que un que té finestres manté la disposició que té. Una finestra minimitzada al dock continua comptant com a finestra a l'espai de treball que va deixar. Trieu-la a _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. `omarchy hyprland workspace layout default scrolling` ho configura des d'un terminal.

### Agrupar finestres

Les finestres es poden agrupar amb `Super + G`. Un cop sou en un grup, totes les finestres que inicieu mentre això està actiu pertanyeran al grup. Podeu moure-us entre aquestes finestres agrupades amb `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per anar directament a les finestres agrupades en ordre.

Podeu moure una finestra fora de l'agrupació amb `Super + Alt + G` o desmuntar tot el grup prement `Super + G` de nou. Finalment, podeu moure finestres de fora del grup cap a dins amb `Super + Alt + Arrows`.

### Fer sortir finestres

Podeu fer sortir una finestra de la seva assignació d'espai de treball amb `Super + O`. Això la fixarà com a finestra flotant que us segueix a qualsevol espai de treball on aneu. Ideal per a reproductors de vídeo i similars.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espai de treball Scratchpad

Hi ha un espai de treball scratchpad especial de mida completa que se superposa a l'espai de treball on sou actualment. Accediu al que hi ha amb `Super + S`, i hi col·loqueu finestres amb `Super + Alt + S`.

Funciona bé per a controls o un terminal amb què voleu interactuar ràpidament sense deixar l'espai de treball actual.

### Consola Quake

Finalment, hi ha una consola Quake de mitja alçada que cau sobre l'espai de treball on sou actualment. Commuteu-la amb `Super + the key above Tab` (accent greu en les disposicions dels EUA), i col·loqueu-hi una finestra amb `Super + Shift + the key above Tab`.

La primera vegada que s'obre, inicia el vostre agent per defecte, o us demana que en trieu un si encara no n'heu triat cap. Mentre la consola conté una única finestra, cau com un panell centrat en lloc d'abastar tota la pantalla. Poseu-hi una segona aplicació i torna a l'amplada completa, perquè totes dues tinguin espai per estar una al costat de l'altra.

Per moure una finestra fora tant del scratchpad com de la consola, envieu-la directament a un altre espai de treball amb alguna cosa com `Super + Shift + 1`.

### Cal acostumar-s'hi una mica!

Cal una mica de temps per acostumar-se a navegar per l'escriptori així, però un cop ho feu, us serà difícil tornar a una experiència d'escriptori tradicional controlada amb el ratolí!
