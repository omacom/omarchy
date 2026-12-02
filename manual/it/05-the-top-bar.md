# La barra superiore

La striscia lungo la parte superiore dello schermo è la barra di Omarchy. Non è una barra di stato appiccicata sopra, ma parte della shell di Omarchy, il singolo processo Quickshell di lunga durata che disegna anche il menu, le notifiche, i popup OSD e la schermata di blocco. Ecco perché si abbina perfettamente a tutto il resto e perché un pannello si apre istantaneamente invece di avviare una nuova app.

È anche l'unico elemento del desktop sempre presente sullo schermo, quindi vale la pena sapere a cosa servono tutti quei piccoli glifi.

## Cosa contiene per impostazione predefinita

La barra ha tre sezioni. A sinistra si trovano il logo di Omarchy (il lanciatore del menu) e gli indicatori degli spazi di lavoro. Al centro trovi gli indicatori di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento di Omarchy. A destra: il vassoio di sistema, il layout della tastiera (quando è configurato più di un layout o metodo di input), gli agenti, Bluetooth, la rete, l'audio, il display e l'alimentazione.

Alcuni di questi compaiono solo quando hanno qualcosa da dire. Il layout della tastiera appare solo se hai configurato più di un layout o metodo di input. Il badge di aggiornamento appare solo quando c'è un aggiornamento di Omarchy in attesa.

## Fare clic in giro

Quasi ogni widget fa qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. È questa la parte che sfugge alla gente — è nei pulsanti destro e centrale che si nasconde gran parte delle cose migliori.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu di Omarchy | Nuovo terminale | — |
| Spazi di lavoro | Attiva quello spazio di lavoro su questo monitor | — | Scorrimento: spazio di lavoro successivo/precedente |
| Orologio | Popup del calendario | Passa ciclicamente al formato successivo dell'etichetta | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Silenzia | Centrale: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centrale: pannello audio · scorrimento: volume in ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Display | Pannello del display | — | Scorrimento: luminosità |
| Alimentazione | Pannello di alimentazione | Mostra/nascondi la percentuale della batteria | — |
| Media | Riproduci/pausa | Popup della copertina | Centrale: successivo · scorrimento: precedente/successivo |
| Agenti | Pannello degli agenti | Avvia il tuo agente | Centrale: aggiorna l'utilizzo |
| Vassoio | Passa il mouse sopra per mostrare il cassetto | Clic destro sullo chevron per gestirlo | — |
| Aggiornamento di Omarchy | Esegui l'aggiornamento | — | — |

Non tutto ciò che vedi in quella tabella è presente sulla tua barra fin da subito. Il widget multimediale (MPRIS now-playing, con traccia e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita — aggiungili se li vuoi, come descritto di seguito.

## I pannelli

Fare clic su un'icona della barra apre un pannello, che è un vero popup con cursori, elenchi e navigazione da tastiera, non un tooltip. Ognuno ha anche una scorciatoia da tastiera, così non devi mai prendere la mira su un glifo da 16 pixel:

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
| `Super + Ctrl + 1-9` | Attiva/disattiva l'n-esimo pannello nella sezione di destra |

I pannelli non sono semplici indicatori. Sono il punto in cui fai davvero le cose:

- **Audio** ha un cursore del volume principale, un selettore del dispositivo di uscita e un mixer per singola app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Rete** cerca reti Wi-Fi, mostra l'intensità del segnale, si connette e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con connessione/disconnessione e livelli della batteria.
- **Alimentazione** mostra le statistiche della batteria, traccia in un grafico le ultime 24 ore di livello della batteria e tempo con alimentazione collegata (passa il mouse su un'ora per vedere quanto ha consumato) insieme al tempo di schermo acceso, limita la carica per preservare la batteria, cambia i profili di alimentazione (ricorda una scelta separata per batteria e AC) e mostra alcune informazioni di sistema.
- **Display** include un cursore per la luminosità, la dimensione del testo, preset per il ridimensionamento dei monitor e — quando hai più di uno schermo — controlli per singolo monitor. Vedi [monitor](33-monitors.md) per approfondire.
- **Orologio** apre una griglia mensile con i numeri di settimana ISO e la navigazione tra i mesi.
- **Orologio mondiale** mantiene una riga per città, con il suo meteo e l'andamento della sua giornata. La ricerca trova paesi e città oltre ai fusi orari, così Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, fai clic su di essa e indica dove ti trovi; scegli un luogo in un altro fuso orario e anche l'orologio di sistema si sposterà lì, il che è comodo quando viaggi. Passa il mouse su una città e fai clic sul pulsante con la persona per indicare chi ci vive — nomi semplici, oppure handle GitHub con `@` per portare con sé anche i loro volti.

Ogni pannello accetta sia la tastiera sia il mouse: le frecce spostano, Return attiva, Tab passa al pannello adiacente ed Escape chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione di destra, saltando il vassoio perché non ha un pannello proprio. Così il numero corrisponde all'icona che indicheresti.

### Tailscale e Dropbox

Altri due widget compaiono sulla barra solo dopo aver installato il servizio corrispondente da **Installa → Servizio**, ed entrambi vale la pena conoscerli perché fanno più che segnalare uno stato.

Il pannello **Tailscale** connette e disconnette la tailnet, passa da un account all'altro e sceglie un exit node (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad). Sfoglia anche le tue macchine — e, con una selezionata, `s` le invia file tramite Taildrop, che è il modo più veloce per spostare un file sul tuo telefono o su un altro portatile. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. Su ogni riga di macchina c'è anche un pulsante di invio, se preferisci fare clic. La stessa operazione dal terminale è `omarchy tailscale send <machine> [file...]`.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovere uno dei due servizi toglie di nuovo il suo widget dalla barra.

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](09-reminders.md) in coda, una registrazione dello schermo attiva e restare sveglio, più avvisi mentre sudo senza password è attivo o qualcuno è connesso a una sessione remota. Si illuminano quando la modalità è attiva e altrimenti restano in disparte — passa il mouse proprio accanto a essi, dove si troverebbero quelli inattivi, per dare un'occhiata a questi ultimi. Fare clic su un indicatore attiva o disattiva quella modalità. Ce n'è un altro di solo stato: una sessione remota si illumina di rosso mentre qualcuno è connesso a questa macchina tramite gliff.

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` nel widget. E se ti interessano solo alcuni di essi, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget degli indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

La barra si configura da sola. Non devi aprire un file di configurazione per spostare le cose.

Afferra un tratto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposterà lì — sinistra, destra, alto o basso funzionano tutti, e ogni widget si adatta (le barre verticali ripiegano su forme compatte con sole icone). Un clic prolungato avvia lo stesso trascinamento. Fai doppio clic sinistro su quello stesso spazio vuoto per far passare ciclicamente lo sfondo della barra da trasparente a vetroso a opaco. E trascina qualsiasi widget per riordinarlo o lanciarlo in un'altra sezione; gli altri widget si scostano per fare spazio nel punto in cui atterrerà.

Il centro della barra è una scatola: tutto ciò che contiene resta centrato come un unico gruppo, e i widget ai suoi lati si agganciano ai suoi bordi. Mentre trascini un widget, la scatola appare come un contorno, o come una linea attraverso la barra quando è vuota, e puoi rilasciare dentro di essa o accanto a essa. Quando un rilascio cadrebbe nella scatola, la scatola si allarga per accogliere il widget.

Un widget che vuoi tenere a portata di mano ma non sempre in vista può andare nel cassetto del vassoio: trascinalo sul vassoio e il cassetto si aprirà per accoglierlo. Si posiziona lì dopo le icone delle app, compare ogni volta che compare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è visibile. Trascinalo di nuovo fuori sulla barra per rimetterlo al suo posto.

Se preferisci scegliere da un menu, **Aspetto → Barra dei menu** contiene la posizione e **Sfondo della barra** sceglie come viene disegnata la barra: **Barra opaca**, **Barra vetrosa** (trasparente, con ciò che sta dietro sfocato) o **Barra trasparente**.

Le stesse cose hanno dei comandi, che è ciò che vuoi per una configurazione con [dotfiles](31-dotfiles.md):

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

`Super + Shift + Space` disattiva e riattiva la barra senza terminare la shell — pannelli e scorciatoie continuano a funzionare, recuperi solo i pixel. Si trova anche nel menu sotto **Aspetto → Barra dei menu → Nascondi barra**.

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

Ogni widget è una voce in uno dei cinque array di layout, e le sue impostazioni si trovano inline su quella voce — non c'è un file di impostazioni separato e nessun sotto-oggetto `config`. `format`, `formatAlt` (ciò a cui passa ciclicamente il clic destro) e `verticalFormat` dell'orologio vivono tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è la scatola al centro della barra: tutto ciò che contiene è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` si agganciano ai due lati della scatola, ed è così che l'orologio resta perfettamente al centro anche mentre il meteo e il badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e saranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è canonico**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi tu stesso il file, diventa tuo — non c'è nessuna fusione profonda, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non compariranno automaticamente sulla tua barra. `omarchy bar defaults` ripristina il layout fornito ogni volta che vuoi ripartire da zero.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`: `idle.screensaver` e `idle.lock`, entrambi in secondi da quando sei diventato inattivo. Così lo screensaver predefinito entra in azione a 150 secondi e il blocco a 300.
