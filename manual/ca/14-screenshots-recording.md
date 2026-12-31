# Captures de pantalla i gravació

Tot el que pots agafar de la pantalla penja de la tecla `Print Screen`. Una tecla per si sola fa una foto, i els modificadors fan una gravació, un color o el text de dins d'una regió. Si el teu teclat no té cap tecla `Print Screen`, `Super + Ctrl + Alt + C` fa la mateixa captura de pantalla, i `Super + Ctrl + C` obre tot el conjunt com un menú.

| Tecla ràpida | Funció |
| ------ | -------- |
| `Print Screen` | Captura de pantalla |
| `Super + Ctrl + Alt + C` | Captura de pantalla |
| `Alt + Print Screen` | Gravació de pantalla (o atura la que està en marxa) |
| `Super + Shift + Ctrl + Alt + C` | Gravació de pantalla sense àudio, saltant-te el menú (premeu-la de nou per aturar-la) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extreu text d'una regió |
| `Super + Ctrl + C` | Menú de captura |
| `Super + Ctrl + .` | Transcodifica una imatge o un vídeo |

## Captures de pantalla

Prem `Print Screen` (o `Super + Ctrl + Alt + C`) i Omasnap, l'eina de captures de pantalla d'Omarchy, captura el monitor enfocat abans que aparegui la seva superposició, així res no es mou sota teu mentre apuntes. Arrossega una regió de forma lliure, fes clic a una finestra per capturar-la, o fes clic en un espai obert per capturar tot el monitor. Prem `S` abans de dibuixar per capturar una regió amb desplaçament. T'ho has repensat? Prem la mateixa tecla de nou per descartar Omasnap.

Després que seleccionis una àrea, Omasnap desa la captura, la copia al porta-retalls i mostra una notificació amb la seva miniatura, com fa una gravació de pantalla desada. Tria Open per veure la captura desada al teu visualitzador d'imatges, o Edit per anotar-la.

L'editor d'anotacions pot dibuixar fletxes, línies, formes, ressaltats, marcadors numerats, text i redaccions segures. També pot retallar o tallar una part de la imatge, extreure'n el text i afegir-hi un fons. A l'editor, prem `Return` per copiar i desar el PNG acabat, `Ctrl + C` per copiar-lo sense desar-lo, o `Ctrl + S` per desar-lo sense copiar-lo.

Les captures de pantalla desades van a parar a `~/Pictures/Screenshots` per defecte, amb un nom com ara `screenshot-2026-08-13_14-22-05-firefox.png`. Defineix la variable d'entorn `OMASNAP_SCREENSHOT_DIR` per fer servir un altre directori. Consulta [les FAQ](51-faq.md) per saber on posar les variables d'entorn. Omasnap crea el directori quan desa la primera captura. Defineix `[output] autosave = false` a `~/.config/omasnap/omasnap.conf` per desactivar el desament automàtic; aleshores les captures només es copien, i es mostren en una vista prèvia durant 7 segons que pots mantenir a la pantalla amb el seu botó de fixació o amb `Ctrl + P`.

Des del terminal, `omarchy screenshot` obre la mateixa superposició, i en pots triar el mode inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` o `scroll`. Un segon argument de `copy` o `save` envia la captura directament a aquella destinació. Per editar-la abans de la sortida, fes servir `omarchy screenshot --editor=overlay` per a un editor a pantalla completa o `omarchy screenshot --editor=window` per a una finestra separada.

### Controlar el selector des del teclat

Mentre la selecció està oberta, no cal que facis servir el ratolí per a res:

| Tecla | Funció |
| --- | -------- |
| `S` | Activa o desactiva el mode de regió amb desplaçament |
| `Super + Arrow keys` | Mou-te entre finestres en mode Finestra |
| `Return` | Captura la finestra ressaltada |
| `Ctrl + A` | Captura tot el monitor enfocat |
| `R` | Restaura l'última regió dibuixada en aquesta sessió |
| `Esc` | Descarta Omasnap |

Aquestes assignacions només existeixen mentre Omasnap està obert, així que no poden entrar en conflicte amb res de la teva pròpia configuració.

## Gravació de pantalla

`Alt + Print Screen` obre _Trigger > Capture > Screenrecord_, que et pregunta què vols a la banda sonora: sense àudio, àudio de l'escriptori, escriptori més micròfon, o escriptori més micròfon més càmera web. Aquesta última opció només apareix si tens realment una càmera connectada. Tria'n una i el selector de gravació d'Omarchy et deixa arrossegar una regió o fer clic a una finestra o un monitor. Per saltar-te el menú i gravar sense àudio immediatament, prem `Super + Shift + Ctrl + Alt + C`.

El resultat és un MP4 a `~/Videos`, anomenat `screenrecording-2026-08-13_14-22-05.mp4`. Defineix `OMARCHY_SCREENRECORD_DIR` per canviar-ho, però tingues en compte que, a diferència del directori de captures de pantalla, aquest ja ha d'existir, o la gravació es nega a començar.

La gravació funciona amb gpu-screen-recorder, que codifica a la GPU a 60fps i recorre a la CPU si li cal. Tot el que sigui més gran que 4K es grava a 4K, així el fitxer es reprodueix a tot arreu. En les GPU que no admet, com les d'Apple Silicon, Omarchy grava amb wf-recorder en lloc seu.

Mentre graves, apareix un petit indicador a la barra superior. Fes-hi clic per aturar-ho. També ho pots aturar amb `Alt + Print Screen` de nou, o amb l'entrada _Stop Screenrecording_ a _Trigger > Capture > Screenrecord_, que només apareix mentre realment s'està gravant alguna cosa.

En aturar-se fa una mica d'endreça abans de lliurar-te el fitxer: es retalla el primer fotograma i, si hi ha àudio, se n'iguala la sonoritat (a -14 LUFS) i se silencia l'espetec del principi de tot. Després apareix una notificació amb una miniatura de la gravació. Tria _Open_ per reproduir el fitxer a Omaview, o _Cut_ per retallar-lo a Omacut.

### Tecles ràpides visibles

Fas un screencast? Activa _Trigger > Toggle > Visible Hotkeys On_ (o executa `omarchy toggle visible-hotkeys`), i cada tecla ràpida que prems apareix a la pantalla com una fila de tecles. Només es mostren les combinacions amb `Super`, `Ctrl` o `Alt`, mai el que escrius, així que una contrasenya no acabarà a la gravació. _Visible Hotkeys Off_, al mateix lloc, ho desactiva de nou.

### La superposició de la càmera web

Quan graves amb una càmera web, la càmera apareix com una finestra vertical fixada i retallada a la cantonada inferior dreta del que estiguis gravant. Si queda a sobre d'alguna cosa que necessites, redimensiona-la sobre la marxa:

| Tecla ràpida | Funció |
| ------ | -------- |
| `Super + Alt + [` | Fes més petita la superposició de la càmera web |
| `Super + Alt + ]` | Fes més gran la superposició de la càmera web |

Hi ha tres mides (petita, mitjana i gran) i les tecles ràpides fan passos entre elles. La mitjana és la predeterminada. Són proporcionals a la gravació, així que la càmera ocupa la mateixa proporció del fotograma tant si graves un monitor de 1080p com un de 6K. I si has gravat una regió en lloc de tota una pantalla, la superposició s'ancora a la cantonada d'aquella regió en lloc de la del monitor, així es queda dins de la captura.

També ho pots cridar directament amb `omarchy capture webcam resize small`, o `reset` per tornar a la mitjana.

## Compartir la pantalla en una trucada

Quan prems el botó de compartir en una videotrucada, tant si és a Google Meet, Zoom, Teams o Slack al navegador o com a aplicació web, Omarchy obre el seu propi selector i et pregunta què ha de veure l'altra part. Segueix el teu tema i mostra una vista prèvia de cada opció.

1. Comença a compartir des de la trucada, de la mateixa manera que ho faries en qualsevol altre sistema.
2. Tria què vols compartir: una de les teves pantalles (aquesta és la pestanya en què s'obre el selector), una sola finestra o una regió que arrosseguis.
3. Fes clic a la vista prèvia. Amb un clic n'hi ha prou.

Atura l'ús compartit des de la trucada mateixa.

El mateix selector apareix per a qualsevol altra aplicació que demani capturar la teva pantalla.

## Text, codis QR i colors

`Super + Ctrl + Print Screen` selecciona una regió i posa el text que hi ha al porta-retalls. Això es tracta a [l'extracció de text](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ fa el mateix truc per als codis QR. Selecciona la regió amb el codi i el valor descodificat va al porta-retalls. Només busca codis QR, no altres codis de barres.

El valor descodificat va al porta-retalls i enlloc més. No s'imprimeix, no és a la notificació i no es queda a l'[historial del porta-retalls](11-unified-clipboard-history.md#clipboard-history). Els codis QR solen portar secrets, com el codi de configuració de l'autenticació de dos factors, i no vols això en un registre. Enganxar continua funcionant sense problemes.

`Super + Print Screen` (o _Trigger > Capture > Color_) converteix el cursor en un comptagotes. Fes clic a qualsevol cosa de la pantalla i el color va a parar al porta-retalls. Prem la tecla ràpida de nou per fer marxa enrere sense triar-ne cap.

## Transcodificar abans de compartir

Una gravació de pantalla en 4K o un HEIC en brut del teu telèfon sovint són massa grans per enviar-los sense més. `Super + Ctrl + .` (o _Trigger > Transcode_) ho soluciona. T'ofereix un selector de fitxers difús sobre `~/Pictures` i `~/Videos`, i després et demana un format i una mida.

Les imatges van a jpg o png en qualitat alta, mitjana o baixa, que limiten l'amplada a 3160, 2160 i 1080 píxels. Els vídeos van a mp4 o a un gif animat a 4k, 1080p o 720p. El fitxer convertit s'escriu al costat de l'original amb la resolució al nom (`demo-1080p.mp4`), i el camí es copia al porta-retalls com a URI de fitxer, així el pots enganxar directament en una aplicació que accepti fitxers deixats anar.

També funciona des del terminal, si ja saps què vols: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. També hi ha `omarchy transcode ascii`, que converteix una imatge en art ASCII. Aquest és sobretot per a [el branding](42-branding.md).

## Enviar-ho a algun lloc

Un cop tens el fitxer, `Super + Ctrl + S` obre el menú Share i l'envia a un altre dispositiu de la teva xarxa via LocalSend. Consulta [LocalSend](20-guis.md#localsend) per a això.
