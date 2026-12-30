# Notificacions i avisos

Les notificacions de les aplicacions i del mateix Omarchy arriben a la cantonada superior dreta de la pantalla focalitzada, llevat que el teu tema les posi en un altre lloc. Els avisos són notificacions que demanes amb una drecera de teclat: la data i l'hora, l'estat de la bateria i el temps actual.

## Notificacions

Les notificacions de la mateixa aplicació o lloc s'apilen en una baralla, de manera que un canal de Slack xerraire no et fa fora de la pantalla l'error de compilació. Passa el cursor per sobre d'una baralla per desplegar-la en ventall; no llisca res de nou sota el punter mentre llegeixes. Fes clic en una targeta per saltar al lloc d'on ve. Fes clic amb el botó dret, clic amb el botó central o prem la ✕ per descartar-la.

Les targetes ofereixen el que porten: _Copia el codi_ per als codis de verificació (mantinguts fora de l'[historial del porta-retalls](11-unified-clipboard-history.md) i esborrats al cap d'un minut), a més de qualsevol botó que proporcioni l'aplicació. Els enllaços del text d'una notificació s'obren quan hi fas clic.

### Dreceres de teclat per a les notificacions

| Drecera | Funció |
| --- | --- |
| `Super + ,` | Descarta la notificació més recent, o obre allò a què apunta quan ho ofereix |
| `Super + Alt + ,` | Descarta només l'última |
| `Super + Shift + ,` | Descarta-les totes |
| `Super + Shift + Alt + ,` | Obre l'historial |
| `Super + Ctrl + ,` | Controla les notificacions amb el teclat |
| `Super + Ctrl + Alt + ,` | Silencia les notificacions, o deixa de silenciar-les |

`Super + Ctrl + ,` et permet fer servir les notificacions sense el ratolí. La notificació més recent queda seleccionada i els seus botons numerats: prem un número per fer servir un botó, `Return` per fer clic a la notificació, `↑` i `↓` per moure't entre les notificacions, `Delete` per descartar-ne una i `Esc` per alliberar el teclat. També es desactiva per si sol al cap d'uns segons d'inactivitat.

### Silenciar les notificacions

`Super + Ctrl + Alt + ,` silencia les notificacions (no molestis). No apareix res mentre està activat, i l'indicador de la campana ratllada es queda a la barra superior per recordar-te per què l'escriptori ha quedat en silenci. També és a _Trigger > Toggle_ al menú d'Omarchy, amb els altres [commutadors](16-toggles-idle-screensaver.md).

Encara passen tres tipus de missatge: les confirmacions del mateix Omarchy per a alguna cosa que acabes de fer ("Theme changed", "Screenshot saved"), les alertes crítiques enviades des de la línia d'ordres i els codis de verificació. Les aplicacions de xat que marquen tot com a crític per forçar l'entrada davant teu no reuneixen els requisits.

Les notificacions es retenen de la mateixa manera mentre una finestra ocupa tota la pantalla en aquella pantalla, de manera que no s'interromp ni un joc ni un vídeo.

Però res no es perd. Torna a posar les últimes en pantalla, retingudes o no, amb `Super + Shift + Alt + ,`. L'historial es conserva durant un dia.

## Avisos amb drecera de teclat

### Data i hora

`Super + Ctrl + Alt + T`

![Un avís que mostra el dia, l'hora, la data i el número de setmana](images/notice-datetime.webp)

### El temps

`Super + Ctrl + Alt + W`

![Un avís del temps amb la temperatura actual, el vent, la humitat i una previsió per a tres dies](images/notice-weather.webp)

La ubicació es detecta a partir de la teva adreça IP, que normalment és prou precisa, però no sempre. Pots fixar-la amb `omarchy weather location --set Malibu`, o ser exacte afegint-hi coordenades: `omarchy weather location --set Malibu 34.0259,-118.7798`. Executa `omarchy weather location` tot sol per veure on creu que ets, i `--clear` per tornar a la detecció automàtica.

Les unitats (°C o °F) segueixen el país del lloc fixat quan n'hi ha un de desat, i triar un suggeriment de cerca desa el seu país per a tu. Des del terminal, passa un codi de país de dues lletres: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` manté Melbourne en °C fins i tot quan l'idioma del teu sistema és l'anglès dels EUA. Sense un país desat, les unitats segueixen el país que informa el servei meteorològic, i després l'idioma i els formats del teu sistema.

### Bateria

`Super + Ctrl + Alt + B`

![Un avís que mostra el percentatge de bateria, el temps fins a la càrrega completa i el consum d'energia](images/notice-battery.webp)
