# Modifiche comuni

Queste sono le piccole modifiche che le persone apportano più spesso all'aspetto di Omarchy. Per sapere dove si trovano i file di configurazione e come funzionano, vedi [file di configurazione](44-dotfiles.md).

Occasionalmente un aggiornamento di sistema deve ripristinare un file di configurazione al suo stato originale. Se succede, le tue modifiche non vanno perse, ma vengono messe in un file `.bak.<timestamp>` accanto all'originale.

Se combini un pasticcio, puoi ripristinare un singolo file di configurazione tramite _Update > Config_ nel menu di Omarchy (`Super + Space`). Se combini _davvero_ un disastro totale, vedi [ripristino delle impostazioni predefinite](44-dotfiles.md#resetting-to-the-defaults).

### Mostra sempre tutte le icone dell'area di notifica

Per impostazione predefinita, le icone dell'area di notifica, come Dropbox, 1Password o Steam, sono nascoste dietro la freccia di espansione nella barra superiore, che le mostra quando ci passi sopra con il puntatore. Se preferisci tenerle sempre visibili, fai clic con il pulsante destro del mouse sulla freccia di espansione per aprire il gestore delle icone dell'area di notifica, quindi fissa le icone che vuoi mantenere visibili. Puoi anche nascondere quelle che non vuoi mai vedere.

### Angoli delle finestre arrotondati

Il design predefinito di Omarchy prevede angoli squadrati, ma se ti piace ammorbidirlo un po', scegli _Appearance > Windows > Window Corners > Rounded Corners_ nel menu di Omarchy, oppure esegui `omarchy hyprland corners rounded`. _Theme Corners_ ripristina ciò che usa il tema.

Per scegliere un raggio personalizzato, resta su _Theme Corners_ (`omarchy hyprland corners theme`), poiché Rounded e Sharp vengono caricati dopo la tua configurazione e la sovrascrivono. Quindi togli il commento a rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Rimuovi gli spazi tra le finestre

Sugli schermi dei laptop, alcune persone preferiscono non sprecare nemmeno un pixel con gli spazi tra le finestre (o persino con una barra superiore, che puoi disattivare con `Super + Shift + Space`). Disattiva tutti gli spazi e i bordi con _Appearance > Windows > Window Gaps Off_ nel menu di Omarchy, oppure con `Super + Shift + Backspace`. Restano disattivati finché non li riattivi.

### Rendere le cose più facili da vedere

Omarchy offre una manciata di impostazioni per quando lo schermo è difficile da leggere o troppo affollato:

- **Ingrandisci tutto lo schermo.** `Super + Ctrl + Z` ingrandisce il punto in cui si trova il puntatore e la visuale segue il puntatore mentre lo muovi. Premilo di nuovo per ingrandire ancora, e `Super + Ctrl + Alt + Z` per tornare completamente indietro.
- **Testo più grande ovunque.** Il pannello del display nella barra superiore ha un'impostazione per la dimensione del testo che ridimensiona il testo nei menu e nei pannelli di Omarchy, nelle app e nei terminali, senza ingrandire tutto il resto. `omarchy display text size 16` lo fa da un terminale, e `omarchy display text size reset` ripristina l'impostazione originale.
- **Ingrandisci tutto.** `Super + /` aumenta gradualmente la scala del display e `Super + Alt + /` la diminuisce. Vedi [monitor](34-monitors.md).
- **Niente movimento.** _Appearance > Animations Off_ nel menu di Omarchy disattiva animazioni, sfocatura e ombre.
- **Finestre opache.** _Appearance > Windows > Window Opacity > Opaque Windows_ impedisce che si veda qualsiasi cosa attraverso ciò che stai leggendo.
- **Dettatura invece di digitazione.** Tieni premuto `Right Alt` e parla. Vedi [dettatura](15-text-extraction-dictation.md).

Omarchy non include uno screen reader, una tastiera su schermo né i tasti permanenti.
