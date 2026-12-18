# Rete

Per connetterti al Wi-Fi, fai clic sull'icona di rete nella [barra superiore](09-the-top-bar.md) o premi `Super + Ctrl + N`. Quel pannello cerca le reti Wi-Fi, mostra la potenza del segnale e si connette. Ethernet non richiede proprio nulla: colleghi il cavo e funziona.

Se preferisci restare nel terminale, `nmtui` ti offre gli stessi controlli, e c'è anche un gruppo di comandi `omarchy network`, descritto [di seguito](#networking-from-the-terminal). Dietro tutto questo c'è NetworkManager, il servizio di rete standard di Linux.

## Accedere al Wi-Fi di hotel e aeroporti

Hotel, aeroporti e caffetterie ti permettono spesso di collegarti al loro Wi-Fi ma bloccano Internet finché non hai effettuato l'accesso o accettato le loro condizioni su una pagina web. Omarchy si accorge quando una rete fa così.

1. Collegati alla rete come al solito dal pannello di rete (`Super + Ctrl + N`).
2. La rete è contrassegnata come _Accesso richiesto_ e il pannello mostra un pulsante _Accedi alla rete_. Fai clic su di esso.
3. La pagina di accesso della rete si apre in una piccola finestra mobile. Accedi o accetta le condizioni.
4. La finestra si chiude da sola una volta che sei online.

Se usi un nodo di uscita di [Tailscale](#tailscale), Omarchy lo mette in pausa mentre effettui l'accesso, perché la pagina di accesso non è raggiungibile attraverso il tunnel, e riattiva lo stesso nodo di uscita una volta che sei online. Una notifica ti avvisa quando fa entrambe le cose.

Se invece il pannello dice _Accesso a Internet limitato_, la rete non ha una pagina di accesso da offrire. È connessa, ma Internet dietro di essa non risponde.

## Condividere il tuo Wi-Fi

Invece di leggere ad alta voce una lunga password, esegui _Configurazione > Rete > Codice QR_ nel menu di Omarchy (`Super + Space`) mentre sei connesso al Wi-Fi. Così verrà mostrato sullo schermo un codice QR che qualsiasi fotocamera di un telefono può scansionare per collegarsi. È una di quelle cose che userai più di quanto ti aspetti una volta che sai che c'è.

Se ti serve proprio la password stessa, `omarchy network password <interface>` la stampa.

## Wi-Fi del lavoro e dell'università

Per eduroam o il Wi-Fi del lavoro, segui le istruzioni di configurazione Linux della tua istituzione. Usa il profilo di connessione che fornisce, oppure configura in NetworkManager il metodo di autenticazione, il certificato attendibile e il nome del server che specifica.

Il pannello di rete di Omarchy e il suo comando Wi-Fi possono creare un profilo PEAP/MSCHAPv2 a partire da un nome utente e una passphrase. Entrambi lasciano vuote le impostazioni del certificato del server, quindi il tuo computer non può verificare che la rete appartenga alla tua istituzione.

## Reti nascoste

Una rete che non trasmette il suo nome non sarà presente nell'elenco, quindi ti colleghi a essa per nome dal terminale:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se richiesto, inserisci la password del Wi-Fi. NetworkManager salva la connessione per la prossima volta.

## Un IP statico su Ethernet

Ethernet ottiene il suo indirizzo automaticamente. Se te ne serve uno fisso, ad esempio per un server o per una rete senza DHCP, impostalo dal terminale:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` ripristina l'indirizzamento automatico e `omarchy network ethernet status` mostra la velocità del collegamento e l'indirizzo attuale. Se imposti il DNS con `--dns`, il profilo cablato mantiene quell'impostazione. Per ripristinare il DNS automatico in tutto il sistema, scegli _Configurazione > Rete > DNS > DHCP_.

## Rete dal terminale

Tutto ciò che fa il pannello di rete ha un comando, che è anche quello che usa il tuo agente:

| Comando | Cosa fa |
| --- | --- |
| `omarchy network wifi status` | Radio, connessione, segnale, banda e IP |
| `omarchy network wifi list --rescan` | Reti vicine (`--known` per quelle salvate) |
| `omarchy network wifi connect <ssid>` | Collegati a una rete |
| `omarchy network wifi disconnect` | Lascia la rete attuale |
| `omarchy network wifi forget <ssid>` | Elimina una rete salvata |
| `omarchy network wifi on`, `off`, `toggle` | La radio Wi-Fi |
| `omarchy network ethernet status` | Interfacce cablate, velocità del collegamento e IP |
| `omarchy network ethernet static`, `dhcp` | Indirizzo fisso o automatico |

Aggiungi `--json` alla maggior parte di essi per ottenere un output leggibile da uno script.

## DNS

Omarchy usa qualsiasi DNS la tua rete fornisca tramite DHCP. Puoi sostituirlo per l'intera macchina in _Configurazione > Rete > DNS_, dove Cloudflare e Google sono a un clic di distanza. Scegli _Personalizzato_ per digitare i tuoi server.

Dal terminale, `omarchy dns` stampa il provider attuale e `omarchy dns Cloudflare` ne imposta uno.

## Bloccare la banda Wi-Fi

Se il tuo router mette 2.4GHz, 5GHz e 6GHz sullo stesso nome di rete, il tuo portatile a volte si aggrappa a quella lenta. `omarchy network band` mostra su quale banda sei e `omarchy network band 5` la blocca. Usa `auto` per lasciare che scelga di nuovo.

Questo blocca la banda invece di un punto di accesso specifico, quindi continui a passare da un AP all'altro normalmente.

## Quanto è veloce?

_Avvio > Test di velocità > Test di velocità della rete_ misura la tua effettiva velocità in upload e download con una coppia di quadranti. Dal terminale è `omarchy network speedtest down` oppure `up`. Esegue la misurazione rispetto al servizio di Omarchy e conta solo i suoi trasferimenti di prova, quindi altri download in corso contemporaneamente possono rallentare il risultato ma non vengono aggiunti a esso. (In quel menu, proprio accanto, c'è un test di velocità del disco, se stai misurando l'altro collo di bottiglia.)

## Rinominare il tuo computer

Il nome del tuo computer è quello che le altre macchine vedono sulla rete e in Tailscale. Lo hai scelto durante la configurazione e lo cambi con _Configurazione > Rete > Nome host_ nel menu di Omarchy, oppure con `omarchy setup hostname workshop` in un terminale.

Un nome può usare lettere, numeri e trattini, fino a 63 caratteri, e non può iniziare o finire con un trattino.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con un'eccezione: la porta 53317, così la condivisione di file con LocalSend (vedi [GUI](20-guis.md)) funziona subito.

SSH, per accedere da remoto a questa macchina, è disattivato finché non lo attivi con _Configurazione > Sicurezza > SSH > Consenti accessi SSH_, che avvia il servizio, apre la porta 22 con limitazione della frequenza contro gli attacchi a forza bruta e autorizza una chiave. Anche Docker è bloccato, così i container non possono esporsi accidentalmente al mondo. Vedi [sicurezza](49-security.md#the-firewall) per tutta la storia.

## Tailscale

[Tailscale](https://tailscale.com/) è una VPN mesh che rende semplice e sicuro raggiungere tutti i tuoi computer e server tramite Internet. Installala con _Installa > Servizio > Tailscale_.

Così ottieni un pannello Tailscale nella barra superiore, che connette e disconnette la tua tailnet (il nome che Tailscale dà alla tua rete privata di macchine), cambia account e sceglie un nodo di uscita. In quell'elenco compaiono sia le tue macchine sia le regioni Mullvad.

Il pannello ti permette anche di esplorare le tue macchine, ed è lì che si trova Taildrop, l'invio di file di Tailscale:

| Tasto | Sulla macchina selezionata |
| --- | --- |
| `s` | Inviale file |
| `c` | Copia il suo IP |
| `n` | Copia il suo nome |
| `d` | Copia il suo nome DNS completo |

L'equivalente dal terminale è `omarchy tailscale send <machine> [file...]`. I file che ti vengono inviati finiscono automaticamente in `~/Downloads` e la notifica che annuncia un arrivo resta lì finché non fai clic per aprirla o la chiudi, così un file che arriva mentre non ci sei è ancora lì quando torni.

Installarlo aggiunge anche un'app web per la console di amministrazione di Tailscale.

### Raggiungere un'altra tailnet

Tailscale è su una sola tailnet alla volta, quindi raggiungere le macchine del lavoro dalla tua tailnet di casa significa passare avanti e indietro. Un bridge ti evita tutto questo. Scegli l'altra connessione nel pannello Tailscale e premi `b` (oppure il suo pulsante bridge), accedi a essa nel browser e le sue macchine rispondono tramite ssh all'indirizzo `<machine>.<tailnet>.local` mentre Tailscale resta dov'è:

```
ssh server.example.com.local
```

Questo copre tutto ciò che passa attraverso ssh, come git, rsync, scp e i terminali remoti. Anche i remoti Git come `https://server.example.com/app.git` funzionano, sulla porta standard. I suoi siti web si aprono in Chromium, Chrome e Brave con i loro nomi, come `https://server.example.com` o il nome `ts.net` della macchina, una volta che il browser si riavvia dopo la creazione del bridge, cosa che Omarchy si offre di fare per te. Mentre il bridge è inattivo, quei siti si collegano direttamente, quindi si aprono comunque quando Tailscale stesso è su quella tailnet. Il bridge compare nell'altra tailnet come una macchina a sé, con il nome di questa macchina più `-bridge` alla fine, e si riavvia a ogni accesso finché non premi di nuovo `b`. Così lo disconnetti, il che lo lascia nell'elenco delle macchine dell'altra tailnet come offline finché qualcuno non lo rimuove nella console di amministrazione. Le sue macchine compaiono anche in Macchine nel pannello, con il nome con cui ssh le raggiunge, e Taildrop funziona con i tuoi dispositivi anche lì in entrambe le direzioni: invia loro file dal pannello e ciò che inviano al bridge finisce in `~/Downloads` come qualsiasi altro file. L'equivalente dal terminale è `omarchy tailscale bridge add|remove|list`.

## Altre VPN

Tailscale e NordVPN hanno programmi di installazione in _Installa > Servizio_ (vedi [app e servizi commerciali](22-commercial-apps-services.md)). Per una VPN che il tuo datore di lavoro o provider ti consegna come file di configurazione, usi NetworkManager direttamente dal terminale. Il pannello di rete non elenca le connessioni VPN, quindi anche l'attivazione e la disattivazione avvengono lì.

**WireGuard** non richiede nulla di installato. Con il file `.conf` che ti è stato dato:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La connessione prende il nome dal file. NetworkManager abilita la connessione automatica per il tunnel importato. Per una connessione che vuoi avviare a mano, esegui `nmcli connection modify work connection.autoconnect no`. Tieni privato il file di configurazione originale perché contiene la tua chiave privata.

**OpenVPN** richiede prima il plugin di NetworkManager, che non è preinstallato:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` chiede il nome utente e la password se la VPN li richiede. Anche `nmtui` può attivare e disattivare entrambi i tipi, in _Attiva una connessione_.

## Quando smette di funzionare

Prima di riavviare, prova a riavviare da solo il componente che dà problemi: _Aggiorna > Hardware > Wi-Fi_ nel menu di Omarchy. Vedi [risoluzione dei problemi](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Per verificare se l'hardware Wi-Fi e Bluetooth funziona almeno, esegui `omarchy rollcall`. Vedi [tutto il mio hardware funziona?](50-troubleshooting.md#is-all-my-hardware-working).
