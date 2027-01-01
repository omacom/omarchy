# Screenshot e registrazioni

Tutto ciò che puoi catturare dallo schermo dipende dal tasto `Print Screen`. Un tasto da solo scatta una foto, e i modificatori registrano, scelgono un colore o prendono il testo dentro una regione. Se la tua tastiera non ha affatto un tasto `Print Screen`, `Super + Ctrl + Alt + C` scatta lo stesso screenshot, e `Super + Ctrl + C` apre l'intero set come menu.

| Scorciatoia | Funzione |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Registrazione dello schermo (o interrompi quella in corso) |
| `Super + Shift + Ctrl + Alt + C` | Registrazione dello schermo senza audio, saltando il menu (premila di nuovo per interromperla) |
| `Super + Print Screen` | Selettore colore |
| `Super + Ctrl + Print Screen` | Estrai il testo da una regione |
| `Super + Ctrl + C` | Menu di cattura |
| `Super + Ctrl + .` | Transcodifica un'immagine o un video |

## Screenshot

Premi `Print Screen` (o `Super + Ctrl + Alt + C`) e Omasnap, lo strumento per gli screenshot di Omarchy, cattura il monitor attivo prima che compaia il suo overlay, così nulla si sposta sotto di te mentre prendi la mira. Trascina una regione a mano libera, fai clic su una finestra per catturarla, o fai clic su uno spazio vuoto per catturare l'intero monitor. Premi `S` prima di disegnare per catturare una regione a scorrimento. Hai cambiato idea? Premi di nuovo lo stesso tasto per chiudere Omasnap.

Dopo aver selezionato un'area, Omasnap salva la cattura, la copia negli appunti e mostra una notifica con la sua miniatura, come fa una registrazione dello schermo salvata. Scegli Open per visualizzare lo scatto salvato nel tuo visualizzatore di immagini, o Edit per annotarlo.

L'editor di annotazioni può disegnare frecce, linee, forme, evidenziazioni, marcatori numerati, testo e oscuramenti sicuri. Può anche ritagliare o tagliare via parte dell'immagine, estrarne il testo e aggiungere uno sfondo. Nell'editor, premi `Return` per copiare e salvare il PNG finito, `Ctrl + C` per copiarlo senza salvarlo, o `Ctrl + S` per salvarlo senza copiarlo.

Gli screenshot salvati finiscono in `~/Pictures/Screenshots` per impostazione predefinita, con un nome come `screenshot-2026-08-13_14-22-05-firefox.png`. Imposta la variabile d'ambiente `OMASNAP_SCREENSHOT_DIR` per usare un'altra directory. Consulta [le FAQ](51-faq.md) per sapere dove inserire le variabili d'ambiente. Omasnap crea la directory quando salva il primo scatto. Imposta `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` per disattivare il salvataggio automatico; le catture vengono allora solo copiate, e mostrate in un'anteprima per 7 secondi che puoi tenere sullo schermo con il suo pulsante di blocco o con `Ctrl + P`.

Dal terminale, `omarchy screenshot` apre lo stesso overlay, e puoi sceglierne la modalità iniziale: `omarchy capture screenshot region`, `windows`, `fullscreen` o `scroll`. Un secondo argomento `copy` o `save` invia lo scatto direttamente a quella destinazione. Per modificarlo prima dell'output, usa `omarchy screenshot --editor=overlay` per un editor a schermo intero o `omarchy screenshot --editor=window` per una finestra separata.

### Controllare il selettore da tastiera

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

`Alt + Print Screen` apre _Trigger > Capture > Screenrecord_, che chiede cosa vuoi nella colonna sonora: nessun audio, audio del desktop, desktop più microfono, o desktop più microfono più webcam. Quest'ultima opzione compare solo se hai davvero una fotocamera collegata. Scegline una e il selettore di registrazione di Omarchy ti lascia trascinare una regione o fare clic su una finestra o su un monitor. Per saltare il menu e registrare subito senza audio, premi `Super + Shift + Ctrl + Alt + C`.

Il risultato è un MP4 in `~/Videos`, chiamato `screenrecording-2026-08-13_14-22-05.mp4`. Imposta `OMARCHY_SCREENRECORD_DIR` per cambiarlo, ma nota che, a differenza della directory degli screenshot, questa deve esistere già, altrimenti la registrazione si rifiuta di partire.

La registrazione gira su gpu-screen-recorder, che codifica sulla GPU a 60fps e ripiega sulla CPU se deve. Tutto ciò che supera il 4K viene registrato in 4K, così il file si riproduce ovunque. Sulle GPU che non supporta, come quelle di Apple Silicon, Omarchy registra invece con wf-recorder.

Mentre registri, nella barra superiore compare un piccolo indicatore. Fai clic su di esso per interrompere. Puoi anche interrompere premendo di nuovo `Alt + Print Screen`, o con la voce _Stop Screenrecording_ sotto _Trigger > Capture > Screenrecord_, che compare solo mentre qualcosa sta davvero registrando.

L'interruzione fa un po' di pulizia prima di consegnarti il file: il primo fotogramma viene tagliato e, se c'è audio, il suo volume viene uniformato (a -14 LUFS) e il pop proprio all'inizio viene silenziato. Poi compare una notifica con una miniatura tratta dalla registrazione. Scegli _Open_ per riprodurre il file in Omaview, o _Cut_ per tagliarlo in Omacut.

### Tasti rapidi visibili

Stai facendo uno screencast? Attiva _Trigger > Toggle > Visible Hotkeys On_ (o esegui `omarchy toggle visible-hotkeys`), e ogni tasto rapido che premi compare sullo schermo come una fila di tasti. Vengono mostrate solo le combinazioni con `Super`, `Ctrl` o `Alt`, mai ciò che digiti, così una password non finirà nella registrazione. _Visible Hotkeys Off_ nello stesso posto lo disattiva di nuovo.

### L'overlay della webcam

Quando registri con una webcam, la fotocamera compare come una finestra ritratto bloccata e ritagliata nell'angolo in basso a destra di ciò che stai registrando. Se sta sopra qualcosa che ti serve, ridimensionala al volo:

| Scorciatoia | Funzione |
| ------ | -------- |
| `Super + Alt + [` | Rendi più piccolo l'overlay della webcam |
| `Super + Alt + ]` | Rendi più grande l'overlay della webcam |

Ci sono tre dimensioni (piccola, media e grande) e i tasti rapidi passano da una all'altra. Media è l'impostazione predefinita. Sono proporzionali alla registrazione, quindi la fotocamera occupa la stessa porzione del fotogramma sia che tu stia registrando un monitor 1080p sia uno 6K. E se hai registrato una regione invece di un intero display, l'overlay si ancora all'angolo di quella regione invece che a quello del monitor, così resta dentro lo scatto.

Puoi anche chiamarlo direttamente con `omarchy capture webcam resize small`, o `reset` per tornare a media.

## Condividere lo schermo in una chiamata

Quando premi il pulsante di condivisione in una videochiamata, che sia in Google Meet, Zoom, Teams o Slack nel browser o come web app, Omarchy apre il suo selettore e chiede cosa deve vedere l'altra parte. Segue il tuo tema, e mostra un'anteprima di ogni scelta.

1. Avvia la condivisione dalla chiamata, allo stesso modo in cui faresti su qualsiasi altro sistema.
2. Scegli cosa condividere: uno dei tuoi schermi (è la scheda su cui si apre il selettore), una singola finestra, o una regione che trascini.
3. Fai clic sull'anteprima. Basta un clic.

Interrompi la condivisione dalla chiamata stessa.

Lo stesso selettore compare per qualsiasi altra app che chieda di catturare il tuo schermo.

## Testo, codici QR e colori

`Super + Ctrl + Print Screen` seleziona una regione e mette negli appunti il testo che contiene. È trattato in [estrazione del testo](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ fa lo stesso trucco per i codici QR. Seleziona la regione con il codice dentro, e il valore decodificato va negli appunti. Cerca solo codici QR, non altri codici a barre.

Il valore decodificato va negli appunti e da nessun'altra parte. Non viene stampato, non è nella notifica, e non resta nella [cronologia degli appunti](11-unified-clipboard-history.md#clipboard-history). I codici QR portano abitualmente segreti, come il codice di configurazione per l'autenticazione a due fattori, e non vuoi che finisca in un log. Incollare continua a funzionare benissimo.

`Super + Print Screen` (o _Trigger > Capture > Color_) trasforma il cursore in un contagocce. Fai clic su qualsiasi cosa sullo schermo e il colore finisce negli appunti. Premi di nuovo il tasto rapido per uscire senza scegliere nulla.

## Transcodifica prima di condividere

Una registrazione dello schermo in 4K o un HEIC grezzo dal tuo telefono è spesso troppo grande da inviare così com'è. `Super + Ctrl + .` (o _Trigger > Transcode_) risolve il problema. Ti offre un selettore di file fuzzy su `~/Pictures` e `~/Videos`, poi chiede un formato e una dimensione.

Le immagini vanno in jpg o png a qualità alta, media o bassa, che limitano la larghezza a 3160, 2160 e 1080 pixel. I video vanno in mp4 o in una gif animata a 4k, 1080p o 720p. Il file convertito viene scritto accanto all'originale con la risoluzione nel nome (`demo-1080p.mp4`), e il percorso viene copiato negli appunti come URI di file, così puoi incollarlo direttamente in un'app che accetta il rilascio di file.

Funziona anche dal terminale, se sai già cosa vuoi: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. C'è anche `omarchy transcode ascii`, che trasforma un'immagine in arte ASCII. Quello serve soprattutto per [il branding](42-branding.md).

### Ingrandimento e trascrizione

Altri due comandi usano [modelli locali](32-ai.md#local-models), così nulla lascia la tua macchina:

- `omarchy media upscale photo.png --5k` rende un'immagine più grande, e la salva accanto all'originale. Configura prima il modello con `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` stampa ciò che viene detto in una registrazione o in un video, e `omarchy media transcribe talk.mp4 -o talk.srt` crea i sottotitoli. Configura prima il modello con `omarchy models use best voice`.

## Inviarlo da qualche parte

Una volta che hai il file, `Super + Ctrl + S` apre il menu Share e lo invia a un altro dispositivo sulla tua rete tramite LocalSend. Vedi [LocalSend](20-guis.md#localsend) per questo.
