# Avvisi

Le notifiche compaiono nell'angolo in alto a destra dello schermo attivo. Con gli avvisi da scorciatoia puoi anche consultare rapidamente data e ora, stato della batteria e meteo attuale.

## Notifiche

Le notifiche della stessa app o dello stesso sito si impilano in un mazzo, così un canale Slack chiacchierone non spinge fuori dallo schermo l'errore della tua build. Passa il mouse sopra un mazzo per aprirlo a ventaglio; mentre stai leggendo, niente di nuovo scivola sotto il puntatore. Fai clic su una scheda per saltare da dove arriva, fai clic destro, clic centrale o premi ✕ per chiuderla.

Le schede offrono ciò che contengono: _Copia codice_ per i codici di verifica (tenuti fuori dalla [cronologia degli appunti](08-unified-clipboard-history.md) e cancellati dopo un minuto), più tutti i pulsanti forniti dall'app. I link nel testo di una notifica si aprono con un clic.

`Super + ,` chiude la notifica più recente, o apre ciò a cui punta quando offre questa possibilità, `Super + Alt + ,` chiude solo l'ultima, `Super + Shift + ,` le chiude tutte e `Super + Shift + Alt + ,` apre la cronologia. Per usarle senza mouse, premi `Super + Ctrl + ,`. La notifica più recente viene selezionata e i suoi pulsanti vengono numerati: premi un numero per usarne uno, `Enter` per fare clic sulla notifica, `↑` e `↓` per spostarti tra le notifiche, `Delete` per chiuderne una ed `Esc` per restituire il controllo alla tastiera. Si disattiva anche da sola dopo qualche secondo di inattività.

Silenziare le notifiche le trattiene, tranne le conferme di Omarchy, gli avvisi di emergenza e i codici di verifica, che hai richiesto un attimo fa. Le notifiche vengono trattenute allo stesso modo mentre una finestra è a schermo intero su quello schermo, così un gioco o un video non viene interrotto. Riporta le ultime sullo schermo, trattenute o no, con `Super + Shift + Alt + ,`. La cronologia viene conservata per un giorno.

## Avvisi da scorciatoia

### Data e ora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Meteo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

La posizione viene rilevata dal tuo indirizzo IP, che di solito è abbastanza preciso, ma non sempre. Puoi fissarla con `omarchy weather location --set Malibu`, o essere preciso aggiungendo le coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Esegui `omarchy weather location` da solo per vedere dove pensa che tu sia, e `--clear` per tornare al rilevamento automatico.

Le unità di misura seguono il paese del luogo fissato quando ne è salvato uno, e scegliere un suggerimento di ricerca ne salva il paese per te. Dalla CLI, passa un codice di due lettere: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantiene Melbourne in °C in una sessione `en_US` anche quando wttr.in non è disponibile. Senza un paese salvato, le unità di misura seguono il paese riportato da wttr.in, poi le impostazioni locali della sessione.

### Batteria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
