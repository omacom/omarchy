# La barra superiore

La striscia lungo la parte superiore dello schermo è la barra superiore. Mostra le aree di lavoro, l'orologio e lo stato di audio, rete, batteria e il resto, e ogni icona su di essa apre un pannello dove modifichi quelle cose. È l'unico pezzo del desktop sempre sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

La barra superiore fa parte della shell di Omarchy, l'unico programma che disegna anche il menu, le notifiche, i popup di volume e luminosità e la schermata di blocco. Ecco perché si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

## Cosa c'è di default

La barra superiore ha tre sezioni:

- **Sinistra:** il logo Omarchy (che apre il menu Omarchy) e gli indicatori delle aree di lavoro.
- **Centro:** gli [indicatori](#indicators) di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento Omarchy.
- **Destra:** il vassoio di sistema (icone delle app in esecuzione), il layout di tastiera, gli agenti, bluetooth, audio, rete, schermo e alimentazione.

![Il lato sinistro della barra superiore: il logo Omarchy e i numeri delle aree di lavoro](images/top-bar-left.webp)
![Il centro della barra superiore: gli indicatori di stato, l'orologio, l'orologio mondiale e il meteo](images/top-bar-center.webp)

![Il lato destro della barra superiore: il vassoio, poi agenti, bluetooth, audio, schermo, rete e alimentazione](images/top-bar-right.webp)

Alcuni di questi compaiono solo quando hanno qualcosa da dire:

- Il layout di tastiera appare solo se hai configurato più di un layout o metodo di input.
- Il badge di aggiornamento appare solo quando c'è un aggiornamento Omarchy in attesa.
- Un widget fotocamera appare a destra mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine.
- Un widget Shure MV7+ appare a destra mentre quel microfono è collegato.

## Fare clic qua e là

Quasi ogni widget fa qualcosa con clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. Questa è la parte che sfugge alla gente: i pulsanti destro e centrale sono dove si nasconde gran parte delle cose buone.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nuovo terminale | — |
| Aree di lavoro | Attiva quell'area di lavoro su questo monitor | — | Scorrimento: area di lavoro successiva/precedente |
| Orologio | Popup del calendario | Cicla il formato dell'etichetta | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Silenzia | Centrale: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centrale: pannello audio · scorrimento: volume di ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Schermo | Pannello schermo | — | Scorrimento: luminosità |
| Alimentazione | Pannello alimentazione | Attiva/disattiva la percentuale della batteria | — |
| Contenuti multimediali | Riproduci/pausa | Popup della copertina | Centrale: successivo · scorrimento: precedente/successivo |
| Agenti | Pannello agenti | Avvia il tuo agente | Centrale: aggiorna l'utilizzo |
| Vassoio | Passa il mouse per rivelare il cassetto | Clic destro sullo chevron per gestire | — |
| Aggiornamento Omarchy | Esegui l'aggiornamento | — | — |

Non tutto in quella tabella è sulla tua barra superiore fin da subito. Il widget multimediale (cosa è in riproduzione ora, con traccia e artista a scorrimento) e il widget microfono sono entrambi integrati ma disattivati di default. Aggiungili se li vuoi, come descritto in [riorganizzare la barra](#rearranging-the-bar).

## I pannelli

Fare clic su un'icona sulla barra superiore apre un pannello, che è un vero popup con cursori, elenchi e navigazione da tastiera invece di un tooltip. Ognuno ha anche una scorciatoia, così non devi mai mirare a un glifo di 16 pixel:

| Scorciatoia | Pannello |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Attiva/disattiva l'ennesimo pannello nella sezione destra |

Bluetooth, Audio, Display e Power sono anche nel menu Omarchy sotto _Setup > Hardware_, e il Wi-Fi sotto _Setup > Network_, ciascuno finché la sua icona è sulla barra.

I pannelli non sono semplici display. Sono dove fai davvero la cosa:

- **Audio** ha un cursore del volume principale, un selettore del dispositivo di uscita e un mixer per app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Network** cerca reti Wi-Fi, mostra l'intensità del segnale, si connette e ti lascia scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con connessione/disconnessione e livelli della batteria. Associare un nuovo dispositivo è trattato in [audio e Bluetooth](#sound-and-bluetooth).
- **Power** mostra carica, dimensioni e salute della batteria, e quanto ha consumato l'ultimo periodo di sospensione. Traccia le ultime 24 ore di livello della batteria e tempo con alimentazione (passa il mouse su un'ora per vedere cosa ha usato) insieme al tempo di schermo acceso. Limita anche la carica per preservare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili energetici (ricorda una scelta separata per batteria e AC).
- **Display** mostra uno schermo alla volta, con luminosità, dimensione del testo, scala, risoluzione e frequenza di aggiornamento. Con più di uno schermo, una mappa sotto li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, o cambia l'intera configurazione tra Extend e Mirror. Vedi [monitor](34-monitors.md) per saperne di più.
- **Clock** apre una griglia mensile con numeri di settimana ISO e avanzamento per mese.
- **World clock** mantiene una riga per città, con il suo meteo e come sta andando la sua giornata. La ricerca trova anche le cittadine oltre ai fusi orari, così Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, cliccala e di' dove sei. Scegli un posto in un altro fuso orario e anche l'orologio di sistema si sposta lì, il che è comodo quando viaggi. Passa il mouse su una città e clicca il pulsante della persona per dire chi ci vive: nomi semplici, o handle GitHub `@` per portare anche i loro volti.

Ogni pannello accetta anche la tastiera oltre al mouse: le frecce si muovono, `Return` attiva, `Tab` passa al pannello vicino e `Esc` chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione destra, saltando il vassoio perché non ha un pannello proprio. Così il numero corrisponde all'icona che indicheresti.

### Tailscale e Dropbox

Altri due widget appaiono sulla barra superiore solo dopo che installi il servizio corrispondente da _Install > Service_, ed entrambi fanno più che riportare lo stato. Vedi [app e servizi commerciali](22-commercial-apps-services.md) per i servizi stessi.

Il pannello **Tailscale** connette e disconnette la tua tailnet (la rete privata che Tailscale crea con le tue macchine), cambia account e sceglie un nodo di uscita, una macchina attraverso cui esce il tuo traffico internet (sia le tue macchine sia le regioni Mullvad compaiono in quell'elenco).

Sfoglia anche le tue macchine. Con una selezionata, `s` invia file a essa tramite Taildrop, il trasferimento file di Tailscale, che è il modo più veloce per spostare un file sul telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. C'è anche un pulsante di invio su ogni riga macchina, se preferisci cliccare. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`. Vedi [rete](36-networking.md) per saperne di più.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovere uno dei due servizi toglie di nuovo il suo widget dalla barra superiore.

## Audio e Bluetooth

Due pannelli coprono tutto ciò che riguarda cosa senti e cosa ti sente: Audio con `Super + Ctrl + A` e Bluetooth con `Super + Ctrl + B`. Entrambi si aprono anche dalle loro icone sulla barra superiore.

### Collegare cuffie, altoparlanti, mouse e tastiere Bluetooth

1. Metti il dispositivo in modalità di associazione. Di solito è una pressione lunga sul suo pulsante di accensione o Bluetooth finché una luce non lampeggia.
2. Apri il pannello Bluetooth con `Super + Ctrl + B`. Esegue la scansione appena si apre. Se il Bluetooth è spento, accendilo prima nel pannello.
3. Trova il dispositivo sotto _AVAILABLE_ e premi _Pair_.

Ecco fatto. Il dispositivo sale su _CONNECTED_, e da quel momento si riconnette da solo quando è acceso nelle vicinanze. Rimane nel pannello sotto _PAIRED_ mentre è lontano, dove puoi _Connect_ manualmente, _Disconnect_ o _Forget_ per ricominciare.

Se l'audio continua a uscire dal laptop dopo che le cuffie si connettono, sceglile come uscita nel pannello Audio.

### Scegliere da dove esce ed entra l'audio

Il pannello Audio ha tre parti:

- _OUTPUT_ ha il volume e ogni posto dove l'audio può andare: altoparlanti del laptop, cuffie, un monitor via HDMI, un altoparlante Bluetooth. Cliccane uno per inviare tutto lì, incluso ciò che è già in riproduzione.
- _INPUT_ fa lo stesso per i microfoni.
- _SOURCES_ elenca ogni app che sta producendo audio in questo momento con un volume proprio, così puoi abbassare una scheda del browser o un gioco senza toccare il resto. Appare solo mentre qualcosa è in riproduzione.

Sulla tastiera, i tasti volume e silenzia fanno quello che ti aspetti, e `Alt` con volume su o giù si muove a passi più fini. `Shift + Mute` passa all'uscita successiva, che è il modo rapido per passare tra altoparlanti e cuffie. Il tasto di silenziamento del microfono silenzia il microfono.

### Dal terminale

| Comando | Cosa fa |
| --- | --- |
| `omarchy bluetooth status` | Se il Bluetooth è attivo e cosa è connesso |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, ricordata tra i riavvii |
| `omarchy bluetooth scan` | Cerca dispositivi vicini |
| `omarchy bluetooth pair "AirPods Pro"` | Associa, autorizza e connetti un dispositivo, per nome o indirizzo |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Come i pulsanti del pannello |
| `omarchy audio output switch` | Passa all'uscita successiva |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` e `-1` per passi fini |
| `omarchy audio input mute` | Silenzia o riattiva il microfono |

Se audio o Bluetooth smettono del tutto di funzionare, vedi [risoluzione dei problemi](50-troubleshooting.md).

## Indicatori

Il piccolo gruppo al centro è il widget indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](13-reminders.md) in coda, una registrazione dello schermo attiva e resta sveglio, più avvisi rossi mentre sudo senza password o [accesso senza password](49-security.md#passwordless-login) è attivo. Si illuminano quando la modalità è attiva e altrimenti stanno fuori dai piedi. Passa il mouse proprio accanto a essi, dove siederebbero quelli inattivi, e quelli sbiadiscono attenuati, così puoi cliccarne uno per attivarlo senza conoscere la sua scorciatoia. Cliccare uno attivo lo disattiva. Un altro è solo stato: una sessione remota si illumina di rosso mentre qualcuno è connesso a questa macchina tramite gliff. Le modalità stesse sono trattate in [interruttori](16-toggles-idle-screensaver.md).

Se preferisci che siano sempre visibili, imposta `alwaysShow` a `true` sulla voce `omarchy.indicators` in [il file di configurazione](#the-config-file). E se ti interessano solo alcuni di essi, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

Non devi aprire un file di configurazione per spostare le cose. Lo fai con il mouse:

- **Sposta la barra.** Afferra un pezzo vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposta lì. Sinistra, destra, alto o basso funzionano tutti, e ogni widget si adatta (le barre verticali ripiegano su forme compatte solo icone). Un clic e tieni premuto avvia lo stesso trascinamento.
- **Cambia il suo sfondo.** Fai doppio clic sinistro su quello stesso spazio vuoto per ciclare lo sfondo della barra da trasparente a vetroso a opaco.
- **Sposta un widget.** Trascina qualsiasi widget per riordinarlo o lanciarlo in un'altra sezione. Gli altri widget si separano scorrendo per fare spazio dove atterrerà.

Il centro della barra è un riquadro: tutto ciò che c'è dentro resta centrato come un unico gruppo, e i widget su entrambi i lati pendono dai suoi bordi. Mentre trascini un widget il riquadro si mostra come un contorno, o una linea attraverso la barra quando è vuoto, e puoi rilasciare dentro di esso o accanto a esso. Quando un rilascio atterrerebbe nel riquadro, il riquadro cresce per accogliere il widget.

Un widget che vuoi a portata di mano ma non sempre in vista può andare nel cassetto del vassoio: trascinalo sul vassoio, e il cassetto si apre per accoglierlo. Sta lì dopo le icone delle app, appare ogni volta che appare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è su. Trascinalo di nuovo fuori sulla barra per rimetterlo.

Se preferisci scegliere da un menu, _Appearance > Menu Bar_ ha la posizione, e _Background_ sceglie come viene disegnata la barra: _Opaque_, _Glassy_ (trasparente, con ciò che c'è dietro sfocato) o _Clear_.

Le stesse cose hanno comandi, che è ciò che vuoi per una configurazione [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per aggiungere o rimuovere del tutto un widget, usa i comandi plugin. `omarchy plugin list` stampa ogni widget che la shell conosce con il suo id, e poi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Nascondere la barra

`Super + Shift + Space` nasconde e riaccende la barra. Pannelli e scorciatoie continuano a funzionare, riottieni solo i pixel. È anche nel menu sotto _Appearance > Menu Bar > Hide_.

## Il file di configurazione

Tutto è memorizzato in `~/.config/omarchy/shell.json`, sotto la chiave `bar`. Ecco una versione ridotta:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Ogni widget è una voce in uno dei cinque array di layout, e le sue impostazioni stanno inline su quella voce. Non c'è un file impostazioni separato né un sotto-oggetto `config`. Il `format` dell'orologio, `formatAlt` (a cosa cicla il clic destro) e `verticalFormat` vivono tutti lì su `{ "id": "omarchy.clock" }`.

`center` è il riquadro al centro della barra: tutto ciò che c'è dentro è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` pendono su entrambi i lati del riquadro, ed è così che l'orologio resta perfettamente al centro anche mentre meteo e badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e sono centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è quello che conta**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi il file tu stesso, è tuo. Omarchy non fonde i suoi predefiniti nel tuo file, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non appariranno automaticamente sulla tua barra. `omarchy bar defaults` rimette il layout fornito ogni volta che vuoi una lavagna pulita.

Lo stesso file contiene anche i tuoi tempi di inattività a livello superiore, fuori dalla chiave `bar`. Vedi [inattività](16-toggles-idle-screensaver.md#idle).
