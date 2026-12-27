# App desktop

Queste sono le app grafiche incluse in Omarchy, per le cose che preferisci non fare in un terminale. La maggior parte si avvia dal menu Omarchy (`Super + Space`, poi digita il nome), e quelle che usi ogni giorno hanno una scorciatoia tutta loro. I browser hanno [il proprio capitolo](18-browsers.md), così come le [app web](19-web-apps.md) e le [app da terminale](29-tuis.md).

## File e dischi

### Files

Files (Folio) è il file manager grafico. `Super + Shift + F` lo apre, e `Super + Shift + Alt + F` lo apre nella directory in cui si trova il tuo terminale, il che ti evita un sacco di clic. `Ctrl + L` ti permette di digitare un percorso, e premendo `Space` su qualsiasi file lo vedi in anteprima a dimensione intera senza aprirlo.

![Files che mostra la cartella Pictures in colonne con un'anteprima e i dettagli dell'immagine selezionata](images/guis-folio.webp)

Collega una chiavetta USB o una scheda SD e viene montata automaticamente, così appare semplicemente nella barra laterale. Per qualcosa di più complesso — formattare un'unità, controllare lo stato di salute SMART, creare partizioni — avvia _Disks_ dal menu Omarchy (`Super + Space`). SMART è il rapporto sullo stato di salute dell'unità stessa.

Un'unità crittografata chiede la sua password quando viene collegata. Per far sì che una si sblocchi da sola:

1. Aggiungi un keyfile a essa con `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Trova l'UUID della partizione crittografata con `lsblk -dno UUID /dev/sdX1`.
3. Metti il keyfile in `~/.config/omarchy/drive-keys/<UUID>`, leggibile solo da te (`chmod 600`).

Se quel keyfile manca o viene rifiutato, ti viene chiesta la password come al solito.

Il doppio clic segue impostazioni predefinite sensate: immagini, video e musica si aprono in Omaview, i PDF in Document Viewer, il Markdown in Omawrite e il testo semplice nel tuo editor, Plain a meno che tu non ne scelga un altro in _Setup > Defaults > Editor_.

#### Altri computer, condivisioni di rete e telefoni

I computer sulla tua rete [Tailscale](36-networking.md#tailscale) appaiono da soli nella barra laterale di Files e si aprono tramite SFTP. È il modo più semplice per raggiungere i tuoi computer.

Per una condivisione Windows o un NAS serve prima un comando in un terminale. Omarchy include già tutto il necessario per montarle, ma Files non ha un pulsante per farlo:

```
gio mount smb://nas.local/photos
```

Chiede un nome utente e una password se la condivisione li richiede. La condivisione appare poi come una cartella in `/run/user/$UID/gvfs/`, che puoi aprire in Files premendo `Ctrl + L` e digitando quel percorso, e fissare con `Ctrl + P` così la volta successiva basta un clic. NFS funziona allo stesso modo con `nfs://server/path`. `gio mount -u smb://nas.local/photos` la disconnette.

Un telefono Android funziona allo stesso modo tramite un cavo USB. Imposta il telefono su _File transfer_ quando chiede a cosa serve il cavo, poi esegui `gio mount -li` per vedere il suo indirizzo (inizia con `mtp://`), montalo con `gio mount` e il suo spazio di archiviazione appare nella stessa cartella.

Gli iPhone non sono supportati tramite cavo. Usa invece [LocalSend](#localsend), che funziona con qualsiasi telefono sulla stessa rete Wi-Fi e non richiede alcun cavo.

#### Aprire un file in un'app diversa

Per aprire un file in qualcosa di diverso dall'app predefinita, fai clic con il pulsante destro del mouse su di esso in Files (o premi `Alt + Enter`) e scegli di aprirlo con un'altra app.

Browser, terminale ed editor si scelgono in _Setup > Defaults_ nel menu Omarchy, e ogni app segue quella scelta.

Per qualsiasi altro tipo di file, cambi l'impostazione predefinita da un terminale. Diciamo che vuoi che i PDF si aprano in Chrome invece che in Document Viewer:

1. Chiedi che tipo di file è: `xdg-mime query filetype ~/Documents/report.pdf` risponde `application/pdf`.
2. Trova il nome dell'app: `ls /usr/share/applications ~/.local/share/applications` elenca ogni app come un file `.desktop`, e quello di Chrome è `google-chrome.desktop`.
3. Metti insieme le due cose: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra cosa è impostato in questo momento.

### Disktree

Quando l'unità si riempie e non hai idea di cosa la stia occupando, avvia [Disktree](https://github.com/tobi/disktree) dal menu Omarchy (`Super + Space`). Mostra una treemap grafica della tua directory home. I blocchi più grandi occupano più spazio; entra nelle directory con la tastiera o il mouse, contrassegna cosa deve sparire e rivedi le tue selezioni prima di rimuovere qualsiasi cosa. Esegui `disktree --disk` per scansionare l'intero disco.

## Scrittura e ufficio

### Plain

[Plain](https://github.com/omacom/plain) è l'editor di testo semplicissimo di Omarchy per i file di configurazione, con tasti normali come `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. È l'editor predefinito nelle nuove installazioni, quindi è quello che apre i file di configurazione e di testo a meno che tu non ne scelga un altro in _Setup > Defaults > Editor_.

![Plain mentre modifica un file di configurazione Lua con un elenco di file nella barra laterale](images/guis-plain.webp)

Avvii Plain con `Super + Shift + N`, oppure come _Text Editor_ tramite il menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) è l'app di scrittura Markdown semplicissima di Omarchy. Niente vault, niente plugin, solo tu e le parole.

Avvii Omawrite con `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) è un'applicazione per prendere appunti gratuita e altamente estensibile che usa semplici file Markdown per l'archiviazione.

Obsidian è gratuito per tutti gli scopi, inclusi uso personale, commerciale e non profit. Offre anche un [componente aggiuntivo commerciale per la sincronizzazione](https://obsidian.md/sync) con le app mobili su iOS e Android (vedi i [prezzi](https://obsidian.md/pricing)).

Avvii Obsidian con `Super + Shift + O`. Per fargli seguire il tuo tema Omarchy, seleziona il tema Omarchy tramite _Appearance > Themes_ all'interno dell'app.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) è un pacchetto office completo con elaboratore di testi, foglio di calcolo, presentazioni, applicazione di disegno e altro ancora. È compatibile con i file di Microsoft Office, quindi è un ottimo modo per poter aprire quei documenti Word.

Avvii LibreOffice tramite il menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) è l'app per presentazioni di Omarchy. La tua presentazione è un singolo file Markdown con le sue immagini e i suoi video accanto: scrivi ogni diapositiva sotto un'anteprima live, trascina le diapositive nell'ordine desiderato, poi presentala a schermo intero o esportala in PDF e PowerPoint. Adotta persino il tuo tema Omarchy.

![Hype mentre modifica una diapositiva, con le miniature delle diapositive a sinistra e il Markdown della diapositiva sotto l'anteprima](images/guis-hype.webp)

Avvii Hype tramite il menu Omarchy (`Super + Space`). Premi `?` al suo interno per vedere ogni scorciatoia.

### Signed

[Signed](https://github.com/omacom/signed) è il modo di Omarchy per firmare i PDF e compilarli. Metti la tua firma salvata, del testo e la data di oggi in qualsiasi punto di una pagina, poi salva una copia firmata accanto all'originale. Vedi [Compilare i PDF](21-filling-out-pdfs.md) per scoprire come.

![Signed con un contratto di affitto compilato con date e una firma](images/guis-signed.webp)

Avvii Signed tramite il menu Omarchy (`Super + Space`), oppure apri un PDF con esso dal file manager.

## Immagini, video e musica

### Omaview

[Omaview](https://github.com/omacom/omaview) è il visualizzatore di immagini e lettore multimediale di Omarchy: una sola finestra per le tue foto, i tuoi video e la tua musica. Apri una foto e i tasti freccia scorrono il resto della sua cartella, `N` e `P` lo fanno per qualsiasi cosa, e `Ctrl + M` mostra l'intera cartella come una griglia. Mostra anche foto HEIC, AVIF e JPEG XL, e riprende da dove avevi interrotto qualsiasi cosa di lungo.

![Omaview che mostra una cartella di immagini come una griglia di miniature](images/guis-omaview.webp)

Premi `F` per lo schermo intero, `E` per modificare un'immagine in Omasnap o tagliare un video in Omacut, `Ctrl + P` per stampare un'immagine e `Delete` per spostare un file nel Cestino (`Ctrl + Z` lo riporta indietro). Premi `?` al suo interno per vedere ogni scorciatoia.

Avvii Omaview come _Media Viewer_ tramite il menu Omarchy (`Super + Space`), oppure fai semplicemente doppio clic su un'immagine, un video o un brano nel file manager.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) è il trimmer video di Omarchy. Quando ti serve solo tagliare l'inizio e la fine di una clip, batte l'avvio di un editor video completo.

Avvii Omacut tramite il menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) è il registratore webcam di Omarchy. Scegli una volta la tua fotocamera e il tuo microfono, poi premi `Space` per registrare, e di nuovo per mettere in pausa e riprendere la stessa ripresa. Registra sempre alla risoluzione più alta della tua fotocamera, con un indicatore del microfono in tempo reale così puoi controllare i livelli prima di iniziare.

Interrompi la ripresa e si apre subito in un editor integrato. Fai doppio clic su una clip per dividerla, trascina le maniglie per tagliare ogni pezzo e rimuovi le parti che non vuoi. Poi salvala come MP4. La tua registrazione originale viene conservata finché non la scarti, così puoi sempre tornare indietro e tagliarla in modo diverso.

Avvii Monologue tramite il menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea immagini, clip video e canzoni sulla tua macchina con i [modelli locali](32-ai.md#local-models) di Omarchy. Descrivi un'immagine e guardala apparire, poi modificala dicendo cosa deve cambiare.

![Fantasi che mostra un'immagine generata con i risultati precedenti lungo il lato](images/guis-fantasi.webp)

Avvii Fantasi tramite il menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) riproduce musica infinita nel genere che scegli, creata sulla tua macchina dal modello musicale locale.

![Flowtunes mentre riproduce un brano lo-fi con una forma d'onda e i controlli di riproduzione](images/guis-flowtunes.webp)

Avvii Flowtunes tramite il menu Omarchy (`Super + Space`).

## Condivisione e messaggistica

### LocalSend

[LocalSend](https://localsend.org/) ti permette di inviare file ad altri dispositivi sulla stessa rete su cui è in esecuzione l'app, come AirDrop di Apple. È però multipiattaforma, quindi puoi inviare file da e verso Windows, macOS, Android, iOS e ovviamente Linux.

Puoi aprire il menu Share con `Super + Ctrl + S` o in _Trigger > Share_ nel menu Omarchy. Ti offre quattro opzioni:

- **Clipboard** invia tutto ciò che hai copiato come un file di testo. Ottimo per portare un link o uno snippet sul tuo telefono senza doverti inviare un'email.
- **File** apre un selettore di file in cui puoi selezionarne diversi contemporaneamente.
- **Folder** invia un'intera directory.
- **Receive** apre LocalSend vero e proprio così un altro dispositivo può inviarti qualcosa.

La stessa cosa funziona dal terminale con `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Ometti il percorso e ottieni il selettore.

Puoi anche inviare direttamente dal file manager: fai clic con il pulsante destro del mouse su qualsiasi selezione in Files e condividila con LocalSend.

Il firewall di Omarchy è chiuso per impostazione predefinita tranne che per la porta di LocalSend, quindi questo funziona immediatamente su una nuova installazione. Vedi [sicurezza](49-security.md).

### Signal

[Signal](https://signal.org/) è il pioniere della messaggistica con crittografia end-to-end, e un'ottima opzione di comunicazione per chi preferisce non passare attraverso uno dei grandi conglomerati tecnologici.

Avvii Signal con `Super + Shift + G`. Non fa parte dell'installazione di base, quindi la prima volta che premi quella combinazione, Omarchy ti offrirà di installarlo per te (si trova anche in _Install > Service_ nel menu Omarchy).

## Utilità e giochi

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) è la calcolatrice di Omarchy, che si apre in una finestra mobile.

Avvii Omacalc con `Super + Shift + Q` (o con il tasto della calcolatrice, se la tua tastiera ne ha uno).

### Aether

[Aether](https://github.com/bjarneo/aether) è un'applicazione per i temi che può estrarre i colori da un'immagine di sfondo e trasformarli in un tema completo e coerente. È il modo più semplice per [creare il tuo tema](43-making-your-own-theme.md).

Avvii Aether tramite il menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, nel menu Omarchy (`Super + Space`), è il luogo in cui vivono i piccoli giochi di Omarchy. Ognuno è una singola pagina web che segue il tuo tema:

![Il launcher di Game Vibes con Cards selezionato e altri giochi a destra](images/guis-game-vibes.webp)

- **Checkmate** è un gioco di scacchi 3D contro un amico o l'avversario integrato.
- **Cards** è il solitario Klondike.
- **Death Wish** è un platformer di precisione al pixel composto da dieci stanze piene di spuntoni e seghe.
- **Neon Swarm** è uno sparatutto arcade.

Game Vibes si apre a schermo intero: `Super + F` lo trasforma in una finestra, e `Super + W` lo chiude.

| Tasto | Funzione |
| --- | --- |
| Frecce e `Return` | Scegli un gioco |
| `Esc` dalla schermata del titolo di un gioco, o `Q` mentre è in pausa | Torna all'elenco |
| `N` nell'elenco | Avvia una nuova partita con il tuo [agent](32-ai.md) |
| `T` nell'elenco | Cambia il tema del launcher: Cracktro, Synthwave, Arcade o Terminal |
| `V` su un gioco | Aprilo con la chat dell'agent accanto e continua a lavorarci in tempo reale |

Anche i giochi che crei con un agent appaiono qui: scegli _Vibe Studios > Game_ nel pannello degli agent e descrivine uno, oppure indica un gioco già presente in Game Vibes per continuare a lavorarci. L'agent lo copia in `~/Games/vibes`, dove è tuo da modificare, e lo apre quando ha finito. Puoi fare quella copia tu stesso con `omarchy games vibes copy <game>`.

Un gioco condiviso da qualcun altro si installa come un tema: scegli _Install > Gaming > Game Vibes_ e incolla il suo indirizzo git, oppure esegui `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ne rimuove uno, e _Update > Game Vibes Games_ scarica le nuove versioni. I giochi usano la copia di three.js inclusa in Omarchy, quindi funzionano senza una connessione.
