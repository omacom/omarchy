# App web

Un'app web è un sito web in una propria finestra senza cornice, con una propria voce nel menu Omarchy e nella griglia delle app e, se vuoi, un proprio tasto di scelta rapida. Sembra un'app, ma sotto c'è il tuo browser. Omarchy ne include una serie, e puoi aggiungere qualsiasi sito.

## Aggiungere le tue

Aggiungi un'app web usando _Installa > App web_ nel menu Omarchy (`Super + Space`). Ti chiederà il nome dell'app, l'URL dell'app e l'URL dell'icona, se non riesce a recuperare l'icona dal sito stesso. Puoi trovare ottime icone PNG per molte app web popolari su [Dashboard Icons](https://dashboardicons.com).

Sarà poi accessibile tramite il menu Omarchy (`Super + Space`). Per assegnarle un tasto di scelta rapida, o modificarne uno esistente, vai in _Configurazione > Tastiera > Associazioni tasti_.

Se vuoi rimuovere un'app web, vai semplicemente in _Rimuovi > App web_ nel menu Omarchy.

Due cose da sapere:

- È meglio accedere a tutti i tuoi account usando un normale browser prima di usare le app web. La finestra senza cornice non funziona bene con 1Password, quindi è più facile aver già effettuato l'accesso.
- Quando sei in un'app web, puoi copiare l'URL corrente negli appunti usando `Alt + Shift + L`.

## Le app web preinstallate

| App web | Tasto di scelta rapida | Cos'è |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` per una nuova email) | Un servizio email che è un'ottima alternativa per chi è stanco di Gmail, Outlook o Apple Mail. È realizzato da [37signals](https://37signals.com/), dove Omarchy ha avuto origine |
| HEY Calendar | `Super + Shift + C` | Il calendario incluso con HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Un servizio di gestione dei progetti che aiuta i piccoli team a muoversi più velocemente, con tutto in un unico posto invece di un miscuglio di Trello, Slack, Asana, Notion o chissà cos'altro. Anch'esso realizzato da 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Il chatbot IA più popolare al mondo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Il chatbot di xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Uno dei servizi di messaggistica più popolari al mondo. Si apre con l'estensione WhatsApp Slim di Omarchy, che lo fa adattare al tuo tema e comprime l'elenco delle chat quando la finestra è stretta |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` per un nuovo post) | Dove le notizie arrivano per prime |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La piattaforma video più popolare al mondo |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Inclusa nelle nuove installazioni |
| [Zoom](https://zoom.us/) | Menu Omarchy | Il sistema di videochat più popolare usato negli Stati Uniti. Omarchy integra il client web di Zoom, e i link alle riunioni Zoom si aprono direttamente al suo interno. È possibile tenere riunioni di 40 minuti senza un account a pagamento |
| [Discord](https://discord.com/) | Menu Omarchy | Dove si ritrovano la maggior parte delle comunità di gaming e open source, inclusa [quella di Omarchy](https://discord.gg/tXFUdasqhY) |

Anche [Spotify](22-commercial-apps-services.md#spotify) è un'app web, su `Super + Shift + M`. L'edizione per la Cina sostituisce i servizi che non funzionano nella Cina continentale con quelli locali; vedi [avviare le app](10-hotkeys.md#launching-apps).

## App Google

Le nuove installazioni includono un launcher _Google Services_ nel menu Omarchy. Aprilo e verrà sostituito dalle app web qui sotto.

Seleziona _Installa > Servizio > Google_ per aggiungere Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets e Slides come app web. Rimuovi il pacchetto con _Rimuovi > Servizio > Google_, oppure rimuovi le singole app con _Rimuovi > App web_. _Rimuovi > Preinstallate_ lascia il pacchetto al suo posto.

Due di esse hanno tasti di scelta rapida, che aprono il sito indipendentemente dal fatto che tu abbia installato il pacchetto o meno: `Super + Shift + Ctrl + G` per Messages e `Super + Shift + P` per Photos.

## App Microsoft

Seleziona _Installa > Servizio > Microsoft_ per aggiungere Outlook, Word, Excel, PowerPoint, Teams e OneDrive come app web. Ogni app ha il proprio launcher e si apre direttamente, usando gli URL commerciali di Microsoft 365 e il tuo profilo browser esistente. Si aprono nelle stesse finestre senza cornice delle altre app web di Omarchy; non installano il client separato Teams for Linux.

Rimuovi il pacchetto con _Rimuovi > Servizio > Microsoft_, oppure rimuovi le singole app con _Rimuovi > App web_. Puoi anche installare solo le app che vuoi tramite _Installa > App web_.

### Altri cloud Microsoft e profili di lavoro

Per un cloud governativo o sovrano, modifica l'URL sulla riga `Exec=` nel launcher pertinente in `~/.local/share/applications/`, come `Microsoft Teams.desktop`, usando l'URL fornito dalla tua organizzazione. Scrivi ogni `%` letterale in quella riga come `%%`. Le modifiche si applicano al prossimo avvio. Eseguire di nuovo il programma di installazione del pacchetto sostituisce i suoi launcher con gli URL predefiniti.

Per mantenere separati gli accessi di lavoro, aggiungi una directory di dati del browser alla riga `Exec=` di ciascun launcher:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Sostituisci la directory di esempio con un percorso assoluto a tua scelta e usa lo stesso percorso per tutti e sei i launcher per condividere gli accessi di lavoro tra di essi. Le app web usano il browser supportato selezionato da Omarchy, ripiegando su Chrome, poi Chromium, quando il browser predefinito non è supportato.
