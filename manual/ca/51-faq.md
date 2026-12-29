# FAQ

Respostes breus a les preguntes que la gent fa durant les primeres setmanes, amb un enllaç al capítol que explica tota la història. Si alguna cosa està espatllada en lloc de ser desconeguda, consulteu [Resolució de problemes](50-troubleshooting.md).

## El primer dia

### Com puc obrir el menú o iniciar una aplicació?

Prem `Super + Space`. Això obre el menú d'Omarchy, que també és el llançador d'aplicacions: comença a escriure el nom d'una aplicació i prem `Enter`. `Super + Alt + Space` mostra totes les aplicacions com una graella. Consulteu [finestres i espais de treball](08-navigation.md).

### Com puc tancar una finestra?

`Super + W`. Consulteu [finestres i espais de treball](08-navigation.md) per moure, redimensionar i la resta.

### Com puc veure totes les dreceres de teclat?

`Super + K` mostra totes les principals a la pantalla. Consulteu [dreceres de teclat](10-hotkeys.md) per a la referència completa.

### Com puc instal·lar una aplicació?

Tria _Install > Package_ al menú d'Omarchy i escriu-ne el nom. Si no hi és, prova _Install > AUR_. Consulteu [instal·lació i eliminació de programari](17-other-packages.md).

### Com puc desfer-me de tot el programari extra?

Si no vols programes com Obsidian o LibreOffice ni cap de la resta de coses preinstal·lades, pots eliminar-ho molt fàcilment:

- **Un paquet cada vegada:** executa _Remove > Package_ per veure tots els paquets que hi ha instal·lats. Selecciona els que vulguis eliminar amb `Tab`, i després elimina tot el que hagis seleccionat amb `Return`.
- **Aplicacions web:** utilitza _Remove > Web App_ per eliminar qualsevol de les aplicacions web preinstal·lades que no vulguis.
- **Tot d'una vegada:** executa _Remove > Preinstalls_ per escombrar tots els extres preinstal·lats (aplicacions web, TUIs i aplicacions opcionals) d'una sola vegada. Les dreceres de teclat que les obrien desapareixen amb elles, de manera que et queda una pissarra neta de dreceres per omplir amb les teves a _Setup > Keyboard > Keybindings_.

### Com puc desfer una actualització que ha anat malament?

Arrenca de nou amb la instantània que Omarchy va prendre abans de l'actualització. Consulteu [instantànies del sistema](48-system-snapshots.md).

### Com puc canviar la meva contrasenya?

_Update > Password_ al menú d'Omarchy canvia la teva contrasenya d'inici de sessió i la contrasenya del disc juntes. Consulteu [seguretat](49-security.md#changing-your-passwords).

### Com puc executar Omarchy al costat de Windows?

Consulteu [arrencada dual amb Windows](04-dual-boot-install.md). Per executar Windows dins d'Omarchy, en canvi, consulteu [Windows VM](24-windows-vm.md).

## Teclat, rellotge i regió

### Com puc canviar entre distribucions de teclat?

Tria les distribucions que vulguis a _Setup > Keyboard > Layouts_ al menú d'Omarchy, després prem `Super + I` per anar passant d'una a l'altra, i `Super + Shift + I` per tornar enrere. La barra superior mostra la teva distribució actual un cop en tens més d'una, i també hi pots fer clic per canviar-la. Consulteu [Teclat, ratolí, trackpad](35-keyboard-mouse-trackpad.md).

### Com puc canviar el format del rellotge a 12 hores?

Fes clic amb el botó dret al rellotge de la barra superior per anar passant pels formats habituals, inclosos els de 12 hores. També pots establir el format directament:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Això mostrarà Diumenge 10:55 AM.

### Com puc canviar la meva zona horària?

Executa _Setup > Region > Timezone_ al menú d'Omarchy i tria'n una de la llista. Si la zona horària és correcta però el rellotge en si s'ha desviat, _Update > Time_ reinicia la sincronització horària per tu.

## Xarxa i discs

### Com puc canviar el meu DNS, compartir la meva Wi-Fi o comprovar la velocitat de la meva connexió?

El DNS és a _Setup > Network > DNS_, _Setup > Network > QR Code_ mostra un codi que un telèfon pot escanejar per unir-se a la teva Wi-Fi, i _Trigger > Speed Test > Network_ mesura la teva connexió. Consulteu [xarxa](36-networking.md).

### Com puc comprovar com de ràpid és el meu disc?

_Trigger > Speed Test > Disk_ mesura la velocitat de lectura i escriptura en directe del teu disc, o `omarchy disk speedtest` des del terminal.

## Impressores i pantalles

### Com puc afegir una impressora?

La impressió ja està configurada i en funcionament de sèrie, però les impressores de la xarxa no apareixen soles, així que has d'afegir cadascuna tu mateix:

1. Obre _Print Settings_ des de la graella d'aplicacions (`Super + Alt + Space`).
2. Tria _Add_, i dona-li un moment per buscar. Trobarà per tu una impressora connectada per USB, i la majoria d'impressores de xarxa.
3. Si la teva no és a la llista, tria _Network Printer > Internet Printing Protocol (ipp)_ i introdueix-ne l'adreça. La pantalla de la mateixa impressora o la seva pàgina web et dirà quina és, normalment alguna cosa com `192.168.1.50` amb una cua de `ipp/print`.
4. Tria _Forward_ i tria un controlador. Una impressora moderna funciona millor amb el perfil sense controlador _IPP Everywhere_, i una de més antiga vol el controlador propi del model.

Fes clic amb el botó dret en una impressora i tria _Set as Default_ per triar quina faran servir primer les teves aplicacions, i _Properties_ per establir la mida del paper, el dúplex i la qualitat.

Imprimir en un fitxer PDF funciona sense cap impressora.

### Com puc fer que funcionin els altaveus + la webcam al meu Apple Studio Display?

Pensaries que tot hauria de funcionar només connectant l'USB-C, però desgraciadament no és així. La solució que he trobat perquè funcioni de manera fiable és utilitzar [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Llavors els altaveus i la webcam funcionen de meravella.

El control de la brillantor per a pantalles Apple (tant Studio com XDR) ja ve incorporat, amb les tecles habituals de brillantor del teclat. Consulteu [monitors](34-monitors.md#apple-displays).

## Fitxers

### Com puc canviar on es desen les captures de pantalla o els enregistraments de pantalla?

Les captures de pantalla desades van a `~/Pictures/Screenshots` per defecte. Per utilitzar un altre directori, afegeix això a un fitxer dins de `~/.config/uwsm/env.d/` (com ara `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Pots fer el mateix per als enregistraments de pantalla utilitzant `OMARCHY_SCREENRECORD_DIR`.

Omasnap, l'eina de captures de pantalla, crea el seu directori de captures de pantalla automàticament. Crea tu mateix el directori d'enregistraments de pantalla, i després reinicia Omarchy perquè qualsevol dels dos canvis tingui efecte.
