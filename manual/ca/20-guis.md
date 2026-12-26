# Aplicacions d'escriptori

Aquestes són les aplicacions gràfiques que inclou Omarchy, per a les coses que prefereixes no fer en un terminal. La majoria s'obren des del menú d'Omarchy (`Super + Space` i després escriu el nom), i les que faràs servir cada dia tenen una drecera pròpia. Els navegadors tenen [el seu propi capítol](18-browsers.md), igual que les [aplicacions web](19-web-apps.md) i les [aplicacions de terminal](29-tuis.md).

## Fitxers i discos

### Files

Files (Folio) és el gestor de fitxers gràfic. `Super + Shift + F` l'obre, i `Super + Shift + Alt + F` l'obre a la carpeta on es troba el teu terminal, cosa que t'estalvia molts clics. `Ctrl + L` et permet escriure una ruta, i prémer `Space` sobre qualsevol fitxer el previsualitza a mida completa sense obrir-lo.

![Files mostra la carpeta Pictures en columnes, amb una previsualització i els detalls de la imatge seleccionada](images/guis-folio.webp)

Connecta una memòria USB o una targeta SD i es munta automàticament, de manera que apareix directament a la barra lateral. Per a qualsevol cosa més complexa —formatejar una unitat, comprovar l'estat SMART o crear particions— obre _Disks_ des del menú d'Omarchy (`Super + Space`). SMART és l'informe d'estat que fa la mateixa unitat.

Una unitat xifrada et demana la contrasenya quan la connectes. Per fer que una es desbloqui sola:

1. Afegeix-li un fitxer de clau amb `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Troba l'UUID de la partició xifrada amb `lsblk -dno UUID /dev/sdX1`.
3. Posa el fitxer de clau a `~/.config/omarchy/drive-keys/<UUID>`, llegible només per tu (`chmod 600`).

Si aquest fitxer de clau no hi és o es rebutja, et demanarà la contrasenya com sempre.

En fer doble clic s'apliquen uns valors predeterminats sensats: les imatges, els vídeos i la música s'obren a Omaview, els PDF al Document Viewer, els fitxers Markdown a Omawrite i el text sense format al teu editor, Plain si no en tries un altre a _Setup > Defaults > Editor_.

#### Altres ordinadors, recursos compartits de xarxa i telèfons

Les màquines de la teva xarxa [Tailscale](36-networking.md#tailscale) apareixen soles a la barra lateral de Files, i s'obren mitjançant SFTP. És la manera més fàcil d'arribar als teus propis ordinadors.

Un recurs compartit de Windows o un NAS requereix primer una ordre en un terminal. Omarchy inclou tot el que cal per muntar-los, però Files no té cap botó per fer-ho:

```
gio mount smb://nas.local/photos
```

Et demana un nom d'usuari i una contrasenya si el recurs compartit els vol. Aleshores el recurs apareix com una carpeta a `/run/user/$UID/gvfs/`, que pots obrir a Files prement `Ctrl + L` i escrivint aquesta ruta, i fixar amb `Ctrl + P` perquè la tinguis a un clic la propera vegada. NFS funciona de la mateixa manera amb `nfs://server/path`. `gio mount -u smb://nas.local/photos` el desconnecta.

Un telèfon Android funciona de la mateixa manera amb un cable USB. Configura el telèfon en _File transfer_ quan et pregunti per a què és el cable, executa `gio mount -li` per veure'n l'adreça (comença per `mtp://`), munta-la amb `gio mount`, i el seu emmagatzematge apareixerà a la mateixa carpeta.

Els iPhones no són compatibles amb cable. Fes servir [LocalSend](#localsend), que funciona amb qualsevol telèfon a la mateixa Wi-Fi i no necessita cap cable.

#### Obrir un fitxer amb una aplicació diferent

Per obrir un fitxer amb una altra aplicació que no sigui la predeterminada, fes-hi clic amb el botó dret a Files (o prem `Alt + Enter`) i tria obrir-lo amb una altra aplicació.

El navegador, el terminal i l'editor es trien a _Setup > Defaults_, al menú d'Omarchy, i totes les aplicacions respecten aquesta tria.

Per a qualsevol altre tipus de fitxer, el valor predeterminat es canvia des d'un terminal. Imagina que vols que els PDF s'obrin a Chrome en lloc del Document Viewer:

1. Pregunta quin tipus de fitxer és: `xdg-mime query filetype ~/Documents/report.pdf` respon `application/pdf`.
2. Troba el nom de l'aplicació: `ls /usr/share/applications ~/.local/share/applications` enumera cada aplicació com un fitxer `.desktop`, i el de Chrome és `google-chrome.desktop`.
3. Junta les dues coses: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra què hi ha configurat ara mateix.

### Disktree

Quan la unitat s'omple i no tens ni idea de què se l'està menjant, obre [Disktree](https://github.com/tobi/disktree) des del menú d'Omarchy (`Super + Space`). Mostra un mapa d'arbre gràfic de la teva carpeta personal. Els blocs més grans ocupen més espai; entra a les carpetes amb el teclat o el ratolí, marca el que ha de desaparèixer i revisa les teves seleccions abans d'eliminar res. Executa `disktree --disk` per escanejar tot el disc.

## Escriptura i oficina

### Plain

[Plain](https://github.com/omacom/plain) és l'editor de text senzillíssim d'Omarchy per a fitxers de configuració, amb tecles normals com `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. És l'editor predeterminat en les instal·lacions noves, de manera que és el que obre els fitxers de configuració i de text si no en tries un altre a _Setup > Defaults > Editor_.

![Plain edita un fitxer de configuració Lua amb una llista de fitxers a la barra lateral](images/guis-plain.webp)

Obres Plain amb `Super + Shift + N`, o com a _Text Editor_ des del menú d'Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) és l'aplicació d'escriptura Markdown senzillíssima d'Omarchy. Sense vaults, sense plugins, només tu i les paraules.

Obres Omawrite amb `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) és una aplicació de presa de notes gratuïta i molt extensible que utilitza fitxers Markdown senzills per a l'emmagatzematge.

Obsidian és gratuït per a totes les finalitats, inclòs l'ús personal, comercial i sense ànim de lucre. També ofereix un [complement comercial de sincronització](https://obsidian.md/sync) amb aplicacions mòbils per a iOS i Android (consulta els [preus](https://obsidian.md/pricing)).

Obres Obsidian amb `Super + Shift + O`. Per fer que segueixi el teu tema d'Omarchy, selecciona el tema Omarchy a _Appearance > Themes_ dins l'aplicació.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) és un paquet ofimàtic complet amb processador de textos, full de càlcul, presentacions, aplicació de dibuix i molt més. És compatible amb fitxers de Microsoft Office, de manera que és una manera fantàstica de poder obrir aquests documents de Word.

Obres LibreOffice des del menú d'Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) és l'aplicació de presentacions d'Omarchy. La teva presentació és un únic fitxer Markdown amb les seves imatges i vídeos al costat: escriu cada diapositiva a sota d'una previsualització en directe, arrossega les diapositives per ordenar-les i després presenta a pantalla completa o exporta a PDF i PowerPoint. Fins i tot adopta el teu tema d'Omarchy.

![Hype edita una diapositiva, amb les miniatures de les diapositives a l'esquerra i el Markdown de la diapositiva a sota de la previsualització](images/guis-hype.webp)

Obres Hype des del menú d'Omarchy (`Super + Space`). Prem `?` a dins per veure totes les dreceres de teclat.

### Signed

[Signed](https://github.com/omacom/signed) és la manera d'Omarchy de signar PDF i omplir-los. Posa la teva signatura desada, text i la data d'avui on vulguis d'una pàgina, i després desa una còpia signada al costat de l'original. Consulta [Com omplir PDF](21-filling-out-pdfs.md) per saber com fer-ho.

![Signed amb un contracte de lloguer omplert amb dates i una signatura](images/guis-signed.webp)

Obres Signed des del menú d'Omarchy (`Super + Space`), o obre-hi un PDF des del gestor de fitxers.

## Imatges, vídeo i música

### Omaview

[Omaview](https://github.com/omacom/omaview) és el visor d'imatges i reproductor multimèdia d'Omarchy: una sola finestra per a les teves fotos, vídeos i música. Obre una foto i les tecles de fletxa passen per la resta de la seva carpeta, `N` i `P` ho fan per a qualsevol cosa, i `Ctrl + M` mostra tota la carpeta com una quadrícula. També mostra fotos HEIC, AVIF i JPEG XL, i continua pel punt on ho havies deixat en qualsevol contingut llarg.

![Omaview mostra una carpeta d'imatges com una quadrícula de miniatures](images/guis-omaview.webp)

Prem `F` per a la pantalla completa, `E` per editar una imatge a Omasnap o retallar un vídeo a Omacut, `Ctrl + P` per imprimir una imatge i `Delete` per moure un fitxer a la paperera (`Ctrl + Z` el recupera). Prem `?` a dins per veure totes les dreceres de teclat.

Obres Omaview com a _Media Viewer_ des del menú d'Omarchy (`Super + Space`), o simplement fes doble clic en una imatge, un vídeo o una cançó al gestor de fitxers.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) és el retallador de vídeo d'Omarchy. Quan l'únic que necessites és tallar el principi i el final d'un clip, supera de llarg obrir un editor de vídeo complet.

Obres Omacut des del menú d'Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) és el gravador amb càmera web d'Omarchy. Tria la càmera i el micròfon una vegada, després prem `Space` per gravar, i prem-lo de nou per pausar i reprendre la mateixa presa. Sempre grava a la resolució més alta de la teva càmera, amb un indicador de micròfon en directe perquè puguis comprovar els nivells abans de començar.

Atura la presa i s'obre de seguida en un editor integrat. Fes doble clic en un clip per dividir-lo, arrossega les nanses per retallar cada fragment i elimina les parts que no vols. Després desa-ho com a MP4. La gravació original es conserva fins que la descartes, de manera que sempre pots tornar i tallar-la d'una altra manera.

Obres Monologue des del menú d'Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea imatges, clips de vídeo i cançons a la teva pròpia màquina amb els [models locals](32-ai.md#local-models) d'Omarchy. Descriu una imatge i mira com apareix, després canvia-la dient què hauria de canviar.

![Fantasi mostra una imatge generada amb resultats anteriors a un costat](images/guis-fantasi.webp)

Obres Fantasi des del menú d'Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reprodueix música sense fi en el gènere que triïs, creada a la teva pròpia màquina pel model local de música.

![Flowtunes reprodueix una peça lo-fi amb una forma d'ona i controls de reproducció](images/guis-flowtunes.webp)

Obres Flowtunes des del menú d'Omarchy (`Super + Space`).

## Compartició i missatgeria

### LocalSend

[LocalSend](https://localsend.org/) et permet enviar fitxers a altres dispositius de la mateixa xarxa que executin l'aplicació, com l'AirDrop d'Apple. Això sí, és multiplataforma, de manera que pots enviar fitxers des de i cap a Windows, macOS, Android, iOS i, és clar, Linux.

Pots obrir el menú Share amb `Super + Ctrl + S` o a _Trigger > Share_, al menú d'Omarchy. Et dona quatre opcions:

- **Clipboard** envia allò que hagis copiat com un fitxer de text. Perfecte per fer arribar un enllaç o un fragment al teu telèfon sense enviar-te un correu electrònic.
- **File** obre un selector de fitxers on en pots seleccionar diversos alhora.
- **Folder** envia una carpeta sencera.
- **Receive** obre LocalSend pròpiament dit perquè un altre dispositiu et pugui enviar alguna cosa.

El mateix funciona des del terminal amb `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Omet la ruta i obtindràs el selector.

També pots enviar directament des del gestor de fitxers: fes clic amb el botó dret en qualsevol selecció a Files i comparteix-la amb LocalSend.

El tallafoc d'Omarchy està tancat per defecte excepte pel port de LocalSend, de manera que això funciona d'entrada en una instal·lació nova. Consulta [seguretat](49-security.md).

### Signal

[Signal](https://signal.org/) és el pioner de la missatgeria xifrada d'extrem a extrem, i una gran opció de comunicació per a qualsevol que prefereixi no passar per un dels grans conglomerats tecnològics.

Obres Signal amb `Super + Shift + G`. No forma part de la instal·lació base, de manera que la primera vegada que premis aquesta combinació, Omarchy t'oferirà instal·lar-lo (també és a _Install > Service_, al menú d'Omarchy).

## Utilitats i jocs

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) és la calculadora d'Omarchy, que s'obre en una finestra flotant.

Obres Omacalc amb `Super + Shift + Q` (o la tecla de calculadora, si el teu teclat en té una).

### Aether

[Aether](https://github.com/bjarneo/aether) és una aplicació de temes que pot extreure colors d'una imatge de fons i convertir-los en un tema complet i cohesionat. És la manera més fàcil de [crear el teu propi tema](43-making-your-own-theme.md).

Obres Aether des del menú d'Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, al menú d'Omarchy (`Super + Space`), és on viuen els petits jocs d'Omarchy. Cadascun és una única pàgina web que segueix el teu tema:

![El llançador de Game Vibes amb Cards seleccionat i més jocs a la dreta](images/guis-game-vibes.webp)

- **Checkmate** és un joc d'escacs 3D contra un amic o l'oponent integrat.
- **Cards** és el solitari Klondike.
- **Death Wish** és un joc de plataformes precís al píxel amb deu sales plenes de punxes i serres.
- **Neon Swarm** és un joc de trets arcade.

Game Vibes s'obre a pantalla completa: `Super + F` el converteix en finestra, i `Super + W` el tanca.

| Tecla | Funció |
| --- | --- |
| Fletxes i `Return` | Tria un joc |
| `Esc` des de la pantalla de títol d'un joc, o `Q` mentre està en pausa | Torna a la llista |
| `N` a la llista | Comença un joc nou amb el teu [agent](32-ai.md) |
| `T` a la llista | Canvia el tema del llançador: Cracktro, Synthwave, Arcade o Terminal |
| `V` en un joc | Obre'l amb el xat de l'agent al costat i continua treballant-hi en directe |

Els jocs que crees amb un agent també apareixen aquí: tria _Vibe Studios > Game_ al tauler d'agents i descriu-ne un, o anomena un joc que ja sigui a Game Vibes per continuar treballant-hi. L'agent el copia a `~/Games/vibes`, on és teu per canviar-lo, i l'obre quan ha acabat. Pots fer aquesta còpia tu mateix amb `omarchy games vibes copy <game>`.

Un joc que comparteix una altra persona s'instal·la com un tema: tria _Install > Gaming > Game Vibes_ i enganxa'n l'adreça git, o executa `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ en torna a treure un, i _Update > Game Vibes Games_ n'obté versions noves. Els jocs fan servir la còpia de three.js que inclou Omarchy, de manera que hi pots jugar sense connexió.
