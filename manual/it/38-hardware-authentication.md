# Autenticazione hardware

Non devi digitare la password ogni volta. Omarchy può autenticarti con il sensore di impronte digitali del tuo laptop o con una chiave di sicurezza FIDO2. Entrambi si configurano dal menu di Omarchy (`Super + Space`).

| | Impronta digitale | Chiave FIDO2 |
| --- | --- | --- |
| Sblocco dalla schermata di blocco | Sì | No |
| `sudo` nel terminale | Sì | Sì |
| Prompt di autorizzazione di sistema | Sì | Sì |

### Autenticazione con impronta digitale

Esegui _Setup > Security > Fingerprint_ nel menu di Omarchy. Si apre un'impronta digitale a schermo intero che si riempie man mano che tocchi il sensore. Dietro le quinte, Omarchy installa il pacchetto per le impronte digitali, acquisisce la tua impronta e la verifica.

Da quel momento in poi, puoi usare la tua impronta digitale per sbloccare dalla schermata di blocco (che puoi attivare con `Super + Ctrl + L`), entrare in modalità sudo e autorizzare i prompt di sistema.

Alcune cose da sapere:

- Una volta che la schermata di blocco ha spento il display, il sensore si riposa per risparmiare energia, quindi sveglia lo schermo con un tasto qualsiasi o con il touchpad prima di toccarlo.
- Quando il coperchio del laptop è chiuso, il prompt dell'impronta digitale viene saltato automaticamente, così vai direttamente al prompt della password invece di aspettare un sensore che non puoi raggiungere.
- Se invece devi lavorare con una tastiera esterna che non ha un sensore, premi `Ctrl + C` quando `sudo` ti chiede l'impronta digitale.

Rimuovi l'autenticazione con impronta digitale con _Remove > Security > Fingerprint_.

### Autenticazione FIDO2

Se stai usando un dispositivo FIDO2, configuralo con _Setup > Security > Security Key_. Copre `sudo` e i prompt di autorizzazione di sistema, ma non lo sblocco del computer.

Rimuovila con _Remove > Security > Security Key_.
