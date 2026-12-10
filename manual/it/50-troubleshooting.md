# Risoluzione dei problemi

Questo capitolo è per quando qualcosa è rotto. Trova il tuo sintomo qui sotto. Per le domande "come faccio a...", vedi [le FAQ](51-faq.md).

Se il tuo problema non è qui, esegui `omarchy debug` in un terminale. Scegli _Carica log_ e condividi il link in #omarchy-help su [Discord](https://omarchy.org/discord). Se sei offline, scegli _Salva nella directory corrente_ e condividi il log quando torni online.

## Installazione e avvio

### La chiavetta USB non si avvia

Disattiva **Secure Boot** nelle impostazioni UEFI (la schermata di configurazione del firmware, chiamata anche BIOS) prima di avviare la chiavetta, ma lascia **TPM 2.0** attivo. Il programma di installazione non può avviarsi con Secure Boot attivo. Potrai [impostare di nuovo Secure Boot](49-security.md#secure-boot) una volta installato Omarchy. Vedi [Installare Omarchy](02-getting-started.md).

### Non riesco a digitare la password del disco all'avvio

Probabilmente stai usando una tastiera Bluetooth. La password del disco non può essere inserita da una tastiera del genere all'avvio, proprio come non puoi usare una tastiera Bluetooth per entrare nel BIOS su un PC. Usa una tastiera con cavo o con dongle a 2.4GHz. Vedi [Installare Omarchy](02-getting-started.md).

### Windows è sparito dal menu di avvio

Esegui `omarchy boot backend` per vedere quale bootloader hai. Con `systemd-boot`, tieni premuto `Space` mentre il computer si avvia per mostrare il menu e, se Windows non è elencato, scegli invece Windows Boot Manager dal menu di avvio del computer. Con `limine`, esegui `limine-scan` per aggiungere Windows. Vedi [il dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows chiede una chiave di ripristino di BitLocker

Succede quando Windows con BitLocker viene avviato dal menu di avvio di Omarchy. Avvialo invece dal menu di avvio del computer. Vedi [il dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configurazione di Secure Boot non riesce o segnala un errore

Vedi la [tabella di risoluzione dei problemi di Secure Boot](49-security.md#troubleshooting).

## Aggiornamenti

### Un aggiornamento ha rotto il mio sistema

Torna all'istantanea scattata subito prima dell'aggiornamento: vedi [le istantanee di sistema](48-system-snapshots.md). Se questo non risolve il problema, esegui `omarchy debug`, scegli _Carica log_ e condividi il link in #omarchy-help su [Discord](https://omarchy.org/discord). Come ultima risorsa, `omarchy reinstall` rimette a posto ogni pacchetto e configurazione predefiniti e sovrascrive le modifiche alla tua configurazione. Vedi [il ripristino dei valori predefiniti](44-dotfiles.md#resetting-to-the-defaults).

## Accesso

### La mia password viene rifiutata all'accesso o con sudo

Probabilmente l'hai digitata male dieci volte e sei stato bloccato. Il blocco si elimina da solo dopo due minuti.

Se hai un altro account amministratore, premi `Ctrl + Alt + F2` per accedere con quello da una console testuale ed esegui `sudo faillock --reset --user <your-username>`. Altrimenti, aspetta che il blocco si elimini prima di riprovare.

### La password viene accettata, ma torno alla schermata di accesso

Un file di ambiente della sessione danneggiato può impedire l'avvio del desktop anche quando la password è corretta. Vale la pena controllare questo soprattutto dopo aver modificato `~/.config/uwsm/env.d/`.

Premi `Ctrl + Alt + F2`, accedi con il tuo nome utente e la tua password normali e ispeziona il journal utente dell'avvio corrente:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cerca un errore che nomini uno dei tuoi file di ambiente, come `bad substitution`, subito prima di un messaggio che dice che il marcatore di output dell'ambiente non è stato trovato. Sposta quel file fuori da `env.d` prima di provare ad accedere di nuovo. Per esempio, se l'errore nomina `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, il gestore di sessione che avvia il desktop, salta un file con un errore di sintassi, ma un errore fatale che si manifesta solo mentre il file viene eseguito, come `bad substitution`, può comunque impedire l'avvio del desktop. Un rollback a un'istantanea di sistema non ripara questi file, perché `/home` non viene inclusa nel rollback.

Quando riesci ad accedere, correggi la copia salvata prima di rimetterla al suo posto. `sh -n` intercetta gli errori di sintassi senza eseguire il file, ma non può intercettare ogni errore che si verifica quando il file viene caricato tramite source. Tieni aperto un terminale funzionante mentre testi le modifiche.

### Il desktop non si avvia, o la macchina ha troppa poca memoria per farlo

Tiny è Omarchy con tutto tolto tranne il window manager. Hai Hyprland con le tue scorciatoie e finestre vere, una piccola barra di stato con i workspace, l'orologio e la batteria, e un piccolo launcher su `Super + Space` che apre le app e riavvia o spegne. La barra superiore, i pannelli, le notifiche e le animazioni restano disattivati.

Ti serve in due casi: come modo per rientrare quando il desktop completo non si avvia, o per usare una macchina con pochissima memoria (un portatile da 2 GB, un Raspberry Pi) o una che deve dare tutta la sua memoria a un solo lavoro, come un modello locale.

Per entrare per un solo avvio, quando il desktop è rotto:

1. Apri il menu di avvio mentre il computer si avvia. Su systemd-boot, tieni premuto `Space`. Su Limine, premi un tasto qualsiasi appena compare. (`omarchy boot backend` ti aveva detto quale dei due hai, quando le cose funzionavano; se non lo sai, prova entrambi.)
2. Su systemd-boot, scegli _Tiny Omarchy_. Su Limine, premi `e` sulla voce Omarchy e aggiungi `omarchy.tiny` alla fine della riga di comando del kernel.
3. Accedi, apri un terminale e ripara ciò che è rotto. L'avvio successivo tornerà al desktop completo.

Per restare in Tiny finché non dici il contrario:

1. Apri il menu System (`Super + Escape`), tieni premuto `Ctrl`, e _Riavvia_ diventa _Riavvia in Tiny_. Oppure esegui `omarchy system tiny on`.
2. Per tornare indietro, esegui `omarchy system tiny off`, che riavvia nel desktop completo.

`omarchy system tiny status` ti dice in quale sei e quale sarà al prossimo avvio.

Alcune cose funzionano diversamente in Tiny, perché le parti che di solito le gestiscono non sono in esecuzione:

- Bloccare con `Super + Ctrl + L`, chiudere il coperchio o sospendere ti disconnette e ti riporta alla schermata di accesso. Nulla si blocca quando la macchina resta inattiva, ma su un portatile lo schermo si spegne dopo dieci minuti senza digitare o muovere il puntatore (scorrere, fare clic o toccare da soli non contano), e qualsiasi tasto lo riaccende. Video e giochi lo tengono acceso.
- Non ci sono notifiche.
- Wi-Fi e Bluetooth si configurano dal terminale: `nmtui` per il Wi-Fi, e `omarchy bluetooth start` per attivare il Bluetooth prima di usare `omarchy bluetooth`.
- Tutto ciò che normalmente aprirebbe una richiesta di password richiede invece `sudo` in un terminale.
- I temi si cambiano con `omarchy theme set`.

## Tastiera e schermo

### Tutte le mie scorciatoie con Super hanno smesso di funzionare

Su alcuni portatili ASUS ROG e TUF, `Fn + Super` è una combinazione facile da premere senza accorgersene che attiva un blocco del tasto Windows a livello di firmware (pensato per il gaming, così non esci da un gioco per sbaglio). Nulla sullo schermo ti dice che è successo. Mentre il blocco è attivo, Super non emette assolutamente nulla, quindi ogni scorciatoia di Omarchy che usa Super smette semplicemente di funzionare, e sembra che si sia rotto Hyprland.

Premi `Fn + Super` una volta prima di metterti a indagare in `~/.config/hypr/` e, se questo non ripristina Super, premilo di nuovo per non lasciare il blocco attivo. Questo non è Fn-lock, che cambia solo il comportamento della riga dei tasti F.

### Alcune app sono enormi sul mio schermo

Le app GTK e X11 partono disegnate per uno schermo 2x. Se sei su uno schermo 1x, scegli 1x per esso nel pannello dello schermo (`Super + Ctrl + D`), poi riavvia qualsiasi app sovradimensionata. Vedi [i monitor](34-monitors.md#when-some-apps-come-out-oversized).

Per Spotify, puoi usare `Ctrl + Minus` per ridurre l'interfaccia (e `Ctrl + Plus` per ingrandirla).

## Hardware

### Tutto il mio hardware funziona?

Esegui `omarchy rollcall` in un terminale. Controlla le cose che tendono a mancare su hardware nuovo o insolito e dice pass, fail o skip per ciascuna, con il motivo:

| Check | Passes when |
| --- | --- |
| `wifi` | La scheda Wi-Fi ha un driver e NetworkManager può usarla |
| `bluetooth` | Il controller Bluetooth ha un driver ed è acceso |
| `audio-output` | Altoparlanti o cuffie raggiungono il sistema audio |
| `audio-input` | Anche il microfono integrato ci riesce (portatili) |
| `panel` | Lo schermo integrato è collegato (portatili) |
| `backlight` | La luminosità dello schermo integrato può essere impostata (portatili) |
| `touchpad` | Il touchpad integrato viene rilevato (portatili) |
| `graphics` | Il desktop viene disegnato dalla GPU, non dalla CPU |
| `battery` | Carica e stato di salute della batteria possono essere letti |
| `services` | Nessun servizio di sistema è in stato di errore |

L'hardware che la tua macchina non ha viene saltato, e lo stesso vale per un dispositivo radio che hai spento tu stesso. L'hardware presente ma senza un driver funzionante è un errore.

Nomina i controlli per eseguirne solo alcuni, come `omarchy rollcall wifi bluetooth`. Non cambia nulla e non richiede alcuna password.

Il report omette tutto ciò che è personale, come nomi delle reti, numeri di serie e il tuo nome utente, così puoi incollarlo direttamente in una [issue su GitHub](https://github.com/omacom/omarchy/issues) o in #omarchy-help su Discord.

### Wi-Fi, Bluetooth, audio o trackpad hanno appena smesso di funzionare

Prima di riavviare, prova a riavviare da solo il componente che dà problemi. _Aggiornamento > Hardware_ nel menu di Omarchy (`Super + Space`) contiene Wi-Fi, Bluetooth, Audio e Trackpad, e ricaricare uno di questi risolve la maggior parte delle situazioni "funzionava cinque minuti fa": un auricolare Bluetooth che non si riconnette, un trackpad morto dopo una sospensione, l'audio sparito quando hai scollegato un monitor.

### I miei altoparlanti esterni non riproducono nulla

Probabilmente perché non sono impostati come uscita principale. Fai clic sull'icona dell'altoparlante sul lato destro della barra superiore: si apre il pannello del volume, dove puoi scegliere il dispositivo di uscita (e anche regolare i volumi per singola app).

### Gli altoparlanti del mio portatile suonano male

Su alcuni portatili, Omarchy applica automaticamente una regolazione degli altoparlanti che corregge la risposta in frequenza degli altoparlanti integrati. `omarchy audio tuning status` ti dice se ne è attiva una sulla tua macchina, e `omarchy audio tuning off` la disattiva se preferisci sentire gli altoparlanti così come sono, senza correzioni.

### La sospensione o l'ibernazione non funziona in modo affidabile

Non tutto l'hardware dorme bene. Puoi nascondere la sospensione con `omarchy toggle suspend` e rimuovere l'ibernazione con `omarchy hibernation remove`. Vedi [alimentazione, sospensione e ibernazione](37-system-sleep.md).

### La fotocamera del mio Mac Intel non viene rilevata

Il suo firmware viene scaricato una volta che il Mac è stato online. Vedi [la fotocamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## App

### Le richieste di autorizzazione di 1Password per l'agente SSH o la CLI non compaiono

Ci sono due possibili motivi:

1. L'accelerazione hardware è disattivata. Perché compaia la richiesta di approvazione completa, _Impostazioni > Avanzate > Use Hardware Acceleration_ deve essere attivato in 1Password. Serve un riavvio perché cominci a funzionare.
2. Non hai avviato 1Password da quando hai acceso il computer. Avvialo, e le richieste compaiono.

![Impostazioni avanzate di 1Password con Use Hardware Acceleration selezionato](images/troubleshooting-1password.webp)
