# Preguntes freqüents

### Com puc canviar entre distribucions de teclat?

Tria les distribucions que vulguis a _Setup > Keyboard > Keyboard Inputs_ al menú d'Omarchy, després prem `Super + I` per anar passant-hi, i `Super + Shift + I` per tornar enrere. La barra mostra la teva distribució actual un cop en tens més d'una, i també hi pots fer clic per canviar-la. Consulta [Teclat, ratolí i panell tàctil](34-keyboard-mouse-trackpad.md) per a més informació.

### Com puc canviar el format del rellotge a 12 hores?

Fes clic amb el botó dret al rellotge de la barra per anar passant pels formats habituals, inclosos els de 12 hores. També pots definir el format directament:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Això mostrarà diumenge 10:55 AM.

### Com puc canviar la meva zona horària?

Executa _Setup > Region > Timezone_ al menú d'Omarchy i tria'n una de la llista. Si la zona horària és correcta però el rellotge mateix s'ha desviat, _Update > Time_ reinicia la sincronització de l'hora per tu.

### Com puc canviar el meu DNS, compartir el meu Wi-Fi o comprovar la velocitat de la meva connexió?

Tot això és a [xarxes](35-networking.md).

### Com puc comprovar com de ràpid és el meu disc?

_Trigger > Speed Test > Disk Speed Test_ mesura en directe la velocitat de lectura i escriptura de la teva unitat, o `omarchy disk speedtest` des del terminal.

### Com puc afegir una impressora?

La impressió ja està configurada i en marxa de sèrie, i afegeixes cada impressora tu mateix des de _Print Settings_ al llançador d'aplicacions (`Super + Alt + Space`).

Tria _Add_ i dona-li un moment per buscar: una impressora connectada per USB, i la majoria d'impressores de xarxa, es troben per tu. Si la teva no és a la llista, tria _Network Printer > Internet Printing Protocol (ipp)_ i introdueix la seva adreça — la pantalla de la mateixa impressora o la seva pàgina web et dirà quina és, normalment alguna cosa com `192.168.1.50` amb una cua de `ipp/print`. Després, _Forward_ ofereix un controlador, on una impressora moderna funciona millor amb el perfil sense controlador _IPP Everywhere_ i una de més antiga vol el controlador propi del model.

Fes clic amb el botó dret en una impressora i tria _Set as Default_ per triar quina faran servir primer les teves aplicacions, i _Properties_ per definir la mida del paper, el dúplex i la qualitat.

La descoberta automàtica, on les impressores de la xarxa apareixen sense haver-les d'afegir, està desactivada temporalment mentre es refà, i per això el primer pas anterior l'has de fer tu en lloc de ser automàtic. Imprimir a un fitxer PDF funciona sense cap impressora.

### Com puc canviar on es desen les captures de pantalla o els enregistraments de pantalla?

Les captures de pantalla desades van a `~/Pictures/Screenshots` per defecte. Per fer servir un altre directori, afegeix això a un fitxer dins de `~/.config/uwsm/env.d/` (com `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Pots fer el mateix per als enregistraments de pantalla fent servir `OMARCHY_SCREENRECORD_DIR`.

Omasnap crea automàticament el seu directori de captures de pantalla. Crea tu mateix el directori d'enregistraments de pantalla i després reinicia Omarchy perquè qualsevol dels dos canvis d'entorn tingui efecte.

### Com puc fer que funcionin els altaveus + la càmera web al meu Apple Studio Display?

Es pensaria que tot hauria de funcionar només connectant l'USB C, però malauradament no és així. La solució que he trobat perquè funcioni de manera fiable és fer servir [el cable WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Llavors els altaveus i la càmera web funcionen de meravella.

Recorda que tens control de brillantor integrat a Omarchy per als Apple Displays (tant l'Studio com l'XDR) amb els botons normals de brillantor del teclat.

### Com puc desfer-me de tot el programari extra?

Si no vols programes com Obsidian o LibreOffice o cap de la resta de coses preinstal·lades, pots eliminar-ho molt fàcilment.

Executa _Remove > Package_ per veure tots els paquets que hi ha instal·lats. Després pots seleccionar qualsevol paquet que vulguis eliminar amb tab, i començar a eliminar tot el que hagis seleccionat amb return.

I pots fer servir _Remove > Web App_ des del menú d'Omarchy per eliminar qualsevol de les aplicacions web preinstal·lades que no vulguis.

O executa _Remove > Preinstalls_ per escombrar tots els extres preinstal·lats — aplicacions web, TUIs i aplicacions opcionals — d'una sola vegada. Les dreceres de teclat que les obrien desapareixen amb elles, de manera que et quedes amb una pissarra neta d'assignacions per omplir-la amb les teves a `~/.config/hypr/bindings.lua`.

---

Per a errors i coses trencades, consulta [la secció de resolució de problemes](45-troubleshooting.md).
