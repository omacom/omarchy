# Installazione in Dual Boot

Puoi installare Omarchy su una singola partizione accanto a Windows o ad altre installazioni.

Per impostazione predefinita, questo metodo di installazione prevede comunque la crittografia LUKS per la partizione, quindi in pratica non è diverso dall'installazione sull'intero disco e richiede semplicemente che sul disco sia disponibile spazio libero.

## Liberare spazio su Windows

Per effettuare l'installazione accanto a Windows, digita `disk management` nel menu Start e seleziona l'opzione **Crea e formatta le partizioni del disco rigido**.

 ![dual-boot-1](images/dual-boot-1.webp)

Trova la partizione appropriata, fai clic con il pulsante destro del mouse e scegli **Riduci volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Inserisci la quantità di cui desideri ridurre il volume. Tieni presente che questo sarà lo spazio della tua futura installazione di Omarchy, inclusa la partizione di avvio.

 ![dual-boot-3](images/dual-boot-3.webp)

Al termine, dovresti vedere qualcosa di simile, in cui la sezione da 50GB è quella in cui installeremo Omarchy in questo esempio.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installazione di Omarchy

Il processo di installazione di Omarchy è in pratica lo stesso del normale. Dopo aver selezionato il disco, ti verrà proposta l'opzione **Installazione nello spazio libero**. Seleziona questa opzione per evitare di cancellare l'intero disco.

 ![dual-boot-5](images/dual-boot-5.webp)

Conferma che tutto sia corretto e attendi il completamento dell'installazione come di consueto.
 ![dual-boot-6](images/dual-boot-6.webp)

## Aggiungere altre installazioni al bootloader

Al termine dell'installazione di Omarchy, noterai che ora il bootloader predefinito è Limine. Con Limine, puoi anche aggiungere opzioni per le altre installazioni, come Windows.

Per aggiungere altri sistemi operativi, esegui `limine-scan` e segui le istruzioni per aggiungere le voci desiderate alla configurazione di Limine. Per impostazione predefinita, il menu di avvio rimane nascosto e avvia Omarchy dopo un secondo. Per scegliere Windows o un'altra voce, premi un tasto qualsiasi non appena si avvia Limine; quando viene visualizzato il menu, usa i tasti freccia per selezionare una voce e premi Enter. Se Omarchy si avvia prima che tu riesca a premere un tasto, riavvia e riprova.

## Bitlocker

È importante notare che questo metodo di installazione non è compatibile con Bitlocker, poiché Bitlocker crittografa l'intera unità, non solo la partizione. Se viene visualizzato un errore che indica che Bitlocker è abilitato, avvia Windows, vai su **Impostazioni -> Privacy e sicurezza -> Crittografia del dispositivo** e disattiva Bitlocker. La decrittografia dell'unità potrebbe richiedere un po' di tempo.

 ![dual-boot-7](images/dual-boot-7.webp)

## Reinstallare Windows

Se questo computer è stato fornito con Windows, la sua chiave di prodotto è memorizzata nel firmware. Esegui `omarchy windows key` per stamparla, in modo da poter attivare nuovamente Windows se un giorno lo reinstalli su questa macchina.
