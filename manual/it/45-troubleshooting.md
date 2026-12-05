# Risoluzione dei problemi

### Ho rotto il mio sistema con un aggiornamento!

Per prima cosa prova a [ripristinare il tuo sistema](47-system-snapshots.md) alla versione precedente al tuo recente aggiornamento. Se non funziona, usa `omarchy-debug` per condividere il tuo problema su #omarchy-help in Discord. E se tutto questo non basta, puoi reinstallare le configurazioni e i pacchetti predefiniti usando `omarchy-reinstall`.

### Perché alcune app sono così grandi sul mio display?

Omarchy presuppone un display ad alta risoluzione 2x per le app GTK e X11, quindi imposta `GDK_SCALE` a 2 finché non scegli una scala nel pannello del display (`Super + Ctrl + D`). Se sei su un display 1x e le app GTK o X11 risultano sovradimensionate, scegli 1x per esso nel pannello del display, oppure aggiungi `hl.env("GDK_SCALE", "1")` a `~/.config/hypr/monitors.lua` (e poi riavvia qualsiasi app sovradimensionata). Vedi [il manuale sui monitor](33-monitors.md).

Per Spotify, puoi usare `Ctrl + Minus` per rimpicciolire l'interfaccia utente (e `Ctrl + Plus` per ingrandirla).

### Perché tutte le mie scorciatoie con il tasto Super hanno smesso di funzionare?

Su alcuni portatili ASUS ROG e TUF, `Fn + Super` è una combinazione facile da premere per sbaglio che attiva un blocco del tasto Windows a livello di firmware (pensato per il gaming, così non esci da un gioco per errore). Niente sullo schermo ti avvisa che è successo. Mentre il blocco è attivo, Super non emette assolutamente nulla — quindi ogni scorciatoia di Omarchy che usa Super smette semplicemente di funzionare, e sembra che si sia rotto Hyprland.

Premi `Fn + Super` una volta prima di metterti a scavare in `~/.config/hypr/`, e se questo non ripristina Super, premilo di nuovo così non lasci il blocco attivo. Questo non è il Fn-lock, che cambia solo il comportamento della riga dei tasti F.

### Il mio Wi-Fi, Bluetooth, audio o trackpad ha smesso improvvisamente di funzionare

Prima di riavviare, prova a riavviare da solo il sottosistema incriminato. _Update > Hardware_ nel menu di Omarchy include Wi-Fi, Bluetooth, Audio e Trackpad, e ricaricare uno di questi risolve la maggior parte delle situazioni del tipo "funzionava cinque minuti fa" — una cuffia Bluetooth che non vuole riconnettersi, un trackpad morto dopo una sospensione, l'audio sparito quando hai scollegato un monitor.

### Perché i miei altoparlanti esterni non riproducono nulla?

Probabilmente perché non sono impostati come uscita principale. Clicca sull'icona dell'altoparlante sul lato destro della barra: si aprirà il popup del volume, dove puoi scegliere il dispositivo di uscita (e anche regolare i volumi per singola app).

### Gli altoparlanti del mio portatile suonano strani

Su alcuni portatili, Omarchy applica automaticamente una regolazione degli altoparlanti che corregge la risposta in frequenza degli altoparlanti integrati. `omarchy audio tuning status` ti dice se ne è attiva una sulla tua macchina, e `omarchy audio tuning off` la disattiva se preferisci ascoltare gli altoparlanti senza correzioni.

### Perché non riesco ad accedere o a usare sudo con la mia password?

Probabilmente l'hai digitata sbagliata dieci volte e sei stato bloccato. Il blocco si rimuove da solo dopo due minuti. Se non puoi aspettare, e questo sta succedendo nella schermata di blocco, puoi premere `CTRL + ALT + F2` per avviare un nuovo TTY dove puoi accedere come root, quindi eseguire `faillock --reset --user [your-username]`. Questo azzererà il blocco, e sarai pronto a ripartire.

### La mia password viene accettata, ma torno alla schermata di accesso

Un file di ambiente della sessione danneggiato può impedire l'avvio del desktop anche quando la password è corretta. Vale soprattutto la pena controllarlo dopo aver modificato `~/.config/uwsm/env.d/`.

Premi `Ctrl + Alt + F2`, accedi con il tuo normale nome utente e password, e ispeziona il journal utente dell'avvio corrente:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cerca un errore che nomina uno dei tuoi file di ambiente, come `bad substitution`, subito prima di un messaggio che dice che il marcatore di output dell'ambiente non è stato trovato. Sposta quel file fuori da `env.d` prima di provare ad accedere di nuovo. Per esempio, se l'errore nomina `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM salta un file con un errore di sintassi, ma un errore fatale che si manifesta solo mentre il file viene eseguito, come `bad substitution`, può comunque impedire l'avvio del desktop. Un rollback a uno snapshot di sistema non ripara questi file, perché `/home` non viene ripristinata.

Una volta che riesci ad accedere, correggi la copia salvata prima di rimetterla al suo posto. `sh -n` intercetta gli errori di sintassi senza eseguire il file, ma non può intercettare ogni errore che si verifica quando il file viene caricato tramite source. Tieni aperto un terminale funzionante mentre testi le modifiche.

### Perché non compaiono le richieste di autorizzazione di 1Password per 1Password SSH Agent / CLI?

Questo può succedere per 2 motivi:

Affinché compaia la richiesta di approvazione avanzata, Settings > Advanced > Use Hardware Acceleration deve essere attivato. _Nota: questo richiede un riavvio per iniziare a funzionare._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Oppure, se non hai avviato 1Password da quando hai acceso il computer, la richiesta non comparirà.
