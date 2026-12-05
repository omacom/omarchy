# Screenshot e registrazioni

Tutto ciò che puoi catturare dallo schermo dipende dal tasto Print Screen. Un tasto da solo scatta una foto, e i modificatori catturano una registrazione, un colore o il testo dentro una regione. Se la tua tastiera non ha affatto un tasto Print Screen, `Super + Ctrl + Alt + C` scatta lo stesso screenshot, e `Super + Ctrl + C` apre l'intera serie come menu.

| Tasto di scelta rapida | Funzione |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Registrazione dello schermo (o interrompi quella in corso) |
| `Super + Shift + Ctrl + Alt + C` | Registrazione dello schermo senza audio, saltando il menu (premi di nuovo per interromperla) |
| `Super + Print Screen` | Selettore colore |
| `Super + Ctrl + Print Screen` | Estrai il testo da una regione |
| `Super + Ctrl + C` | Menu di cattura |
| `Super + Ctrl + .` | Transcodifica un'immagine o un video |

## Screenshot

Premi `Print Screen` (o `Super + Ctrl + Alt + C`) e Omasnap cattura il monitor attivo prima che compaia il suo overlay, così nulla si sposta sotto di te mentre prendi la mira. Trascina per selezionare una regione libera, fai clic su una finestra per catturarla o fai clic su uno spazio vuoto per catturare l'intero monitor. Premi `S` prima di disegnare per catturare una regione a scorrimento. Hai cambiato idea? Premi di nuovo lo stesso tasto per chiudere Omasnap.

Dopo aver selezionato un'area, Omasnap salva la cattura, la copia negli appunti e mostra una notifica con la sua miniatura, come fa una registrazione dello schermo salvata. Scegli Open per visualizzare lo screenshot salvato nel tuo visualizzatore di immagini, o Edit per annotarlo.

L'editor di annotazioni può disegnare frecce, linee, forme, evidenziazioni, marcatori numerati, testo e oscuramenti sicuri; ritagliare o tagliare via parte dell'immagine; eseguire l'OCR del suo testo; e aggiungere uno sfondo. Nell'editor, premi `Enter` per copiare e salvare il PNG finito, `Ctrl + C` per copiarlo senza salvarlo, o `Ctrl + S` per salvarlo senza copiarlo.

Gli screenshot salvati finiscono per impostazione predefinita in `~/Pictures/Screenshots`, con un nome come `screenshot-2026-08-13_14-22-05-firefox.png`. Imposta `OMASNAP_SCREENSHOT_DIR` per usare un'altra directory — vedi [le FAQ](46-faq.md) per sapere dove inserire le variabili d'ambiente della sessione. Omasnap crea la directory quando salva il primo screenshot. Imposta `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` per disattivare il salvataggio automatico; le catture vengono allora solo copiate e mostrate in un'anteprima per 7 secondi che puoi tenere sullo schermo con il suo pulsante di blocco o con `Ctrl + P`.

Dal terminale, `omarchy screenshot` apre lo stesso overlay, e puoi scegliere la sua modalità iniziale: `omarchy capture screenshot region`, `windows`, `fullscreen` o `scroll`. Un secondo argomento `copy` o `save` invia lo screenshot direttamente a quella destinazione. Per modificarlo prima dell'output, usa `omarchy screenshot --editor=overlay` per un editor a schermo intero o `omarchy screenshot --editor=window` per una finestra separata.

### Guidare il selettore dalla tastiera

Mentre la selezione è attiva, non devi usare affatto il mouse:

| Tasto | Funzione |
| --- | -------- |
| `S` | Attiva/disattiva la modalità regione a scorrimento |
| `Super + Arrow keys` | Spostati tra le finestre in modalità Finestra |
| `Return` | Cattura la finestra evidenziata |
| `Ctrl + A` | Cattura l'intero monitor attivo |
| `R` | Ripristina l'ultima regione disegnata in questa sessione |
| `Esc` | Chiudi Omasnap |

Queste associazioni esistono solo mentre Omasnap è aperto, quindi non possono entrare in conflitto con nulla nella tua configurazione.

## Registrazione dello schermo

`Alt + Print Screen` apre _Trigger > Capture > Screenrecord_, che ti chiede cosa vuoi nella colonna sonora: nessun audio, audio del desktop, desktop più microfono, o desktop più microfono più webcam. Quest'ultima opzione compare solo se hai davvero una fotocamera collegata. Scegline una e il selettore di registrazione di Omarchy ti permette di trascinare per selezionare una regione o fare clic su una finestra o un monitor. Per saltare il menu e registrare subito senza audio, premi `Super + Shift + Ctrl + Alt + C`.

La registrazione si basa su gpu-screen-recorder, che codifica sulla GPU a 60fps e ripiega sulla CPU se necessario. Tutto ciò che supera il 4K viene registrato in 4K, così il file si riproduce ovunque. Sulle GPU che non supporta, come quelle di Apple Silicon, Omarchy registra invece con wf-recorder. Il risultato è un MP4 in `~/Videos`, chiamato `screenrecording-2026-08-13_14-22-05.mp4`. Imposta `OMARCHY_SCREENRECORD_DIR` per cambiarla — ma nota che, a differenza della directory degli screenshot, questa deve esistere già, altrimenti la registrazione si rifiuta di partire.

Mentre registri, nella barra compare un piccolo indicatore. Fai clic su di esso per interrompere. Puoi anche interrompere premendo di nuovo `Alt + Print Screen`, o con la voce _Stop Screenrecording_ sotto _Trigger > Capture > Screenrecord_, che compare solo mentre qualcosa sta effettivamente registrando.

L'interruzione fa un po' di pulizia prima di consegnarti il file: il primo fotogramma viene tagliato e, se c'è audio, viene normalizzato a -14 LUFS con lo schiocco di cattura di PipeWire proprio all'inizio reso muto. Poi compare una notifica con una miniatura tratta dalla registrazione. Scegli _Open_ per riprodurre il file in Omaview, o _Cut_ per tagliarlo in Omacut.

### L'overlay della webcam

Quando registri con una webcam, la fotocamera compare come una finestra verticale ancorata e ritagliata nell'angolo in basso a destra di ciò che stai registrando. Se si trova sopra qualcosa che ti serve, ridimensionala al volo:

| Tasto di scelta rapida | Funzione |
| ------ | -------- |
| `Super + Alt + [` | Rendi più piccolo l'overlay della webcam |
| `Super + Alt + ]` | Rendi più grande l'overlay della webcam |

Ci sono tre dimensioni — piccola, media e grande — e i tasti di scelta rapida passano dall'una all'altra. La media è l'impostazione predefinita. Sono proporzionali alla registrazione, quindi la fotocamera occupa la stessa quota del fotogramma sia che tu stia registrando un monitor 1080p sia uno 6K. E se hai registrato una regione invece di un intero display, l'overlay si ancora all'angolo di quella regione invece che a quello del monitor, così resta dentro l'inquadratura.

Puoi anche richiamarlo direttamente con `omarchy-capture-webcam-resize small`, o con `reset` per tornare a quella media.

## Testo, codici QR e colori

`Super + Ctrl + Print Screen` seleziona una regione e ne esegue l'OCR negli appunti. L'argomento è trattato come si deve in [Estrazione del testo e dettatura](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ fa lo stesso trucco per i codici QR. Seleziona la regione che contiene il codice e il valore decodificato finisce negli appunti. Cerca solo codici QR — i contenuti densi sullo schermo hanno la cattiva abitudine di dare falsi positivi come codici a barre, altrimenti. Vale la pena saperlo: il valore decodificato va negli appunti e da nessun'altra parte. Non viene stampato, non è nella notifica ed è contrassegnato come sensibile, così non resta in giro nella [cronologia degli appunti](08-unified-clipboard-history.md). I codici QR trasportano abitualmente segreti — l'URI `otpauth://` dietro un codice di configurazione 2FA, per fare un esempio — e non vuoi una cosa del genere in un log. Incollare continua a funzionare senza problemi.

`Super + Print Screen` (o _Trigger > Capture > Color_) trasforma il cursore in un contagocce. Fai clic su qualsiasi cosa sullo schermo e il colore finisce negli appunti. Premi di nuovo il tasto di scelta rapida per uscire senza selezionare nulla.

## Transcodifica prima di condividere

Una registrazione dello schermo in 4K o un HEIC grezzo dal tuo telefono sono spesso troppo grandi da inviare così come sono. `Super + Ctrl + .` (o _Trigger > Transcode_) risolve il problema. Ti offre un selettore di file fuzzy su `~/Pictures` e `~/Videos`, poi ti chiede un formato e una dimensione.

Le immagini vanno in jpg o png a qualità alta, media o bassa, che limitano la larghezza a 3160, 2160 e 1080 pixel. I video vanno in mp4 o in una gif animata a 4k, 1080p o 720p. Il file convertito viene scritto accanto all'originale con la risoluzione nel nome — `demo-1080p.mp4` — e il percorso viene copiato negli appunti come URI di file, così puoi incollarlo direttamente in un'app che accetta il trascinamento di file.

Funziona anche dal terminale, se sai già cosa vuoi: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. C'è anche `omarchy transcode ascii`, che trasforma un'immagine in arte ASCII — quello serve soprattutto per il [branding](41-branding.md).

## Inviarlo da qualche parte

Una volta che hai il file, `Super + Ctrl + S` apre il menu Share e lo invia a un altro dispositivo sulla tua rete tramite LocalSend. Vedi [GUIs](22-guis.md) per questo.
