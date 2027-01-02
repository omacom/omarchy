# Dual Boot con Windows

Puoi installare Omarchy accanto a Windows (o a un altro sistema operativo) sullo stesso disco e scegliere tra loro all'avvio del computer. A Omarchy serve solo spazio non allocato, che crei riducendo Windows. Il lato Omarchy è cifrato esattamente come un'installazione su intero disco, con LUKS, la cifratura del disco standard di Linux.

Il tutto si riduce a quattro passaggi:

1. Disattiva [BitLocker](#bitlocker) in Windows, se è attivo.
2. [Crea spazio](#making-space-on-windows) riducendo la partizione di Windows.
3. [Installa Omarchy](#installing-omarchy) nello spazio libero.
4. [Scegli il tuo sistema operativo](#choosing-your-os-at-boot) all'avvio.

Fai il backup di tutto ciò che non puoi permetterti di perdere prima di iniziare. Ridimensionare le partizioni è routine, ma resta comunque un intervento chirurgico sul tuo disco.

## BitLocker

BitLocker è la cifratura del disco di Windows e il programma di installazione di Omarchy si ferma se il disco la usa ancora. Quindi disattivala prima:

1. In Windows, disattiva BitLocker per ogni unità su quel disco in **Pannello di controllo > Crittografia unità BitLocker**, oppure disattiva **Impostazioni > Privacy e sicurezza > Crittografia dispositivo**.
2. Attendi che la decrittografia sia completata prima di ridurre il volume.

Sospendere BitLocker qui non basta. (La sospensione è ciò che fai prima di [configurare Secure Boot](49-security.md#windows-and-bitlocker), che è un lavoro diverso.)

![Impostazioni di Windows con Crittografia dispositivo disattivata](images/dual-boot-7.webp)

## Creare spazio su Windows

1. Digita `disk management` nel menu Start e seleziona l'opzione **Create and format hard disk partitions**.

   ![Ricerca di "disk management" nel menu Start di Windows](images/dual-boot-1.webp)

2. Fai clic con il pulsante destro del mouse sulla partizione di Windows e scegli **Shrink Volume**.

   ![Clic con il pulsante destro del mouse sulla partizione C: in Gestione disco e scelta di Shrink Volume](images/dual-boot-2.webp)

3. Inserisci la quantità di cui vuoi ridurre il volume. Sarà la dimensione della tua futura installazione di Omarchy, inclusa la sua partizione di avvio.

   ![La finestra di dialogo Shrink con 51200 MB inseriti come quantità da ridurre](images/dual-boot-3.webp)

Quando hai finito, dovresti vedere qualcosa del genere, dove in questo esempio la sezione da 50GB è quella in cui verrà installato Omarchy.

![Gestione disco che mostra 50 GB di spazio non allocato dopo la partizione C:](images/dual-boot-4.webp)

## Installare Omarchy

Avvia dalla chiavetta USB di Omarchy e segui il programma di installazione come in [Installare Omarchy](02-getting-started.md). L'unica differenza arriva dopo aver selezionato il disco: ti viene offerta l'opzione **Free space install**. Selezionala per evitare che il programma di installazione cancelli l'intero disco.

![Il programma di installazione con "Free space install (alongside existing data)" selezionato](images/dual-boot-5.webp)

Conferma che tutto sembri a posto e attendi che l'installazione finisca come al solito.

![Il programma di installazione che chiede di confermare l'installazione di Omarchy nei 50 GB di spazio libero](images/dual-boot-6.webp)

## Scegliere il sistema operativo all'avvio

Il modo in cui scegli tra Omarchy e Windows dipende dal tuo bootloader, il piccolo programma che avvia il sistema operativo. Esegui `omarchy boot backend` per vedere quale hai:

| Stampa | Come arrivare a Windows |
| --- | --- |
| `systemd-boot` | Windows compare da solo nel menu di avvio. Se il menu non compare, tieni premuto `Space` durante l'avvio del computer. Se Windows non è nell'elenco, scegli invece Windows Boot Manager dal menu di avvio del computer. |
| `limine` | Esegui `limine-scan` per aggiungere Windows al menu. Premi un tasto qualsiasi non appena Limine si avvia per aprire il menu. |

## Riattivare BitLocker

Se riattivi BitLocker in un secondo momento, avvia Windows dal menu di avvio del computer invece che da quello di Omarchy. Se lo avvii dal menu di Omarchy, Windows chiede la sua chiave di ripristino di BitLocker.

E se in seguito configuri Secure Boot, [sospendi BitLocker](49-security.md#windows-and-bitlocker) prima di farlo.

## Reinstallare Windows

Se questo computer è arrivato con Windows, la sua chiave del prodotto è memorizzata nel firmware. Esegui `omarchy windows key` per stamparla, così potrai attivare di nuovo Windows se mai dovessi reinstallarlo su questa macchina.
