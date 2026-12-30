# Notifiche e avvisi

Le notifiche provenienti dalle app e da Omarchy stesso compaiono nell'angolo in alto a destra dello schermo attivo, a meno che il tuo tema non le collochi altrove. Gli avvisi sono notifiche che richiedi con una scorciatoia: la data e l'ora, lo stato della batteria e il meteo attuale.

## Notifiche

Le notifiche provenienti dalla stessa app o dallo stesso sito si impilano in un mazzo, così un canale Slack chiacchierone non spinge fuori dallo schermo l'errore della tua build. Passa il mouse su un mazzo per aprirlo a ventaglio; niente di nuovo scorre sotto il puntatore mentre stai leggendo. Fai clic su una scheda per passare al punto da cui proviene. Fai clic con il tasto destro, fai clic con il pulsante centrale o premi il pulsante ✕ per chiuderla.

Le schede offrono ciò che contengono: _Copia codice_ per i codici di verifica (tenuti fuori dalla [cronologia degli appunti](11-unified-clipboard-history.md) e cancellati dopo un minuto), oltre a eventuali pulsanti forniti dall'app. I link nel testo di una notifica si aprono quando vengono cliccati.

### Scorciatoie per le notifiche

| Scorciatoia | Funzione |
| --- | --- |
| `Super + ,` | Chiudi la notifica più recente, oppure apri ciò verso cui punta quando offre questa possibilità |
| `Super + Alt + ,` | Chiudi solo l'ultima |
| `Super + Shift + ,` | Chiudile tutte |
| `Super + Shift + Alt + ,` | Apri la cronologia |
| `Super + Ctrl + ,` | Controlla le notifiche con la tastiera |
| `Super + Ctrl + Alt + ,` | Silenzia le notifiche, oppure smetti di silenziarle |

`Super + Ctrl + ,` ti consente di usare le notifiche senza il mouse. La notifica più recente viene selezionata e i suoi pulsanti vengono numerati: premi un numero per usarne uno, `Return` per fare clic sulla notifica, `↑` e `↓` per spostarti tra le notifiche, `Delete` per chiuderne una ed `Esc` per restituire il controllo alla tastiera. Si disattiva anche da solo dopo alcuni secondi di inattività.

### Silenziare le notifiche

`Super + Ctrl + Alt + ,` silenzia le notifiche (non disturbare). Mentre è attivo non compare nulla e l'indicatore della campanella barrata si trova nella barra superiore per ricordarti perché il desktop è diventato silenzioso. Si trova anche in _Trigger > Toggle_ nel menu di Omarchy, insieme agli altri [interruttori](16-toggles-idle-screensaver.md).

Tre tipi di messaggi passano comunque: le conferme di Omarchy per qualcosa che hai appena fatto ("Tema modificato", "Schermata salvata"), gli avvisi critici inviati dalla riga di comando e i codici di verifica. Le app di chat che contrassegnano tutto come critico per imporsi davanti a te non rientrano in questa categoria.

Le notifiche vengono trattenute allo stesso modo mentre una finestra è a schermo intero su quello schermo, così un gioco o un video non vengono interrotti.

Niente va perso, però. Riporta le ultime sullo schermo, trattenute o meno, con `Super + Shift + Alt + ,`. La cronologia viene conservata per un giorno.

## Avvisi da scorciatoia

### Data e ora

`Super + Ctrl + Alt + T`

![Un avviso che mostra il giorno, l'ora, la data e il numero della settimana](images/notice-datetime.webp)

### Meteo

`Super + Ctrl + Alt + W`

![Un avviso meteo con la temperatura attuale, il vento, l'umidità e le previsioni per tre giorni](images/notice-weather.webp)

La posizione viene rilevata dal tuo indirizzo IP, cosa di solito sufficientemente precisa, ma non sempre. Puoi fissarla con `omarchy weather location --set Malibu`, oppure essere preciso aggiungendo le coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Esegui `omarchy weather location` da solo per vedere dove ritiene che tu sia, e `--clear` per tornare al rilevamento automatico.

Le unità (°C o °F) seguono il paese del luogo fissato quando ne è salvato uno, e scegliere un suggerimento di ricerca salva il suo paese per te. Dal terminale, passa un codice paese di due lettere: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantiene Melbourne in °C anche quando la lingua del tuo sistema è l'inglese statunitense. Senza un paese salvato, le unità seguono il paese riportato dal servizio meteo, poi la lingua e i formati del tuo sistema.

### Batteria

`Super + Ctrl + Alt + B`

![Un avviso che mostra la percentuale della batteria, il tempo rimanente alla carica completa e il consumo energetico](images/notice-battery.webp)
