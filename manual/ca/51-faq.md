# Preguntes freqüents

Respostes breus a les preguntes que la gent fa durant les primeres setmanes, amb un enllaç al capítol que explica tota la història. Si alguna cosa s'ha espatllat més que no pas és simplement desconeguda, ves a [Resolució de problemes](50-troubleshooting.md).

## Primer dia

### Com puc obrir el menú o iniciar una aplicació?

Prem `Super + Space`. Això obre el menú d'Omarchy, que també és el llançador d'aplicacions: comença a escriure el nom d'una aplicació i prem `Enter`. `Super + Alt + Space` mostra totes les aplicacions com una graella. Ves a [finestres i espais de treball](08-navigation.md).

### Com puc tancar una finestra?

`Super + W`. Ves a [finestres i espais de treball](08-navigation.md) per moure, redimensionar i la resta.

### Com puc veure totes les dreceres de teclat?

`Super + K` mostra totes les principals a la pantalla. Ves a [dreceres de teclat](10-hotkeys.md) per a la referència completa.

### Com puc instal·lar una aplicació?

Tria _Instal·la > Paquet_ al menú d'Omarchy i escriu-ne el nom. Si no hi és, prova _Instal·la > AUR_. Ves a [instal·lació i eliminació de programari](17-other-packages.md).

### Com puc desfer-me de tot el programari extra?

Si no vols programes com Obsidian o LibreOffice o qualsevol de la resta de coses preinstal·lades, pots eliminar-ho molt fàcilment:

- **Un paquet cada vegada:** executa _Elimina > Paquet_ per veure tots els paquets que estan instal·lats. Selecciona els que vulguis eliminar amb `Tab` i després elimina tot el que hagis seleccionat amb `Return`.
- **Aplicacions web:** fes servir _Elimina > Aplicació web_ per eliminar qualsevol de les aplicacions web preinstal·lades que no vulguis.
- **Tot de cop:** executa _Elimina > Preinstal·lats_ per escombrar tots els extres preinstal·lats (aplicacions web, TUIs i aplicacions opcionals) d'una sola vegada. Les dreceres de teclat que les obrien desapareixen amb elles, de manera que et quedes amb un full en blanc d'assignacions per omplir amb les teves a _Configuració > Teclat > Assignacions de tecles_.

### Com puc desfer una actualització que ha anat malament?

Torna a arrencar amb la instantània que Omarchy va fer abans de l'actualització. Ves a [instantànies del sistema](48-system-snapshots.md).

### Com puc canviar la meva contrasenya?

_Actualitza > Contrasenya_ al menú d'Omarchy canvia la teva contrasenya d'inici de sessió i la contrasenya del disc alhora. Ves a [seguretat](49-security.md#changing-your-passwords).

### Com puc executar Omarchy al costat de Windows?

Ves a [arrencada dual amb Windows](04-dual-boot-install.md). Per executar Windows dins d'Omarchy, en canvi, ves a [VM de Windows](24-windows-vm.md).

## Teclat, rellotge i regió

### Com puc canviar entre disposicions de teclat?

Tria les disposicions que vulguis a _Configuració > Teclat > Disposicions_ al menú d'Omarchy, després prem `Super + I` per anar passant d'una a l'altra, i `Super + Shift + I` per tornar enrere. La barra superior mostra la teva disposició actual un cop en tens més d'una, i també pots fer-hi clic per canviar-la. Ves a [Teclat, ratolí i panell tàctil](35-keyboard-mouse-trackpad.md).

### Com puc canviar el format del rellotge a 12 hores?

Fes clic amb el botó dret al rellotge de la barra superior per anar passant pels formats habituals, inclosos els de 12 hores. També pots definir el format directament:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Això mostrarà diumenge 10:55 AM.

### Com puc canviar el meu fus horari?

Executa _Configuració > Regió > Fus horari_ al menú d'Omarchy i tria'n un de la llista. Quan viatges, Omarchy detecta que l'hora local és diferent i t'ofereix canviar-lo. Si el fus horari és correcte però el rellotge en si s'ha desviat, _Actualitza > Hora_ reinicia la sincronització horària per tu.

## Xarxa i discs

### Com puc canviar el meu DNS, compartir la meva Wi-Fi o comprovar la velocitat de la meva connexió?

El DNS és a _Configuració > Xarxa > DNS_, _Configuració > Xarxa > Codi QR_ mostra un codi que un telèfon pot escanejar per connectar-se a la teva Wi-Fi, i _Activa > Prova de velocitat > Xarxa_ mesura la teva connexió. Ves a [xarxa](36-networking.md).

### Com puc comprovar com de ràpid és el meu disc?

_Activa > Prova de velocitat > Disc_ mesura en directe la velocitat de lectura i escriptura de la teva unitat, o `omarchy disk speedtest` des del terminal.

## Impressores i pantalles

### Com puc afegir una impressora?

La impressió està configurada i funcionant des del primer moment, però les impressores de la xarxa no apareixen per si soles, així que has d'afegir cada una tu mateix:

1. Obre _Configuració d'impressió_ des de la graella d'aplicacions (`Super + Alt + Space`).
2. Tria _Afegeix_ i deixa-li un moment per buscar. Una impressora connectada per USB i la majoria d'impressores de xarxa es troben per tu.
3. Si la teva no és a la llista, tria _Impressora de xarxa > Internet Printing Protocol (ipp)_ i introdueix la seva adreça. La pantalla de la mateixa impressora o la seva pàgina web et diran quina és, normalment alguna cosa com `192.168.1.50` amb una cua de `ipp/print`.
4. Tria _Endavant_ i tria un controlador. Una impressora moderna funciona millor amb el perfil sense controlador _IPP Everywhere_, i una de més antiga vol el controlador propi del model.

Fes clic amb el botó dret en una impressora i tria _Defineix com a predeterminada_ per triar quina faran servir primer les teves aplicacions, i _Propietats_ per definir la mida del paper, la impressió a doble cara i la qualitat.

Imprimir en un fitxer PDF funciona sense cap impressora.

### Com puc fer que funcionin els altaveus i la càmera web a la meva Apple Studio Display?

Pensaries que tot hauria de funcionar només connectant el USB-C, però malauradament no és així. La solució que he trobat perquè funcioni de manera fiable és fer servir [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Aleshores els altaveus i la càmera web funcionen de meravella.

El control de la brillantor per a les pantalles Apple (tant Studio com XDR) està integrat, amb les tecles habituals de brillantor del teclat. Ves a [monitors](34-monitors.md#apple-displays).

## Fitxers

### Com puc canviar on es desen les captures de pantalla o els enregistraments de pantalla?

Les captures de pantalla desades van a `~/Pictures/Screenshots` per defecte. Per fer servir un altre directori, afegeix això a un fitxer dins de `~/.config/uwsm/env.d/` (com ara `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Pots fer el mateix per als enregistraments de pantalla fent servir `OMARCHY_SCREENRECORD_DIR`.

Omasnap, l'eina de captures de pantalla, crea el seu directori de captures de pantalla automàticament. Crea tu mateix el directori d'enregistraments de pantalla i després reinicia Omarchy perquè qualsevol dels dos canvis tingui efecte.
