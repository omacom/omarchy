# App web

Un'app web è un sito web in una sua finestra senza cornice, con una sua voce nel menu di Omarchy e nella griglia delle app e, se vuoi, una sua scorciatoia. Sembra un'app, ma sotto c'è il tuo browser. Omarchy ne include una serie, e puoi aggiungere qualsiasi sito.

## Aggiungere le tue

Aggiungi un'app web usando _Install > Web App_ nel menu di Omarchy (`Super + Space`). Ti chiederà il nome dell'app, l'URL dell'app e l'URL dell'icona, se non riesce a recuperare l'icona dal sito stesso. Puoi trovare ottime icone PNG per molte app web popolari su [Dashboard Icons](https://dashboardicons.com).

Sarà poi accessibile tramite il menu di Omarchy (`Super + Space`). Per assegnarle una scorciatoia, o modificarne una esistente, vai su _Setup > Keyboard > Keybindings_.

Se desideri rimuovere un'app web, vai semplicemente su _Remove > Web App_ nel menu di Omarchy.

Due cose da sapere:

- È meglio accedere a tutti i tuoi account usando un normale browser prima di usare le app web. La finestra senza cornice non funziona bene con 1Password, quindi è più facile aver già effettuato l'accesso.
- Quando sei in un'app web, puoi copiare l'URL corrente negli appunti usando `Alt + Shift + L`.

## Le app web preinstallate

| App web | Scorciatoia | Che cos'è |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` per una nuova email) | Un servizio di email che è un'ottima alternativa per chi è stanco di Gmail, Outlook o Apple Mail. È realizzato da [37signals](https://37signals.com/), da cui ha origine Omarchy |
| HEY Calendar | `Super + Shift + C` | Il calendario incluso con HEY |
| [Basecamp](https://basecamp.com/) | Menu di Omarchy | Un servizio di gestione dei progetti che aiuta i piccoli team a muoversi più velocemente, con tutto in un unico posto invece di un miscuglio di Trello, Slack, Asana, Notion o chissà cos'altro. Anch'esso realizzato da 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Il chatbot AI più popolare al mondo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Il chatbot di xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Uno dei servizi di messaggistica più popolari al mondo. Si apre con l'estensione WhatsApp Slim di Omarchy, che lo fa seguire il tuo tema e comprime l'elenco delle chat quando la finestra è stretta |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu di Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` per un nuovo post) | Dove scoppiano le notizie |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La piattaforma video più popolare al mondo |
| [Netflix](https://www.netflix.com/) | Menu di Omarchy | Incluso nelle nuove installazioni |
| [Zoom](https://zoom.us/) | Menu di Omarchy | Il sistema di videochat più popolare usato negli Stati Uniti. Omarchy racchiude il client web di Zoom, e i link alle riunioni Zoom si aprono direttamente al suo interno. Le riunioni di 40 minuti possono essere tenute senza un account a pagamento |
| [Discord](https://discord.com/) | Menu di Omarchy | Dove si ritrovano la maggior parte delle community di gaming e open source, inclusa [quella di Omarchy](https://discord.gg/tXFUdasqhY) |

Anche [Spotify](22-commercial-apps-services.md#spotify) è un'app web, su `Super + Shift + M`. L'edizione per la Cina sostituisce i servizi che non funzionano nella Cina continentale con equivalenti locali; vedi [avvio delle app](10-hotkeys.md#launching-apps).

## App Microsoft

Seleziona _Install > Service > Microsoft_ per aggiungere Outlook, Word, Excel, PowerPoint, Teams e OneDrive come app web. Ogni app ha il suo lanciatore e si apre direttamente, usando gli URL commerciali di Microsoft 365 e il tuo profilo browser esistente. Si aprono nelle stesse finestre senza cornice delle altre app web di Omarchy; non installano il client separato Teams for Linux.

Rimuovi il pacchetto con _Remove > Services > Microsoft_, oppure rimuovi le singole app con _Remove > Web App_. Puoi anche installare solo le app che vuoi tramite _Install > Web App_.

### Altri cloud Microsoft e profili di lavoro

Per un cloud governativo o sovrano, modifica l'URL sulla riga `Exec=` nel lanciatore pertinente in `~/.local/share/applications/`, ad esempio `Microsoft Teams.desktop`, usando l'URL fornito dalla tua organizzazione. Scrivi qualsiasi `%` letterale in quella riga come `%%`. Le modifiche si applicano al prossimo avvio. Eseguire di nuovo il programma di installazione del pacchetto sostituisce i suoi lanciatori con gli URL predefiniti.

Per mantenere separati gli accessi di lavoro, aggiungi una directory dei dati del browser alla riga `Exec=` di ciascun lanciatore:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Sostituisci la directory di esempio con un percorso assoluto a tua scelta e usa lo stesso percorso per tutti e sei i lanciatori per condividere tra loro gli accessi di lavoro. Le app web usano il browser supportato selezionato da Omarchy, ripiegando su Chrome, poi su Chromium, quando il browser predefinito non è supportato.
