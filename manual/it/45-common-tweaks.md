# Modifiche comuni

Queste sono le piccole modifiche che le persone apportano più spesso all'aspetto di Omarchy. Per sapere dove si trovano i file di configurazione e come funzionano, vedi [file di configurazione](44-dotfiles.md).

Occasionalmente un aggiornamento di sistema deve ripristinare un file di configurazione alla sua condizione originale. Se succede, le tue modifiche non vanno perse, ma vengono messe in un file `.bak.<timestamp>` accanto all'originale.

Se combini un casino, puoi ripristinare un singolo file di configurazione tramite _Update > Config_ nel menu di Omarchy (`Super + Space`). Se combini _davvero_ un casino totale, vedi [ripristino dei valori predefiniti](44-dotfiles.md#resetting-to-the-defaults).

### Mostra sempre tutte le icone del vassoio di sistema

Per impostazione predefinita, le icone del vassoio di sistema, come Dropbox, 1Password o Steam, sono nascoste dietro la freccia di espansione del vassoio nella barra superiore, che le rivela quando ci passi sopra con il mouse. Se vuoi tenerle sempre visibili, fai clic con il pulsante destro del mouse sulla freccia di espansione per aprire il gestore delle icone del vassoio, quindi fissa le icone che vuoi mantenere visibili. Puoi anche nascondere quelle che non vuoi mai vedere.

### Angoli delle finestre arrotondati

Il design predefinito di Omarchy prevede angoli squadrati, ma se vuoi ammorbidirlo un po', scegli _Appearance > Windows > Corners > Rounded_ nel menu di Omarchy, oppure esegui `omarchy hyprland corners rounded`. _Theme_ torna a qualsiasi cosa usi il tema.

Per scegliere un raggio personalizzato, resta su _Theme_ (`omarchy hyprland corners theme`), perché Rounded e Sharp vengono caricati dopo la tua configurazione e la sovrascrivono. Poi decommenta rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Rimuovi gli spazi tra le finestre

Sugli schermi dei laptop, alcune persone preferiscono non sprecare neanche un pixel per gli spazi tra le finestre (o persino per una barra superiore, che puoi attivare e disattivare con `Super + Shift + Space`). Disattiva tutti gli spazi e i bordi con _Appearance > Windows > Gaps Off_ nel menu di Omarchy, oppure con `Super + Shift + Backspace`. Restano disattivati finché non li riattivi.

### Rendere le cose più facili da vedere

Omarchy ha una manciata di impostazioni per quando lo schermo è difficile da leggere o troppo affollato:

- **Ingrandisci tutto lo schermo.** `Super + Ctrl + Z` ingrandisce il punto in cui si trova il puntatore, e la vista segue il puntatore mentre lo muovi. Premilo di nuovo per ingrandire ancora, e `Super + Ctrl + Alt + Z` per tornare completamente indietro.
- **Testo più grande ovunque.** Il pannello del display nella barra superiore ha un'impostazione per la dimensione del testo che ridimensiona il testo nei menu e nei pannelli di Omarchy, nelle app e nei terminali, senza ingrandire tutto il resto. `omarchy display text size 16` lo fa da un terminale, e `omarchy display text size reset` ripristina il valore originale.
- **Tutto più grande.** `Super + /` aumenta passo dopo passo la scala del display e `Super + Alt + /` la diminuisce. Vedi [monitor](34-monitors.md).
- **Nessun movimento.** _Appearance > Animations Off_ nel menu di Omarchy disattiva animazioni, sfocatura e ombre.
- **Finestre opache.** _Appearance > Windows > Opacity > Opaque_ impedisce che si veda qualsiasi cosa attraverso ciò che stai leggendo.
- **Dettatura invece di digitare.** Tieni premuto `Right Alt` e parla. Vedi [dettatura](15-text-extraction-dictation.md).

Omarchy non include un lettore di schermo, una tastiera su schermo o i tasti permanenti.
