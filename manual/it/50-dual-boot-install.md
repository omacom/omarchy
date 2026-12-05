# Installazione in Dual Boot

Puoi installare Omarchy in una singola partizione accanto a Windows o ad altre installazioni.

Questo metodo di installazione cifra comunque la partizione con LUKS, quindi in pratica non è diverso da un'installazione su disco completo e richiede semplicemente spazio libero disponibile sul disco.

## Liberare spazio su Windows

Per installare accanto a Windows, digita `disk management` nel menu Start e seleziona l'opzione **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Se Windows usa BitLocker, [disattivalo](#bitlocker) prima. Poi fai clic con il pulsante destro del mouse sulla partizione e scegli **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Inserisci la quantità di cui vuoi ridurre il volume. Tieni presente che questa sarà la dimensione della tua futura installazione di Omarchy, inclusa la partizione di avvio.

 ![dual-boot-3](images/dual-boot-3.webp)

Al termine, dovresti vedere qualcosa di simile, dove la sezione da 50GB è quella in cui installeremo Omarchy in questo esempio.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installare Omarchy

Il processo di installazione di Omarchy è in pratica lo stesso del normale. Dopo aver selezionato il disco, ti verrà data l'opzione **Free space install**. Seleziona questa opzione per evitare di cancellare l'intero disco.

 ![dual-boot-5](images/dual-boot-5.webp)

Conferma che tutto sia corretto e attendi che l'installazione termini come al solito.
 ![dual-boot-6](images/dual-boot-6.webp)

## Scegliere il sistema operativo all'avvio

Esegui `omarchy-boot-backend` per vedere quale menu di avvio hai:

- **`systemd-boot`:** Windows appare nel menu da solo. Se il menu non appare, tieni premuto `Space` durante l'avvio del computer. Se Windows non è elencato, scegli invece Windows Boot Manager dal menu di avvio del computer.
- **`limine`:** Esegui `limine-scan` per aggiungere Windows al menu. Premi un tasto qualsiasi non appena si avvia Limine per aprire il menu.

## BitLocker

Il programma di installazione si ferma se il disco usa ancora BitLocker. In Windows, disattiva BitLocker per ogni unità su quel disco in **Control Panel > BitLocker Drive Encryption**, oppure disattiva **Settings > Privacy & security > Device encryption**. Attendi che la decrittazione sia completata prima di ridurre il volume. Sospendere BitLocker non è sufficiente.

 ![dual-boot-7](images/dual-boot-7.webp)

Se riattivi BitLocker in seguito, avvia Windows dal menu di avvio del computer anziché da quello di Omarchy. Se avviato dal menu di Omarchy, Windows chiede la sua chiave di ripristino BitLocker. E [sospendi BitLocker](48-security.md#windows-and-bitlocker) prima di configurare Secure Boot.

## Reinstallare Windows

Se questo computer è stato fornito con Windows, la sua chiave di prodotto è memorizzata nel firmware. Esegui `omarchy windows key` per stamparla, così potrai attivare nuovamente Windows se dovessi reinstallarlo su questa macchina.
