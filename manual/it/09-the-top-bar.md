# La barra superiore

La striscia lungo la parte superiore dello schermo è la barra superiore. Mostra gli spazi di lavoro, l'orologio e lo stato di audio, rete, batteria e tutto il resto, e ogni icona su di essa apre un pannello in cui puoi modificare quelle cose. È l'unico elemento del desktop sempre presente sullo schermo, quindi vale la pena sapere cosa fanno tutti quei piccoli glifi.

La barra superiore fa parte della shell di Omarchy, l'unico programma che disegna anche il menu, le notifiche, i popup di volume e luminosità e la schermata di blocco. Ecco perché si abbina perfettamente a tutto il resto e perché un pannello si apre all'istante invece di avviare una nuova app.

## Cosa contiene per impostazione predefinita

La barra superiore ha tre sezioni:

- **Sinistra:** il logo di Omarchy (che apre il menu Omarchy) e gli indicatori degli spazi di lavoro.
- **Centro:** gli [indicatori](#indicators) di stato, l'orologio, Elsewhen (un orologio mondiale), il meteo e un distintivo di aggiornamento di Omarchy.
- **Destra:** il vassoio di sistema (le icone delle app in esecuzione), il layout della tastiera, gli agenti, bluetooth, audio, rete, display e alimentazione. Quando più persone [condividono il computer](49-security.md#sharing-a-computer), alla fine c'è un'icona per passare da una all'altra.

![La parte sinistra della barra superiore: il logo di Omarchy e i numeri degli spazi di lavoro](images/top-bar-left.webp)
![La parte centrale della barra superiore: gli indicatori di stato, l'orologio, l'orologio mondiale e il meteo](images/top-bar-center.webp)

![La parte destra della barra superiore: il vassoio, poi agenti, bluetooth, audio, display, rete e alimentazione](images/top-bar-right.webp)

Alcuni di questi elementi compaiono solo quando hanno qualcosa da dire:

- Il layout della tastiera compare solo se hai configurato più di un layout o metodo di input.
- Il distintivo di aggiornamento compare solo quando c'è un aggiornamento di Omarchy in attesa.
- Un widget della fotocamera compare sulla destra mentre la webcam è in uso, con gamma, contrasto e saturazione per la sua immagine.
- Un widget Shure MV7+ compare sulla destra mentre quel microfono è collegato.

## Cliccare sui widget

Quasi ogni widget fa qualcosa con il clic sinistro, destro e centrale, e diversi rispondono allo scorrimento. È la parte che sfugge alla gente: i pulsanti destro e centrale sono quelli in cui si nasconde gran parte delle cose migliori.

| Widget | Sinistro | Destro | Centrale / scorrimento |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nuovo terminale | — |
| Spazi di lavoro | Metti a fuoco quello spazio di lavoro su questo monitor | — | Scorrimento: spazio di lavoro successivo/precedente |
| Orologio | Popup del calendario | Scorre i formati dell'etichetta | Centrale: selettore del fuso orario |
| Orologio mondiale | Pannello dell'orologio mondiale | Aggiorna | Centrale: aggiorna |
| Meteo | Popup delle previsioni | Meteo completo come notifica | Centrale: aggiorna |
| Audio | Pannello audio | Silenzia | Centrale: pannello · scorrimento: volume |
| Microfono | Silenzia il microfono | — | Centrale: pannello audio · scorrimento: volume in ingresso |
| Rete | Pannello di rete | — | — |
| Bluetooth | Pannello Bluetooth | Attiva/disattiva la radio | — |
| Display | Pannello display | — | Scorrimento: luminosità |
| Alimentazione | Pannello alimentazione | Mostra/nascondi la percentuale della batteria | — |
| Media | Riproduci/pausa | Popup della copertina | Centrale: successiva · scorrimento: precedente/successiva |
| Agenti | Pannello agenti | Avvia il tuo agent | Centrale: aggiorna l'utilizzo |
| Vassoio | Passa il mouse per mostrare il cassetto | Clic destro sulla freccia per gestirlo | — |
| Aggiornamento Omarchy | Esegui l'aggiornamento | — | — |

Non tutto ciò che vedi in questa tabella si trova sulla barra superiore fin dall'inizio. Il widget media (cosa sta suonando, con brano e artista a scorrimento) e il widget del microfono sono entrambi integrati ma disattivati per impostazione predefinita. Aggiungili se li vuoi, come descritto in [riorganizzare la barra](#rearranging-the-bar).

## I pannelli

Cliccando su un'icona nella barra superiore si apre un pannello, un vero popup con cursori, elenchi e navigazione da tastiera invece di un semplice tooltip. Ognuno ha anche una scorciatoia, così non devi mai mirare a un glifo da 16 pixel:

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
| `Super + Ctrl + 1-9` | Attiva/disattiva l'ennesimo pannello nella sezione destra |

Bluetooth, Audio, Display e Alimentazione si trovano anche nel menu Omarchy in _Setup > Hardware_, e Wi-Fi in _Setup > Network_, ciascuno finché la sua icona è sulla barra.

I pannelli non sono semplici indicatori. Sono il posto in cui fai davvero le cose:

- **Audio** ha un cursore del volume generale, un selettore del dispositivo di uscita e un mixer per singola app, così puoi abbassare quella singola scheda del browser senza toccare tutto il resto.
- **Rete** cerca le reti Wi-Fi, mostra la potenza del segnale, si connette e ti permette di scegliere un provider DNS.
- **Bluetooth** elenca i tuoi dispositivi con connessione/disconnessione e livelli della batteria. L'abbinamento di un nuovo dispositivo è trattato in [audio e Bluetooth](#sound-and-bluetooth).
- **Alimentazione** mostra carica, dimensioni e salute della batteria, e quanta batteria ha consumato l'ultima sospensione. Traccia le ultime 24 ore di livello della batteria e di tempo collegato all'alimentazione (passa il mouse su un'ora per vedere cosa ha usato) insieme al tempo di schermo acceso. Limita anche la carica per risparmiare la batteria (con una ricarica una tantum al 100% per quando viaggi) e cambia i profili di alimentazione (ricorda una scelta separata per batteria e AC).
- **Display** mostra un display alla volta, con la sua luminosità, la dimensione del testo, la scala, la risoluzione e la frequenza di aggiornamento. Con più di uno schermo, una mappa in basso li mostra tutti nelle loro dimensioni relative: trascinane uno accanto a un altro per disporli, fai clic destro su uno per ruotarlo, oppure cambia l'intera configurazione tra Extend e Mirror. Vedi [monitor](34-monitors.md) per saperne di più.
- **Orologio** apre una griglia mensile con i numeri delle settimane ISO e lo spostamento tra i mesi.
- **Orologio mondiale** mantiene una riga per città, con il suo meteo e l'andamento della sua giornata. La ricerca trova anche le cittadine oltre ai fusi orari, così Fort Lauderdale è Fort Lauderdale e non New York. Se la riga in alto indica la città sbagliata, cliccala e dì dove sei. Scegli un posto in un altro fuso orario e anche l'orologio di sistema si sposta lì, il che è comodo quando viaggi. Passa il mouse su una città e clicca il pulsante della persona per dire chi ci vive: nomi semplici, oppure handle GitHub con `@` per portare con sé anche le loro foto.

Ogni pannello accetta anche la tastiera oltre al mouse: le frecce spostano, `Return` attiva, `Tab` passa al pannello vicino e `Esc` chiude.

`Super + Ctrl + 1-9` conta i pannelli da sinistra a destra nella sezione destra, saltando il vassoio perché non ha un pannello suo. Così il numero corrisponde all'icona a cui punteresti.

### Tailscale e Dropbox

Altri due widget compaiono sulla barra superiore solo dopo che hai installato il servizio corrispondente da _Install > Service_, ed entrambi fanno più che indicare uno stato. Vedi [app e servizi commerciali](22-commercial-apps-services.md) per i servizi stessi.

Il pannello **Tailscale** connette e disconnette la tua tailnet (la rete privata che Tailscale crea con le tue macchine), passa da un account all'altro e sceglie un nodo di uscita, una macchina da cui esce il tuo traffico internet (in quell'elenco compaiono sia le tue macchine sia le regioni Mullvad).

Esplora anche le tue macchine. Con una selezionata, `s` le invia file tramite Taildrop, il trasferimento di file di Tailscale, che è il modo più veloce per spostare un file sul telefono o su un altro laptop. `c` copia l'IP della macchina, `n` il suo nome e `d` il suo nome DNS completo. Su ogni riga di macchina c'è anche un pulsante di invio, se preferisci cliccare. La stessa cosa dal terminale è `omarchy tailscale send <machine> [file...]`. Vedi [rete](36-networking.md) per saperne di più.

Il pannello **Dropbox** gestisce l'accesso, mostra quanto spazio di archiviazione hai usato ed elenca i file sincronizzati di recente.

Rimuovere uno dei due servizi toglie di nuovo il suo widget dalla barra superiore.

## Audio e Bluetooth

Due pannelli coprono tutto ciò che riguarda ciò che senti e ciò che ti sente: Audio con `Super + Ctrl + A` e Bluetooth con `Super + Ctrl + B`. Entrambi si aprono anche dalle loro icone nella barra superiore.

### Collegare cuffie, altoparlanti, mouse e tastiere Bluetooth

1. Metti il dispositivo in modalità di abbinamento. Di solito è una pressione lunga sul suo pulsante di accensione o Bluetooth finché una luce non lampeggia.
2. Apri il pannello Bluetooth con `Super + Ctrl + B`. Avvia la scansione appena si apre. Se Bluetooth è spento, accendilo prima nel pannello.
3. Trova il dispositivo sotto _AVAILABLE_ e premi _Pair_.

È tutto. Il dispositivo sale in _CONNECTED_ e da quel momento si riconnette da solo quando viene acceso nelle vicinanze. Mentre è lontano resta nel pannello sotto _PAIRED_, dove puoi usare _Connect_ per collegarlo a mano, _Disconnect_ per scollegarlo o _Forget_ per ricominciare da capo.

Se l'audio continua a uscire dal laptop dopo che le cuffie si sono collegate, scegliile come uscita nel pannello Audio.

### Scegliere da dove esce e dove entra l'audio

Il pannello Audio ha tre parti:

- _OUTPUT_ ha il volume e ogni posto in cui l'audio può andare: altoparlanti del laptop, cuffie, un monitor tramite HDMI, un altoparlante Bluetooth. Cliccane uno per inviare tutto lì, compreso ciò che sta già suonando. Gli AirPods con cancellazione del rumore mostrano qui anche la loro batteria e tre modalità di ascolto: _Noiseless_ esclude il mondo, _Adaptive_ si adatta ad esso e _Transparent_ lo lascia entrare.
- _INPUT_ fa la stessa cosa per i microfoni.
- _SOURCES_ elenca ogni app che sta producendo audio in questo momento con un volume suo, così puoi abbassare una scheda del browser o un gioco senza toccare il resto. Compare solo mentre qualcosa sta suonando.

Sulla tastiera, i tasti del volume e del silenziamento fanno ciò che ti aspetti, e `Alt` con volume su o giù si sposta con passi più fini. `Shift + Mute` passa all'uscita successiva, che è il modo rapido per alternare altoparlanti e cuffie. Il tasto di silenziamento del microfono silenzia il microfono.

### Dal terminale

| Comando | Cosa fa |
| --- | --- |
| `omarchy bluetooth status` | Se Bluetooth è acceso e cosa è collegato |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, ricordata tra un riavvio e l'altro |
| `omarchy bluetooth scan` | Cerca dispositivi vicini |
| `omarchy bluetooth pair "AirPods Pro"` | Abbina, autorizza e collega un dispositivo, per nome o indirizzo |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Lo stesso dei pulsanti del pannello |
| `omarchy audio output switch` | Passa all'uscita successiva |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, oppure `+1` e `-1` per passi fini |
| `omarchy audio input mute` | Silenzia o riattiva il microfono |

Se l'audio o Bluetooth smettono del tutto di funzionare, vedi [risoluzione dei problemi](50-troubleshooting.md).

## Indicatori

Il piccolo gruppo al centro è il widget degli indicatori. Sono glifi di stato per le modalità che hai attivato: non disturbare, luce notturna, un [promemoria](13-reminders.md) in coda, una registrazione dello schermo attiva e mantieni attivo, più avvisi, rossi nella maggior parte dei temi, mentre è attivo sudo senza password o [accesso senza password](49-security.md#passwordless-login). Si illuminano quando la modalità è attiva e altrimenti restano in disparte. Passa il mouse proprio accanto a loro, dove si troverebbero quelli inattivi, e questi compaiono attenuati, così puoi cliccarne uno per attivarlo senza conoscerne la scorciatoia. Cliccando su uno attivo lo disattivi di nuovo. Ce n'è uno in più di solo stato: una sessione remota si illumina di rosso mentre qualcuno è collegato a questa macchina tramite gliff. Le modalità stesse sono trattate in [interruttori](16-toggles-idle-screensaver.md).

Mentre [Omarchy Dictation](15-text-extraction-dictation.md) sta ascoltando, nella barra compare un microfono. Cliccalo per interrompere la registrazione e incollare il testo.

Se preferisci che siano sempre visibili, imposta `alwaysShow` su `true` nella voce `omarchy.indicators` in [il file di configurazione](#the-config-file). E se ti interessano solo alcuni di loro, elenca quelli che vuoi in `items`: `["Dnd", "Reminder", "NightLight"]`. Puoi avere più di un widget degli indicatori, così sezioni diverse possono mostrare sottoinsiemi diversi.

## Riorganizzare la barra

Non devi aprire un file di configurazione per spostare le cose. Lo fai con il mouse:

- **Sposta la barra.** Afferra un punto vuoto della barra intorno al centro e trascinalo verso un altro bordo dello schermo, e la barra si sposta lì. Sinistra, destra, alto o basso funzionano tutti, e ogni widget si adatta (le barre verticali ricadono su forme compatte con sole icone). Anche un clic prolungato avvia lo stesso trascinamento.
- **Cambia il suo sfondo.** Fai doppio clic sinistro su quello stesso spazio vuoto per far scorrere lo sfondo della barra da trasparente a vitreo a opaco.
- **Sposta un widget.** Trascina qualsiasi widget per riordinarlo o lanciarlo in un'altra sezione. Gli altri widget si separano per fare spazio nel punto in cui atterrerà.

Il centro della barra è una scatola: tutto ciò che contiene resta centrato come un unico gruppo, e i widget ai suoi lati pendono dai suoi bordi. Mentre trascini un widget, la scatola si mostra come un contorno, oppure come una linea attraverso la barra quando è vuota, e puoi rilasciare dentro di essa o accanto ad essa. Quando un rilascio atterrerebbe nella scatola, la scatola si espande per accogliere il widget.

Un widget che vuoi a portata di mano ma non sempre in vista può andare nel cassetto del vassoio: trascinalo sul vassoio e il cassetto si apre per accoglierlo. Resta lì dopo le icone delle app, compare ogni volta che compare il cassetto e mantiene il suo cassetto aperto mentre il suo pannello è visibile. Trascinalo di nuovo fuori sulla barra per rimetterlo al suo posto.

Se preferisci scegliere da un menu, _Appearance > Menu Bar_ ha la posizione e _Background_ sceglie come viene disegnata la barra: _Opaque_, _Glassy_ (trasparente, con ciò che sta dietro sfocato) o _Clear_.

Le stesse cose hanno dei comandi, che è ciò che vuoi per una configurazione con [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Per aggiungere o rimuovere del tutto un widget, usa i comandi dei plugin. `omarchy plugin list` stampa ogni widget che la shell conosce con il suo id, e poi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Una barra delle applicazioni o una barra dei menu

Altri tre widget sono integrati e disattivati per impostazione predefinita, per una barra che funziona come quella del computer da cui vieni. Si mostrano su una barra lungo la parte superiore o inferiore.

| Widget | Cos'è | Come attivarlo |
| --- | --- | --- |
| Elenco finestre | Le finestre dello spazio di lavoro per icona e titolo. Cliccane una per metterla a fuoco, o per minimizzare quella in cui sei; il clic centrale la chiude | `omarchy plugin enable omarchy.window-list` |
| Barra dei menu | I menu per l'app in cui sei e le sue finestre, e uno per il sistema quando il menu Omarchy non è sulla barra | `omarchy plugin enable omarchy.menu-bar` |
| Titolo schermo | La versione di Omarchy e la memoria libera | `omarchy plugin enable omarchy.screen-title` |

L'elenco finestre e la barra dei menu riportano indietro anche le finestre minimizzate. Senza nessuno dei due, un dock disattivato esce mentre una finestra è minimizzata.

Il menu Omarchy può portare una parola accanto al suo logo, come Start:

```bash
omarchy bar set omarchy.menu label Start
```

Il menu si apre al centro dello schermo. Per farlo aprire invece contro il suo pulsante, come fa un menu di avvio:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Nascondere la barra

`Super + Shift + Space` disattiva la barra e la riattiva. Pannelli e scorciatoie continuano a funzionare, recuperi solo i pixel. Si trova anche nel menu in _Appearance > Menu Bar > Hide_.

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

Ogni widget è una voce in uno dei cinque array del layout, e le sue impostazioni si trovano inline su quella voce. Non c'è un file di impostazioni separato e nessun sotto-oggetto `config`. `format`, `formatAlt` (ciò a cui passa il clic destro) e `verticalFormat` dell'orologio si trovano tutti proprio lì su `{ "id": "omarchy.clock" }`.

`center` è la scatola al centro della barra: tutto ciò che contiene è centrato sullo schermo come un unico gruppo. `centerBegin` e `centerEnd` pendono dai due lati della scatola, ed è così che l'orologio resta perfettamente al centro anche mentre meteo e distintivo di aggiornamento vanno e vengono. Metti più di un widget in `center` e saranno centrati insieme; lascialo vuoto e `centerBegin` e `centerEnd` si incontrano al centro della barra.

Una regola che vale la pena interiorizzare: **una volta che hai il tuo `shell.json`, è quello che conta**. Finché non personalizzi nulla, la shell legge il file predefinito di Omarchy. Nel momento in cui trascini un widget, esegui `omarchy bar` o modifichi tu stesso il file, diventa tuo. Omarchy non unisce le sue impostazioni predefinite nel tuo file, quindi i nuovi widget predefiniti nelle future versioni di Omarchy non compariranno automaticamente sulla tua barra. `omarchy bar defaults` rimette a posto il layout fornito ogni volta che vuoi ripartire da zero.

Lo stesso file contiene anche i tuoi tempi di inattività al livello superiore, fuori dalla chiave `bar`. Vedi [inattività](16-toggles-idle-screensaver.md#idle).
