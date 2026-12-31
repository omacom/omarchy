# Temi

Un tema imposta in una volta sola i colori e lo sfondo dell'intero sistema. Omarchy include trenta bellissimi temi. Puoi sceglierli tramite _Aspetto > Tema > Scegli_ nel menu di Omarchy (`Super + Space`) oppure passare direttamente al selettore dei temi usando `Super + Ctrl + T`.

Ogni tema personalizza lo stile del desktop, del terminale, di Neovim, del Monitor attività (btop), del browser (Chrome, Chromium, Edge o Brave) e dell'intera shell di Omarchy: barra superiore, menu, notifiche, popup di volume e luminosità e schermata di blocco. Per Obsidian, devi selezionare manualmente il tema Omarchy tramite _Aspetto > Temi_ all'interno dell'app.

I temi hanno un set di immagini di sfondo tra cui puoi scegliere usando `Super + Ctrl + W`. Vedi [sfondi](40-backgrounds.md) per aggiungere le tue.

_Vintage Machines_ è una scheda a sé stante verso la fine. Premi `Enter` per aprirla e scegli tra _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ e _Omac OS X_, che trasformano l'intero desktop in un altro computer, con le loro icone, puntatori, barre del titolo, barra, salvaschermo e schermata di blocco. `Escape` torna indietro.

L'ultima scheda, _Altri temi_, apre i temi realizzati dalla community su [themes.omarchy.org](https://themes.omarchy.org). Digita per cercare e premi `Enter` per installare quello che hai scelto e passare a esso. _Aspetto > Tema > Aggiorna_ scarica le loro versioni più recenti. Puoi anche [creare un tuo tema](43-making-your-own-theme.md).

### Cursori del mouse

Apri _Aspetto > Cursori > Scegli_ per visualizzare l'anteprima dei set nei tuoi colori attuali. **Kite**, quello predefinito, ha un puntatore piegato e un anello che ruota. **Arcade** abbina bordi a gradini e una clessidra pixelata alle icone Arcade. **Monolith** è quello sobrio: un cuneo senza coda, bordi dritti e angoli netti ovunque, e un anello di blocchi per l'attesa. Tutti e tre seguono i tuoi colori quando cambi tema. Scegli **Adwaita** per tornare al cursore standard.

I temi per cursori che installi da solo, da un pacchetto o in `~/.local/share/icons`, compaiono nello stesso selettore con la loro anteprima. Mantengono i loro colori.

Puoi anche eseguire `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Installa un set da un repository Git tramite _Aspetto > Cursori > Installa_ o con `omarchy cursors install <git-url>`. Per rimuoverne uno, usa _Aspetto > Cursori > Rimuovi_ o `omarchy cursors remove <name>`. Rimuovendo il set attivo torna Kite.

Il puntatore del desktop cambia immediatamente. Se una finestra mostra ancora il puntatore precedente, chiudi e riapri l'app dal launcher. Le app Qt, Electron, XWayland e Flatpak possono mantenere il cursore che hanno caricato all'avvio. Un terminale che avevi già aperto può trasmettere la scelta precedente ai suoi processi figli.

### Icone delle app

Le icone nel launcher delle app e nel dock sono disegnate nei colori del tuo tema, quindi cambiano insieme a esso. Provengono da un set di icone, che scegli separatamente dal tema tramite _Aspetto > Icone > Scegli_, dalle anteprime di ciascun set, nello stesso modo in cui scegli un tema:

- _Papercraft_ è quello predefinito: tutto ciò che è installato, disegnato in un unico stile. Le app riconoscibili dal loro logo, come Chrome, HEY o YouTube, ne mantengono la forma e assumono i colori del tema.
- _Arcade_ disegna le stesse app in pixel art a 8 bit, come avrebbe fatto una vecchia console per videogiochi.
- _Original_ mostra ogni app con l'icona che le ha dato il suo creatore.

#### Installare e creare set di icone

Puoi installare un set di icone realizzato da qualcun altro con _Aspetto > Icone > Installa_ (o `omarchy icons install <git url>`), e rimuoverlo di nuovo tramite _Aspetto > Icone > Rimuovi_. _Aspetto > Icone > Aggiorna_ scarica la versione più recente dei set che hai installato.

Per crearne uno tuo, metti le tue icone in `~/.config/omarchy/icons/<name>/`, un file per app, con il nome ricavato dalla riga `Icon=` del file `.desktop` dell'app (la sua voce nel launcher):

- Un file che termina in `.svg` viene mostrato così com'è.
- Un file che termina in `.svg.tpl` viene disegnato nei colori del tema: scrivi `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` nel punto in cui va un colore.
- Aggiungi un `preview.png` per mostrare il tuo set nel selettore. Senza, Omarchy genera un'anteprima dalle tue icone.

Il set predefinito in `/usr/share/omarchy/icons/papercraft/` è un buon punto di partenza. Per cambiare una singola icona del set predefinito, metti la tua versione in `~/.config/omarchy/icons/papercraft/`.

### Avvio e accesso

La schermata che chiede la password del disco all'avvio del computer e la schermata di accesso seguono anch'esse il tema. Ogni volta che cambi tema, assumono il suo sfondo, testo, colore di accento e colori rossi, e la sua immagine al posto del logo di Omarchy, se ne ha una, quindi non c'è un design di sblocco separato da scegliere. Un tema può avere anche un'immagine per la schermata di spegnimento. Sui Mac con Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy, qualunque sia il tema.

![La schermata della password del disco in tre temi, ciascuno con il logo di Omarchy e il campo password nei colori di quel tema](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
