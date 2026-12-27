# La barra superiore

La striscia lungo la parte superiore dello schermo è la barra superiore. Mostra le aree di lavoro, l'orologio e lo stato di audio, rete, batteria e il resto, e ogni icona su di essa apre un pannello in cui modifichi quelle cose. È l'unico pezzo del desktop sempre presente sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

La barra superiore fa parte della shell di Omarchy, il singolo programma che disegna anche il menu, le notifiche, i popup di volume e luminosità e la schermata di blocco. Ecco perché si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

## Cosa contiene per impostazione predefinita

La barra superiore ha tre sezioni:

- **Sinistra:** il logo di Omarchy (che apre il menu Omarchy) e gli indicatori delle aree di lavoro.
- **Centro:** gli [indicatori](#indicators) di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento di Omarchy.
- **Destra:** il vassoio di sistema (icone delle app in esecuzione), il layout della tastiera, gli agenti, bluetooth, audio, rete, display e alimentazione.

![La parte sinistra della barra superiore: il logo di Omarchy e i numeri delle aree di lavoro](images/top-bar-left.webp)
![Il centro della barra superiore: indicatori di stato, l'orologio, l'orologio mondiale e il meteo](images/top-bar-center.webp)

![La parte destra della barra superiore: il vassoio, poi agenti, bluetooth, audio, display, rete e alimentazione](images/top-bar-right.webp)

Alcuni di questi compaiono solo quando hanno qualcosa da dire:

- Il layout della tastiera compare solo se hai configurato più di un layout o metodo di input.
- Il badge di aggiornamento compare solo quando c'è un aggiornamento di Omarchy in attesa.
- Un widget della fotocamera compare a destra mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine.
- Un widget Shure MV7+ compare a destra mentre quel microfono è collegato.

## Interagire con i clic

Quasi ogni widget fa qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. Questa è la parte che sfugge alla gente: i pulsanti destro e centrale sono dove si nasconde gran parte delle cose interessanti.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nuovo terminale | — |
| Aree di lavoro | Attiva quell'area di lavoro su questo monitor | — | Scorrimento: area di lavoro successiva/precedente |
| Orologio | Popup del calendario | Passa da un formato dell'etichetta all'altro | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Silenzia | Centrale: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centrale: pannello audio · scorrimento: volume in ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Display | Pannello display | — | Scorrimento: luminosità |
| Alimentazione | Pannello alimentazione | Mostra/nascondi la percentuale della batteria | — |
| Media | Riproduci/pausa | Popup della copertina | Centrale: successivo · scorrimento: precedente/successivo |
| Agenti | Pannello agenti | Avvia il tuo agente | Centrale: aggiorna l'utilizzo |
| Vassoio | Passa il mouse per mostrare il cassetto | Clic destro sullo chevron per gestirlo | — |
| Aggiornamento Omarchy | Esegui l'aggiornamento | — | — |

Non tutto in quella tabella è sulla tua barra superiore fin da subito. Il widget media (cosa sta suonando adesso, con brano e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita. Aggiungili se li vuoi, come descritto in [riorganizzare la barra](#rearranging-the-bar).

## I pannelli

Fare clic su un'icona nella barra superiore apre un pannello, che è un vero popup con slider, elenchi e navigazione da tastiera invece di un tooltip. Ognuno ha anche un tasto rapido, così non devi mai mirare a un glifo da 16 pixel:

| Tasto rapido | Pannello |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rete |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Alimentazione |
| `Super + Ctrl + Alt + D` | Calendario |
| `Super + Ctrl + Alt + E` | Orologio mondiale |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Attiva/disattiva l'ennesimo pannello nella sezione destra |

Bluetooth, Audio, Display e Alimentazione sono anche nel menu Omarchy sotto _Setup > Hardware_, e Wi-Fi sotto _Setup > Network_, ciascuno finché la sua icona è sulla barra.

I pannelli non sono semplici riepiloghi. Sono dove fai davvero le cose:

- **Audio** ha uno slider per il volume principale, un selettore del dispositivo di uscita e un mixer per singola app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Rete** cerca reti Wi-Fi, mostra la potenza del segnale, si connette e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con connessione/disconnessione e livelli della batteria. L'associazione di un nuovo dispositivo è trattata in [audio e Bluetooth](#sound-and-bluetooth).
- **Alimentazione** mostra carica, dimensioni e salute della batteria, e quanta batteria ha usato l'ultima sospensione. Traccia le ultime 24 ore di livello della batteria e tempo con alimentazione collegata (passa il mouse su un'ora per vedere cosa ha usato) insieme al tempo di schermo acceso. Limita anche la carica per preservare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili di alimentazione (ricorda una scelta separata per batteria e AC).
- **Display** mostra un display alla volta, con luminosità, dimensione del testo, scala, risoluzione e frequenza di aggiornamento. Con più di uno schermo, una mappa sotto li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, oppure passa l'intera configurazione tra Extend e Mirror. Vedi [monitor](34-monitors.md) per saperne di più.
- **Orologio** apre una griglia mensile con numeri delle settimane ISO e avanzamento per mese.
- **Orologio mondiale** mantiene una riga per città, con il suo meteo e come sta andando la sua giornata. La ricerca trova paesi e città oltre ai fusi orari, così Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, fai clic su di essa e dì dove ti trovi. Scegli un luogo in un altro fuso orario e anche l'orologio di sistema si sposta lì, il che è comodo quando viaggi. Passa il mouse su una città e fai clic sul pulsante con la persona per dire chi vive lì: nomi semplici, oppure handle GitHub con `@` per portare con sé anche i loro volti.

Ogni pannello accetta anche la tastiera oltre al mouse: le frecce si muovono, `Return` attiva, `Tab` passa al pannello vicino e `Esc` chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione destra, saltando il vassoio perché non ha un pannello proprio. Così il numero corrisponde all'icona che indicheresti.

### Tailscale e Dropbox

Altri due widget compaiono sulla barra superiore solo dopo che installi il servizio corrispondente da _Install > Service_, ed entrambi fanno più che riportare lo stato. Vedi [app e servizi commerciali](22-commercial-apps-services.md) per i servizi stessi.

Il pannello **Tailscale** connette e disconnette la tua tailnet (la rete privata che Tailscale crea con le tue macchine), passa da un account all'altro e sceglie un exit node, una macchina attraverso cui esce il tuo traffico internet (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad).

Esplora anche le tue macchine. Con una selezionata, `s` invia file a essa tramite Taildrop, il trasferimento file di Tailscale, che è il modo più veloce per spostare un file sul tuo telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. C'è anche un pulsante di invio su ogni riga della macchina, se preferisci fare clic. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`. Vedi [rete](36-networking.md) per saperne di più.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovere uno dei due servizi toglie di nuovo il suo widget dalla barra superiore.

## Audio e Bluetooth

Due pannelli coprono tutto ciò che riguarda ciò che ascolti e ciò che ti ascolta: Audio con `Super + Ctrl + A` e Bluetooth con `Super + Ctrl + B`. Entrambi si aprono anche dalle loro icone nella barra superiore.

### Collegare cuffie, altoparlanti, mouse e tastiere Bluetooth

1. Metti il dispositivo in modalità di associazione. Di solito è una pressione prolungata sul suo pulsante di accensione o Bluetooth finché una luce non lampeggia.
2. Apri il pannello Bluetooth con `Super + Ctrl + B`. Inizia la scansione appena si apre. Se Bluetooth è spento, accendilo prima nel pannello.
3. Trova il dispositivo sotto _AVAILABLE_ e premi _Pair_.

Ecco fatto. Il dispositivo sale in _CONNECTED_, e da quel momento in poi si riconnette da solo quando viene acceso nelle vicinanze. Resta nel pannello sotto _PAIRED_ mentre è lontano, dove puoi usare _Connect_ per collegarlo manualmente, _Disconnect_ per disconnetterlo oppure _Forget_ per ricominciare da capo.

Se il suono continua a uscire dal laptop dopo che le cuffie si collegano, sceglile come uscita nel pannello Audio.

### Scegliere da dove esce ed entra il suono

Il pannello Audio ha tre parti:

- _OUTPUT_ ha il volume e ogni luogo in cui il suono può andare: altoparlanti del laptop, cuffie, un monitor tramite HDMI, un altoparlante Bluetooth. Fai clic su uno per inviare tutto lì, incluso ciò che è già in riproduzione. Le AirPods con cancellazione del rumore mostrano qui anche la loro batteria e tre modalità di ascolto: _Noiseless_ esclude il mondo, _Adaptive_ si adatta a esso e _Transparent_ lo lascia entrare.
- _INPUT_ fa lo stesso per i microfoni.
- _SOURCES_ elenca ogni app che sta producendo suono in questo momento con un volume proprio, così puoi abbassare una scheda del browser o un gioco senza toccare il resto. Compare solo mentre qualcosa è in riproduzione.

Sulla tastiera, i tasti volume e mute fanno ciò che ti aspetti, e `Alt` con volume su o giù si muove a passi più fini. `Shift + Mute` passa all'uscita successiva, che è il modo rapido per passare tra altoparlanti e cuffie. Il tasto di silenziamento del microfono silenzia il microfono.

### Dal terminale

| Comando | Cosa fa |
| --- | --- |
| `omarchy bluetooth status` | Se Bluetooth è attivo e cosa è connesso |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, ricordata tra i riavvii |
| `omarchy bluetooth scan` | Cerca dispositivi vicini |
| `omarchy bluetooth pair "AirPods Pro"` | Associa, rende attendibile e collega un dispositivo, per nome o indirizzo |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Lo stesso dei pulsanti del pannello |
| `omarchy audio output switch` | Passa all'uscita successiva |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, oppure `+1` e `-1` per passi fini |
| `omarchy audio input mute` | Silenzia o riattiva il microfono |

Se audio o Bluetooth smettono del tutto di funzionare, vedi [risoluzione dei problemi](50-troubleshooting.md).

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Questi sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](13-reminders.md) in coda, una registrazione dello schermo attiva e restare sveglio, più avvisi rossi mentre sudo senza password o [accesso senza password](49-security.md#passwordless-login) è attivo. Si illuminano quando la modalità è attiva e altrimenti restano in disparte. Passa il mouse proprio accanto a essi, dove si troverebbero quelli inattivi, e quelli sbiadiscono in versione attenuata, così puoi fare clic su uno per attivarlo senza conoscerne il tasto rapido. Fare clic su uno attivo lo disattiva di nuovo. Ce n'è uno in più solo di stato: una sessione remota si illumina di rosso mentre qualcuno è connesso a questa macchina tramite gliff. Le modalità stesse sono trattate in [toggle](16-toggles-idle-screensaver.md).

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` nella voce `omarchy.indicators` in [il file di configurazione](#the-config-file). E se ti interessano solo alcuni di essi, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

Non devi aprire un file di configurazione per spostare le cose. Lo fai con il mouse:

- **Sposta la barra.** Afferra un punto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposta lì. Sinistra, destra, alto o basso funzionano tutti, e ogni widget si adatta (le barre verticali ripiegano su forme compatte con sole icone). Un clic prolungato avvia lo stesso trascinamento.
- **Cambia il suo sfondo.** Fai doppio clic sinistro su quello stesso spazio vuoto per far passare lo sfondo della barra da trasparente a vetroso a opaco.
- **Sposta un widget.** Trascina qualsiasi widget per riordinarlo o lanciarlo in un'altra sezione. Gli altri widget si separano scorrendo per fare spazio dove atterrerà.

Il centro della barra è un riquadro: tutto ciò che contiene resta centrato come un unico gruppo, e i widget su entrambi i lati pendono dai suoi bordi. Mentre trascini un widget, il riquadro si mostra come un contorno, o come una linea attraverso la barra quando è vuoto, e puoi rilasciare dentro di esso o accanto a esso. Quando un rilascio atterrerebbe nel riquadro, il riquadro cresce per accogliere il widget.

Un widget che vuoi a portata di mano ma non sempre in vista può andare nel cassetto del vassoio: trascinalo sul vassoio, e il cassetto si apre per accoglierlo. Si trova lì dopo le icone delle app, compare ogni volta che compare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è attivo. Trascinalo di nuovo fuori sulla barra per rimetterlo al suo posto.

Se preferisci scegliere da un menu, _Appearance > Menu Bar_ ha la posizione, e _Background_ sceglie come viene disegnata la barra: _Opaque_, _Glassy_ (trasparente, con ciò che sta dietro sfocato) o _Clear_.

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

### Una barra delle applicazioni o una barra dei menu

Altri tre widget sono integrati e disattivati per impostazione predefinita, per una barra che funziona come quella del computer da cui vieni. Compaiono su una barra in alto o in basso.

| Widget | Cos'è | Come attivarlo |
| --- | --- | --- |
| Elenco finestre | Le finestre dell'area di lavoro per icona e titolo. Fai clic su una per attivarla, o per minimizzare quella in cui ti trovi; il clic centrale la chiude | `omarchy plugin enable omarchy.window-list` |
| Barra dei menu | Menu per l'app in cui ti trovi e le sue finestre, e uno per il sistema quando il menu Omarchy non è sulla barra | `omarchy plugin enable omarchy.menu-bar` |
| Titolo schermo | La versione di Omarchy e la memoria libera | `omarchy plugin enable omarchy.screen-title` |

L'elenco finestre e la barra dei menu riportano indietro anche le finestre minimizzate. Senza nessuno dei due, un dock disattivato compare mentre una finestra è minimizzata.

Il menu Omarchy può portare una parola accanto al suo logo, come Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Nascondere la barra

`Super + Shift + Space` disattiva e riattiva la barra. Pannelli e tasti rapidi continuano a funzionare, recuperi solo i pixel. Si trova anche nel menu sotto _Appearance > Menu Bar > Hide_.

## Il file di configurazione

Tutto è archiviato in `~/.config/omarchy/shell.json`, sotto la chiave `bar`. Ecco una versione ridotta:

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

Ogni widget è una voce in uno dei cinque array di layout, e le sue impostazioni si trovano inline su quella voce. Non c'è un file delle impostazioni separato e nessun sotto-oggetto `config`. `format`, `formatAlt` (ciò a cui passa il clic destro) e `verticalFormat` dell'orologio vivono tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è il riquadro al centro della barra: tutto ciò che contiene è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` pendono su entrambi i lati del riquadro, ed è così che l'orologio resta perfettamente al centro anche mentre meteo e badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e saranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è quello che conta**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi tu stesso il file, diventa tuo. Omarchy non unisce le sue impostazioni predefinite nel tuo file, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non compariranno automaticamente sulla tua barra. `omarchy bar defaults` rimette il layout fornito ogni volta che vuoi ripartire da zero.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`. Vedi [inattività](16-toggles-idle-screensaver.md#idle).
