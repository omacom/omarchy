# La barra superiore

La striscia lungo la parte superiore dello schermo è la barra di Omarchy. Non è una barra di stato aggiunta in un secondo momento, ma fa parte della shell di Omarchy, l'unico processo Quickshell a esecuzione continua che disegna anche il menu, le notifiche, i popup OSD e la schermata di blocco. Ecco perché il suo tema si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

È anche l'unico pezzo del desktop sempre visibile sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

## Cosa contiene per impostazione predefinita

La barra ha tre sezioni. A sinistra si trovano il logo di Omarchy (l'avviatore del menu) e gli indicatori degli spazi di lavoro. Al centro trovi gli indicatori di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento di Omarchy. A destra: il vassoio di sistema, il layout della tastiera (quando è configurato più di un layout o metodo di input), gli agenti, il bluetooth, l'audio, la rete, il display e l'alimentazione.

Alcuni di questi compaiono solo quando hanno qualcosa da dire. Il layout della tastiera appare solo se hai configurato più di un layout o metodo di input. Il badge di aggiornamento appare solo quando c'è un aggiornamento di Omarchy in attesa. Altri due widget si trovano a destra e compaiono solo quando sono pertinenti: un widget della fotocamera mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine, e un widget Shure MV7+ mentre quel microfono è collegato.

## Fare clic qua e là

Quasi tutti i widget fanno qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. Questa è la parte che sfugge alla gente: è nei pulsanti destro e centrale che si nasconde buona parte delle cose migliori.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu di Omarchy | Nuovo terminale | — |
| Spazi di lavoro | Passa a quello spazio di lavoro su questo monitor | — | Scorrimento: spazio di lavoro successivo/precedente |
| Orologio | Popup del calendario | Cambia in ciclo il formato dell'etichetta | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Disattiva l'audio | Centrale: pannello · scorrimento: volume |
| Microfono | Disattiva il microfono | — | Centrale: pannello audio · scorrimento: volume in ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Display | Pannello del display | — | Scorrimento: luminosità |
| Alimentazione | Pannello di alimentazione | Mostra/nascondi la percentuale della batteria | — |
| Media | Riproduci/pausa | Popup della copertina | Centrale: successivo · scorrimento: precedente/successivo |
| Agenti | Pannello degli agenti | Avvia il tuo agente | Centrale: aggiorna l'utilizzo |
| Vassoio | Passa il mouse per mostrare il cassetto | Clic destro sullo chevron per gestire | — |
| Aggiornamento di Omarchy | Esegui l'aggiornamento | — | — |

Non tutto ciò che vedi in quella tabella è presente sulla tua barra fin dall'inizio. Il widget multimediale (ciò che è in riproduzione tramite MPRIS, con brano e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita: aggiungili se li vuoi, come descritto sotto.

## I pannelli

Facendo clic su un'icona della barra si apre un pannello, ovvero un vero popup con cursori, elenchi e navigazione da tastiera, non un semplice suggerimento. Ognuno ha anche una scorciatoia, così non devi mai mirare a un glifo di 16 pixel:

| Scorciatoia | Pannello |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rete |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Alimentazione |
| `Super + Ctrl + Alt + D` | Calendario |
| `Super + Ctrl + Alt + E` | Orologio mondiale |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Attiva/disattiva l'n-esimo pannello nella sezione destra |

I pannelli non sono semplici riepiloghi. Sono il punto in cui fai davvero la cosa:

- **Audio** ha un cursore per il volume principale, un selettore del dispositivo di uscita e un mixer per singola app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Rete** cerca le reti Wi-Fi, mostra la potenza del segnale, si connette e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con le opzioni per connetterli/disconnetterli e i livelli della batteria.
- **Alimentazione** mostra carica, dimensioni e stato di salute della batteria, rappresenta in un grafico le ultime 24 ore del livello della batteria e del tempo di alimentazione (passa il mouse su un'ora per vedere cosa ha consumato) insieme al tempo di schermo acceso, mostra quanta batteria ha consumato l'ultima sospensione, limita la carica per preservare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili di alimentazione (ricorda una scelta separata per la batteria e per AC).
- **Display** mostra un display alla volta, con luminosità, dimensione del testo, scala, risoluzione e frequenza di aggiornamento. Con più di uno schermo, una mappa sottostante li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, oppure cambia l'intera configurazione tra Extend e Mirror. Vedi [monitor](33-monitors.md) per la storia più approfondita.
- **Orologio** apre una griglia mensile con i numeri delle settimane ISO e la navigazione tra i mesi.
- **Orologio mondiale** mantiene una riga per città, con il suo meteo e l'andamento della sua giornata. La ricerca trova anche le cittadine, oltre ai fusi orari, quindi Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, facci clic sopra e di' dove ti trovi; scegli un luogo in un altro fuso orario e anche l'orologio di sistema si sposterà lì, il che è comodo quando viaggi. Passa il mouse su una città e fai clic sul pulsante della persona per dire chi vive lì: nomi semplici, oppure handle GitHub con `@` per portare con sé anche i loro volti.

Ogni pannello accetta anche la tastiera oltre al mouse: le frecce si spostano, Return attiva, Tab passa al pannello adiacente ed Escape chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione destra, saltando il vassoio perché non ha un pannello proprio. Quindi il numero corrisponde all'icona che indicheresti.

### Tailscale e Dropbox

Altri due widget compaiono sulla barra solo dopo aver installato il servizio corrispondente da **Install → Service**, ed entrambi meritano di essere conosciuti perché fanno più che segnalare uno stato.

Il pannello **Tailscale** connette e disconnette la tailnet, passa da un account all'altro e sceglie un nodo di uscita (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad). Permette anche di sfogliare le tue macchine e, con una selezionata, `s` le invia file tramite Taildrop, il modo più veloce per spostare un file sul tuo telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. Su ogni riga della macchina c'è anche un pulsante di invio, se preferisci fare clic. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovendo uno dei due servizi, il suo widget sparisce di nuovo dalla barra.

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](09-reminders.md) in coda, una registrazione dello schermo attiva e restare sveglio, oltre agli avvisi rossi mentre sono attivi sudo senza password o [accesso senza password](48-security.md#passwordless-login). Si illuminano quando la modalità è attiva e altrimenti restano fuori dai piedi: passa il mouse proprio accanto a loro, dove si troverebbero quelli inattivi, per dare un'occhiata a questi ultimi. Facendo clic su un indicatore si attiva/disattiva quella modalità. Ce n'è un altro di solo stato: una sessione remota si illumina di rosso mentre qualcuno è connesso a questa macchina tramite gliff.

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` sul widget. E se ti interessano solo alcuni di loro, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget degli indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

La barra si configura da sola. Non devi aprire un file di configurazione per spostare le cose.

Afferra un punto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo: la barra si sposterà lì; sinistra, destra, alto o basso funzionano tutti e ogni widget si adatta (le barre verticali ricorrono a forme compatte con sole icone). Anche tenere premuto con un clic avvia lo stesso trascinamento. Fai doppio clic sinistro su quello stesso spazio vuoto per cambiare in ciclo lo sfondo della barra da trasparente a vetroso a opaco. E trascina qualsiasi widget per riordinarlo o gettarlo in un'altra sezione; gli altri widget si allontanano scorrendo per fare spazio nel punto in cui atterrerà.

Il centro della barra è una scatola: tutto ciò che contiene resta centrato come un unico gruppo e i widget su entrambi i lati pendono dai suoi bordi. Mentre trascini un widget, la scatola appare come un contorno, oppure come una linea attraverso la barra quando è vuota, e puoi rilasciare il widget al suo interno o accanto a essa. Quando un rilascio atterrerebbe nella scatola, la scatola cresce per accogliere il widget.

Un widget che vuoi avere a portata di mano ma non sempre in vista può andare nel cassetto del vassoio: trascinalo sul vassoio e il cassetto si aprirà per accoglierlo. Resta lì dopo le icone delle app, compare ogni volta che compare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è visibile. Trascinalo di nuovo fuori sulla barra per rimetterlo al suo posto.

Se preferisci scegliere da un menu, **Appearance → Menu Bar** contiene la posizione e **Bar Background** sceglie come viene disegnata la barra: **Opaque Bar**, **Glassy Bar** (trasparente, con ciò che sta dietro sfocato) oppure **Clear Bar**.

Le stesse cose hanno dei comandi, che è ciò che vuoi per una configurazione basata sui [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per aggiungere o rimuovere completamente un widget, usa i comandi dei plugin. `omarchy plugin list` stampa ogni widget conosciuto dalla shell con il suo id, e poi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Nascondere la barra

`Super + Shift + Space` disattiva e riattiva la barra senza terminare la shell: pannelli e scorciatoie continuano a funzionare, semplicemente riottieni quei pixel. Si trova anche nel menu sotto **Appearance → Menu Bar → Hide Bar**.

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

Ogni widget è una voce in uno dei cinque array di layout e le sue impostazioni si trovano inline su quella voce: non esiste un file di impostazioni separato né un sotto-oggetto `config`. `format`, `formatAlt` (ciò a cui passa il clic destro) e `verticalFormat` dell'orologio si trovano tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è la scatola al centro della barra: tutto ciò che contiene è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` pendono da entrambi i lati della scatola, ed è così che l'orologio resta perfettamente al centro anche mentre il meteo e il badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e saranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è canonico**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi tu stesso il file, diventa tuo: non c'è alcuna fusione profonda, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non compariranno automaticamente sulla tua barra. `omarchy bar defaults` ripristina il layout fornito ogni volta che vuoi ripartire da zero.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`: `idle.screensaver` e `idle.lock`, entrambi in secondi da quando sei diventato inattivo. Quindi lo screensaver predefinito entra in funzione a 150 secondi e il blocco a 300.
