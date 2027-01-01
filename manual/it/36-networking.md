# Rete

Per collegarti al Wi-Fi, fai clic sull'icona della rete nella [barra superiore](09-the-top-bar.md) o premi `Super + Ctrl + N`. Quel pannello cerca le reti Wi-Fi, mostra la potenza del segnale e si connette. Per Ethernet non serve proprio nulla: colleghi il cavo e funziona.

Se preferisci restare nel terminale, `nmtui` ti offre gli stessi controlli, e c'è anche un gruppo di comandi `omarchy network`, trattato [sotto](#networking-from-the-terminal). Dietro a tutto c'è NetworkManager, il servizio di rete standard di Linux.

## Accesso al Wi-Fi di hotel e aeroporti

Hotel, aeroporti e caffè spesso ti permettono di accedere al loro Wi-Fi ma bloccano internet finché non hai effettuato l'accesso o accettato le loro condizioni in una pagina web. Omarchy si accorge quando una rete fa così.

1. Connettiti alla rete come al solito dal pannello di rete (`Super + Ctrl + N`).
2. La rete è contrassegnata come _Sign-in required_ e il pannello mostra un pulsante _Sign into network_. Fai clic su di esso.
3. La pagina di accesso della rete si apre in una piccola finestra flottante. Accedi o accetta le condizioni.
4. La finestra si chiude da sola una volta che sei online.

Se usi un nodo di uscita di [Tailscale](#tailscale), Omarchy lo mette in pausa mentre effettui l'accesso, perché la pagina di accesso non è raggiungibile attraverso il tunnel, e riattiva lo stesso nodo di uscita una volta che sei online. Una notifica ti avvisa quando fa entrambe le cose.

Se invece il pannello dice _Limited internet access_, la rete non ha una pagina di accesso da offrire. È connessa, ma internet dietro di essa non risponde.

## Condivisione del tuo Wi-Fi

Invece di dettare una lunga password ad alta voce, avvia _Setup > Network > QR Code_ nel menu di Omarchy (`Super + Space`) mentre sei connesso al Wi-Fi. Comparirà sullo schermo un codice QR che qualsiasi fotocamera di un telefono può scansionare per connettersi. È una di quelle cose che userai più di quanto ti aspetti una volta che sai che c'è.

Se ti serve proprio la password stessa, `omarchy network password <interface>` la stampa.

## Wi-Fi di lavoro e università

Per eduroam o per il Wi-Fi del lavoro, segui le istruzioni di configurazione per Linux della tua istituzione. Usa il profilo di connessione che fornisce, oppure configura in NetworkManager il metodo di autenticazione, il certificato attendibile e il nome del server che specifica.

Il pannello di rete di Omarchy e il suo comando Wi-Fi possono creare un profilo PEAP/MSCHAPv2 da un nome utente e una passphrase. Entrambi lasciano vuote le impostazioni del certificato del server, quindi il tuo computer non può verificare che la rete appartenga alla tua istituzione.

## Reti nascoste

Una rete che non trasmette il proprio nome non comparirà nell'elenco, quindi ti connetti a essa tramite il nome dal terminale:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Se richiesto, inserisci la password del Wi-Fi. NetworkManager salva la connessione per la prossima volta.

## Un IP statico su Ethernet

Ethernet ottiene il suo indirizzo automaticamente. Se te ne serve uno fisso, ad esempio per un server o per una rete senza DHCP, impostalo dal terminale:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` ripristina l'indirizzamento automatico, e `omarchy network ethernet status` mostra la velocità del collegamento e l'indirizzo attuale. Se imposti il DNS con `--dns`, il profilo cablato mantiene quell'impostazione. Per ripristinare il DNS automatico in tutto il sistema, scegli _Setup > Network > DNS > DHCP_.

## Rete dal terminale

Tutto ciò che fa il pannello di rete ha un comando, che è anche quello che usa il tuo agent:

| Command | What it does |
| --- | --- |
| `omarchy network wifi status` | Radio, connessione, segnale, banda e IP |
| `omarchy network wifi list --rescan` | Reti vicine (`--known` per quelle salvate) |
| `omarchy network wifi connect <ssid>` | Accesso a una rete |
| `omarchy network wifi disconnect` | Abbandono della rete attuale |
| `omarchy network wifi forget <ssid>` | Eliminazione di una rete salvata |
| `omarchy network wifi on`, `off`, `toggle` | La radio Wi-Fi |
| `omarchy network ethernet status` | Interfacce cablate, velocità del collegamento e IP |
| `omarchy network ethernet static`, `dhcp` | Indirizzo fisso o automatico |

Aggiungi `--json` alla maggior parte di essi per ottenere un output che uno script può leggere.

## DNS

Omarchy usa qualsiasi DNS la tua rete fornisca tramite DHCP. Puoi sostituirlo per l'intera macchina in _Setup > Network > DNS_, dove Cloudflare e Google sono a un clic di distanza. Scegli _Custom_ per digitare i tuoi server.

Dal terminale, `omarchy dns` stampa il provider attuale e `omarchy dns Cloudflare` ne imposta uno.

## Fissare la banda Wi-Fi

Se il tuo router mette 2.4GHz, 5GHz e 6GHz sullo stesso nome di rete, il tuo portatile a volte si aggrappa a quella lenta. `omarchy network band` mostra su quale banda sei, e `omarchy network band 5` la fissa. Usa `auto` per lasciare che scelga di nuovo da sé.

Questo fissa la banda e non un access point specifico, quindi continui a passare da un AP all'altro normalmente.

## Quanto è veloce?

_Trigger > Speed Test > Network_ misura la tua effettiva velocità di download e upload con una coppia di quadranti. Dal terminale è `omarchy network speedtest down` oppure `up`. Misura rispetto al servizio stesso di Omarchy e conta solo i suoi trasferimenti di test, quindi altri download in corso nello stesso momento possono rallentare il risultato ma non vengono aggiunti a esso. (C'è un test di velocità del disco proprio accanto a esso in quel menu, se stai misurando l'altro collo di bottiglia.)

## Rinominare il computer

Il nome del tuo computer è ciò che le altre macchine vedono sulla rete e in Tailscale. Lo hai scelto durante la configurazione, e lo cambi con _Setup > Network > Hostname_ nel menu di Omarchy, oppure con `omarchy setup hostname workshop` in un terminale.

Un nome può usare lettere, numeri e trattini, fino a 63 caratteri, e non può iniziare né finire con un trattino.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con una sola eccezione: la porta 53317, così la condivisione di file con LocalSend (vedi [GUIs](20-guis.md)) funziona immediatamente.

SSH, per accedere da remoto a questa macchina, è disattivato finché non lo attivi con _Setup > Security > SSH > Allow Logins_, che avvia il servizio, apre la porta 22 con limitazione della frequenza contro gli attacchi di forza bruta e autorizza una chiave. Anche Docker è bloccato, così i container non possono esporsi accidentalmente al mondo. Vedi [sicurezza](49-security.md#the-firewall) per tutta la storia.

## Tailscale

[Tailscale](https://tailscale.com/) è una VPN mesh che rende semplice e sicuro raggiungere tutti i tuoi computer e server su internet. Installala con _Install > Service > Tailscale_.

Questo ti dà un pannello Tailscale nella barra superiore, che connette e disconnette la tua tailnet (il nome che Tailscale dà alla tua rete privata di macchine), cambia account e sceglie un nodo di uscita. In quell'elenco compaiono sia le tue macchine sia le regioni di Mullvad.

Il pannello esplora anche le tue macchine, ed è lì che si trova Taildrop, l'invio di file di Tailscale:

| Key | On the selected machine |
| --- | --- |
| `s` | Inviale file |
| `c` | Copia il suo IP |
| `n` | Copia il suo nome |
| `d` | Copia il suo nome DNS completo |

L'equivalente da terminale è `omarchy tailscale send <machine> [file...]`. I file che ti vengono inviati finiscono automaticamente in `~/Downloads`, e la notifica che annuncia un arrivo resta in attesa finché non fai clic per aprirla o la chiudi, così un file che arriva mentre sei assente è ancora lì quando torni.

Installarlo aggiunge anche una web app per la console di amministrazione di Tailscale.

### Raggiungere un'altra tailnet

Tailscale sta su una sola tailnet alla volta, quindi raggiungere le macchine di lavoro dalla tua tailnet di casa significa passare avanti e indietro. Un bridge ti evita tutto questo. Scegli l'altra connessione nel pannello Tailscale e premi `b` (o il suo pulsante bridge), accedi a essa nel browser, e le sue macchine rispondono tramite ssh a `<machine>.<tailnet>.local` mentre Tailscale resta dov'è:

```
ssh server.example.com.local
```

Questo copre tutto ciò che passa attraverso ssh, come git, rsync, scp e i terminali remoti. Funzionano anche i remoti Git come `https://server.example.com/app.git`, sulla porta standard. I suoi siti web si aprono in Chromium, Chrome e Brave con i loro nomi, come `https://server.example.com` o il nome `ts.net` della macchina, una volta che il browser si riavvia dopo il bridging, cosa che Omarchy si offre di fare per te. Mentre il bridge è inattivo, quei siti si connettono direttamente, quindi si aprono comunque quando Tailscale stesso è su quella tailnet. Il bridge compare nell'altra tailnet come una macchina a sé, con il nome di questa seguito da `-bridge`, e si riavvia a ogni accesso finché non premi di nuovo `b`. Questo lo disconnette, il che lo lascia nell'elenco delle macchine dell'altra tailnet come offline finché qualcuno non lo rimuove nella console di amministrazione. Le sue macchine compaiono anche in Machines nel pannello, con il nome con cui ssh le raggiunge, e Taildrop funziona con i tuoi dispositivi lì in entrambe le direzioni: invia loro file dal pannello, e ciò che essi inviano al bridge finisce in `~/Downloads` come qualsiasi altra cosa. L'equivalente da terminale è `omarchy tailscale bridge add|remove|list`.

## Altre VPN

Tailscale e NordVPN hanno programmi di installazione in _Install > Service_ (vedi [app e servizi commerciali](22-commercial-apps-services.md)). Per una VPN che il tuo datore di lavoro o il tuo provider ti consegna come file di configurazione, usi NetworkManager direttamente dal terminale. Il pannello di rete non elenca le connessioni VPN, quindi anche accenderle e spegnerle avviene lì.

**WireGuard** non richiede nulla di installato. Con il file `.conf` che ti è stato dato:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La connessione prende il nome dal file. NetworkManager abilita la connessione automatica per il tunnel importato. Per una connessione che vuoi avviare a mano, esegui `nmcli connection modify work connection.autoconnect no`. Mantieni privato il file di configurazione originale perché contiene la tua chiave privata.

**OpenVPN** richiede prima il plugin di NetworkManager, che non è preinstallato:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` chiede il nome utente e la password se la VPN li richiede. Anche `nmtui` può accendere e spegnere entrambi i tipi, in _Activate a connection_.

## Quando smette di funzionare

Prima di riavviare, prova a riavviare da solo il componente incriminato: _Update > Hardware > Wi-Fi_ nel menu di Omarchy. Vedi [risoluzione dei problemi](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Per controllare se l'hardware Wi-Fi e Bluetooth funziona del tutto, esegui `omarchy rollcall`. Vedi [tutto il mio hardware funziona?](50-troubleshooting.md#is-all-my-hardware-working).
