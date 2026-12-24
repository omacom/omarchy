# La barra superiore

La striscia lungo il bordo superiore dello schermo è la barra superiore. Mostra gli spazi di lavoro, l'orologio e lo stato di audio, rete, batteria e tutto il resto, e ogni icona su di essa apre un pannello in cui puoi modificare quelle cose. È l'unico elemento del desktop sempre visibile sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

La barra superiore fa parte della shell di Omarchy, l'unico programma che disegna anche il menu, le notifiche, i popup di volume e luminosità e la schermata di blocco. Ecco perché il suo tema si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

## Cosa contiene per impostazione predefinita

La barra superiore ha tre sezioni:

- **Sinistra:** il logo di Omarchy (che apre il menu di Omarchy) e gli indicatori degli spazi di lavoro.
- **Centro:** gli [indicatori](#indicators) di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un badge di aggiornamento di Omarchy.
- **Destra:** il vassoio di sistema (le icone delle app in esecuzione), il layout della tastiera, gli agenti, il Bluetooth, l'audio, la rete, lo schermo e l'alimentazione.

![La sinistra della barra superiore: il logo di Omarchy e i numeri degli spazi di lavoro](images/top-bar-left.webp)
![Il centro della barra superiore: gli indicatori di stato, l'orologio, l'orologio mondiale e il meteo](images/top-bar-center.webp)

![La destra della barra superiore: il vassoio, poi agenti, Bluetooth, audio, schermo, rete e alimentazione](images/top-bar-right.webp)

Alcuni di questi compaiono solo quando hanno qualcosa da dire:

- Il layout della tastiera compare solo se hai configurato più di un layout o metodo di input.
- Il badge di aggiornamento compare solo quando c'è un aggiornamento di Omarchy in attesa.
- Un widget della fotocamera compare a destra mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine.
- Un widget Shure MV7+ compare a destra mentre quel microfono è collegato.

## Usare i clic

Quasi ogni widget fa qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. È questa la parte che sfugge alla gente: è nei pulsanti destro e centrale che si nasconde buona parte delle cose migliori.

| Widget | Sinistra | Destra | Centro / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu di Omarchy | Nuovo terminale | — |
| Spazi di lavoro | Metti a fuoco quello spazio di lavoro su questo monitor | — | Scorrimento: spazio di lavoro successivo/precedente |
| Orologio | Popup del calendario | Passa da un formato dell'etichetta all'altro | Centro: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centro: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centro: aggiorna |
| Audio | Pannello audio | Silenzia | Centro: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centro: pannello audio · scorrimento: volume in ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Schermo | Pannello dello schermo | — | Scorrimento: luminosità |
| Alimentazione | Pannello di alimentazione | Mostra/nascondi la percentuale della batteria | — |
| Media | Riproduci/pausa | Popup della copertina | Centro: successivo · scorrimento: precedente/successivo |
| Agenti | Pannello Agenti | Avvia il tuo agente | Centro: aggiorna l'utilizzo |
| Vassoio | Passa il mouse per rivelare il cassetto | Fai clic destro sulla freccia per gestirlo | — |
| Aggiornamento di Omarchy | Esegui l'aggiornamento | — | — |

Non tutto ciò che vedi in quella tabella è presente sulla barra superiore fin da subito. Il widget multimediale (cosa è in riproduzione ora, con brano e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita. Aggiungili se li vuoi, come descritto in [riorganizzare la barra](#rearranging-the-bar).

## I pannelli

Fare clic su un'icona sulla barra superiore apre un pannello, che è un vero popup con cursori, elenchi e navigazione da tastiera, non un semplice suggerimento. Ognuno ha anche una scorciatoia, così non devi mai prendere la mira su un glifo di 16 pixel:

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
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

I pannelli non sono semplici riepiloghi. Sono il posto in cui fai davvero le cose:

- **Audio** ha un cursore del volume principale, un selettore del dispositivo di uscita e un mixer per app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Network** cerca le reti Wi-Fi, mostra la potenza del segnale, si connette e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con connessione/disconnessione e livelli della batteria. L'associazione di un nuovo dispositivo è descritta in [audio e Bluetooth](#sound-and-bluetooth).
- **Power** mostra carica, dimensioni e stato di salute della batteria, e quanta batteria ha consumato l'ultima sospensione. Traccia le ultime 24 ore di livello della batteria e di tempo collegato all'alimentazione (passa il mouse su un'ora per vedere cosa ha consumato) insieme al tempo di schermo acceso. Limita anche la carica per preservare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili di alimentazione (ricorda una scelta separata per batteria e AC).
- **Display** mostra uno schermo alla volta, con la sua luminosità, la dimensione del testo, la scala, la risoluzione e la frequenza di aggiornamento. Con più di uno schermo, una mappa in basso li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, oppure passa l'intera configurazione tra Extend e Mirror. Vedi [monitor](34-monitors.md) per saperne di più.
- **Clock** apre una griglia mensile con i numeri delle settimane ISO e la navigazione tra i mesi.
- **World clock** mantiene una riga per ogni città, con il suo meteo e l'andamento della sua giornata. La ricerca trova le località oltre ai fusi orari, così Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, fai clic su di essa e dì dove ti trovi. Scegli un luogo in un altro fuso orario e anche l'orologio di sistema si sposta lì, il che è comodo quando viaggi. Passa il mouse su una città e fai clic sul pulsante con la persona per dire chi ci vive: nomi semplici, oppure handle GitHub con `@` per portare con sé anche i loro volti.

Ogni pannello accetta anche la tastiera oltre al mouse: le frecce si spostano, `Return` attiva, `Tab` passa al pannello vicino e `Esc` chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione destra, saltando il vassoio perché non ha un pannello proprio. Così il numero corrisponde all'icona che indicheresti.

### Tailscale and Dropbox

Altri due widget compaiono sulla barra superiore solo dopo che installi il servizio corrispondente da _Install > Service_, ed entrambi fanno più che riportare uno stato. Vedi [app e servizi commerciali](22-commercial-apps-services.md) per i servizi stessi.

Il pannello **Tailscale** connette e disconnette la tua tailnet (la rete privata che Tailscale crea con le tue macchine), passa da un account all'altro e sceglie un exit node, una macchina da cui esce il tuo traffico internet (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad).

Ti permette anche di esplorare le tue macchine. Con una selezionata, `s` le invia file tramite Taildrop, il trasferimento file di Tailscale, che è il modo più veloce per spostare un file sul tuo telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. C'è anche un pulsante di invio su ogni riga di macchina, se preferisci fare clic. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`. Vedi [rete](36-networking.md) per saperne di più.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovere uno dei due servizi toglie di nuovo il suo widget dalla barra superiore.

## Audio e Bluetooth

Due pannelli coprono tutto ciò che riguarda cosa senti e cosa ti sente: Audio con `Super + Ctrl + A` e Bluetooth con `Super + Ctrl + B`. Entrambi si aprono anche dalle loro icone sulla barra superiore.

### Collegare cuffie, altoparlanti, mouse e tastiere Bluetooth

1. Metti il dispositivo in modalità di associazione. Di solito basta tenere premuto a lungo il suo pulsante di accensione o Bluetooth finché una luce non lampeggia.
2. Apri il pannello Bluetooth con `Super + Ctrl + B`. Appena si apre inizia la scansione. Se il Bluetooth è spento, accendilo prima nel pannello.
3. Trova il dispositivo sotto _AVAILABLE_ e premi _Pair_.

Fatto. Il dispositivo sale sotto _CONNECTED_ e da quel momento si riconnette da solo quando viene acceso nelle vicinanze. Mentre è lontano resta nel pannello sotto _PAIRED_, dove puoi usare _Connect_ per collegarlo a mano, _Disconnect_ per scollegarlo o _Forget_ per ricominciare da capo.

Se l'audio continua a uscire dal laptop dopo che le cuffie si sono collegate, scegli le cuffie come uscita nel pannello Audio.

### Scegliere da dove esce e dove entra l'audio

Il pannello Audio ha tre parti:

- _OUTPUT_ contiene il volume e ogni destinazione possibile per l'audio: altoparlanti del laptop, cuffie, un monitor tramite HDMI, un altoparlante Bluetooth. Fai clic su una destinazione per inviare tutto lì, compreso ciò che è già in riproduzione.
- _INPUT_ fa la stessa cosa per i microfoni.
- _SOURCES_ elenca ogni app che sta producendo audio in questo momento con un volume proprio, così puoi abbassare una scheda del browser o un gioco senza toccare il resto. Compare solo mentre qualcosa è in riproduzione.

Sulla tastiera, i tasti del volume e del silenziamento fanno quello che ti aspetti, e `Alt` insieme a volume su o giù si muove a passi più fini. `Shift + Mute` passa all'uscita successiva, che è il modo rapido per alternare altoparlanti e cuffie. Il tasto di silenziamento del microfono silenzia il microfono.

### Dal terminale

| Comando | Cosa fa |
| --- | --- |
| `omarchy bluetooth status` | Se il Bluetooth è attivo e cosa è collegato |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, ricordata tra un riavvio e l'altro |
| `omarchy bluetooth scan` | Cerca dispositivi vicini |
| `omarchy bluetooth pair "AirPods Pro"` | Associa, considera attendibile e collega un dispositivo, per nome o indirizzo |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La stessa cosa dei pulsanti del pannello |
| `omarchy audio output switch` | Passa all'uscita successiva |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Il volume, oppure `+1` e `-1` per passi fini |
| `omarchy audio input mute` | Silenzia o riattiva il microfono |

Se l'audio o il Bluetooth smettono del tutto di funzionare, vedi [risoluzione dei problemi](50-troubleshooting.md).

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](13-reminders.md) in coda, una registrazione dello schermo attiva e restare sveglio, più avvisi rossi mentre sono attivi sudo senza password o [accesso senza password](49-security.md#passwordless-login). Si illuminano quando la modalità è attiva e altrimenti restano in disparte. Passa il mouse proprio accanto a essi, dove si troverebbero quelli inattivi, e quelli compaiono attenuati, così puoi fare clic su uno per attivarlo senza conoscerne la scorciatoia. Fare clic su uno attivo lo disattiva di nuovo. Ce n'è uno in più che è solo di stato: una sessione remota si illumina di rosso mentre qualcuno è collegato a questa macchina tramite gliff. Le modalità stesse sono descritte in [interruttori](16-toggles-idle-screensaver.md).

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` nella voce `omarchy.indicators` nel [file di configurazione](#the-config-file). E se ti interessano solo alcuni di essi, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget degli indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

Non devi aprire un file di configurazione per spostare le cose. Lo fai con il mouse:

- **Sposta la barra.** Afferra un punto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposta lì. Sinistra, destra, alto o basso funzionano tutti, e ogni widget si adatta (le barre verticali ripiegano su forme compatte con sole icone). Anche tenere premuto con un clic avvia lo stesso trascinamento.
- **Cambia il suo sfondo.** Fai doppio clic sinistro su quello stesso spazio vuoto per far passare lo sfondo della barra da trasparente a vitreo a opaco.
- **Sposta un widget.** Trascina un widget qualsiasi per riordinarlo o lanciarlo in un'altra sezione. Gli altri widget si separano scorrendo per fare spazio nel punto in cui atterrerà.

Il centro della barra è una scatola: tutto ciò che contiene resta centrato come un unico gruppo, e i widget ai suoi due lati pendono dai suoi bordi. Mentre trascini un widget, la scatola appare come un contorno, o come una linea attraverso la barra quando è vuota, e puoi rilasciare dentro di essa o accanto a essa. Quando un rilascio atterrerebbe nella scatola, la scatola si allarga per accogliere il widget.

Un widget che vuoi tenere a portata di mano ma non sempre in vista può andare nel cassetto del vassoio: trascinalo sul vassoio e il cassetto si apre per accoglierlo. Resta lì dopo le icone delle app, compare ogni volta che compare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è visibile. Trascinalo di nuovo fuori sulla barra per rimetterlo al suo posto.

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

Per aggiungere o rimuovere del tutto un widget, usa i comandi dei plugin. `omarchy plugin list` stampa ogni widget conosciuto dalla shell con il suo id, e poi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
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

Ogni widget è una voce in uno dei cinque array del layout, e le sue impostazioni si trovano in linea su quella voce. Non c'è un file di impostazioni separato né un sotto-oggetto `config`. `format`, `formatAlt` (ciò a cui passa il clic destro) e `verticalFormat` dell'orologio vivono tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è la scatola al centro della barra: tutto ciò che contiene è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` pendono dai due lati della scatola, ed è così che l'orologio resta perfettamente al centro anche mentre il meteo e il badge di aggiornamento vanno e vengono. Metti più di un widget in `center` e verranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è quello che conta**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi il file da solo, diventa tuo. Omarchy non unisce le sue impostazioni predefinite nel tuo file, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non compariranno automaticamente sulla tua barra. `omarchy bar defaults` ripristina il layout fornito ogni volta che vuoi ripartire da zero.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`. Vedi [inattività](16-toggles-idle-screensaver.md#idle).
