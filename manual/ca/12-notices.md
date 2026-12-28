# Notificacions i avisos

Les notificacions de les aplicacions i del mateix Omarchy apareixen a la cantonada superior dreta de la pantalla enfocada. Els avisos són notificacions que demanes amb una drecera: la data i l'hora, l'estat de la bateria i el temps actual.

## Notificacions

Les notificacions de la mateixa aplicació o lloc s'apilen en una pila, perquè un canal de Slack xerraire no faci fora de la pantalla l'error de compilació. Passa el cursor per sobre d'una pila per obrir-la en ventall; no lliscarà res de nou sota el punter mentre llegeixes. Fes clic en una targeta per saltar d'on ve. Fes clic amb el botó dret, amb el botó central o prem la ✕ per descartar-la.

Les targetes ofereixen el que porten: _Copia el codi_ per als codis de verificació (que es mantenen fora de l'[historial del porta-retalls](11-unified-clipboard-history.md) i s'esborren al cap d'un minut), a més de qualsevol botó que proporcioni l'aplicació. Els enllaços del text d'una notificació s'obren en fer-hi clic.

### Dreceres de teclat per a les notificacions

| Drecera | Funció |
| --- | --- |
| `Super + ,` | Descartar la notificació més recent, o obrir allò a què apunta quan ho ofereix |
| `Super + Alt + ,` | Descartar només l'última |
| `Super + Shift + ,` | Descartar-les totes |
| `Super + Shift + Alt + ,` | Obrir l'historial |
| `Super + Ctrl + ,` | Controlar les notificacions amb el teclat |
| `Super + Ctrl + Alt + ,` | Silenciar les notificacions, o deixar de silenciar-les |

`Super + Ctrl + ,` et permet fer servir les notificacions sense el ratolí. La notificació més recent queda seleccionada i els seus botons, numerats: prem un número per fer-ne servir un, `Return` per fer clic a la notificació, `↑` i `↓` per moure't entre notificacions, `Delete` per descartar-ne una i `Esc` per tornar el teclat. També es desactiva sol al cap d'uns segons sense activitat.

### Silenciar les notificacions

`Super + Ctrl + Alt + ,` silencia les notificacions (no molestis). No apareix res mentre està activat, i l'indicador de la campana ratllada es manté a la barra superior per recordar-te per què l'escriptori s'ha quedat en silenci. També es troba a _Activador > Commuta_ al menú d'Omarchy, amb els altres [commutadors](16-toggles-idle-screensaver.md).

Tres tipus de missatge encara passen: les confirmacions del mateix Omarchy per a alguna cosa que acabes de fer ("Tema canviat", "Captura de pantalla desada"), les alertes crítiques enviades des de la línia d'ordres i els codis de verificació. Les aplicacions de xat que ho marquen tot com a crític per obrir-se pas per força davant teu no compten.

Les notificacions es retenen de la mateixa manera mentre una finestra és en pantalla completa en aquell monitor, perquè no s'interrompi un joc o un vídeo.

Tanmateix, no es perd res. Torna a posar en pantalla les últimes, retingudes o no, amb `Super + Shift + Alt + ,`. L'historial es conserva durant un dia.

## Avisos per drecera

### Data i hora

`Super + Ctrl + Alt + T`

![Un avís que mostra el dia, l'hora, la data i el número de setmana](images/notice-datetime.webp)

### Temps

`Super + Ctrl + Alt + W`

![Un avís meteorològic amb la temperatura actual, el vent, la humitat i una previsió de tres dies](images/notice-weather.webp)

La ubicació es detecta a partir de la teva adreça IP, que normalment és prou aproximada, però no sempre. La pots precisar amb `omarchy weather location --set Malibu`, o ser exacte afegint-hi coordenades: `omarchy weather location --set Malibu 34.0259,-118.7798`. Executa `omarchy weather location` tot sol per veure on creu que ets, i `--clear` per tornar a la detecció automàtica.

Les unitats (°C o °F) segueixen el país del lloc fixat quan n'hi ha un de desat, i triar un suggeriment de cerca en desa el país per tu. Des del terminal, passa un codi de país de dues lletres: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` manté Melbourne en °C encara que l'idioma del teu sistema sigui l'anglès dels EUA. Sense un país desat, les unitats segueixen el país que informa el servei meteorològic, i després l'idioma i els formats del teu sistema.

### Bateria

`Super + Ctrl + Alt + B`

![Un avís que mostra el percentatge de bateria, el temps fins a la càrrega completa i el consum d'energia](images/notice-battery.webp)
