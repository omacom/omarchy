# GUI

## Files

Files (Folio) è il file manager grafico. `Super + Shift + F` lo apre, e `Super + Shift + Alt + F` lo apre nella directory in cui si trova il tuo terminale, il che ti risparmia un sacco di clic. `Ctrl + L` ti permette di digitare un percorso, e premendo `Space` su qualsiasi file lo vedi in anteprima a dimensione intera senza aprirlo.

Collega una chiavetta USB o una scheda SD e viene montata automaticamente, quindi compare semplicemente nella barra laterale. Per operazioni più complesse — formattare un'unità, controllare lo stato SMART, creare partizioni — avvia _Disks_ dal launcher delle applicazioni (`Super + Space`).

Un'unità crittografata chiede la password quando viene collegata. Per farne sbloccare una automaticamente, aggiungi un keyfile con `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` e metti quel keyfile in `~/.config/omarchy/drive-keys/<UUID>`, denominato con l'UUID stampato da `lsblk -dno UUID /dev/sdX1` per la partizione crittografata, e leggibile solo da te (`chmod 600`). Se quel keyfile manca o viene rifiutato, ti viene chiesta la password come al solito.

Il doppio clic segue impostazioni predefinite sensate: immagini, video e musica si aprono in Omaview, i PDF in Document Viewer, il Markdown in Omawrite e il testo semplice nel tuo editor, Plain a meno che tu non ne scelga un altro in _Configurazione > Predefiniti > Editor_.

## Disktree

Quando l'unità si riempie e non hai idea di cosa la stia divorando, avvia [Disktree](https://github.com/tobi/disktree) dal launcher delle applicazioni (`Super + Space`). Mostra una treemap grafica della tua home directory. I blocchi più grandi occupano più spazio; attraversa le directory con la tastiera o il mouse, contrassegna ciò che deve sparire e rivedi le selezioni prima di rimuovere qualsiasi cosa. Esegui `disktree --disk` per scansionare l'intero disco.

## Obsidian

[Obsidian](https://obsidian.md/) è un'applicazione per prendere appunti gratuita e altamente estensibile che usa semplici file Markdown per l'archiviazione.

Obsidian è gratuito per tutti gli scopi, inclusi uso personale, commerciale e non-profit.

Obsidian offre anche un [componente aggiuntivo commerciale per la sincronizzazione](https://obsidian.md/sync) con le app mobili su iOS e Android. (https://obsidian.md/pricing).

Avvii Obsidian con `Super + Shift + O`. Per usare la sincronizzazione del tema, devi selezionare il tema `Omarchy` nelle impostazioni.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) è l'app di scrittura Markdown incredibilmente semplice di Omarchy. Nessun vault, nessun plugin, solo tu e le parole.

Avvii Omawrite con `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) è l'editor di testo incredibilmente semplice di Omarchy per i file di configurazione, con tasti normali come `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. È l'editor predefinito nelle nuove installazioni, quindi è ciò che apre i file di configurazione e di testo a meno che tu non ne scelga un altro in _Configurazione > Predefiniti > Editor_.

Avvii Plain con `Super + Shift + N`, oppure come _Editor di testo_ tramite il launcher delle applicazioni (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) crea immagini, clip video e canzoni sulla tua macchina con i [modelli locali](17-ai.md#local-models) di Omarchy. Descrivi un'immagine e guardala apparire, poi modificala dicendo cosa dovrebbe cambiare.

Avvii Fantasi tramite il launcher delle applicazioni (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) riproduce musica infinita nel genere che scegli, creata sulla tua macchina dal modello musicale locale.

Avvii Flowtunes tramite il launcher delle applicazioni (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) è uno strumento di modifica delle immagini di base, ottimo per ritagliare, ridimensionare e altre manipolazioni di base. Non aspettarti però un'alternativa a Photoshop. Ma ha comunque la Bacchetta magica e i livelli!

Avvii Pinta tramite il launcher delle applicazioni (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) è un'applicazione per i temi che può estrarre i colori da un'immagine di sfondo e trasformarli in un tema completo e coerente. È il modo più semplice per [creare un tema personalizzato](43-making-your-own-theme.md).

Avvii Aether tramite il launcher delle applicazioni (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) ti permette di inviare file ad altri dispositivi sulla stessa rete che eseguono l'app, come AirDrop di Apple. È però multipiattaforma, quindi puoi inviare file da e verso Windows, macOS, Android, iOS e, naturalmente, Linux.

Puoi aprire il menu Condividi con `Super + Ctrl + S` oppure in _Attiva > Condividi_ nel menu Omarchy. Ti offre quattro opzioni:

- **Appunti** invia tutto ciò che hai copiato come file di testo. Ottimo per trasferire un link o uno snippet sul telefono senza doverti inviare un'email.
- **File** apre un selettore di file in cui puoi selezionarne diversi contemporaneamente.
- **Cartella** invia un'intera directory.
- **Ricevi** apre LocalSend vero e proprio, in modo che un altro dispositivo possa inviarti qualcosa.

La stessa cosa funziona dal terminale con `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Ometti il percorso e ottieni il selettore.

Puoi anche inviare direttamente dal file manager: fai clic con il pulsante destro del mouse su una selezione in Files e condividila con LocalSend.

Il firewall di Omarchy è chiuso per impostazione predefinita, tranne che per la porta di LocalSend, quindi funziona immediatamente su una nuova installazione. Vedi [sicurezza](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) è una suite per ufficio completa con elaboratore di testi, foglio di calcolo, presentazioni, applicazione di disegno e altro ancora. È compatibile con i file di Microsoft Office, quindi è un ottimo modo per poter aprire quei documenti Word.

Avvii LibreOffice tramite il launcher delle applicazioni (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) è l'app per presentazioni incredibilmente semplice di Omarchy. La tua presentazione è un singolo file Markdown con le sue immagini e i suoi video accanto: scrivi ogni diapositiva sotto un'anteprima in tempo reale, trascina le diapositive nell'ordine desiderato, poi presentala a schermo intero o esportala in PDF e PowerPoint. Riprende persino il tuo tema Omarchy.

Avvii Hype tramite il launcher delle applicazioni (`Super + Space`). Premi `?` al suo interno per vedere tutte le scorciatoie.

## Signed

[Signed](https://github.com/omacom/signed) è il modo incredibilmente semplice di Omarchy per firmare i PDF e compilarli. Posiziona la firma salvata, il testo e la data di oggi ovunque su una pagina, poi salva una copia firmata accanto all'originale. Vedi [Compilare i PDF](27-filling-out-pdfs.md) per scoprire come.

Avvii Signed tramite il launcher delle applicazioni (`Super + Space`), oppure apri un PDF con esso dal file manager.

## Game Vibes

Game Vibes, nel launcher delle applicazioni (`Super + Space`), è il luogo in cui vivono i piccoli giochi di Omarchy: Checkmate, un gioco di scacchi 3D contro un amico o l'avversario integrato; Cards, il solitario Klondike; Death Wish, un platformer di precisione al pixel composto da dieci stanze piene di spuntoni e seghe; e Neon Swarm, uno sparatutto arcade. Ognuno è una singola pagina web che segue il tuo tema. Scegline uno con le frecce e `Enter`, e torna all'elenco con `Esc` dalla schermata del titolo di un gioco o con `Q` mentre è in pausa. Si apre a schermo intero: `Super + F` lo trasforma in una finestra e `Super + W` lo chiude. Premi `N` nell'elenco per iniziare una nuova partita con il tuo agente, oppure `V` su un gioco per aprirlo con la chat dell'agente accanto e continuare a lavorarci in tempo reale.

Anche i giochi che crei con un agente compaiono qui: scegli _Crea qualcosa di figo → Gioco_ nel pannello degli agenti e descrivine uno, oppure indica un gioco già presente in Game Vibes per continuare a lavorarci. L'agente lo copia in `~/Games/vibes`, dove è tuo e puoi modificarlo, e lo apre quando ha finito. Puoi creare quella copia tu stesso con `omarchy games vibes copy <game>`. Un gioco condiviso da qualcun altro si installa come un tema: scegli _Installa > Giochi > Game Vibes_ e incolla il suo indirizzo git, oppure esegui `omarchy games vibes install <git-repo-url>`. _Rimuovi > Giochi_ ne elimina uno, e _Aggiorna > Giochi Game Vibes_ scarica le nuove versioni. I giochi usano la copia di three.js fornita con Omarchy, quindi funzionano senza una connessione.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) è la calcolatrice incredibilmente semplice di Omarchy, che si apre in una finestra flottante.

Avvii Omacalc con `Super + Shift + Q` (o con il tasto della calcolatrice, se la tua tastiera ne ha uno).

## Signal

[Signal](https://signal.org/) è il pioniere della messaggistica con crittografia E2E, e un'ottima opzione di comunicazione per chiunque preferisca non passare attraverso uno dei grandi conglomerati tecnologici.

Avvii Signal con `Super + Shift + G`. Non fa parte dell'installazione di base, quindi la prima volta che premi quella combinazione, Omarchy ti offrirà di installarlo (si trova anche in _Installa > Servizio_ nel menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) è il visualizzatore di immagini e lettore multimediale incredibilmente semplice di Omarchy: una finestra per foto, video e musica. Apri una foto e i tasti freccia scorrono il resto della sua cartella, `N` e `P` lo fanno per qualsiasi cosa e `Ctrl + M` mostra l'intera cartella come una griglia. Mostra anche foto HEIC, AVIF e JPEG XL, e riprende dal punto in cui eri rimasto in qualsiasi contenuto lungo.

Premi `F` per lo schermo intero, `E` per modificare un'immagine in Omasnap o tagliare un video in Omacut, `Ctrl + P` per stampare un'immagine e `Delete` per spostare un file nel Cestino (`Ctrl + Z` lo riporta indietro). Premi `?` al suo interno per vedere tutte le scorciatoie.

Avvii Omaview come _Visualizzatore multimediale_ tramite il launcher delle applicazioni (`Super + Space`), oppure fai semplicemente doppio clic su un'immagine, un video o una canzone nel file manager.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) è il trimmer video incredibilmente semplice di Omarchy. Quando tutto ciò che ti serve è tagliare l'inizio e la fine di una clip, è meglio che avviare un editor video completo.

Avvii Omacut tramite il launcher delle applicazioni (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) è il registratore webcam incredibilmente semplice di Omarchy. Scegli una volta la videocamera e il microfono, poi premi `Space` per registrare e di nuovo per mettere in pausa e riprendere la stessa ripresa. Registra sempre alla risoluzione più alta della tua videocamera, con un indicatore del microfono in tempo reale per controllare i livelli prima di iniziare.

Interrompi la ripresa e si apre subito in un editor integrato. Fai doppio clic su una clip per dividerla, trascina le maniglie per tagliare ogni pezzo e rimuovi le parti che non vuoi. Poi salvala come MP4. La registrazione originale viene conservata finché non la elimini, quindi puoi sempre tornare indietro e tagliarla in modo diverso.

Avvii Monologue tramite il launcher delle applicazioni (`Super + Space`).
