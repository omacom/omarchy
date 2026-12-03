# Avisos

Les notificacions arriben a la cantonada superior dreta de la pantalla enfocada. També pots accedir ràpidament a la data i l'hora, l'estat de la bateria i el temps actual amb els avisos de drecera de teclat.

## Notificacions

Les notificacions de la mateixa aplicació o lloc s'apilen en una baralla, de manera que un canal de Slack xerraire no treu de la pantalla l'error de compilació. Passa el cursor per sobre d'una baralla per desplegar-la en ventall; res de nou no llisca sota el punter mentre llegeixes. Fes clic en una targeta per saltar al lloc d'on ve, fes clic amb el botó dret, clic amb el botó central o prem el ✕ per descartar-la.

Les targetes ofereixen el que porten: _Copia el codi_ per als codis de verificació (que es mantenen fora de l'[historial del porta-retalls](08-unified-clipboard-history.md) i s'esborren al cap d'un minut), a més de qualsevol botó que proporcioni l'aplicació. Els enllaços del text d'una notificació s'obren en fer-hi clic.

`Super + ,` descarta la notificació més recent, o obre allò a què apunta quan ho ofereix, `Super + Alt + ,` descarta només l'última, `Super + Shift + ,` les descarta totes i `Super + Shift + Alt + ,` obre l'historial. Per fer-les servir sense el ratolí, prem `Super + Ctrl + ,`. La notificació més recent queda seleccionada i els seus botons numerats: prem un número per fer servir un botó, `Enter` per fer clic a la notificació, `↑` i `↓` per moure't entre notificacions, `Delete` per descartar-ne una i `Esc` per tornar el teclat. També es deixa anar sol al cap d'uns quants segons sense activitat.

Silenciar les notificacions les reté, excepte les confirmacions del mateix Omarchy, les alertes d'emergència i els codis de verificació, que acabes de demanar fa un moment. Torna a posar les últimes a la pantalla, retingudes o no, amb `Super + Shift + Alt + ,`. L'historial es conserva durant un dia.

## Avisos de drecera de teclat

### Data i hora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Temps

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

La ubicació es detecta a partir de la teva adreça IP, que normalment és prou aproximada, però no sempre. La pots precisar amb `omarchy weather location --set Malibu`, o ser exacte afegint-hi les coordenades: `omarchy weather location --set Malibu 34.0259,-118.7798`. Executa `omarchy weather location` sol per veure on creu que ets, i `--clear` per tornar a la detecció automàtica.

Les unitats segueixen el país del lloc fixat quan n'hi ha un de desat, i en triar un suggeriment de cerca se'n desa el país per tu. Des de la CLI, passa un codi de dues lletres: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` manté Melbourne en °C en una sessió `en_US` fins i tot quan wttr.in no està disponible. Sense un país desat, les unitats segueixen el país que informa wttr.in i, després, la configuració regional de la sessió.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
