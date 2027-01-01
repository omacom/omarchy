# Snapshot di sistema

Uno snapshot è una copia salvata del tuo sistema in cui puoi riavviare quando qualcosa si rompe. Omarchy ne crea uno automaticamente prima di ogni aggiornamento, così un aggiornamento riuscito male non è mai a più di un riavvio di distanza dall'essere annullato. Puoi crearne uno tuo in qualsiasi momento con `omarchy snapshot create`.

Uno snapshot copre il sistema, non i tuoi file. Ripristina il filesystem root, che è dove vivono il sistema operativo e i suoi pacchetti, ma non `/home`. Quindi è la soluzione per un aggiornamento di sistema riuscito male, e non un modo per recuperare file personali persi. Per quelli ti serve un backup tuo: vedi [gli snapshot non sono backup](#snapshots-are-not-backups).

## Quale bootloader hai?

Il bootloader è il piccolo programma che avvia Omarchy quando la macchina si accende, ed è anche dove gli snapshot sono elencati all'avvio. Omarchy ne usa uno tra due, e i passaggi sono diversi. Esegui `omarchy boot backend` per vedere quale hai:

| Stampa | Hai | Si trova su |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nuove installazioni UEFI |
| `limine` | Limine | Installazioni più vecchie, macchine BIOS e Mac Intel |

## Con systemd-boot

1. **Avvia nello snapshot.** Scegli _System > Snapshots_ nel menu di Omarchy (`Super + Space`) e scegli lo snapshot in cui vuoi avviare. La macchina ci si riavvia dentro una volta. Se il sistema non si avvia abbastanza da permetterlo, tieni premuto `Space` mentre la macchina si avvia per vedere il menu di avvio, dove ogni snapshot è elencato dal più recente, con la sua versione di Omarchy e la data.
2. **Provalo.** Uno snapshot si avvia con un livello temporaneo sopra, così puoi usarlo normalmente, ma tutto ciò che cambi sparisce al riavvio successivo.
3. **Rendilo il tuo sistema.** Fai clic sulla notifica che appare quando accedi, scegli _System > Snapshots > Restore This Snapshot_, o esegui `omarchy snapshot restore`. Il ripristino avviene mentre la macchina si riavvia.

Il sistema com'era prima del ripristino resta nel menu di avvio come _Before restore_, e `omarchy snapshot restore backup` lo rimette a posto.

Dal terminale:

| Comando | Cosa fa |
| --- | --- |
| `omarchy snapshot list` | Elenca gli snapshot che puoi avviare |
| `omarchy snapshot boot 12` | Si riavvia una volta nello snapshot 12 |
| `omarchy snapshot restore 12` | Rende lo snapshot 12 il sistema al riavvio successivo |
| `omarchy snapshot restore --cancel` | Cambi idea prima di quel riavvio |

## Con Limine

1. **Apri il menu di avvio.** Resta nascosto per impostazione predefinita, quindi premi un tasto qualsiasi appena Limine si avvia per farlo apparire.
2. **Avvia nello snapshot.** Scegli lo snapshot in cui vuoi avviare in base alla data e alla versione. La versione di Omarchy al momento dello snapshot è mostrata nell'angolo in basso a sinistra.

   ![Il menu di avvio di Limine con un elenco di snapshot datati sotto Omarchy](images/snapshots-bootloader.webp)

3. **Rendilo il tuo sistema.** Una volta effettuato l'accesso, appare una notifica che ti dice che sei in uno snapshot avviabile. Fai clic su di essa per avviare il ripristino, o esegui `omarchy snapshot restore`.

   ![Una notifica che dice che sei in uno snapshot e dovresti ripristinarlo prima di riavviare](images/snapshots-restore.webp)

Un'installazione Limine passa a systemd-boot quando esegui _Setup > Security > Secure Boot_ (vedi [Secure Boot](49-security.md#secure-boot)). Quel passaggio non può essere annullato ed elimina gli snapshot creati prima di esso, quindi assicurati prima di non averne bisogno.

## Cosa non tocca un ripristino

Poiché `/home` non viene ripristinata, due cose possono sorprenderti dopo un ripristino:

- **La tua directory `~/.config` viene mantenuta com'è.** Se stai tornando a una versione precedente di una libreria o di un'applicazione che memorizza i suoi file di configurazione in un formato più recente, dovrai sistemare la cosa manualmente.
- **Anche il registro di Omarchy di quali migrazioni sono state eseguite viene mantenuto.** Vive nella tua directory home, quindi le migrazioni eseguite dopo la creazione dello snapshot restano contrassegnate come completate, anche se le modifiche che hanno apportato al filesystem root sono state annullate, e il prossimo `omarchy update` non le eseguirà di nuovo. Quindi se aggiorni di nuovo dopo un ripristino e manca ancora qualcosa che un aggiornamento precedente aveva configurato, è probabile che sia questo il motivo.

## Gli snapshot non sono backup

Gli snapshot proteggono il sistema, non il tuo lavoro. Non includono la tua directory home, e vivono sullo stesso disco di tutto il resto, quindi non possono recuperare un file che hai eliminato, e spariscono se il disco muore o il laptop viene rubato. Omarchy non esegue il backup dei tuoi file per te. Devi scegliere un modo e configurarlo.

Le cose che vale la pena conservare sono tutte nella tua directory home: i tuoi documenti, le immagini e i progetti, le tue impostazioni in `~/.config`, e le tue chiavi in `~/.ssh`. Tre modi semplici per conservarne una seconda copia:

- **Sincronizza sul cloud.** Installa Dropbox con _Install > Service > Dropbox_ e conserva i tuoi documenti nella sua cartella. Vedi [app e servizi commerciali](22-commercial-apps-services.md).
- **Copia su un disco esterno.** Collegalo e controlla dove appare in Files. Se viene montato in `/run/media/$USER/Backup`, esegui `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Le esecuzioni successive copiano i file modificati e conservano i file che hai eliminato dal laptop. Usa un disco cifrato se stai copiando file sensibili come le chiavi SSH.
- **Copia su un'altra macchina.** Lo stesso `rsync` funziona tramite SSH: `rsync -a ~/Work/ nas:Work/`. Per una cartella che vuoi rispecchiare continuamente mentre lavori, vedi `rsw` in [funzioni della shell](28-shell-functions.md).

Il codice è più sicuro se pushato su un remote git. Per quali file di impostazioni sono tuoi da conservare, vedi [dotfiles](44-dotfiles.md).

Qualunque tu scelga, un backup che sta nella stessa borsa del laptop copre solo metà di ciò che può andare storto.
