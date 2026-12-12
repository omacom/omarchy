# Sfondi

Ogni tema include il proprio set di sfondi. Premi `Super + Ctrl + W` per scegliere tra quelli del tuo tema corrente. Un tema senza sfondi propri ne ottiene uno disegnato dai suoi colori: il logo Omarchy nel colore di accento del tema sul suo colore di sfondo.

## Aggiungere i tuoi

Gli sfondi aggiuntivi vengono conservati per tema, quindi uno che aggiungi compare solo con il tema a cui lo hai aggiunto. Per aggiungerne uno:

1. Vai a _Installa > Stile > Sfondo_ nel menu Omarchy (`Super + Space`). Si apre la cartella in cui sono conservati gli sfondi del tuo tema corrente.
2. Premi `Super + Shift + F` per avviare un altro gestore dei file, trova il tuo sfondo e copialo lì dentro.
3. Premi `Super + Ctrl + W` ed è incluso tra le scelte.

Aggiungerne uno tuo a un tema che non ne aveva nessuno sostituisce lo sfondo con il logo disegnato.

Puoi trovare un'enorme raccolta di fantastici sfondi curati in [dharmx/walls](https://github.com/dharmx/walls).

## Sfondi video

Gli sfondi possono essere video oltre che immagini fisse. Inserisci un file `mp4`, `m4v`, `mov`, `webm`, `mkv` o `avi` nella stessa cartella e compare insieme alle immagini.

I video vengono riprodotti dal motore per sfondi OWE. Decodifica il video una sola volta per tutti i monitor, ne riproduce l'audio tramite l'uscita audio predefinita e interrompe la riproduzione ogni volta che niente può vederlo. Uno sfondo video consuma comunque molta più energia di uno fisso.

La schermata di blocco mostra un fotogramma fisso di uno sfondo video, allo stesso modo in cui mostra un fotogramma fisso di una GIF animata.

## Intro e loop

Un tema può dare a uno sfondo fisso due tipi di video di accompagnamento. Nessuno dei due compare nel selettore degli sfondi.

| | Intro | Loop |
| --- | --- | --- |
| Cos'è | Un breve video che viene riprodotto una volta, poi torna all'immagine fissa | Una versione tranquilla della stessa immagine che continua a muoversi, mostrata al posto dell'immagine fissa |
| File per `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quando viene riprodotto | All'avvio, quando passi a un tema con quello sfondo selezionato e quando scegli quello sfondo. Non quando aggiorni un tema. | Sempre, dopo l'intro se ce n'è una. A batteria viene mostrata invece l'immagine fissa e il loop torna non appena colleghi l'alimentazione. |

Scegliere _Aspetto > Animazioni disattivate_ disattiva sia le intro che i loop e Omarchy lo fa per impostazione predefinita in una macchina virtuale. Per disattivare solo le intro, esegui `omarchy theme bg intro toggle`.
