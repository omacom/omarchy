# Installazione in dual boot

Puoi installare Omarchy in una singola partizione accanto a Windows o ad altre installazioni.

Questo metodo di installazione include comunque la crittografia LUKS per la partizione per impostazione predefinita, quindi in pratica non è diverso dall'installazione sull'intero disco e richiede semplicemente che sul disco sia disponibile spazio libero.

## Creare spazio su Windows

Per installare accanto a Windows, digita `disk management` nel menu Start e seleziona l'opzione **Crea e formatta le partizioni del disco rigido**.

 ![dual-boot-1](images/dual-boot-1.webp)

Se Windows usa BitLocker, [disattivalo](#bitlocker) prima. Poi fai clic con il pulsante destro del mouse sulla partizione e scegli **Riduci volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Inserisci la quantità di cui vuoi ridurre il volume. Tieni presente che questa sarà la dimensione della tua futura installazione di Omarchy, inclusa la partizione di avvio.

 ![dual-boot-3](images/dual-boot-3.webp)

Quando hai finito, dovresti vedere qualcosa del genere, in cui la sezione da 50GB è quella in cui installeremo Omarchy in questo esempio.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installazione di Omarchy

Il processo di installazione di Omarchy è in pratica lo stesso del solito. Dopo aver selezionato il disco, ti verrà presentata l'opzione **Installazione nello spazio libero**. Seleziona quell'opzione per evitare di cancellare l'intero disco.

 ![dual-boot-5](images/dual-boot-5.webp)

Conferma che tutto sia a posto e attendi che l'installazione finisca come al solito.
 ![dual-boot-6](images/dual-boot-6.webp)

## Scegliere il sistema operativo all'avvio

Esegui `omarchy-boot-backend` per vedere quale menu di avvio hai:

- **`systemd-boot`:** Windows compare nel menu da solo. Se il menu non compare, tieni premuto `Space` mentre il computer si avvia. Se Windows non è elencato, scegli invece Windows Boot Manager dal menu di avvio del computer.
- **`limine`:** Esegui `limine-scan` per aggiungere Windows al menu. Premi un tasto qualsiasi appena Limine si avvia per aprire il menu.

## BitLocker

Il programma di installazione si ferma se il disco usa ancora BitLocker. In Windows, disattiva BitLocker per ogni unità su quel disco in **Pannello di controllo > Crittografia unità BitLocker**, oppure disattiva **Impostazioni > Privacy e sicurezza > Crittografia del dispositivo**. Attendi che la decrittografia sia completata prima di ridurre il volume. Sospendere BitLocker non basta.

 ![dual-boot-7](images/dual-boot-7.webp)

Se riattivi BitLocker in un secondo momento, [sospendilo](48-security.md#windows-and-bitlocker) prima di configurare Secure Boot.

## Reinstallare Windows

Se questo computer è stato fornito con Windows, il suo codice Product Key è memorizzato nel firmware. Esegui `omarchy windows key` per stamparlo, così potrai attivare di nuovo Windows se mai lo reinstallassi su questa macchina.
