# Browser

Omarchy viene fornito con [Google Chrome](https://www.google.com/chrome/) come browser predefinito. `Super + Shift + Return` (oppure `Super + Shift + B`) lo apre, e `Super + Shift + Alt + B` apre una finestra privata. Ha un tema abbinato al resto del tuo sistema, ed è ciò in cui gira ogni [web app](19-web-apps.md).

![Google Chrome con il tema Omarchy che mostra omarchy.org](images/browsers-chrome.webp)

Chrome si apre direttamente in una finestra del browser: non c'è nessuna schermata di benvenuto né richiesta di accesso, le statistiche di utilizzo e i rapporti sugli arresti anomali non vengono inviati a Google e i messaggi sulla privacy degli annunci sono disattivati. Puoi comunque accedere al tuo account Google dal pulsante del profilo ogni volta che vuoi la sincronizzazione.

Se Chrome non fa per te, non sei costretto a tenertelo. In _Install > Browser_ nel menu di Omarchy trovi [Chromium](https://www.chromium.org/) (la semplice versione open source da cui è ricavato Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) e [Ladybird](https://ladybird.org/) (Edge solo su macchine x86). Scegline uno e Omarchy lo installa, lo configura con impostazioni predefinite sensate e vi applica il tuo tema attuale.

## Impostarne uno come predefinito

Installare un browser non lo promuove. Per cambiare, vai su _Setup > Defaults > Browser_ e scegline uno. Quello predefinito attuale è contrassegnato da un segno di spunta, e se scegli un browser che non hai ancora, viene prima installato.

Dal terminale è:

```bash
omarchy default browser firefox
```

Eseguilo senza argomenti e ti dice qual è quello predefinito attuale. Questo imposta il predefinito per l'intero sistema, quindi non sono solo le scorciatoie di Omarchy a seguirlo. Qualsiasi cosa apra un link, da un'app di chat a un comando da terminale, va al browser che hai scelto.

## Copy URL e Download Video

I browser della famiglia Chromium (Chromium stesso, Chrome, Edge, Brave e Brave Origin) includono tre estensioni di Omarchy: due che escono dal browser e arrivano al resto del tuo sistema, e una che mette in ordine WhatsApp.

**Copy URL** mette l'indirizzo della scheda attuale negli appunti con `Alt + Shift + L`. È più veloce che fare clic nella barra degli indirizzi e copiare, e poiché passa attraverso gli appunti di sistema invece che quelli del browser, ricevi una notifica di Omarchy che lo conferma e l'URL è subito disponibile nella [cronologia degli appunti](11-unified-clipboard-history.md) e in ogni altra app. C'è anche un pulsante sulla barra degli strumenti, se preferisci fare clic.

**Download Video** cattura il video in riproduzione sulla pagina che stai guardando con `Alt + Shift + D`. Passa l'URL a [yt-dlp](https://github.com/yt-dlp/yt-dlp), quindi funziona su molto più che YouTube, e il download finisce in `~/Videos`. L'avanzamento viene mostrato nella stessa visualizzazione su schermo usata da volume e luminosità, aggiornandosi sul posto invece di accumulare notifiche. Imposta `OMARCHY_YTDLP_DIR` se preferisci che i file vadano altrove. Consulta le [FAQ](51-faq.md) per scoprire dove mettere le variabili d'ambiente.

Entrambe le estensioni comunicano con Omarchy tramite un piccolo helper che viene installato per te insieme al browser. È quel componente che permette al video di una pagina web di finire nella tua directory home e a un URL di finire nella cronologia dei tuoi appunti, cosa che una normale estensione non può fare da sola.

**WhatsApp Slim** fa in modo che WhatsApp Web segua il tema del tuo sistema e comprime l'elenco delle chat quando la finestra è stretta.

Sono disponibili solo per la famiglia Chromium. Firefox e Zen non le ricevono.

## Firefox e Zen

Firefox e Zen sono una famiglia diversa, quindi ricevono un trattamento diverso: Omarchy li configura con impostazioni predefinite sensate e li passa alla modalità Wayland nativa (Wayland è il sistema di visualizzazione su cui gira Omarchy), che è quello che vuoi per il ridimensionamento frazionario e lo scorrimento fluido con il trackpad.

Non ricevono le estensioni Chromium di cui sopra e non sono tematizzati da Omarchy, quindi quelle parti dell'esperienza sta a te configurarle.

## Ladybird

Ladybird è un browser scritto da zero, con un motore proprio invece di quello di Chromium o di Firefox. È ancora in alpha, quindi aspettati siti che non funzionano ancora, e Omarchy lo installa così com'è: niente estensioni, niente tema, niente policy. Non ha nemmeno una finestra privata, quindi `Super + Shift + Alt + B` lo apre con un profilo temporaneo che viene eliminato quando lo chiudi. Le [web app](19-web-apps.md) continuano a girare in Chrome o Chromium.

## Rimuoverne uno di nuovo

Qualsiasi di questi browser, Chrome incluso, può essere rimosso di nuovo da _Remove > Browser_. I link andranno quindi a Chrome o Chromium se l'altro è ancora installato.
