# Avvisi

Le notifiche compaiono nell'angolo in alto a destra del display attivo. Puoi anche accedere rapidamente a data e ora, stato della batteria e meteo attuale usando gli avvisi da scorciatoia.

## Notifiche

Le notifiche della stessa app o dello stesso sito si impilano in un mazzo, così un canale Slack chiacchierone non spinge fuori dallo schermo l'avviso del fallimento di una build. Passa il mouse sopra un mazzo per aprirlo a ventaglio; mentre stai leggendo, niente di nuovo scivola sotto il puntatore. Fai clic su una scheda per andare da dove proviene, fai clic con il pulsante destro, con il pulsante centrale o premi ✕ per chiuderla.

Le schede offrono ciò che contengono: _Copy code_ per i codici di verifica (tenuti fuori dalla [cronologia unificata degli appunti](08-unified-clipboard-history.md) e cancellati dopo un minuto), oltre a tutti i pulsanti forniti dall'app. I link nel testo di una notifica si aprono quando vengono cliccati.

`Super + ,` chiude la notifica più recente, oppure apre ciò a cui rimanda quando lo consente, `Super + Alt + ,` chiude solo l'ultima, `Super + Shift + ,` le chiude tutte e `Super + Shift + Alt + ,` apre la cronologia. Per usarle senza mouse, premi `Super + Ctrl + ,`. La notifica più recente viene selezionata e i suoi pulsanti vengono numerati: premi un numero per usarne uno, `Enter` per fare clic sulla notifica, `↑` e `↓` per spostarti tra le notifiche, `Delete` per chiuderne una ed `Esc` per restituire il controllo alla tastiera. Si disattiva anche da sola dopo qualche secondo di inattività.

Silenziare le notifiche le trattiene, a eccezione delle conferme di Omarchy, degli avvisi di emergenza e dei codici di verifica, che hai richiesto un momento fa. Rimetti sullo schermo le ultime, trattenute o no, con `Super + Shift + Alt + ,`. La cronologia viene conservata per un giorno.

## Avvisi da scorciatoia

### Data e ora

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Meteo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

La posizione viene rilevata dal tuo indirizzo IP, che di solito è abbastanza preciso, ma non sempre. Puoi fissarla con `omarchy weather location --set Malibu`, oppure essere preciso aggiungendo le coordinate: `omarchy weather location --set Malibu 34.0259,-118.7798`. Esegui `omarchy weather location` da solo per vedere dove ritiene che tu sia, e `--clear` per tornare al rilevamento automatico.

Le unità seguono il paese del luogo fissato quando ne è salvato uno, e scegliere un suggerimento di ricerca ne salva il paese per te. Dalla CLI, passa un codice di due lettere: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mantiene Melbourne in °C in una sessione `en_US` anche quando wttr.in non è disponibile. Senza un paese salvato, le unità seguono il paese riportato da wttr.in e poi le impostazioni regionali della sessione.

### Batteria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
