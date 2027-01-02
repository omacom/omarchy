# Captures de pantalla i enregistrament

Tot el que pots capturar de la pantalla penja de la tecla `Print Screen`. Una sola tecla fa una foto, i els modificadors fan un enregistrament, capturen un color o el text dins d'una regió. Si el teu teclat no té cap tecla `Print Screen`, `Super + Ctrl + Alt + C` fa la mateixa captura de pantalla, i `Super + Ctrl + C` obre tot el conjunt com un menú.

| Drecera de teclat | Funció |
| ------ | -------- |
| `Print Screen` | Captura de pantalla |
| `Super + Ctrl + Alt + C` | Captura de pantalla |
| `Alt + Print Screen` | Enregistrament de pantalla (o atura el que està en marxa) |
| `Super + Shift + Ctrl + Alt + C` | Enregistrament de pantalla sense àudio, ometent el menú (torna a prémer per aturar) |
| `Super + Print Screen` | Selector de color |
| `Super + Ctrl + Print Screen` | Extreu text d'una regió |
| `Super + Ctrl + C` | Menú de captura |
| `Super + Ctrl + .` | Transcodifica una imatge o un vídeo |

## Captures de pantalla

Prem `Print Screen` (o `Super + Ctrl + Alt + C`) i Omasnap, l'eina de captures de pantalla d'Omarchy, captura el monitor enfocat abans que aparegui la seva superposició, de manera que res no es mou sota teu mentre apuntes. Arrossega una regió lliure, fes clic en una finestra per capturar-la o fes clic en un espai obert per capturar tot el monitor. Prem `S` abans de dibuixar per capturar una regió amb desplaçament. T'ho has repensat? Torna a prémer la mateixa tecla per tancar Omasnap.

Després de seleccionar una àrea, Omasnap desa la captura, la copia al porta-retalls i mostra una notificació amb la seva miniatura, com fa un enregistrament de pantalla desat. Tria Open per veure la captura desada al teu visor d'imatges, o Edit per anotar-la.

L'editor d'anotacions pot dibuixar fletxes, línies, formes, ressaltats, marcadors numerats, text i redaccions segures. També pot retallar o eliminar una part de la imatge, extreure'n el text i afegir-hi un fons. A l'editor, prem `Return` per copiar i desar el PNG acabat, `Ctrl + C` per copiar-lo sense desar-lo, o `Ctrl + S` per desar-lo sense copiar-lo.

Les captures de pantalla desades van a parar a `~/Pictures/Screenshots` per defecte, amb un nom com ara `screenshot-2026-08-13_14-22-05-firefox.png`. Defineix la variable d'entorn `OMASNAP_SCREENSHOT_DIR` per utilitzar un altre directori. Consulta [les preguntes freqüents](51-faq.md) per saber on cal posar les variables d'entorn. Omasnap crea el directori quan desa la primera captura. Defineix `[output] autosave = false` a `~/.config/omasnap/omasnap.conf` per desactivar el desament automàtic; aleshores les captures només es copien i es mostren en una vista prèvia durant 7 segons que pots mantenir a la pantalla amb el seu botó de fixació o amb `Ctrl + P`.

Des del terminal, `omarchy screenshot` obre la mateixa superposició, i en pots triar el mode inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` o `scroll`. Un segon argument de `copy` o `save` envia la captura directament a aquella destinació. Per editar abans de la sortida, utilitza `omarchy screenshot --editor=overlay` per a un editor a pantalla completa o `omarchy screenshot --editor=window` per a una finestra separada.

### Controlar el selector amb el teclat

Mentre la selecció és oberta, no cal que facis servir el ratolí per a res:

| Tecla | Funció |
| --- | -------- |
| `S` | Activa o desactiva el mode de regió amb desplaçament |
| `Super + Arrow keys` | Mou-te entre finestres en el mode Finestra |
| `Return` | Captura la finestra ressaltada |
| `Ctrl + A` | Captura tot el monitor enfocat |
| `R` | Restaura l'última regió dibuixada en aquesta sessió |
| `Esc` | Tanca Omasnap |

Aquestes dreceres només existeixen mentre Omasnap és obert, així que no poden entrar en conflicte amb res de la teva pròpia configuració.

## Enregistrament de pantalla

`Alt + Print Screen` obre _Trigger > Capture > Screenrecord_, que et pregunta què vols a la banda sonora: sense àudio, àudio de l'escriptori, escriptori més micròfon, o escriptori més micròfon més càmera web. Aquesta última opció només apareix si realment tens una càmera connectada. Tria'n una i el selector d'enregistrament d'Omarchy et permet arrossegar una regió o fer clic en una finestra o un monitor. Per ometre el menú i enregistrar sense àudio immediatament, prem `Super + Shift + Ctrl + Alt + C`.

El resultat és un MP4 a `~/Videos`, anomenat `screenrecording-2026-08-13_14-22-05.mp4`. Defineix `OMARCHY_SCREENRECORD_DIR` per canviar-ho, però tingues en compte que, a diferència del directori de captures de pantalla, aquest ja ha d'existir, o l'enregistrament es negarà a començar.

L'enregistrament funciona amb gpu-screen-recorder, que codifica a la GPU a 60fps i recorre a la CPU si no li queda més remei. Tot allò que sigui més gran que 4K s'enregistra a 4K, de manera que el fitxer es reprodueix a tot arreu. A les GPU que no admet, com les d'Apple Silicon, Omarchy enregistra amb wf-recorder.

Mentre enregistres, apareix un petit indicador a la barra superior. Fes-hi clic per aturar. També pots aturar amb `Alt + Print Screen` de nou, o amb l'entrada _Stop Screenrecording_ a _Trigger > Capture > Screenrecord_, que només apareix mentre realment s'està enregistrant alguna cosa.

Aturar fa una mica d'ordre abans de lliurar-te el fitxer: es retalla el primer fotograma i, si hi ha àudio, se n'iguala la sonoritat (a -14 LUFS) i se silencia el clic del principi. Després apareix una notificació amb una miniatura de l'enregistrament. Tria _Open_ per reproduir el fitxer a Omaview, o _Cut_ per retallar-lo a Omacut.

### Dreceres visibles

Fas un screencast? Activa _Trigger > Toggle > Visible Hotkeys On_ (o executa `omarchy toggle visible-hotkeys`), i cada drecera que premis apareixerà a la pantalla com una fila de tecles. Només es mostren les combinacions amb `Super`, `Ctrl` o `Alt`, mai el que escrius, de manera que una contrasenya no acabarà a l'enregistrament. _Visible Hotkeys Off_ al mateix lloc ho torna a desactivar.

### La superposició de la càmera web

Quan enregistres amb una càmera web, la càmera apareix com una finestra de retrat fixada i retallada a la cantonada inferior dreta del que estiguis enregistrant. Si és damunt d'alguna cosa que necessites, canvia'n la mida sobre la marxa:

| Drecera de teclat | Funció |
| ------ | -------- |
| `Super + Alt + [` | Fes més petita la superposició de la càmera web |
| `Super + Alt + ]` | Fes més gran la superposició de la càmera web |

Hi ha tres mides (petita, mitjana i gran) i les dreceres passen d'una a l'altra. La mitjana és la predeterminada. Són proporcionals a l'enregistrament, de manera que la càmera ocupa la mateixa proporció del fotograma tant si enregistres un monitor de 1080p com un de 6K. I si has enregistrat una regió en lloc de tota una pantalla, la superposició s'ancora a la cantonada d'aquella regió en lloc de la del monitor, de manera que es manté dins del pla.

També pots cridar-ho directament amb `omarchy capture webcam resize small`, o `reset` per tornar a la mitjana.

## Compartir la pantalla en una trucada

Quan prems el botó de compartir en una videotrucada, tant si és a Google Meet, Zoom, Teams o Slack al navegador o com a aplicació web, Omarchy obre el seu propi selector i et pregunta què ha de veure l'altra banda. Segueix el teu tema i mostra una vista prèvia de cada opció.

1. Comença a compartir des de la trucada, de la mateixa manera que ho faries en qualsevol altre sistema.
2. Tria què vols compartir: una de les teves pantalles (aquesta és la pestanya en què s'obre el selector), una sola finestra o una regió que arrosseguis.
3. Fes clic a la vista prèvia. Un sol clic és suficient.

Atura la compartició des de la mateixa trucada.

El mateix selector apareix per a qualsevol altra aplicació que demani capturar la teva pantalla.

## Text, codis QR i colors

`Super + Ctrl + Print Screen` selecciona una regió i posa el text que conté al porta-retalls. Això es tracta a [extracció de text](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ fa el mateix truc amb els codis QR. Selecciona la regió amb el codi a dins, i el valor descodificat va al porta-retalls. Només busca codis QR, no altres codis de barres.

El valor descodificat va al porta-retalls i enlloc més. No s'imprimeix, no és a la notificació i no es queda a [l'historial del porta-retalls](11-unified-clipboard-history.md#clipboard-history). Els codis QR sovint porten secrets, com el codi de configuració de l'autenticació de dos factors, i no vols això en un registre. Enganxar continua funcionant sense problemes.

`Super + Print Screen` (o _Trigger > Capture > Color_) converteix el cursor en un comptagotes. Fes clic en qualsevol cosa a la pantalla i el color va a parar al porta-retalls. Torna a prémer la drecera per sortir-ne sense triar-ne cap.

## Transcodificar abans de compartir

Un enregistrament de pantalla en 4K o un HEIC en brut del teu telèfon sovint és massa gran per enviar-lo sense més. `Super + Ctrl + .` (o _Trigger > Transcode_) ho soluciona. T'ofereix un selector de fitxers difús sobre `~/Pictures` i `~/Videos`, i després et demana un format i una mida.

Les imatges van a jpg o png en qualitat alta, mitjana o baixa, que limiten l'amplada a 3160, 2160 i 1080 píxels. Els vídeos van a mp4 o a un gif animat a 4k, 1080p o 720p. El fitxer convertit s'escriu al costat de l'original amb la resolució al nom (`demo-1080p.mp4`), i el camí es copia al porta-retalls com a URI de fitxer, de manera que pots enganxar-lo directament en una aplicació que accepti fitxers deixats anar.

També funciona des del terminal, si ja saps què vols: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. També hi ha `omarchy transcode ascii`, que converteix una imatge en art ASCII. Aquest és sobretot per a [imatge de marca](42-branding.md).

### Ampliació i transcripció

Dues ordres més utilitzen [models locals](32-ai.md#local-models), de manera que res no surt de la teva màquina:

- `omarchy media upscale photo.png --5k` fa una imatge més gran i la desa al costat de l'original. Configura primer el model amb `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` imprimeix el que es diu en un enregistrament o un vídeo, i `omarchy media transcribe talk.mp4 -o talk.srt` crea subtítols. Configura primer el model amb `omarchy models use best voice`.

## Enviar-ho a algun lloc

Un cop tens el fitxer, `Super + Ctrl + S` obre el menú Share i l'envia a un altre dispositiu de la teva xarxa mitjançant LocalSend. Consulta [LocalSend](20-guis.md#localsend) per a això.
