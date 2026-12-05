# Risoluzione dei problemi

Questo capitolo è per quando qualcosa è rotto. Trova il tuo sintomo qui sotto. Per le domande del tipo "come faccio a...", vedi [le FAQ](51-faq.md).

Se il tuo problema non è qui, esegui `omarchy debug` in un terminale. Scegli _Carica log_ e condividi il link in #omarchy-help su [Discord](https://omarchy.org/discord). Se sei offline, scegli _Salva nella directory corrente_ e condividi il log quando torni online.

## Installazione e avvio

### La chiavetta USB non si avvia

Disattiva **Secure Boot** nelle impostazioni UEFI (la schermata di configurazione del firmware, chiamata anche BIOS) prima di avviare la chiavetta, ma lascia attivo **TPM 2.0**. Il programma di installazione non può avviarsi con Secure Boot attivo. Puoi [configurare di nuovo Secure Boot](49-security.md#secure-boot) una volta installato Omarchy. Vedi [Installazione di Omarchy](02-getting-started.md).

### Non riesco a digitare la password del disco all'avvio

Probabilmente stai usando una tastiera Bluetooth. La password del disco non può essere inserita da una tastiera del genere all'avvio, proprio come non puoi usare una tastiera Bluetooth per accedere al BIOS su un PC. Usa una tastiera con cavo o con un dongle a 2.4GHz. Vedi [Installazione di Omarchy](02-getting-started.md).

### Windows è sparito dal menu di avvio

Esegui `omarchy boot backend` per vedere quale bootloader hai. Con `systemd-boot`, tieni premuto `Space` mentre il computer si avvia per mostrare il menu e, se Windows non è elencato, scegli invece Windows Boot Manager dal menu di avvio del tuo computer. Con `limine`, esegui `limine-scan` per aggiungere Windows. Vedi [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows chiede una chiave di ripristino BitLocker

Succede quando Windows con BitLocker viene avviato dal menu di avvio di Omarchy. Avvialo invece dal menu di avvio del tuo computer. Vedi [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configurazione di Secure Boot non riesce o segnala un errore

Vedi la [tabella di risoluzione dei problemi di Secure Boot](49-security.md#troubleshooting).

## Aggiornamenti

### Un aggiornamento ha rotto il mio sistema

Torna allo snapshot effettuato subito prima dell'aggiornamento: vedi [snapshot di sistema](48-system-snapshots.md). Se questo non risolve il problema, esegui `omarchy debug`, scegli _Carica log_ e condividi il link in #omarchy-help su [Discord](https://omarchy.org/discord). Come ultima risorsa, `omarchy reinstall` rimette ogni pacchetto e configurazione predefiniti e sovrascrive le modifiche alla tua configurazione. Vedi [ripristino dei valori predefiniti](44-dotfiles.md#resetting-to-the-defaults).

## Accesso

### La mia password viene rifiutata all'accesso o con sudo

Probabilmente l'hai digitata male dieci volte e sei stato bloccato. Il blocco si rimuove da solo dopo due minuti.

Se hai un altro account amministratore, premi `Ctrl + Alt + F2` per accedervi da una console testuale ed esegui `sudo faillock --reset --user <your-username>`. Altrimenti, aspetta che il blocco si rimuova prima di riprovare.

### La mia password viene accettata, ma torno alla schermata di accesso

Un file di ambiente della sessione rotto può impedire l'avvio del desktop anche quando la password è corretta. Vale soprattutto la pena controllarlo dopo aver modificato `~/.config/uwsm/env.d/`.

Premi `Ctrl + Alt + F2`, accedi con il tuo normale nome utente e password e ispeziona il journal utente dell'avvio corrente:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cerca un errore che nomina uno dei tuoi file di ambiente, come `bad substitution`, subito prima di un messaggio che dice che il marcatore di output dell'ambiente non è stato trovato. Sposta quel file fuori da `env.d` prima di provare ad accedere di nuovo. Ad esempio, se l'errore nomina `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, il gestore di sessione che avvia il desktop, salta un file con un errore di sintassi, ma un errore fatale che si manifesta solo mentre il file viene eseguito, come `bad substitution`, può comunque impedire l'avvio del desktop. Un ripristino da snapshot di sistema non ripara questi file, perché `/home` non viene ripristinata.

Una volta che riesci ad accedere, correggi la copia salvata prima di rimetterla al suo posto. `sh -n` rileva gli errori di sintassi senza eseguire il file, ma non può rilevare ogni errore che si verifica quando viene caricato. Tieni aperto un terminale funzionante mentre testi le modifiche.

### Il desktop non si avvia, o la macchina ha troppa poca memoria per farlo

Tiny è Omarchy con tutto tranne il window manager tolto. Ottieni Hyprland con le tue scorciatoie e finestre vere, una piccola barra di stato con i workspace, l'orologio e la batteria, e un piccolo launcher su `Super + Space` che apre le app e riavvia o spegne. La barra superiore, i pannelli, le notifiche e le animazioni restano disattivati.

Ti serve in due casi: come modo per rientrare quando il desktop completo non si avvia, o per usare una macchina con pochissima memoria (un portatile da 2 GB, un Raspberry Pi) o una che deve dare tutta la sua memoria a un solo lavoro, come un modello locale.

Per entrare per un solo avvio, quando il desktop è rotto:

1. Apri il menu di avvio mentre il computer si accende. Su systemd-boot, tieni premuto `Space`. Su Limine, premi un tasto qualsiasi appena compare. (`omarchy boot backend` ti aveva detto quale hai, quando le cose funzionavano; se non lo sai, prova entrambi.)
2. Su systemd-boot, scegli _Tiny Omarchy_. Su Limine, premi `e` sulla voce Omarchy e aggiungi `omarchy.tiny` alla fine della riga di comando del kernel.
3. Accedi, apri un terminale e ripara quello che è rotto. L'avvio successivo sarà di nuovo il desktop completo.

Per restare in Tiny finché non dici il contrario:

1. Apri il menu Sistema (`Super + Escape`), tieni premuto `Ctrl` e _Riavvia_ si trasforma in _Riavvia in Tiny_. Oppure esegui `omarchy system tiny on`.
2. Per tornare indietro, esegui `omarchy system tiny off`, che riavvia nel desktop completo.

`omarchy system tiny status` ti dice in quale sei e quale sarà al prossimo avvio.

Alcune cose funzionano in modo diverso in Tiny, perché le parti che normalmente se ne occupano non sono in esecuzione:

- Bloccare con `Super + Ctrl + L`, chiudere il coperchio o sospendere ti disconnette e ti porta alla schermata di accesso. Niente si blocca quando la macchina resta inattiva.
- Non ci sono notifiche.
- Wi-Fi e Bluetooth si configurano dal terminale: `nmtui` per il Wi-Fi e `omarchy bluetooth start` per attivare il Bluetooth prima di usare `omarchy bluetooth`.
- Qualsiasi cosa che farebbe comparire una richiesta di password ha invece bisogno di `sudo` in un terminale.
- I temi si cambiano con `omarchy theme set`.

## Tastiera e schermo

### Tutte le mie scorciatoie con Super hanno smesso di funzionare

Su alcuni portatili ASUS ROG e TUF, `Fn + Super` è una combinazione facile da premere per sbaglio che attiva un blocco del tasto Windows nel firmware (pensato per il gaming, così non esci da un gioco per errore). Niente sullo schermo ti dice che è successo. Mentre il blocco è attivo, Super non emette assolutamente niente, quindi ogni scorciatoia di Omarchy che usa Super semplicemente smette di funzionare e sembra che Hyprland si sia rotto.

Premi `Fn + Super` una volta prima di andare a scavare in `~/.config/hypr/` e, se questo non riporta Super, premilo di nuovo così non lasci il blocco attivo. Questo non è il Fn-lock, che cambia solo cosa fa la riga dei tasti F.

### Alcune app sono enormi sul mio schermo

Le app GTK e X11 partono disegnate per uno schermo 2x. Se sei su uno schermo 1x, scegli 1x per esso nel pannello dello schermo (`Super + Ctrl + D`), poi riavvia qualsiasi app sovradimensionata. Vedi [monitor](34-monitors.md#when-some-apps-come-out-oversized).

Per Spotify, puoi usare `Ctrl + Minus` per rimpicciolire l'interfaccia (e `Ctrl + Plus` per ingrandirla).

## Hardware

### Tutto il mio hardware funziona?

Esegui `omarchy rollcall` in un terminale. Controlla le cose che tendono a mancare su hardware nuovo o insolito e dice superato, fallito o saltato per ciascuna, con il motivo:

| Controllo | Supera quando |
| --- | --- |
| `wifi` | L'adattatore Wi-Fi ha un driver e NetworkManager può usarlo |
| `bluetooth` | Il controller Bluetooth ha un driver ed è acceso |
| `audio-output` | Altoparlanti o cuffie raggiungono il sistema audio |
| `audio-input` | Anche il microfono integrato lo fa (portatili) |
| `panel` | Lo schermo integrato è collegato (portatili) |
| `backlight` | La luminosità dello schermo integrato può essere impostata (portatili) |
| `touchpad` | Il touchpad integrato viene rilevato (portatili) |
| `graphics` | Il desktop viene disegnato dalla GPU, non dalla CPU |
| `battery` | Carica e stato di salute della batteria possono essere letti |
| `services` | Nessun servizio di sistema è fallito |

L'hardware che la tua macchina non ha viene saltato, e così anche una radio che hai spento tu stesso. L'hardware che c'è ma senza un driver funzionante è un fallimento.

Nomina i controlli per eseguirne solo alcuni, come `omarchy rollcall wifi bluetooth`. Non cambia niente e non richiede password.

Il rapporto omette qualsiasi cosa personale, come nomi di rete, numeri di serie e il tuo nome utente, così puoi incollarlo direttamente in una [issue su GitHub](https://github.com/omacom/omarchy/issues) o in #omarchy-help su Discord.

### Wi-Fi, Bluetooth, audio o trackpad hanno semplicemente smesso di funzionare

Prima di riavviare, prova a riavviare da solo il pezzo incriminato. _Aggiornamenti > Hardware_ nel menu di Omarchy (`Super + Space`) ha Wi-Fi, Bluetooth, Audio e Trackpad, e ricaricare uno di questi risolve la maggior parte delle situazioni del tipo "funzionava cinque minuti fa": cuffie Bluetooth che non si ricollegano, un trackpad morto dopo una sospensione, l'audio sparito quando hai scollegato un monitor.

### I miei altoparlanti esterni non suonano

Probabilmente perché non sono impostati come uscita principale. Fai clic sull'icona dell'altoparlante sul lato destro della barra superiore e si aprirà il pannello del volume, dove puoi scegliere il dispositivo di uscita (e anche mixare i volumi per app).

### Gli altoparlanti del mio portatile hanno un suono strano

Su alcuni portatili, Omarchy applica automaticamente una regolazione degli altoparlanti che corregge la risposta in frequenza degli altoparlanti integrati. `omarchy audio tuning status` ti dice se ce n'è una attiva sulla tua macchina e `omarchy audio tuning off` la disattiva se preferisci sentire gli altoparlanti senza correzioni.

### La sospensione o l'ibernazione non funzionano in modo affidabile

Non tutto l'hardware dorme bene. Puoi nascondere la sospensione con `omarchy toggle suspend` e rimuovere l'ibernazione con `omarchy hibernation remove`. Vedi [alimentazione, sospensione e ibernazione](37-system-sleep.md).

### La fotocamera del mio Mac Intel non compare

Il suo firmware viene scaricato una volta che il Mac è stato online. Vedi [la fotocamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## App

### Le richieste di autorizzazione di 1Password per l'agente SSH o la CLI non compaiono

Ci sono due possibili motivi:

1. L'accelerazione hardware è disattivata. Perché compaia la richiesta di approvazione avanzata, _Impostazioni > Avanzate > Usa accelerazione hardware_ deve essere attivato in 1Password. Questo richiede un riavvio per iniziare a funzionare.
2. Non hai avviato 1Password da quando hai acceso il computer. Avvialo e le richieste compaiono.

![Impostazioni avanzate di 1Password con Usa accelerazione hardware selezionato](images/troubleshooting-1password.webp)
