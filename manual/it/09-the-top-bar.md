# La barra superiore

La striscia lungo la parte superiore dello schermo è la barra superiore. Mostra i tuoi workspace, l'orologio e lo stato di audio, rete, batteria e tutto il resto, e ogni icona su di essa apre un pannello in cui puoi modificare quelle cose. È l'unico pezzo del desktop sempre presente sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

La barra superiore fa parte della shell di Omarchy, l'unico programma che disegna anche il menu, le notifiche, i popup di volume e luminosità e la schermata di blocco. Ecco perché si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

## Cosa contiene per impostazione predefinita

La barra superiore ha tre sezioni:

- **Sinistra:** il logo di Omarchy (che apre il menu di Omarchy) e gli indicatori dei workspace.
- **Centro:** gli [indicatori](#indicators) di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento di Omarchy.
- **Destra:** la system tray (icone delle app in esecuzione), il layout della tastiera, gli agents, il bluetooth, l'audio, la rete, il display e l'alimentazione.

![La parte sinistra della barra superiore: il logo di Omarchy e i numeri dei workspace](images/top-bar-left.webp)
![La parte centrale della barra superiore: gli indicatori di stato, l'orologio, l'orologio mondiale e il meteo](images/top-bar-center.webp)

![La parte destra della barra superiore: il tray, poi agents, bluetooth, audio, display, rete e alimentazione](images/top-bar-right.webp)

Alcuni di questi compaiono solo quando hanno qualcosa da dire:

- Il layout della tastiera appare solo se hai configurato più di un layout o metodo di input.
- Il badge di aggiornamento appare solo quando c'è un aggiornamento di Omarchy in attesa.
- Un widget della fotocamera appare sulla destra mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine.
- Un widget Shure MV7+ appare sulla destra mentre quel microfono è collegato.

## Cliccare in giro

Quasi ogni widget fa qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. È la parte che sfugge alla gente: è nei pulsanti destro e centrale che si nasconde buona parte delle cose migliori.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu di Omarchy | Nuovo terminale | — |
| Workspace | Metti a fuoco quel workspace su questo monitor | — | Scorrimento: workspace successivo/precedente |
| Orologio | Popup del calendario | Passa ciclicamente al formato successivo dell'etichetta | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Silenzia | Centrale: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centrale: pannello audio · scorrimento: volume di input |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Display | Pannello display | — | Scorrimento: luminosità |
| Alimentazione | Pannello di alimentazione | Attiva/disattiva la percentuale della batteria | — |
| Media | Riproduci/pausa | Popup della copertina | Centrale: successivo · scorrimento: precedente/successivo |
| Agents | Pannello Agents | Avvia il tuo agent | Centrale: aggiorna l'utilizzo |
| Tray | Passa il mouse per mostrare il cassetto | Clic destro sulla freccia per gestirlo | — |
| Aggiornamento di Omarchy | Esegui l'aggiornamento | — | — |

Non tutto ciò che è in quella tabella è sulla tua barra superiore fin dall'inizio. Il widget media (cosa è in riproduzione ora, con brano e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita. Aggiungili se li vuoi, come descritto in [riorganizzare la barra](#rearranging-the-bar).

## I pannelli

Fare clic su un'icona sulla barra superiore apre un pannello, che è un vero popup con cursori, elenchi e navigazione da tastiera invece di un tooltip. Ogni pannello ha anche una scorciatoia, così non devi mai mirare a un glifo di 16 pixel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

I pannelli non sono semplici indicatori. È lì che fai davvero la cosa:

- **Audio** ha un cursore del volume principale, un selettore del dispositivo di output e un mixer per app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Network** cerca le reti Wi-Fi, mostra la potenza del segnale, si connette e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con connessione/disconnessione e livelli della batteria. Associare un nuovo dispositivo è spiegato in [audio e Bluetooth](#sound-and-bluetooth).
- **Power** mostra carica, dimensioni e stato di salute della tua batteria, e quanta batteria ha usato l'ultima sospensione. Traccia le ultime 24 ore di livello della batteria e di tempo con alimentazione collegata (passa il mouse su un'ora per vedere quanto ha usato) insieme al tuo tempo di schermo acceso. Limita anche la carica per preservare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili di alimentazione (ricorda una scelta separata per batteria e AC).
- **Display** mostra un display alla volta, con la sua luminosità, dimensione del testo, scala, risoluzione e frequenza di aggiornamento. Con più di uno schermo, una mappa sotto li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, o cambia l'intera configurazione tra Extend e Mirror. Vedi [monitor](34-monitors.md) per saperne di più.
- **Clock** apre una griglia del mese con i numeri delle settimane ISO e lo spostamento tra mesi.
- **World clock** mantiene una riga per città, con il suo meteo e come sta andando la sua giornata. La ricerca trova le cittadine oltre ai fusi orari, quindi Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, fai clic su di essa e dì dove ti trovi. Scegli un luogo in un altro fuso orario e anche l'orologio di sistema si sposta lì, il che è comodo quando viaggi. Passa il mouse su una città e fai clic sul pulsante con la persona per dire chi vive lì: nomi semplici, o handle GitHub con `@` per portare con sé anche i loro volti.

Ogni pannello accetta la tastiera oltre al mouse: le frecce si muovono, `Return` attiva, `Tab` passa al pannello vicino e `Esc` chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione destra, saltando il tray perché non ha un pannello proprio. Così il numero corrisponde all'icona che indicheresti.

### Tailscale e Dropbox

Altri due widget compaiono sulla barra superiore solo dopo che hai installato il servizio corrispondente da _Install > Service_, ed entrambi fanno più che segnalare uno stato. Vedi [app e servizi commerciali](22-commercial-apps-services.md) per i servizi stessi.

Il pannello **Tailscale** connette e disconnette la tua tailnet (la rete privata che Tailscale crea con le tue macchine), passa da un account all'altro e sceglie un exit node, una macchina attraverso cui esce il tuo traffico internet (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad).

Esplora anche le tue macchine. Con una selezionata, `s` le invia file tramite Taildrop, il trasferimento file di Tailscale, che è il modo più veloce per spostare un file sul tuo telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. C'è anche un pulsante di invio su ogni riga di macchina, se preferisci fare clic. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`. Vedi [rete](36-networking.md) per saperne di più.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovere uno dei due servizi toglie di nuovo il suo widget dalla barra superiore.

## Audio e Bluetooth

Due pannelli coprono tutto ciò che riguarda ciò che senti e ciò che ti sente: Audio con `Super + Ctrl + A` e Bluetooth con `Super + Ctrl + B`. Entrambi si aprono anche dalle loro icone nella barra superiore.

### Collegare cuffie, altoparlanti, mouse e tastiere Bluetooth

1. Metti il dispositivo in modalità di associazione. Di solito è una pressione prolungata sul suo pulsante di accensione o Bluetooth finché una luce non lampeggia.
2. Apri il pannello Bluetooth con `Super + Ctrl + B`. Inizia la scansione appena si apre. Se il Bluetooth è disattivato, attivalo prima nel pannello.
3. Trova il dispositivo sotto _AVAILABLE_ e premi _Pair_.

È tutto. Il dispositivo si sposta su in _CONNECTED_, e da quel momento in poi si riconnette da solo quando viene acceso nelle vicinanze. Resta nel pannello sotto _PAIRED_ mentre è lontano, dove puoi _Connect_ manualmente, _Disconnect_ o _Forget_ per ricominciare da capo.

Se il suono continua a uscire dal laptop dopo che le cuffie si connettono, sceglile come output nel pannello Audio.

### Scegliere da dove esce e dove entra il suono

Il pannello Audio ha tre parti:

- _OUTPUT_ ha il volume e ogni luogo in cui il suono può andare: altoparlanti del laptop, cuffie, un monitor tramite HDMI, un altoparlante Bluetooth. Fai clic su uno per inviare tutto lì, incluso ciò che è già in riproduzione.
- _INPUT_ fa lo stesso per i microfoni.
- _SOURCES_ elenca ogni app che sta producendo suono in questo momento con un volume proprio, così puoi abbassare una scheda del browser o un gioco senza toccare il resto. Appare solo mentre qualcosa è in riproduzione.

Sulla tastiera, i tasti volume e silenzia fanno ciò che ti aspetti, e `Alt` con volume su o giù si muove a passi più fini. `Shift + Mute` passa all'output successivo, che è il modo rapido per alternare tra altoparlanti e cuffie. Il tasto di silenziamento del microfono silenzia il microfono.

### Dal terminale

| Comando | Cosa fa |
| --- | --- |
| `omarchy bluetooth status` | Se il Bluetooth è attivo e cosa è connesso |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, ricordata tra i riavvii |
| `omarchy bluetooth scan` | Cerca dispositivi vicini |
| `omarchy bluetooth pair "AirPods Pro"` | Associa, autorizza e connette un dispositivo, per nome o indirizzo |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Come i pulsanti del pannello |
| `omarchy audio output switch` | Passa all'output successivo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, o `+1` e `-1` per passi fini |
| `omarchy audio input mute` | Silenzia o riattiva il microfono |

Se l'audio o il Bluetooth smettono del tutto di funzionare, vedi [risoluzione dei problemi](50-troubleshooting.md).

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](13-reminders.md) in coda, una registrazione dello schermo attiva e restare sveglio, oltre ad avvisi rossi mentre sono attivi sudo senza password o [accesso senza password](49-security.md#passwordless-login). Si illuminano quando la modalità è attiva e altrimenti restano fuori dai piedi. Passa il mouse proprio accanto a essi, dove si troverebbero quelli inattivi, e quelli sfumano attenuati, così puoi fare clic su uno per attivarlo senza conoscerne la scorciatoia. Fare clic su uno attivo lo disattiva di nuovo. Un altro è solo di stato: una sessione remota si illumina di rosso mentre qualcuno è connesso a questa macchina tramite gliff. Le modalità stesse sono spiegate in [interruttori](16-toggles-idle-screensaver.md).

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` nell'elemento `omarchy.indicators` nel [file di configurazione](#the-config-file). E se ti interessano solo alcuni di essi, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

Non devi aprire un file di configurazione per spostare le cose. Lo fai con il mouse:

- **Spostare la barra.** Afferra un punto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposta lì. Sinistra, destra, alto o basso funzionano tutti, e ogni widget si adatta (le barre verticali ricorrono a forme compatte con sole icone). Un clic e tieni premuto avvia lo stesso trascinamento.
- **Cambiare il suo sfondo.** Fai doppio clic sinistro sullo stesso spazio vuoto per far scorrere ciclicamente lo sfondo della barra da trasparente a vetroso a opaco.
- **Spostare un widget.** Trascina qualsiasi widget per riordinarlo o lanciarlo in un'altra sezione. Gli altri widget si allontanano scorrendo per fare spazio nel punto in cui atterrerà.

La parte centrale della barra è un riquadro: qualunque cosa ci sia dentro resta centrata come un unico gruppo, e i widget su entrambi i lati pendono dai suoi bordi. Mentre trascini un widget il riquadro appare come un contorno, o una linea attraverso la barra quando è vuoto, e puoi rilasciare dentro di esso o accanto a esso. Quando un rilascio atterrerebbe nel riquadro, il riquadro cresce per accogliere il widget.

Un widget che vuoi tenere a portata ma non sempre in vista può andare nel cassetto del tray: trascinalo sul tray e il cassetto si apre per accoglierlo. Sta lì dopo le icone delle app, appare ogni volta che il cassetto appare e mantiene il suo cassetto aperto mentre il suo pannello è aperto. Trascinalo di nuovo fuori sulla barra per rimetterlo al suo posto.

Se preferisci scegliere da un menu, _Appearance > Menu Bar_ ha la posizione, e _Bar Background_ sceglie come viene disegnata la barra: _Opaque Bar_, _Glassy Bar_ (trasparente, con ciò che c'è dietro sfocato) o _Clear Bar_.

Le stesse cose hanno comandi, che è ciò che vuoi per una configurazione con [dotfiles](44-dotfiles.md):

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

`Super + Shift + Space` attiva/disattiva la barra. I pannelli e le scorciatoie continuano a funzionare, ti riprendi solo i pixel. È anche nel menu sotto _Appearance > Menu Bar > Hide Bar_.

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

Ogni widget è un elemento in uno dei cinque array di layout, e le sue impostazioni stanno inline su quell'elemento. Non c'è un file di impostazioni separato e nessun sotto-oggetto `config`. Il `format`, il `formatAlt` dell'orologio (ciò a cui passa ciclicamente il clic destro) e il `verticalFormat` vivono tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è il riquadro al centro della barra: tutto ciò che contiene è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` pendono su entrambi i lati del riquadro, ed è così che l'orologio resta perfettamente al centro anche mentre il meteo e il badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e saranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è quello che conta**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi tu stesso il file, è tuo. Omarchy non fonde i suoi valori predefiniti nel tuo file, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non appariranno automaticamente sulla tua barra. `omarchy bar defaults` rimette il layout fornito ogni volta che vuoi una lavagna pulita.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`. Vedi [inattività](16-toggles-idle-screensaver.md#idle).
