# FAQ

Respostes breus a les preguntes que la gent fa durant les primeres setmanes, amb un enllaç al capítol que n'explica tota la història. Si alguna cosa està trencada més que desconeguda, vegeu [Resolució de problemes](50-troubleshooting.md).

## Primer dia

### Com obro el menú o inicio una aplicació?

Premeu `Super + Space`. Això obre el menú d'Omarchy, que també és el llançador d'aplicacions: comenceu a escriure el nom d'una aplicació i premeu `Enter`. `Super + Alt + Space` mostra totes les aplicacions com una graella. Vegeu [finestres i espais de treball](08-navigation.md).

### Com tanco una finestra?

`Super + W`. Vegeu [finestres i espais de treball](08-navigation.md) per moure, redimensionar i la resta.

### Com veig totes les dreceres de teclat?

`Super + K` mostra totes les principals a la pantalla. Vegeu [dreceres de teclat](10-hotkeys.md) per a la referència completa.

### Com instal·lo una aplicació?

Trieu _Instal·la > Paquet_ al menú d'Omarchy i escriviu-ne el nom. Si no hi és, proveu _Instal·la > AUR_. Vegeu [instal·lació i eliminació de programari](17-other-packages.md).

### Com em desfaig de tot el programari extra?

Si no voleu programes com Obsidian o LibreOffice ni cap de la resta de coses preinstal·lades, podeu eliminar-ho molt fàcilment:

- **Un paquet cada vegada:** executeu _Elimina > Paquet_ per veure tots els paquets instal·lats. Seleccioneu els que vulgueu eliminar amb `Tab` i després elimineu tot el que hàgiu seleccionat amb `Return`.
- **Aplicacions web:** utilitzeu _Elimina > Aplicació web_ per eliminar qualsevol de les aplicacions web preinstal·lades que no vulgueu.
- **Tot de cop:** executeu _Elimina > Preinstal·lats_ per escombrar tots els extres preinstal·lats (aplicacions web, TUI i aplicacions opcionals) d'una sola vegada. Les dreceres de teclat que els obrien desapareixen amb ells, així que us quedeu amb una pissarra neta d'assignacions per omplir amb les vostres a _Configuració > Teclat > Assignacions de tecles_.

### Com desfaig una actualització que ha anat malament?

Torneu a arrencar amb la instantània que Omarchy va fer abans de l'actualització. Vegeu [instantànies del sistema](48-system-snapshots.md).

### Com canvio la meva contrasenya?

_Actualitza > Contrasenya_ al menú d'Omarchy canvia alhora la vostra contrasenya d'inici de sessió i la contrasenya del disc. Vegeu [seguretat](49-security.md#changing-your-passwords).

### Com executo Omarchy al costat de Windows?

Vegeu [arrencada dual amb Windows](04-dual-boot-install.md). Per executar Windows dins d'Omarchy, vegeu [Windows VM](24-windows-vm.md).

## Teclat, rellotge i regió

### Com canvio entre distribucions de teclat?

Trieu les distribucions que vulgueu a _Configuració > Teclat > Entrades de teclat_ al menú d'Omarchy i després premeu `Super + I` per recórrer-les, i `Super + Shift + I` per tornar enrere. La barra superior mostra la vostra distribució actual un cop en teniu més d'una, i també hi podeu fer clic per canviar-la. Vegeu [Teclat, ratolí i panell tàctil](35-keyboard-mouse-trackpad.md).

### Com canvio el format del rellotge a 12 hores?

Feu clic amb el botó dret al rellotge de la barra superior per recórrer els formats habituals, inclosos els de 12 hores. També podeu establir el format directament:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Això mostrarà Diumenge 10:55 AM.

### Com canvio la meva zona horària?

Executeu _Configuració > Regió > Zona horària_ al menú d'Omarchy i trieu-ne una de la llista. Si la zona horària és correcta però el rellotge mateix s'ha desviat, _Actualitza > Hora_ us reinicia la sincronització de l'hora.

## Xarxa i discs

### Com canvio el meu DNS, comparteixo el meu Wi-Fi o comprovo la velocitat de la meva connexió?

El DNS és a _Configuració > Xarxa > DNS_, _Configuració > Xarxa > Codi QR_ mostra un codi que un telèfon pot escanejar per unir-se al vostre Wi-Fi, i _Activa > Prova de velocitat > Prova de velocitat de xarxa_ mesura la vostra connexió. Vegeu [xarxa](36-networking.md).

### Com comprovo com de ràpid és el meu disc?

_Activa > Prova de velocitat > Prova de velocitat del disc_ mesura en directe la velocitat de lectura i escriptura de la vostra unitat, o `omarchy disk speedtest` des del terminal.

## Impressores i pantalles

### Com afegeixo una impressora?

La impressió està configurada i en funcionament des del primer moment, però les impressores de la xarxa no apareixen soles, així que heu d'afegir cadascuna vosaltres mateixos:

1. Obriu _Configuració d'impressió_ des de la graella d'aplicacions (`Super + Alt + Space`).
2. Trieu _Afegeix_ i doneu-li un moment per cercar. Us trobarà una impressora connectada per USB i la majoria d'impressores de xarxa.
3. Si la vostra no és a la llista, trieu _Impressora de xarxa > Internet Printing Protocol (ipp)_ i introduïu-ne l'adreça. La pantalla de la mateixa impressora o la seva pàgina web us dirà quina és, normalment alguna cosa com `192.168.1.50` amb una cua de `ipp/print`.
4. Trieu _Endavant_ i trieu un controlador. Una impressora moderna funciona millor amb el perfil sense controladors _IPP Everywhere_, i una de més antiga vol el controlador propi del model.

Feu clic amb el botó dret en una impressora i trieu _Estableix com a predeterminada_ per triar quina utilitzen primer les vostres aplicacions, i _Propietats_ per establir la mida del paper, la impressió a doble cara i la qualitat.

Imprimir en un fitxer PDF funciona sense cap impressora.

### Com faig que funcionin els altaveus + la càmera web a la meva Apple Studio Display?

Pensaríeu que tot hauria de funcionar només connectant l'USB-C, però malauradament no és així. La solució que he trobat perquè funcioni de manera fiable és utilitzar [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Aleshores els altaveus i la càmera web funcionen de meravella.

El control de la brillantor per a les pantalles Apple (tant Studio com XDR) està integrat, a les tecles habituals de brillantor del teclat. Vegeu [monitors](34-monitors.md#apple-displays).

## Fitxers

### Com canvio on es desen les captures de pantalla o les gravacions de pantalla?

Les captures de pantalla desades van a `~/Pictures/Screenshots` per defecte. Per utilitzar un altre directori, afegiu això a un fitxer dins de `~/.config/uwsm/env.d/` (com ara `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Podeu fer el mateix per a les gravacions de pantalla utilitzant `OMARCHY_SCREENRECORD_DIR`.

Omasnap, l'eina de captures de pantalla, crea automàticament el seu directori de captures de pantalla. Creeu vosaltres mateixos el directori de gravacions de pantalla i després reinicieu Omarchy perquè qualsevol dels dos canvis tingui efecte.
