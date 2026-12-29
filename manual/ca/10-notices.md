# Avisos

Les notificacions apareixen a la cantonada superior dreta de la pantalla focalitzada. També pots consultar ràpidament la data i l'hora, l'estat de la bateria i el temps actual amb els avisos de tecla d'accés ràpid.

## Notificacions

Les notificacions de la mateixa aplicació o lloc s'apilen en una baralla, de manera que un canal de Slack xerraire no faci fora de la pantalla l'avís que la compilació ha fallat. Passa el ratolí per sobre d'una baralla per obrir-la en ventall; mentre llegeixes, no apareixerà res de nou sota el punter. Fes clic en una targeta per saltar d'on ve, i fes-hi clic amb el botó dret, amb el botó central o prem la ✕ per descartar-la.

Les targetes ofereixen el que porten: _Copia el codi_ per als codis de verificació (que es mantenen fora de l'[historial del porta-retalls](08-unified-clipboard-history.md) i s'esborren al cap d'un minut), a més de qualsevol botó que proporcioni l'aplicació. Els enllaços del text d'una notificació s'obren en fer-hi clic.

`Super + ,` descarta la notificació més recent, o obre allò que assenyala quan ho ofereix, `Super + Alt + ,` descarta només l'última, `Super + Shift + ,` les descarta totes, i `Super + Shift + Alt + ,` obre l'historial. Per fer-les servir sense el ratolí, prem `Super + Ctrl + ,`. Es selecciona la notificació més recent i els seus botons es numeren: prem un número per fer-ne servir un, `Enter` per fer clic a la notificació, `↑` i `↓` per moure't entre les notificacions, `Delete` per descartar-ne una i `Esc` per retornar el teclat. També es desactiva tot sol al cap d'uns segons sense activitat.

Silenciar les notificacions les reté, excepte les confirmacions del mateix Omarchy, les alertes d'emergència i els codis de verificació, que has demanat fa un moment. Les notificacions també es retenen de la mateixa manera mentre hi ha una finestra a pantalla completa en aquella pantalla, de manera que un joc o un vídeo no s'interrompi. Torna a posar a la pantalla les últimes, retingudes o no, amb `Super + Shift + Alt + ,`. L'historial es conserva durant un dia.

## Avisos de tecla d'accés ràpid

### Data i hora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Temps

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

La ubicació es detecta a partir de la teva adreça IP, cosa que normalment és prou aproximada, però no sempre. Pots precisar-la amb `omarchy weather location --set Malibu`, o ser exacte afegint-hi coordenades: `omarchy weather location --set Malibu 34.0259,-118.7798`. Executa `omarchy weather location` tot sol per veure on creu que ets, i `--clear` per tornar a la detecció automàtica.

Les unitats segueixen el país del lloc fixat quan n'hi ha un de desat, i triar un suggeriment de cerca també te'n desa el país. Des de la CLI, passa un codi de dues lletres: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` manté Melbourne en °C en una sessió `en_US` fins i tot quan wttr.in no està disponible. Sense un país desat, les unitats segueixen el país que informa wttr.in i, després, la configuració regional de la sessió.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
