# Aplicacions d'escriptori

Aquestes són les aplicacions gràfiques que inclou Omarchy, per a les coses que preferiu no fer en un terminal. La majoria s'inicien des del menú d'Omarchy (`Super + Space` i després escriviu-ne el nom), i les que fareu servir cada dia tenen una drecera pròpia. Els navegadors tenen [el seu propi capítol](18-browsers.md), igual que les [aplicacions web](19-web-apps.md) i les [aplicacions de terminal](29-tuis.md).

## Fitxers i discs

### Files

Files (Folio) és el gestor de fitxers gràfic. `Super + Shift + F` l'obre, i `Super + Shift + Alt + F` l'obre en el directori on és el vostre terminal, cosa que estalvia molts clics. `Ctrl + L` us permet escriure una ruta, i prémer `Space` sobre qualsevol fitxer el previsualitza a mida completa sense obrir-lo.

![Files mostrant la carpeta Pictures en columnes amb una previsualització i els detalls de la imatge seleccionada](images/guis-folio.webp)

Connecteu una memòria USB o una targeta SD i es munta automàticament, de manera que apareix directament a la barra lateral. Per a qualsevol cosa més complexa —formatejar una unitat, comprovar l'estat SMART o crear particions— inicieu _Disks_ des del menú d'Omarchy (`Super + Space`). SMART és l'informe de salut de la mateixa unitat.

Una unitat xifrada demana la seva contrasenya quan es connecta. Per fer que una es desbloqui sola:

1. Afegiu-hi un fitxer de clau amb `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Trobeu l'UUID de la partició xifrada amb `lsblk -dno UUID /dev/sdX1`.
3. Poseu el fitxer de clau a `~/.config/omarchy/drive-keys/<UUID>`, llegible només per vosaltres (`chmod 600`).

Si aquest fitxer de clau falta o és rebutjat, se us demanarà la contrasenya com sempre.

El doble clic segueix uns valors predeterminats sensats: les imatges, els vídeos i la música s'obren a Omaview, els PDF a Document Viewer, el Markdown a Omawrite i el text sense format al vostre editor, Plain, llevat que en trieu un altre a _Setup > Defaults > Editor_.

#### Altres ordinadors, recursos compartits de xarxa i telèfons

Les màquines de la vostra xarxa [Tailscale](36-networking.md#tailscale) apareixen soles a la barra lateral de Files i s'obren mitjançant SFTP. És la manera més fàcil d'arribar als vostres propis ordinadors.

Un recurs compartit de Windows o un NAS necessita primer una ordre en un terminal. Omarchy inclou el que cal per muntar-los, però Files no té cap botó per fer-ho:

```
gio mount smb://nas.local/photos
```

Demana un nom d'usuari i una contrasenya si el recurs compartit els vol. El recurs compartit apareix llavors com una carpeta dins de `/run/user/$UID/gvfs/`, que podeu obrir a Files prement `Ctrl + L` i escrivint aquesta ruta, i fixar amb `Ctrl + P` perquè el proper cop sigui amb un sol clic. NFS funciona de la mateixa manera amb `nfs://server/path`. `gio mount -u smb://nas.local/photos` el desconnecta.

Un telèfon Android funciona de la mateixa manera amb un cable USB. Configureu el telèfon a _File transfer_ quan pregunti per a què és el cable i després executeu `gio mount -li` per veure'n l'adreça (comença per `mtp://`), munteu-la amb `gio mount` i el seu emmagatzematge apareixerà a la mateixa carpeta.

Els iPhone no són compatibles mitjançant un cable. Feu servir [LocalSend](#localsend), que funciona amb qualsevol telèfon a la mateixa Wi-Fi i no necessita cap cable.

#### Obrir un fitxer en una aplicació diferent

Per obrir un fitxer en una aplicació diferent de la predeterminada, feu-hi clic amb el botó dret a Files (o premeu `Alt + Enter`) i trieu obrir-lo amb una altra aplicació.

El navegador, el terminal i l'editor es trien a _Setup > Defaults_ al menú d'Omarchy, i totes les aplicacions segueixen aquesta elecció.

Per a qualsevol altre tipus de fitxer, el valor predeterminat es canvia des d'un terminal. Diguem que voleu que els PDF s'obrin a Chrome en comptes de Document Viewer:

1. Pregunteu de quin tipus de fitxer es tracta: `xdg-mime query filetype ~/Documents/report.pdf` respon `application/pdf`.
2. Trobeu el nom de l'aplicació: `ls /usr/share/applications ~/.local/share/applications` enumera totes les aplicacions com a fitxers `.desktop`, i el de Chrome és `google-chrome.desktop`.
3. Junteu les dues coses: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra què hi ha configurat ara mateix.

### Disktree

Quan la unitat s'omple i no teniu ni idea de què se l'està menjant, inicieu [Disktree](https://github.com/tobi/disktree) des del menú d'Omarchy (`Super + Space`). Mostra un mapa d'arbre gràfic del vostre directori personal. Els blocs més grans ocupen més espai; entreu als directoris amb el teclat o el ratolí, marqueu el que ha de desaparèixer i reviseu les vostres seleccions abans d'eliminar res. Executeu `disktree --disk` per escanejar tot el disc.

## Escriptura i oficina

### Plain

[Plain](https://github.com/omacom/plain) és l'editor de text propi d'Omarchy, senzillíssim, per a fitxers de configuració, amb tecles normals com `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. És l'editor predeterminat en les instal·lacions noves, així que és el que obre els fitxers de configuració i de text llevat que en trieu un altre a _Setup > Defaults > Editor_.

![Plain editant un fitxer de configuració Lua amb una llista de fitxers a la barra lateral](images/guis-plain.webp)

Inicieu Plain amb `Super + Shift + N`, o com a _Text Editor_ mitjançant el menú d'Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) és l'aplicació d'escriptura Markdown pròpia d'Omarchy, senzillíssima. Sense contenidors, sense complements, només vosaltres i les paraules.

Inicieu Omawrite amb `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) és una aplicació de presa de notes gratuïta i molt extensible que fa servir fitxers Markdown senzills com a emmagatzematge.

Obsidian és gratuït per a tots els usos, inclosos l'ús personal, comercial i sense ànim de lucre. També ofereix un [complement comercial per a la sincronització](https://obsidian.md/sync) amb aplicacions mòbils a iOS i Android (vegeu els [preus](https://obsidian.md/pricing)).

Inicieu Obsidian amb `Super + Shift + O`. Per fer que segueixi el vostre tema d'Omarchy, seleccioneu el tema d'Omarchy mitjançant _Appearance > Themes_ dins de l'aplicació.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) és un paquet ofimàtic complet amb processador de textos, full de càlcul, presentacions, aplicació de dibuix i molt més. És compatible amb fitxers de Microsoft Office, de manera que és una gran opció per poder obrir aquests documents de Word.

Inicieu LibreOffice mitjançant el menú d'Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) és l'aplicació de presentacions pròpia d'Omarchy. La vostra presentació és un únic fitxer Markdown amb les seves imatges i vídeos al costat: escriviu cada diapositiva sota una previsualització en directe, arrossegueu les diapositives per ordenar-les i després presenteu a pantalla completa o exporteu a PDF i PowerPoint. Fins i tot adopta el vostre tema d'Omarchy.

![Hype editant una diapositiva, amb miniatures de diapositives a l'esquerra i el Markdown de la diapositiva sota la previsualització](images/guis-hype.webp)

Inicieu Hype mitjançant el menú d'Omarchy (`Super + Space`). Premeu `?` a dins per veure totes les dreceres.

### Signed

[Signed](https://github.com/omacom/signed) és la manera pròpia d'Omarchy de signar PDF i emplenar-los. Poseu la vostra signatura desada, text i la data d'avui on vulgueu d'una pàgina i després deseu una còpia signada al costat de l'original. Vegeu [Emplenar PDF](21-filling-out-pdfs.md) per saber com fer-ho.

![Signed amb un contracte de lloguer emplenat amb dates i una signatura](images/guis-signed.webp)

Inicieu Signed mitjançant el menú d'Omarchy (`Super + Space`), o obriu-hi un PDF des del gestor de fitxers.

## Imatges, vídeo i música

### Omaview

[Omaview](https://github.com/omacom/omaview) és el visor d'imatges i reproductor multimèdia propi d'Omarchy: una finestra per a les vostres fotos, vídeos i música. Obriu una foto i les tecles de fletxa passen per la resta de la seva carpeta, `N` i `P` ho fan per a qualsevol cosa, i `Ctrl + M` mostra tota la carpeta com una quadrícula. També mostra fotos HEIC, AVIF i JPEG XL, i reprèn allà on ho vau deixar en qualsevol cosa llarga.

![Omaview mostrant una carpeta d'imatges com una quadrícula de miniatures](images/guis-omaview.webp)

Premeu `F` per a la pantalla completa, `E` per editar una imatge a Omasnap o retallar un vídeo a Omacut, `Ctrl + P` per imprimir una imatge i `Delete` per moure un fitxer a la Paperera (`Ctrl + Z` el recupera). Premeu `?` a dins per veure totes les dreceres.

Inicieu Omaview com a _Media Viewer_ mitjançant el menú d'Omarchy (`Super + Space`), o simplement feu doble clic sobre una imatge, un vídeo o una cançó al gestor de fitxers.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) és el retallador de vídeo propi d'Omarchy. Quan l'únic que necessiteu és tallar el principi i el final d'un clip, és millor que engegar un editor de vídeo complet.

Inicieu Omacut mitjançant el menú d'Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) és el gravador de càmera web propi d'Omarchy. Trieu la càmera i el micròfon una vegada, després premeu `Space` per gravar, i una altra vegada per pausar i reprendre la mateixa presa. Sempre grava a la resolució més alta de la vostra càmera, amb un mesurador de micròfon en directe perquè pugueu comprovar els nivells abans de començar.

Atureu la presa i s'obre de seguida en un editor integrat. Feu doble clic sobre un clip per dividir-lo, arrossegueu les nanses per retallar cada fragment i elimineu les parts que no voleu. Després deseu-lo com un MP4. La gravació original es conserva fins que la descarteu, de manera que sempre podeu tornar-hi i tallar-la d'una altra manera.

Inicieu Monologue mitjançant el menú d'Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imatges, clips de vídeo i cançons a la vostra pròpia màquina amb els [models locals](32-ai.md#local-models) d'Omarchy. Descriviu una imatge i mireu com apareix, i després canvieu-la dient què hauria de canviar.

![Fantasi mostrant una imatge generada amb resultats anteriors al lateral](images/guis-fantasi.webp)

Inicieu Fantasi mitjançant el menú d'Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reprodueix música sense fi del gènere que trieu, creada a la vostra pròpia màquina pel model de música local.

![Flowtunes reproduint una peça lo-fi amb una forma d'ona i controls de reproducció](images/guis-flowtunes.webp)

Inicieu Flowtunes mitjançant el menú d'Omarchy (`Super + Space`).

## Compartir i missatgeria

### LocalSend

[LocalSend](https://localsend.org/) us permet enviar fitxers a altres dispositius de la mateixa xarxa que executin l'aplicació, com l'AirDrop d'Apple. Però és multiplataforma, de manera que podeu enviar i rebre fitxers des de Windows, macOS, Android, iOS i, per descomptat, Linux.

Podeu obrir el menú Share amb `Super + Ctrl + S` o a _Trigger > Share_ al menú d'Omarchy. Us ofereix quatre opcions:

- **Porta-retalls** envia el que hàgiu copiat com un fitxer de text. És ideal per posar un enllaç o un fragment al vostre telèfon sense enviar-vos un correu electrònic.
- **Fitxer** obre un selector de fitxers on en podeu seleccionar diversos alhora.
- **Carpeta** envia un directori sencer.
- **Rebre** obre LocalSend pròpiament perquè un altre dispositiu us pugui enviar alguna cosa.

El mateix funciona des del terminal amb `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Ometeu la ruta i obtindreu el selector.

També podeu enviar directament des del gestor de fitxers: feu clic amb el botó dret sobre qualsevol selecció a Files i compartiu-la amb LocalSend.

El tallafoc d'Omarchy està tancat per defecte excepte pel port de LocalSend, de manera que això funciona de fàbrica en una instal·lació nova. Vegeu [seguretat](49-security.md).

### Signal

[Signal](https://signal.org/) és el pioner de la missatgeria xifrada d'extrem a extrem, i una gran opció de comunicació per a qui prefereixi no passar per un dels grans conglomerats tecnològics.

Inicieu Signal amb `Super + Shift + G`. No forma part de la instal·lació base, de manera que el primer cop que ho premeu, Omarchy us oferirà instal·lar-lo (també és a _Install > Service_ al menú d'Omarchy).

## Utilitats i jocs

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) és la calculadora pròpia d'Omarchy, que s'obre en una finestra flotant.

Inicieu Omacalc amb `Super + Shift + Q` (o amb la tecla de calculadora, si el vostre teclat en té una).

### Aether

[Aether](https://github.com/bjarneo/aether) és una aplicació de temes que pot extreure colors d'una imatge de fons i convertir-los en un tema complet i coherent. És la manera més fàcil de [crear el vostre propi tema](43-making-your-own-theme.md).

Inicieu Aether mitjançant el menú d'Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, al menú d'Omarchy (`Super + Space`), és on viuen els petits jocs d'Omarchy. Cadascun és una única pàgina web que segueix el vostre tema:

![El llançador de Game Vibes amb Cards seleccionat i més jocs a la dreta](images/guis-game-vibes.webp)

- **Checkmate** és un joc d'escacs en 3D contra un amic o contra l'oponent integrat.
- **Cards** és el solitari Klondike.
- **Death Wish** és un joc de plataformes de precisió de píxel amb deu sales plenes de punxes i serres.
- **Neon Swarm** és un joc de trets arcade.

Game Vibes s'obre a pantalla completa: `Super + F` el converteix en una finestra i `Super + W` el tanca.

| Tecla | Funció |
| --- | --- |
| Fletxes i `Return` | Tria un joc |
| `Esc` des de la pantalla de títol d'un joc, o `Q` mentre està en pausa | Torna a la llista |
| `N` a la llista | Comença una partida nova amb el vostre [agent](32-ai.md) |
| `T` a la llista | Canvia el tema del llançador: Cracktro, Synthwave, Arcade o Terminal |
| `V` en un joc | Obre'l amb el xat de l'agent al costat i continua treballant-hi en directe |

Els jocs que creeu amb un agent també apareixen aquí: trieu _Make something cool > Game_ al panell d'agents i descriviu-ne un, o anomeneu un joc que ja sigui a Game Vibes per continuar treballant-hi. L'agent el copia a `~/Games/vibes`, on és vostre per canviar-lo, i l'obre quan ha acabat. Podeu fer aquesta còpia vosaltres mateixos amb `omarchy games vibes copy <game>`.

Un joc que comparteix algú altre s'instal·la com un tema: trieu _Install > Gaming > Game Vibes_ i enganxeu-ne l'adreça git, o executeu `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ en torna a treure un, i _Update > Game Vibes Games_ n'obté versions noves. Els jocs fan servir la còpia de three.js que inclou Omarchy, de manera que funcionen sense connexió.
