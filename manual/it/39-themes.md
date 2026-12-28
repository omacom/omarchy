# Temi

Un tema imposta in una volta sola i colori e lo sfondo dell'intero sistema. Omarchy include ventitré splendidi temi. Puoi scegliere tra di essi tramite _Aspetto > Tema > Scegli_ nel menu di Omarchy (`Super + Space`) oppure passare direttamente al selettore dei temi usando `Super + Ctrl + T`.

Ogni tema definisce lo stile del desktop, del terminale, di Neovim, del Monitor attività (btop), del tuo browser (Chrome, Chromium, Edge o Brave) e dell'intera shell di Omarchy: barra superiore, menu, notifiche, popup di volume e luminosità e schermata di blocco. Per Obsidian, devi selezionare manualmente il tema Omarchy tramite _Aspetto > Temi_ all'interno dell'app.

I temi dispongono di una serie di immagini di sfondo tra cui puoi scegliere usando `Super + Ctrl + W`. Vedi [sfondi](40-backgrounds.md) per aggiungere le tue.

Puoi trovare ancora più temi nella [pagina dei temi extra](https://omarchy.org/themes/) o persino [creare il tuo tema](43-making-your-own-theme.md).

### Cursori del mouse

Apri _Aspetto > Cursori > Scegli_ per vedere in anteprima i set con i tuoi colori attuali. **Kite**, quello predefinito, ha un puntatore piegato e un anello rotante. **Arcade** abbina bordi a gradini e una clessidra pixelata alle icone Arcade. **Monolith** è quello sobrio: un cuneo senza coda, bordi dritti e angoli netti ovunque, e un anello di blocchi per l'attesa. Tutti e tre seguono i tuoi colori quando cambi tema. Scegli **Adwaita** per tornare al cursore standard.

I temi per cursori che installi tu, da un pacchetto o in `~/.local/share/icons`, compaiono nello stesso selettore con la propria anteprima. Mantengono i propri colori.

Puoi anche eseguire `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Installa un set da un repository Git tramite _Aspetto > Cursori > Installa_ o con `omarchy cursors install <git-url>`. Per rimuoverne uno, usa _Aspetto > Cursori > Rimuovi_ o `omarchy cursors remove <name>`. Rimuovere il set attivo riporta Kite.

Il puntatore del desktop cambia immediatamente. Se una finestra mostra ancora il puntatore precedente, chiudi e riapri l'app dal launcher. Le app Qt, Electron, XWayland e Flatpak possono mantenere il cursore caricato all'avvio. Un terminale già aperto può trasmettere la scelta precedente ai suoi processi figli.

### Icone delle app

Le icone nel launcher delle app e nel dock sono disegnate con i colori del tuo tema, quindi cambiano insieme a esso. Provengono da un set di icone, che scegli separatamente dal tema tramite _Aspetto > Icone > Scegli_, dalle anteprime di ciascun set, nello stesso modo in cui scegli un tema:

- _Papercraft_ è quello predefinito: tutto ciò che è installato, disegnato in un unico stile. Le app riconoscibili dal loro logo, come Chrome, HEY o YouTube, ne mantengono la forma e assumono i colori del tema.
- _Arcade_ disegna le stesse app come pixel art a 8 bit, come farebbe una vecchia console di gioco.
- _Original_ mostra ogni app con l'icona che le ha dato il suo creatore.

#### Installare e creare set di icone

Puoi installare un set di icone creato da qualcun altro tramite _Aspetto > Icone > Installa_ (o `omarchy icons install <git url>`), e rimuoverlo di nuovo tramite _Aspetto > Icone > Rimuovi_. _Aspetto > Icone > Aggiorna_ scarica la versione più recente dei set che hai installato.

Per crearne uno tuo, inserisci le tue icone in `~/.config/omarchy/icons/<name>/`, un file per app, con il nome tratto dalla riga `Icon=` del file `.desktop` dell'app (la sua voce nel launcher):

- Un file che termina in `.svg` viene mostrato così com'è.
- Un file che termina in `.svg.tpl` viene disegnato con i colori del tema: scrivi `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` nel punto in cui va un colore.
- Aggiungi un `preview.png` per mostrare il tuo set nel selettore. Senza, Omarchy disegna un'anteprima a partire dalle tue icone.

Il set predefinito in `/usr/share/omarchy/icons/papercraft/` è un buon punto di partenza. Per cambiare una singola icona del set predefinito, inserisci la tua versione in `~/.config/omarchy/icons/papercraft/`.

### Avvio e accesso

Anche la schermata che chiede la password del disco all'avvio del computer e la schermata di accesso seguono il tema. Ogni volta che cambi tema, adottano il suo sfondo, i colori di testo, accento e rosso, e la sua immagine al posto del logo Omarchy, se ne ha una, così non c'è un design di sblocco separato da scegliere. Un tema può avere anche un'immagine per la schermata di spegnimento. Sui Mac con Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

![La schermata della password del disco in tre temi, ognuno con il logo Omarchy e il campo password nei colori di quel tema](images/themes-login.webp)

### I temi

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
