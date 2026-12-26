# Installare e rimuovere software

Omarchy è basato su Arch, che offre una quantità incredibile di software già pacchettizzato e pronto da installare. Le fonti sono due: i repository ufficiali di Arch e l'Arch User Repository (AUR), dove la community pacchettizza quasi tutto il resto.

Tutto passa dal menu di Omarchy (`Super + Space`):

| Cosa vuoi fare | Menu | Terminale |
| --- | --- | --- |
| Installare un pacchetto ufficiale | _Installa > Pacchetto_ | `omarchy pkg add [package]` |
| Installare dall'AUR | _Installa > AUR_ | |
| Rimuovere un pacchetto | _Rimuovi > Pacchetto_ | `omarchy pkg drop [package]` |

Ogni voce del menu apre un elenco di pacchetti e lo filtra in modo fuzzy mentre digiti. Per rimuovere un'app visibile nella griglia delle app, c'è un modo più rapido: vedi [disinstallare un'app](#uninstalling-an-app). Rimuovere un pacchetto rimuove anche i file di configurazione di sistema che ha installato e le dipendenze installate automaticamente che non servono più a nessun altro pacchetto. Le tue impostazioni personali, nella tua home directory, restano.

Ricorda solo che l'AUR non è controllato dal team di Arch. È come RubyGems o npm. Chiunque può caricare qualcosa.

Il menu _Installa_ include anche programmi di installazione con un clic per le scelte più comuni, configurati per adattarsi a Omarchy: vedi [browser](18-browsers.md), [strumenti di sviluppo](31-development-tools.md), [IA](32-ai.md), [app e servizi commerciali](22-commercial-apps-services.md), [app web](19-web-apps.md) e [gaming](23-gaming.md). Per eliminare il software fornito con Omarchy, vedi [le FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy non configura Flatpak di serie, perché quasi tutto è già disponibile come pacchetto Arch o AUR, e quei pacchetti vengono mantenuti aggiornati con lo stesso aggiornamento del resto del sistema. Ma alcune app sono disponibili solo come Flatpak, e aggiungerlo richiede un solo comando:

```
omarchy install flatpak
```

Dopo, `flatpak install` funziona come ovunque, e le app compaiono nel menu di Omarchy e nella griglia delle app accanto a tutte le altre. Non vengono toccate dagli aggiornamenti di Omarchy, quindi ogni tanto esegui tu `flatpak update`. NVIDIA GeForce NOW, in _Installa > Giochi_, è disponibile come Flatpak e configura tutto per te.

## AppImages

Un AppImage è un singolo file che contiene l'intera app. Non c'è niente da installare: rendilo eseguibile ed eseguilo.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Se si lamenta di FUSE, eseguilo aggiungendo `--appimage-extract-and-run`, oppure installa il componente mancante con `omarchy pkg add fuse2`.

Non comparirà nel menu di Omarchy né nella griglia delle app, e si aggiorna da solo oppure non si aggiorna affatto. Se la stessa app è nell'AUR, di solito quella è la scelta migliore.

## Disinstallare un'app

Il modo più rapido per rimuovere un'app è dalla griglia delle app (`Super + Alt + Space`): fai clic con il pulsante destro del mouse sull'app, oppure selezionala e premi `Delete`. Funziona sia che provenga da un pacchetto, sia che sia un Flatpak, sia che sia una delle tue [app web](19-web-apps.md).

La maggior parte di ciò che installi tramite il menu _Installa_ ha una voce corrispondente in _Rimuovi_, e _Rimuovi > Pacchetto_ gestisce tutto il resto. Disinstallare un'app richiede la tua password e ti avvisa quando è stata rimossa.
