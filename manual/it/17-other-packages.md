# Installare e rimuovere software

Omarchy è basato su Arch, che dispone di una straordinaria ricchezza di software pacchettizzato e pronto da installare. Ci sono due fonti: i repository ufficiali di Arch e l’Arch User Repository (AUR), dove la community pacchettizza quasi tutto il resto.

Tutto passa dal menu di Omarchy (`Super + Space`):

| Vuoi | Menu | Terminale |
| --- | --- | --- |
| Installare un pacchetto ufficiale | _Install > Package_ | `omarchy pkg add [package]` |
| Installare dall’AUR | _Install > AUR_ | |
| Rimuovere un pacchetto | _Remove > Package_ | `omarchy pkg drop [package]` |

Ogni voce del menu apre un elenco di pacchetti e lo filtra in modo fuzzy mentre digiti. Per rimuovere un’app che vedi nella griglia delle app, c’è un modo più rapido: vedi [disinstallare un’app](#uninstalling-an-app). Rimuovere un pacchetto rimuove anche i file di configurazione di sistema che ha installato e qualsiasi dipendenza installata automaticamente di cui nessun altro pacchetto ha bisogno. Le tue impostazioni personali per quel pacchetto, nella tua home directory, restano.

Ricorda solo che l’AUR non è controllato dal team di Arch. È come RubyGems o npm. Chiunque può caricare qualcosa.

Il menu _Install_ ha anche programmi di installazione con un clic per le scelte più comuni, configurati per adattarsi a Omarchy: vedi [browser](18-browsers.md), [strumenti di sviluppo](31-development-tools.md), [AI](32-ai.md), [app e servizi commerciali](22-commercial-apps-services.md), [web app](19-web-apps.md) e [gaming](23-gaming.md). Per eliminare il software fornito con Omarchy, vedi [le FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy non configura Flatpak di serie, perché quasi tutto è già disponibile come pacchetto Arch o AUR, e quei pacchetti vengono mantenuti aggiornati con lo stesso aggiornamento del resto del sistema. Ma alcune app sono disponibili solo come Flatpak, e aggiungerlo richiede un solo comando:

```
omarchy install flatpak
```

Dopo, `flatpak install` funziona come ovunque, e le app compaiono nel menu di Omarchy e nella griglia delle app accanto a tutto il resto. Non vengono toccate dagli aggiornamenti di Omarchy, quindi esegui tu `flatpak update` ogni tanto. NVIDIA GeForce NOW, in _Install > Gaming_, è disponibile come Flatpak e lo configura per te.

## AppImages

Un AppImage è un singolo file che contiene l’intera app. Non c’è niente da installare: rendilo eseguibile ed eseguilo.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Se si lamenta di FUSE, eseguilo aggiungendo `--appimage-extract-and-run`, o installa il componente mancante con `omarchy pkg add fuse2`.

Non sarà nel menu di Omarchy né nella griglia delle app, e si aggiorna da solo o non si aggiorna affatto. Se la stessa app è nell’AUR, di solito è la strada migliore.

## Disinstallare un’app

Il modo più rapido per rimuovere un’app è dalla griglia delle app (`Super + Alt + Space`): fai clic con il pulsante destro del mouse sull’app, oppure selezionala e premi `Delete`. Funziona sia che provenga da un pacchetto, da un Flatpak, o che sia una delle tue [web app](19-web-apps.md).

La maggior parte di ciò che installi tramite il menu _Install_ ha una voce corrispondente in _Remove_, e _Remove > Package_ gestisce tutto il resto.
