# GUIs

## Files

Files (Folio) és el gestor de fitxers gràfic. `Super + Shift + F` l'obre, i `Super + Shift + Alt + F` l'obre al directori on es troba el teu terminal, cosa que estalvia molts clics. `Ctrl + L` et permet escriure una ruta, i prémer `Space` sobre qualsevol fitxer el previsualitza a mida completa sense obrir-lo.

Connecta un llapis USB o una targeta SD i es munta automàticament, de manera que apareix directament a la barra lateral. Per a qualsevol cosa més complexa —formatejar una unitat, comprovar l'estat SMART, crear particions— obre _Disks_ des del llançador d'aplicacions (`Super + Space`).

Una unitat xifrada demana la seva contrasenya quan es connecta. Per fer que una es desbloqui sola, afegeix-hi un fitxer de clau amb `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` i posa aquest fitxer de clau a `~/.config/omarchy/drive-keys/<UUID>`, amb el nom de l'UUID que `lsblk -dno UUID /dev/sdX1` mostra per a la partició xifrada, i llegible només per tu (`chmod 600`). Si falta aquest fitxer de clau o és rebutjat, se't demana la contrasenya com sempre.

El doble clic segueix uns valors predeterminats assenyats: les imatges, els vídeos i la música s'obren a Omaview, els PDF a Document Viewer, el Markdown a Omawrite, i el text sense format al teu editor, Plain tret que en triïs un altre a _Setup > Defaults > Editor_.

## Disktree

Quan la unitat s'omple i no tens ni idea de què s'ho està menjant, obre [Disktree](https://github.com/tobi/disktree) des del llançador d'aplicacions (`Super + Space`). Mostra un mapa d'arbre gràfic del teu directori d'inici. Els blocs més grans ocupen més espai; entra als directoris amb el teclat o el ratolí, marca el que ha de desaparèixer, i revisa les teves seleccions abans d'eliminar res. Executa `disktree --disk` per escanejar tot el disc.

## Obsidian

[Obsidian](https://obsidian.md/) és una aplicació per prendre notes gratuïta i molt extensible que fa servir simples fitxers Markdown com a emmagatzematge.

Obsidian és gratuït per a tots els usos, inclòs l'ús personal, comercial i sense ànim de lucre.

Obsidian també ofereix un [complement comercial per sincronitzar](https://obsidian.md/sync) amb aplicacions mòbils a iOS i Android. (https://obsidian.md/pricing).

Obres Obsidian amb `Super + Shift + O`. Per fer servir la sincronització de temes, has de seleccionar el tema `Omarchy` a la configuració.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) és l'aplicació d'escriptura en Markdown d'allò més senzilla d'Omarchy. Sense magatzems, sense connectors, només tu i les paraules.

Obres Omawrite amb `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) és l'editor de text d'allò més senzill d'Omarchy per a fitxers de configuració, amb tecles normals com `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. És l'editor predeterminat a les instal·lacions noves, de manera que és el que obre els fitxers de configuració i de text tret que en triïs un altre a _Setup > Defaults > Editor_.

Obres Plain amb `Super + Shift + N`, o com a _Text Editor_ des del llançador d'aplicacions (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imatges, clips de vídeo i cançons al teu propi ordinador amb els [models locals](17-ai.md#local-models) d'Omarchy. Descriu una imatge i mira com apareix, després modifica-la dient què ha de canviar.

Obres Fantasi des del llançador d'aplicacions (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reprodueix música sense fi del gènere que triïs, creada al teu propi ordinador pel model local de música.

Obres Flowtunes des del llançador d'aplicacions (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) és una eina bàsica d'edició d'imatges ideal per retallar, redimensionar i fer altres manipulacions bàsiques. No esperis una alternativa a Photoshop. Però també té Magic Wand i capes!

Obres Pinta des del llançador d'aplicacions (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) és una aplicació de temes que pot extreure colors d'una imatge de fons i convertir-los en un tema complet i coherent. És la manera més fàcil de [crear el teu propi tema](43-making-your-own-theme.md).

Obres Aether des del llançador d'aplicacions (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) et permet enviar fitxers a altres dispositius de la mateixa xarxa que executin l'aplicació, com l'AirDrop d'Apple. Això sí, és multiplataforma, de manera que pots enviar fitxers cap a i des de Windows, macOS, Android, iOS i, és clar, Linux.

Pots obrir el menú Share amb `Super + Ctrl + S` o a _Trigger > Share_ al menú d'Omarchy. Et dona quatre opcions:

- **Clipboard** envia el que hagis copiat com a fitxer de text. Ideal per portar un enllaç o un fragment al teu telèfon sense enviar-te un correu a tu mateix.
- **File** obre un selector de fitxers on en pots seleccionar diversos alhora.
- **Folder** envia un directori sencer.
- **Receive** obre LocalSend pròpiament dit perquè un altre dispositiu et pugui enviar alguna cosa.

El mateix funciona des del terminal amb `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. No posis la ruta i obtindràs el selector.

També pots enviar directament des del gestor de fitxers: fes clic amb el botó dret sobre qualsevol selecció a Files i comparteix-la amb LocalSend.

El tallafocs d'Omarchy està tancat per defecte excepte pel port de LocalSend, de manera que això funciona d'entrada en una instal·lació nova. Vegeu [seguretat](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) és un paquet ofimàtic complet amb processador de textos, full de càlcul, presentacions, aplicació de dibuix i molt més. És compatible amb fitxers de Microsoft Office, de manera que és una manera excel·lent de poder obrir aquells documents de Word.

Obres LibreOffice des del llançador d'aplicacions (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) és l'aplicació de presentacions d'allò més senzilla d'Omarchy. La teva presentació és un únic fitxer Markdown amb les seves imatges i vídeos al costat: escriu cada diapositiva sota una vista prèvia en directe, arrossega les diapositives per ordenar-les, i després presenta a pantalla completa o exporta a PDF i PowerPoint. Fins i tot adopta el teu tema d'Omarchy.

Obres Hype des del llançador d'aplicacions (`Super + Space`). Prem `?` a dins per veure totes les dreceres.

## Signed

[Signed](https://github.com/omacom/signed) és la manera d'allò més senzilla d'Omarchy de signar PDF i omplir-los. Posa la teva signatura desada, text i la data d'avui on vulguis d'una pàgina, després desa una còpia signada al costat de l'original. Vegeu [Com omplir PDF](27-filling-out-pdfs.md) per saber com fer-ho.

Obres Signed des del llançador d'aplicacions (`Super + Space`), o obre-hi un PDF des del gestor de fitxers.

## Game Vibes

Game Vibes, al llançador d'aplicacions (`Super + Space`), és on viuen els petits jocs d'Omarchy: Checkmate, un joc d'escacs en 3D contra un amic o l'oponent integrat; Cards, el solitari Klondike; Death Wish, un joc de plataformes de precisió píxel a píxel de deu sales plenes de punxes i serres; i Neon Swarm, un joc de trets arcade. Cadascun és una única pàgina web que segueix el teu tema. Tria'n un amb les fletxes i `Enter`, i torna a la llista amb `Esc` des de la pantalla de títol d'un joc o `Q` mentre està en pausa. S'obre a pantalla completa: `Super + F` el converteix en una finestra, i `Super + W` el tanca. Prem `N` a la llista per començar una partida nova amb el teu agent, o `V` sobre un joc per obrir-lo amb el xat de l'agent al costat i continuar treballant-hi en directe.

Els jocs que crees amb un agent també apareixen aquí: tria _Make something cool → Game_ al panell d'agents i descriu-ne un, o anomena un joc que ja sigui a Game Vibes per continuar treballant-hi. L'agent el copia a `~/Games/vibes`, on és teu per modificar-lo, i l'obre quan ha acabat. Pots fer aquesta còpia tu mateix amb `omarchy games vibes copy <game>`. Un joc que comparteix algú altre s'instal·la com un tema: tria _Install > Gaming > Game Vibes_ i enganxa la seva adreça git, o executa `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ en torna a treure un, i _Update > Game Vibes Games_ n'obté versions noves. Els jocs fan servir la còpia de three.js que ve amb Omarchy, de manera que hi pots jugar sense connexió.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) és la calculadora d'allò més senzilla d'Omarchy, que s'obre en una finestra flotant.

Obres Omacalc amb `Super + Shift + Q` (o la tecla de calculadora, si el teu teclat en té una).

## Signal

[Signal](https://signal.org/) és el pioner de la missatgeria xifrada E2E, i una opció de comunicació excel·lent per a qui prefereixi no passar per un dels grans conglomerats tecnològics.

Obres Signal amb `Super + Shift + G`. No forma part de la instal·lació base, de manera que la primera vegada que premis això, Omarchy t'oferirà instal·lar-lo (també és a _Install > Service_ al menú d'Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) és el visualitzador d'imatges i reproductor multimèdia d'allò més senzill d'Omarchy: una finestra per a les teves fotos, vídeos i música. Obre una foto i les tecles de fletxa recorren la resta de la seva carpeta, `N` i `P` ho fan per a qualsevol cosa, i `Ctrl + M` mostra tota la carpeta com una graella. També mostra fotos HEIC, AVIF i JPEG XL, i reprèn on ho vas deixar en qualsevol cosa llarga.

Prem `F` per a pantalla completa, `E` per editar una imatge a Omasnap o retallar un vídeo a Omacut, `Ctrl + P` per imprimir una imatge, i `Delete` per moure un fitxer a la Paperera (`Ctrl + Z` el torna). Prem `?` a dins per veure totes les dreceres.

Obres Omaview com a _Media Viewer_ des del llançador d'aplicacions (`Super + Space`), o simplement fes doble clic sobre una imatge, un vídeo o una cançó al gestor de fitxers.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) és el retallador de vídeos d'allò més senzill d'Omarchy. Quan només cal tallar el principi i el final d'un clip, supera de llarg obrir un editor de vídeo complet.

Obres Omacut des del llançador d'aplicacions (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) és l'enregistrador de càmera web d'allò més senzill d'Omarchy. Tria la càmera i el micròfon una vegada, després prem `Space` per enregistrar, i una altra vegada per posar en pausa i reprendre la mateixa presa. Sempre enregistra a la resolució més alta de la teva càmera, amb un indicador de nivell del micròfon en directe perquè puguis comprovar els teus nivells abans de començar.

Atura la presa i s'obre de seguida en un editor integrat. Fes doble clic sobre un clip per dividir-lo, arrossega els controls per retallar cada peça, i elimina les parts que no vols. Després desa-ho com a MP4. El teu enregistrament original es conserva fins que el descartis, de manera que sempre pots tornar i retallar-lo d'una altra manera.

Obres Monologue des del llançador d'aplicacions (`Super + Space`).
