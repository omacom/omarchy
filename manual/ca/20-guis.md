# Aplicacions d'escriptori

Aquestes són les aplicacions gràfiques que inclou Omarchy, per a les coses que prefereixes no fer en un terminal. La majoria s'inicien des del menú d'Omarchy (`Super + Space`, després escriu el nom), i les que faràs servir cada dia tenen la seva pròpia drecera. Els navegadors tenen [el seu propi capítol](18-browsers.md), com també el tenen les [aplicacions web](19-web-apps.md) i les [aplicacions de terminal](29-tuis.md).

## Fitxers i discos

### Files

Files (Folio) és el gestor de fitxers gràfic. `Super + Shift + F` l'obre, i `Super + Shift + Alt + F` l'obre al directori on es troba el teu terminal, cosa que estalvia molts clics. `Ctrl + L` et permet escriure una ruta, i prémer `Space` sobre qualsevol fitxer el previsualitza a mida completa sense obrir-lo.

![Files que mostra la carpeta Pictures en columnes amb una previsualització i els detalls de la imatge seleccionada](images/guis-folio.webp)

Connecta una memòria USB o una targeta SD i es munta automàticament, de manera que simplement apareix a la barra lateral. Per a qualsevol cosa més complexa — formatar una unitat, comprovar l'estat SMART, crear particions — inicia _Disks_ des del menú d'Omarchy (`Super + Space`). SMART és l'informe d'estat de la pròpia unitat.

Una unitat xifrada demana la seva contrasenya quan es connecta. Per fer que una es desbloqui sola:

1. Afegeix-li un fitxer de clau amb `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Troba l'UUID de la partició xifrada amb `lsblk -dno UUID /dev/sdX1`.
3. Posa el fitxer de clau a `~/.config/omarchy/drive-keys/<UUID>`, llegible només per tu (`chmod 600`).

Si aquest fitxer de clau falta o és rebutjat, se't demana la contrasenya com sempre.

En fer doble clic s'apliquen opcions per defecte sensates: les imatges, els vídeos i la música s'obren a Omaview, els PDF a Document Viewer, el Markdown a Omawrite, i el text pla al teu editor, Plain tret que en triïs un altre a _Setup > Defaults > Editor_.

#### Altres ordinadors, recursos compartits de xarxa i telèfons

Les màquines de la teva xarxa [Tailscale](36-networking.md#tailscale) apareixen soles a la barra lateral de Files, i s'obren mitjançant SFTP. És la manera més fàcil d'accedir als teus propis ordinadors.

Un recurs compartit de Windows o un NAS requereix primer una ordre en un terminal. Omarchy inclou el que cal per muntar-los, però Files no té cap botó per fer-ho:

```
gio mount smb://nas.local/photos
```

Demana un nom d'usuari i una contrasenya si el recurs compartit els vol. El recurs compartit apareix llavors com una carpeta a `/run/user/$UID/gvfs/`, que pots obrir a Files prement `Ctrl + L` i escrivint aquella ruta, i fixar amb `Ctrl + P` perquè la propera vegada sigui a un clic. NFS funciona de la mateixa manera amb `nfs://server/path`. `gio mount -u smb://nas.local/photos` el desconnecta.

Un telèfon Android funciona de la mateixa manera amb un cable USB. Configura el telèfon a _File transfer_ quan et pregunti per a què és el cable, després executa `gio mount -li` per veure'n l'adreça (comença amb `mtp://`), munta-la amb `gio mount`, i el seu emmagatzematge apareix a la mateixa carpeta.

Els iPhone no són compatibles amb cable. Fes servir [LocalSend](#localsend) en lloc d'això, que funciona amb qualsevol telèfon a la mateixa Wi-Fi i no necessita cap cable.

#### Obrir un fitxer en una aplicació diferent

Per obrir un fitxer en una cosa diferent de l'opció per defecte, fes-hi clic amb el botó dret a Files (o prem `Alt + Enter`) i tria obrir-lo amb una altra aplicació.

El navegador, el terminal i l'editor es trien a _Setup > Defaults_ al menú d'Omarchy, i totes les aplicacions segueixen aquesta elecció.

Per a qualsevol altre tipus de fitxer, canvies l'opció per defecte des d'un terminal. Diguem que vols que els PDF s'obrin a Chrome en lloc de Document Viewer:

1. Pregunta quin tipus de fitxer és: `xdg-mime query filetype ~/Documents/report.pdf` respon `application/pdf`.
2. Troba el nom de l'aplicació: `ls /usr/share/applications ~/.local/share/applications` enumera totes les aplicacions com a fitxers `.desktop`, i el de Chrome és `google-chrome.desktop`.
3. Junta les dues coses: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra què hi ha configurat ara mateix.

### Disktree

Quan la unitat s'omple i no tens ni idea de què se l'està menjant, inicia [Disktree](https://github.com/tobi/disktree) des del menú d'Omarchy (`Super + Space`). Mostra un mapa d'arbre gràfic del teu directori personal. Els blocs més grans ocupen més espai; entra als directoris amb el teclat o el ratolí, marca el que ha de desaparèixer, i revisa les teves seleccions abans d'eliminar res. Executa `disktree --disk` per escanejar tot el disc.

## Escriptura i oficina

### Plain

[Plain](https://github.com/omacom/plain) és l'editor de text propi d'Omarchy, senzillíssim, per a fitxers de configuració, amb tecles normals com `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. És l'editor per defecte en les instal·lacions noves, de manera que és el que obre els fitxers de configuració i de text tret que en triïs un altre a _Setup > Defaults > Editor_.

![Plain editant un fitxer de configuració Lua amb una llista de fitxers a la barra lateral](images/guis-plain.webp)

Inicies Plain amb `Super + Shift + N`, o com a _Text Editor_ mitjançant el menú d'Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) és l'aplicació d'escriptura Markdown pròpia d'Omarchy, senzillíssima. Sense bovedes, sense complements, només tu i les paraules.

Inicies Omawrite amb `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) és una aplicació per prendre notes gratuïta i molt extensible que fa servir fitxers Markdown simples per a l'emmagatzematge.

Obsidian és gratuït per a tots els usos, inclosos l'ús personal, comercial i sense ànim de lucre. També ofereix un [complement comercial per a la sincronització](https://obsidian.md/sync) amb aplicacions mòbils a iOS i Android (consulta els [preus](https://obsidian.md/pricing)).

Inicies Obsidian amb `Super + Shift + O`. Perquè segueixi el teu tema d'Omarchy, selecciona el tema Omarchy mitjançant _Appearance > Themes_ dins de l'aplicació.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) és un paquet ofimàtic complet amb processador de textos, full de càlcul, presentacions, aplicació de dibuix i més. És compatible amb fitxers de Microsoft Office, de manera que és una manera excel·lent de poder obrir aquells documents de Word.

Inicies LibreOffice mitjançant el menú d'Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) és l'aplicació de presentacions pròpia d'Omarchy. La teva presentació és un únic fitxer Markdown amb les seves imatges i vídeos al costat: escriu cada diapositiva a sota d'una previsualització en directe, arrossega les diapositives per ordenar-les, després presenta a pantalla completa o exporta a PDF i PowerPoint. Fins i tot adopta el teu tema d'Omarchy.

![Hype editant una diapositiva, amb miniatures de diapositives a l'esquerra i el Markdown de la diapositiva a sota de la previsualització](images/guis-hype.webp)

Inicies Hype mitjançant el menú d'Omarchy (`Super + Space`). Prem `?` dins de l'aplicació per veure totes les dreceres.

### Signed

[Signed](https://github.com/omacom/signed) és la manera pròpia d'Omarchy de signar PDF i emplenar-los. Posa la teva signatura desada, text i la data d'avui a qualsevol lloc d'una pàgina, després desa una còpia signada al costat de l'original. Consulta [Emplenar PDF](21-filling-out-pdfs.md) per saber com fer-ho.

![Signed amb un contracte de lloguer emplenat amb dates i una signatura](images/guis-signed.webp)

Inicies Signed mitjançant el menú d'Omarchy (`Super + Space`), o obre-hi un PDF des del gestor de fitxers.

## Imatges, vídeo i música

### Omaview

[Omaview](https://github.com/omacom/omaview) és el visualitzador d'imatges i reproductor multimèdia propi d'Omarchy: una finestra per a les teves fotos, vídeos i música. Obre una foto i les tecles de fletxa recorren la resta de la seva carpeta, `N` i `P` ho fan per a qualsevol cosa, i `Ctrl + M` mostra tota la carpeta com una quadrícula. També mostra fotos HEIC, AVIF i JPEG XL, i reprèn on ho vas deixar en qualsevol cosa llarga.

![Omaview que mostra una carpeta d'imatges com una quadrícula de miniatures](images/guis-omaview.webp)

Prem `F` per a la pantalla completa, `E` per editar una imatge a Omasnap o retallar un vídeo a Omacut, `Ctrl + P` per imprimir una imatge, i `Delete` per moure un fitxer a la Paperera (`Ctrl + Z` el torna a portar). Prem `?` dins de l'aplicació per veure totes les dreceres.

Inicies Omaview com a _Media Viewer_ mitjançant el menú d'Omarchy (`Super + Space`), o simplement fes doble clic en una imatge, un vídeo o una cançó al gestor de fitxers.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) és el retallador de vídeo propi d'Omarchy. Quan tot el que necessites és tallar el principi i el final d'un clip, supera de llarg engegar un editor de vídeo complet.

Inicies Omacut mitjançant el menú d'Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) és la gravadora de càmera web pròpia d'Omarchy. Tria la càmera i el micròfon una vegada, després prem `Space` per gravar, i una altra vegada per posar en pausa i reprendre la mateixa presa. Sempre grava amb la resolució més alta de la teva càmera, amb un mesurador de micròfon en directe perquè puguis comprovar els nivells abans de començar.

Atura la presa i s'obre de seguida en un editor integrat. Fes doble clic en un clip per dividir-lo, arrossega les nanses per retallar cada fragment, i elimina les parts que no vols. Després desa'l com a MP4. La gravació original es conserva fins que la descartes, de manera que sempre pots tornar i tallar-la d'una altra manera.

Inicies Monologue mitjançant el menú d'Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) és una eina bàsica d'edició d'imatges que és excel·lent per retallar, redimensionar i fer altres manipulacions bàsiques. Simplement no esperis una alternativa a Photoshop. Però encara té Magic Wand i capes!

Inicies Pinta mitjançant el menú d'Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imatges, clips de vídeo i cançons a la teva pròpia màquina amb els [models locals](32-ai.md#local-models) d'Omarchy. Descriu una imatge i mira com apareix, després canvia-la dient què hauria de canviar.

![Fantasi que mostra una imatge generada amb resultats anteriors en una columna lateral](images/guis-fantasi.webp)

Inicies Fantasi mitjançant el menú d'Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reprodueix música sense fi del gènere que triïs, creada a la teva pròpia màquina pel model de música local.

![Flowtunes reproduint una melodia lo-fi amb una forma d'ona i controls de reproducció](images/guis-flowtunes.webp)

Inicies Flowtunes mitjançant el menú d'Omarchy (`Super + Space`).

## Compartició i missatgeria

### LocalSend

[LocalSend](https://localsend.org/) et permet enviar fitxers a altres dispositius de la mateixa xarxa que executin l'aplicació, com l'AirDrop d'Apple. Tanmateix, és multiplataforma, de manera que pots enviar fitxers cap a i des de Windows, macOS, Android, iOS i, és clar, Linux.

Pots obrir el menú Share amb `Super + Ctrl + S` o a _Trigger > Share_ al menú d'Omarchy. Et dona quatre opcions:

- **Clipboard** envia tot el que hagis copiat com a fitxer de text. Excel·lent per fer arribar un enllaç o un fragment al teu telèfon sense enviar-te un correu electrònic a tu mateix.
- **File** obre un selector de fitxers on en pots seleccionar diversos alhora.
- **Folder** envia un directori sencer.
- **Receive** obre LocalSend pròpiament perquè un altre dispositiu pugui enviar-te alguna cosa.

El mateix funciona des del terminal amb `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Deixa la ruta de banda i obtindràs el selector.

També pots enviar directament des del gestor de fitxers: fes clic amb el botó dret en qualsevol selecció a Files i comparteix-la amb LocalSend.

El tallafoc d'Omarchy està tancat per defecte excepte pel port de LocalSend, de manera que això funciona immediatament en una instal·lació nova. Consulta [seguretat](49-security.md).

### Signal

[Signal](https://signal.org/) és el pioner de la missatgeria xifrada d'extrem a extrem, i una excel·lent opció de comunicació per a qualsevol que prefereixi no passar per un dels grans conglomerats tecnològics.

Inicies Signal amb `Super + Shift + G`. No forma part de la instal·lació base, de manera que la primera vegada que prems això, Omarchy s'oferirà a instal·lar-lo per tu (també és a _Install > Service_ al menú d'Omarchy).

## Utilitats i jocs

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) és la calculadora pròpia d'Omarchy, que s'obre en una finestra flotant.

Inicies Omacalc amb `Super + Shift + Q` (o la tecla de calculadora, si el teu teclat en té una).

### Aether

[Aether](https://github.com/bjarneo/aether) és una aplicació de temes que pot extreure colors d'una imatge de fons i convertir-los en un tema complet i coherent. És la manera més fàcil de [crear el teu propi tema](43-making-your-own-theme.md).

Inicies Aether mitjançant el menú d'Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, al menú d'Omarchy (`Super + Space`), és on viuen els petits jocs d'Omarchy. Cadascun és una única pàgina web que segueix el teu tema:

![El llançador de Game Vibes amb Cards seleccionat i més jocs a la dreta](images/guis-game-vibes.webp)

- **Checkmate** és un joc d'escacs en 3D contra un amic o l'oponent integrat.
- **Cards** és el solitari Klondike.
- **Death Wish** és un joc de plataformes de precisió al píxel de deu sales plenes de punxes i serres.
- **Neon Swarm** és un joc de trets arcade.

Game Vibes s'obre a pantalla completa: `Super + F` el converteix en una finestra, i `Super + W` el tanca.

| Tecla | Funció |
| --- | --- |
| Fletxes i `Return` | Tria un joc |
| `Esc` des de la pantalla de títol d'un joc, o `Q` mentre està en pausa | Torna a la llista |
| `N` a la llista | Comença un joc nou amb el teu [agent](32-ai.md) |
| `V` en un joc | Obre'l amb el xat de l'agent al costat i continua treballant-hi en directe |

Els jocs que crees amb un agent també apareixen aquí: tria _Make something cool > Game_ al panell d'agents i descriu-ne un, o anomena un joc que ja sigui a Game Vibes per continuar treballant-hi. L'agent el copia a `~/Games/vibes`, on és teu per canviar-lo, i l'obre quan ha acabat. Pots fer aquesta còpia tu mateix amb `omarchy games vibes copy <game>`.

Un joc que algú altre comparteix s'instal·la com un tema: tria _Install > Gaming > Game Vibes_ i enganxa la seva adreça git, o executa `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ en torna a treure un, i _Update > Game Vibes Games_ n'obté versions noves. Els jocs fan servir la còpia de three.js que ve amb Omarchy, de manera que hi pots jugar sense connexió.
