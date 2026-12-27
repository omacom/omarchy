# La barra superiore

La striscia lungo il bordo superiore dello schermo è la barra superiore. Mostra gli spazi di lavoro, l'orologio e lo stato di audio, rete, batteria e tutto il resto, e ogni icona su di essa apre un pannello da cui puoi modificare quelle cose. È l'unico elemento del desktop sempre presente sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

La barra superiore fa parte della shell di Omarchy, l'unico programma che disegna anche il menu, le notifiche, i popup di volume e luminosità e la schermata di blocco. Ecco perché si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

## Cosa contiene per impostazione predefinita

La barra superiore ha tre sezioni:

- **Sinistra:** il logo di Omarchy (che apre il menu di Omarchy) e gli indicatori degli spazi di lavoro.
- **Centro:** gli [indicatori](#indicators) di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento di Omarchy.
- **Destra:** il vassoio di sistema (le icone delle app in esecuzione), il layout della tastiera, gli agenti, bluetooth, audio, rete, schermo e alimentazione.

![La sinistra della barra superiore: il logo di Omarchy e i numeri degli spazi di lavoro](images/top-bar-left.webp)
![Il centro della barra superiore: gli indicatori di stato, l'orologio, l'orologio mondiale e il meteo](images/top-bar-center.webp)

![La destra della barra superiore: il vassoio di sistema, poi agenti, bluetooth, audio, schermo, rete e alimentazione](images/top-bar-right.webp)

Alcuni di questi compaiono solo quando hanno qualcosa da dire:

- Il layout della tastiera compare solo se hai configurato più di un layout o metodo di inserimento.
- Il badge di aggiornamento compare solo quando c'è un aggiornamento di Omarchy in attesa.
- Un widget della fotocamera compare a destra mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine.
- Un widget Shure MV7+ compare a destra mentre quel microfono è collegato.

## Fare clic in giro

Quasi ogni widget fa qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. È la parte che sfugge a molti: i pulsanti destro e centrale nascondono molte delle cose migliori.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu di Omarchy | Nuovo terminale | — |
| Spazi di lavoro | Porta in primo piano quello spazio di lavoro su questo monitor | — | Scorrimento: spazio di lavoro successivo/precedente |
| Orologio | Popup del calendario | Passa da un formato dell'etichetta all'altro | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Silenzia | Centrale: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centrale: pannello audio · scorrimento: volume in ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Schermo | Pannello dello schermo | — | Scorrimento: luminosità |
| Alimentazione | Pannello di alimentazione | Mostra/nascondi la percentuale della batteria | — |
| Media | Play/pausa | Popup della copertina | Centrale: successivo · scorrimento: precedente/successivo |
| Agenti | Pannello degli agenti | Avvia il tuo agente | Centrale: aggiorna l'utilizzo |
| Vassoio di sistema | Passa il mouse per mostrare il cassetto | Clic destro sullo chevron per gestirlo | — |
| Aggiornamento di Omarchy | Esegui l'aggiornamento | — | — |

Non tutto ciò che vedi in quella tabella è presente sulla barra superiore fin dall'inizio. Il widget media (ciò che è in riproduzione ora, con brano e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita. Aggiungili se li vuoi, come descritto in [riorganizzare la barra](#rearranging-the-bar).

## I pannelli

Facendo clic su un'icona nella barra superiore si apre un pannello, cioè un vero popup con cursori, elenchi e navigazione da tastiera invece di un semplice tooltip. Ognuno ha anche una scorciatoia, così non devi mai prendere la mira su un glifo da 16 pixel:

| Scorciatoia | Pannello |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rete |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Schermo |
| `Super + Ctrl + P` | Alimentazione |
| `Super + Ctrl + Alt + D` | Calendario |
| `Super + Ctrl + Alt + E` | Orologio mondiale |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Attiva/disattiva l'n-esimo pannello nella sezione di destra |

Bluetooth, Audio, Schermo e Alimentazione si trovano anche nel menu di Omarchy sotto _Setup > Hardware_, e Wi-Fi sotto _Setup > Network_, ciascuno finché la sua icona è presente sulla barra.

I pannelli non sono semplici indicatori. Sono il punto in cui fai davvero le cose:

- **Audio** ha un cursore del volume principale, un selettore del dispositivo di uscita e un mixer per app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Network** cerca reti Wi-Fi, mostra la potenza del segnale, si collega e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con collegamento/scollegamento e livelli della batteria. L'associazione di un nuovo dispositivo è descritta in [audio e Bluetooth](#sound-and-bluetooth).
- **Power** mostra carica, dimensioni e salute della batteria, e quanta batteria ha usato l'ultima sospensione. Traccia le ultime 24 ore di livello della batteria e tempo con alimentazione collegata (passa il mouse su un'ora per vedere cosa ha usato) accanto al tempo di schermo acceso. Limita anche la carica per preservare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili di alimentazione (ricorda una scelta separata per batteria e AC).
- **Display** mostra uno schermo alla volta, con luminosità, dimensione del testo, scala, risoluzione e frequenza di aggiornamento. Con più di uno schermo, una mappa sotto li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, oppure cambia l'intera configurazione tra Extend e Mirror. Vedi [monitor](34-monitors.md) per saperne di più.
- **Clock** apre una griglia mensile con numeri di settimana ISO e passaggio da un mese all'altro.
- **World clock** mantiene una riga per città, con il suo meteo e come sta andando la sua giornata. La ricerca trova anche le cittadine oltre ai fusi orari, così Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, fai clic su di essa e dì dove sei. Scegli un posto in un altro fuso orario e anche l'orologio di sistema si sposterà lì, il che è comodo quando viaggi. Passa il mouse su una città e fai clic sul pulsante della persona per dire chi vive lì: nomi semplici, oppure handle GitHub `@` per portare con sé anche i loro volti.

Ogni pannello accetta sia la tastiera sia il mouse: le frecce spostano, `Return` attiva, `Tab` passa al pannello vicino e `Esc` chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione di destra, saltando il vassoio di sistema perché non ha un pannello proprio. Il numero corrisponde quindi all'icona che indicheresti.

### Tailscale e Dropbox

Altri due widget compaiono sulla barra superiore solo dopo aver installato il servizio corrispondente da _Install > Service_, ed entrambi fanno più che segnalare uno stato. Vedi [app e servizi commerciali](22-commercial-apps-services.md) per i servizi stessi.

Il pannello **Tailscale** collega e scollega la tua tailnet (la rete privata che Tailscale crea con le tue macchine), passa da un account all'altro e sceglie un exit node, una macchina da cui esce il tuo traffico internet (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad).

Permette anche di esplorare le tue macchine. Con una selezionata, `s` le invia file tramite Taildrop, il trasferimento file di Tailscale, che è il modo più veloce per spostare un file sul telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. Su ogni riga di macchina c'è anche un pulsante di invio, se preferisci fare clic. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`. Vedi [rete](36-networking.md) per saperne di più.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovendo uno dei due servizi, il suo widget scompare di nuovo dalla barra superiore.

## Audio e Bluetooth

Due pannelli coprono tutto ciò che riguarda ciò che ascolti e ciò che ti ascolta: Audio con `Super + Ctrl + A` e Bluetooth con `Super + Ctrl + B`. Entrambi si aprono anche dalle loro icone nella barra superiore.

### Collegare cuffie, altoparlanti, mouse e tastiere Bluetooth

1. Metti il dispositivo in modalità di associazione. Di solito è una pressione lunga sul suo pulsante di accensione o Bluetooth finché una luce non lampeggia.
2. Apri il pannello Bluetooth con `Super + Ctrl + B`. Avvia la scansione appena si apre. Se Bluetooth è disattivato, attivalo prima nel pannello.
3. Trova il dispositivo sotto _AVAILABLE_ e premi _Pair_.

Tutto qui. Il dispositivo sale in _CONNECTED_ e da quel momento si ricollega da solo quando è acceso nelle vicinanze. Mentre è lontano resta nel pannello sotto _PAIRED_, dove puoi usare _Connect_ per collegarlo manualmente, _Disconnect_ per scollegarlo o _Forget_ per ricominciare da capo.

Se l'audio continua a uscire dal laptop dopo che le cuffie si sono collegate, selezionale come uscita nel pannello Audio.

### Scegliere da dove esce ed entra l'audio

Il pannello Audio ha tre parti:

- _OUTPUT_ ha il volume e ogni posto in cui l'audio può andare: altoparlanti del laptop, cuffie, un monitor tramite HDMI, un altoparlante Bluetooth. Fai clic su uno per inviare tutto lì, incluso ciò che è già in riproduzione. Le AirPods con cancellazione del rumore mostrano qui anche la loro batteria e tre modalità di ascolto: _Noiseless_ esclude il mondo, _Adaptive_ si adatta a esso e _Transparent_ lo lascia entrare.
- _INPUT_ fa lo stesso per i microfoni.
- _SOURCES_ elenca ogni app che sta producendo audio in questo momento con un volume proprio, così puoi abbassare una scheda del browser o un gioco senza toccare il resto. Compare solo mentre qualcosa è in riproduzione.

Sulla tastiera, i tasti volume e mute fanno ciò che ti aspetti, e `Alt` con volume su o giù procede a passi più fini. `Shift + Mute` passa all'uscita successiva, che è il modo rapido per passare dagli altoparlanti alle cuffie e viceversa. Il tasto mute del microfono silenzia il microfono.

### Dal terminale

| Comando | Cosa fa |
| --- | --- |
| `omarchy bluetooth status` | Se Bluetooth è attivo e cosa è collegato |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, ricordata tra i riavvii |
| `omarchy bluetooth scan` | Cerca dispositivi vicini |
| `omarchy bluetooth pair "AirPods Pro"` | Associa, autorizza e collega un dispositivo, per nome o indirizzo |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Come i pulsanti del pannello |
| `omarchy audio output switch` | Passa all'uscita successiva |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, oppure `+1` e `-1` per passi fini |
| `omarchy audio input mute` | Silenzia o riattiva il microfono |

Se audio o Bluetooth smettono del tutto di funzionare, vedi [risoluzione dei problemi](50-troubleshooting.md).

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](13-reminders.md) in coda, una registrazione dello schermo attiva e restare attivo, più avvisi rossi mentre sono attivi sudo senza password o [accesso senza password](49-security.md#passwordless-login). Si illuminano quando la modalità è attiva e per il resto non danno fastidio. Passa il mouse subito accanto a essi, dove si troverebbero quelli inattivi, e questi compaiono attenuati, così puoi fare clic su uno per attivarlo senza conoscerne la scorciatoia. Facendo clic su uno attivo lo disattivi di nuovo. Ce n'è un altro solo di stato: una sessione remota si illumina di rosso mentre qualcuno è collegato a questa macchina tramite gliff. Le modalità stesse sono descritte in [interruttori](16-toggles-idle-screensaver.md).

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` nella voce `omarchy.indicators` nel [file di configurazione](#the-config-file). E se ti interessano solo alcuni di essi, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget degli indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

Non devi aprire un file di configurazione per spostare le cose. Lo fai con il mouse:

- **Spostare la barra.** Afferra un punto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposterà lì. Sinistra, destra, sopra o sotto funzionano tutti, e ogni widget si adatta (le barre verticali ripiegano su forme compatte con sole icone). Anche un clic prolungato avvia lo stesso trascinamento.
- **Cambiare il suo sfondo.** Fai doppio clic sinistro sullo stesso spazio vuoto per far passare lo sfondo della barra da trasparente a vitreo a opaco.
- **Spostare un widget.** Trascina qualsiasi widget per riordinarlo o lanciarlo in un'altra sezione. Gli altri widget si scostano per fare spazio nel punto in cui atterrerà.

Il centro della barra è un riquadro: tutto ciò che vi si trova resta centrato come un unico gruppo, e i widget su entrambi i lati si agganciano ai suoi bordi. Mentre trascini un widget, il riquadro appare come un contorno, o come una linea lungo la barra quando è vuoto, e puoi rilasciare il widget dentro di esso o accanto a esso. Quando il rilascio avverrebbe nel riquadro, il riquadro si allarga per accogliere il widget.

Un widget che vuoi tenere a portata di mano ma non sempre in vista può andare nel cassetto del vassoio di sistema: trascinalo sul vassoio e il cassetto si aprirà per accoglierlo. Resta lì dopo le icone delle app, compare ogni volta che compare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è visibile. Trascinalo di nuovo fuori, sulla barra, per rimetterlo a posto.

Se preferisci scegliere da un menu, _Appearance > Menu Bar_ contiene la posizione e _Background_ sceglie come viene disegnata la barra: _Opaque_, _Glassy_ (trasparente, con ciò che sta dietro sfocato) o _Clear_.

Le stesse cose hanno dei comandi, che è ciò che vuoi per una configurazione con [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per aggiungere o rimuovere del tutto un widget, usa i comandi plugin. `omarchy plugin list` stampa ogni widget conosciuto dalla shell con il suo id, e poi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra delle applicazioni o una barra dei menu

Altri tre widget sono integrati e disattivati per impostazione predefinita, per una barra che funziona come quella del computer da cui provieni. Compaiono su una barra lungo il bordo superiore o inferiore.

| Widget | Cos'è | Come attivarlo |
| --- | --- | --- |
| Elenco finestre | Le finestre dello spazio di lavoro per icona e titolo. Fai clic su una per metterla in primo piano, o per minimizzare quella in cui ti trovi; il clic centrale la chiude | `omarchy plugin enable omarchy.window-list` |
| Barra dei menu | I menu per l'app in cui ti trovi e le sue finestre, e uno per il sistema quando il menu di Omarchy non è sulla barra | `omarchy plugin enable omarchy.menu-bar` |
| Titolo dello schermo | La versione di Omarchy e la memoria libera | `omarchy plugin enable omarchy.screen-title` |

L'elenco finestre e la barra dei menu riportano anche indietro le finestre minimizzate, così con uno dei due attivo puoi spegnere il dock e continuare comunque a minimizzare.

Il menu di Omarchy può portare una parola accanto al suo logo, come Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Nascondere la barra

`Super + Shift + Space` nasconde la barra e la mostra di nuovo. Pannelli e scorciatoie continuano a funzionare, recuperi solo i pixel. Si trova anche nel menu sotto _Appearance > Menu Bar > Hide_.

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

Ogni widget è una voce in uno dei cinque array di layout, e le sue impostazioni si trovano inline in quella voce. Non esiste un file di impostazioni separato e nessun sotto-oggetto `config`. `format`, `formatAlt` (ciò a cui passa il clic destro) e `verticalFormat` dell'orologio vivono tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è il riquadro al centro della barra: tutto ciò che vi si trova è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` si agganciano ai due lati del riquadro, ed è così che l'orologio resta perfettamente al centro anche quando meteo e badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e verranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è quello che conta**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi il file da solo, diventa tuo. Omarchy non fonde le sue impostazioni predefinite nel tuo file, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non compariranno automaticamente sulla tua barra. `omarchy bar defaults` ripristina il layout fornito ogni volta che vuoi ripartire da zero.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`. Vedi [inattività](16-toggles-idle-screensaver.md#idle).
