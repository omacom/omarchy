# Dual Boot con Windows

Puoi installare Omarchy accanto a Windows (o a un altro sistema operativo) sullo stesso disco e scegliere tra i due all'avvio del computer. A Omarchy serve solo spazio non allocato, che ottieni riducendo Windows. Il lato Omarchy è crittografato esattamente come un'installazione su disco intero, con LUKS, la crittografia del disco standard di Linux.

Il tutto si riduce a quattro passaggi:

1. Disattiva [BitLocker](#bitlocker) in Windows, se è attivo.
2. [Crea spazio](#making-space-on-windows) riducendo la partizione di Windows.
3. [Installa Omarchy](#installing-omarchy) nello spazio libero.
4. [Scegli il tuo sistema operativo](#choosing-your-os-at-boot) all'avvio.

Fai un backup di tutto ciò che non puoi permetterti di perdere prima di iniziare. Ridimensionare le partizioni è un'operazione di routine, ma resta comunque un intervento chirurgico sul tuo disco.

## BitLocker

BitLocker è la crittografia del disco di Windows e il programma di installazione di Omarchy si interrompe se il disco la usa ancora. Quindi disattivala prima:

1. In Windows, disattiva BitLocker per ogni unità su quel disco in **Pannello di controllo > Crittografia unità BitLocker**, oppure disattiva **Impostazioni > Privacy e sicurezza > Crittografia dispositivo**.
2. Attendi che abbia finito di decrittografare prima di ridurre il volume.

Qui sospendere BitLocker non basta. (La sospensione è ciò che fai prima di [configurare Secure Boot](49-security.md#windows-and-bitlocker), che è un altro lavoro.)

![Impostazioni di Windows con Crittografia dispositivo disattivata](images/dual-boot-7.webp)

## Creare spazio su Windows

1. Digita `disk management` nel menu Start e seleziona l'opzione **Crea e formatta le partizioni del disco rigido**.

![Ricerca di "disk management" nel menu Start di Windows](images/dual-boot-1.webp)

2. Fai clic con il pulsante destro del mouse sulla partizione di Windows e scegli **Riduci volume**.

![Clic con il pulsante destro del mouse sulla partizione C: in Gestione disco e scelta di Riduci volume](images/dual-boot-2.webp)

3. Inserisci la quantità di cui desideri ridurre il volume. Questa sarà la dimensione della tua futura installazione di Omarchy, inclusa la sua partizione di avvio.

![La finestra di dialogo Riduci con 51200 MB inseriti come quantità da ridurre](images/dual-boot-3.webp)

Quando hai finito, dovresti vedere qualcosa del genere, dove in questo esempio la sezione da 50GB è quella in cui verrà installato Omarchy.

![Gestione disco che mostra 50 GB di spazio non allocato dopo la partizione C:](images/dual-boot-4.webp)

## Installare Omarchy

Avvia la chiavetta USB di Omarchy e procedi con il programma di installazione come in [Installare Omarchy](02-getting-started.md). L'unica differenza arriva dopo aver selezionato il disco: ti viene offerta l'opzione **Free space install**. Selezionala per impedire al programma di installazione di cancellare l'intero disco.

![Il programma di installazione con "Free space install (alongside existing data)" selezionato](images/dual-boot-5.webp)

Conferma che tutto sembri a posto e attendi che l'installazione finisca come al solito.

![Il programma di installazione che chiede di confermare l'installazione di Omarchy nei 50 GB di spazio libero](images/dual-boot-6.webp)

## Scegliere il sistema operativo all'avvio

Il modo in cui scegli tra Omarchy e Windows dipende dal tuo bootloader, il piccolo programma che avvia il sistema operativo. Esegui `omarchy boot backend` per vedere quale hai:

| Stampa | Come arrivare a Windows |
| --- | --- |
| `systemd-boot` | Windows compare da solo nel menu di avvio. Se il menu non compare, tieni premuto `Space` mentre il computer si avvia. Se Windows non è elencato, scegli invece Windows Boot Manager dal menu di avvio del computer stesso. |
| `limine` | Esegui `limine-scan` per aggiungere Windows al menu. Premi un tasto qualsiasi appena Limine si avvia per aprire il menu. |

## Riattivare BitLocker

Se in seguito riattivi BitLocker, avvia Windows dal menu di avvio del computer stesso anziché da quello di Omarchy. Se avviato dal menu di Omarchy, Windows chiede la sua chiave di ripristino di BitLocker.

E se in seguito configuri Secure Boot, [sospendi BitLocker](49-security.md#windows-and-bitlocker) prima di farlo.

## Reinstallare Windows

Se questo computer è arrivato con Windows, il suo codice del prodotto è memorizzato nel firmware. Esegui `omarchy windows key` per stamparlo, così potrai attivare di nuovo Windows se mai lo reinstallassi su questa macchina.
