# Modifiche più comuni

Queste sono le piccole modifiche che le persone fanno più spesso a Omarchy. Per sapere dove si trovano i file di configurazione e come funzionano, vedi [file di configurazione](44-dotfiles.md).

Occasionalmente un aggiornamento di sistema deve ripristinare un file di configurazione alla sua condizione originale. Se succede, le tue modifiche non vanno perse, ma vengono messe in un file `.bak.<timestamp>` accanto all'originale.

Se combini qualche guaio, puoi ripristinare un singolo file di configurazione tramite _Aggiorna > Configurazione_ nel menu Omarchy (`Super + Space`). Se combini _davvero_ un disastro totale, vedi [reimpostazione ai valori predefiniti](44-dotfiles.md#resetting-to-the-defaults).

### Mostra sempre tutte le icone dell'area di notifica

Per impostazione predefinita, le icone dell'area di notifica, come Dropbox, 1Password o Steam, sono nascoste dietro la freccia di espansione dell'area di notifica nella barra superiore, che le mostra quando ci passi sopra. Se vuoi che siano sempre visibili, fai clic con il pulsante destro sulla freccia di espansione per aprire il gestore delle icone dell'area di notifica, poi fissa le icone che vuoi tenere visibili. Puoi anche nascondere quelle che non vuoi mai vedere.

### Angoli delle finestre arrotondati

Il design predefinito di Omarchy prevede angoli squadrati, ma se vuoi ammorbidirlo un po', scegli _Aspetto > Finestre > Angoli > Arrotondati_ nel menu Omarchy, oppure esegui `omarchy hyprland corners rounded`. _Tema_ torna a qualsiasi cosa usi il tema.

Per scegliere un raggio personalizzato, resta su _Tema_ (`omarchy hyprland corners theme`), perché Arrotondati e Squadrati vengono caricati dopo la tua configurazione e la sovrascrivono. Poi togli il commento a rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Rimuovi gli spazi tra le finestre

Sugli schermi dei portatili, alcune persone preferiscono non sprecare nemmeno un pixel per gli spazi tra le finestre (o persino per una barra superiore, che puoi disattivare con `Super + Shift + Space`). Disattiva tutti gli spazi e i bordi con _Aspetto > Finestre > Spazi disattivati_ nel menu Omarchy, oppure con `Super + Shift + Backspace`. Restano disattivati finché non li riattivi.

### Rendere le cose più facili da vedere

Omarchy ha una manciata di impostazioni per quando lo schermo è difficile da leggere o troppo affollato:

- **Ingrandisci l'intero schermo.** `Super + Ctrl + Z` ingrandisce il punto in cui si trova il puntatore, e la vista segue il puntatore mentre lo muovi. Premilo di nuovo per ingrandire ancora, e `Super + Ctrl + Alt + Z` per tornare completamente indietro.
- **Testo più grande ovunque.** Il pannello dello schermo nella barra superiore ha un'impostazione per la dimensione del testo che ridimensiona il testo nei menu e nei pannelli di Omarchy, nelle app e nei terminali, senza ingrandire tutto il resto. `omarchy display text size 16` lo fa da un terminale, e `omarchy display text size reset` torna indietro.
- **Tutto più grande.** `Super + /` aumenta il ridimensionamento dello schermo e `Super + Alt + /` lo riduce. Vedi [monitor](34-monitors.md).
- **Niente movimento.** _Aspetto > Animazioni disattivate_ nel menu Omarchy disattiva animazioni, sfocatura e ombre.
- **Finestre opache.** _Aspetto > Finestre > Opacità > Opaco_ impedisce che si veda qualsiasi cosa attraverso ciò che stai leggendo.
- **Dettatura invece di digitare.** Tieni premuto `Right Alt` e parla. Vedi [dettatura](15-text-extraction-dictation.md).

Omarchy non include un lettore di schermo, una tastiera su schermo né i tasti permanenti.

### Lingua e regione

Omarchy parla 50 lingue, lo stesso insieme di omarchy.org, e l'inglese è la lingua predefinita. Per cambiarla, apri il menu Omarchy e vai su _Impostazioni > Regione > Lingua_, oppure esegui `omarchy language <code>` in un terminale (`omarchy language list` mostra i codici). Il menu, il desktop e le notifiche di Omarchy cambiano lingua immediatamente, e anche ogni app che apri dopo fa lo stesso. Le app che erano già aperte cambiano quando le riavvii.

![Il menu Omarchy che passa tra inglese, catalano, greco, polacco e singalese](images/language-menu.webp)

Per mantenere la lingua ma scrivere date, orari, numeri, denaro, unità e formati carta nel modo di un'altra regione (inglese con date europee e orologio a 24 ore, per esempio), scegli una regione sotto _Impostazioni > Regione > Formati_, dove ogni scelta mostra un esempio, oppure esegui `omarchy region formats <code>` (`omarchy region formats list` mostra i codici). _Come la lingua_ torna ai formati propri della lingua. Come un cambio di lingua, raggiunge le app che apri dopo.

Omarchy è disponibile in due edizioni. L'edizione Cina ha i mirror cinesi di Omarchy (i server da cui gli aggiornamenti scaricano), e app che funzionano nella Cina continentale al posto di quelle bloccate, con le loro scorciatoie da tastiera. L'edizione globale è tutto il resto. Il programma di installazione sceglie l'edizione Cina da un fuso orario della Cina continentale.

Per cambiarla, scegli _Cina_ o _Globale_ sotto _Impostazioni > Regione > Edizione_, oppure esegui `omarchy region set cn` o `omarchy region set global`. Aggiunge le app e le scorciatoie da tastiera dell'edizione e aggiorna subito il sistema dai suoi mirror; gli strumenti per sviluppatori come npm, pip e Go seguono dopo il prossimo riavvio.
