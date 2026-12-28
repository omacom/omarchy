# Interruttori, inattività e salvaschermo

Molto di ciò che modifichi ogni giorno non è davvero un'impostazione. È una modalità che attivi per un'ora e poi disattivi di nuovo: la luce notturna mentre lavori fino a tardi, il non disturbare mentre fai una presentazione, il restare attivo mentre guardi qualcosa. Omarchy le chiama interruttori, e funzionano tutti allo stesso modo: una scorciatoia, una voce di menu e un comando, tutti sullo stesso interruttore.

Questo capitolo tratta anche di ciò che succede quando ti allontani: il salvaschermo, il blocco per inattività e la schermata di blocco.

### Il menu degli interruttori

`Super + Ctrl + O` apre direttamente _Attivazione > Interruttore_, oppure puoi arrivarci dal menu di Omarchy (`Super + Space`). Accanto a esso trovi gli interruttori per l'aspetto del desktop, sotto _Aspetto_.

Dal terminale, gli stessi interruttori sono `omarchy toggle <thing>`. Esegui `omarchy toggle` da solo per vedere l'intero gruppo.

| Interruttore | Scorciatoia | Comando |
| ------ | ------ | ------- |
| Luce notturna | — | `omarchy toggle nightlight` |
| Silenzia notifiche | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Resta attivo (nessun blocco per inattività) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Acquisizione dei crash | — | `omarchy toggle crash-capture` |
| Salvaschermo | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) sincronizzazione del tema | — | `omarchy toggle theme sync` |
| Barra superiore | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop a schermo intero (nessuna barra, nessuno spazio) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animazioni, sfocatura e ombre | — | `omarchy toggle animations` |
| Touchpad | tasto `Touchpad Toggle` | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Sospensione | — | `omarchy toggle suspend` |
| GPU ibrida | — | `omarchy device gpu hybrid` |

Gli interruttori per touchpad, touchscreen e GPU ibrida si trovano sotto _Attivazione > Hardware_ (`Super + Ctrl + H`) anziché sotto Interruttore, perché compaiono solo quando hai davvero quell'hardware. Un touchpad o un touchscreen che disattivi resta disattivato anche dopo un riavvio.

_Aspetto_ contiene la barra superiore (sotto _Barra dei menu_) e le animazioni, oltre ad alcune cose che non sono comandi `omarchy toggle` ma si comportano allo stesso modo: la percentuale della batteria nella barra superiore, il layout predefinito dell'area di lavoro e, sotto _Finestre_, gli spazi tra le finestre (`Super + Shift + Backspace`) e l'aspetto quadrato con 1 finestra (`Super + Ctrl + Backspace`).

Quando il desktop non ha una GPU con cui disegnare e deve disegnare invece sulla CPU, come sui Mac la cui GPU non è ancora supportata, nella maggior parte delle macchine virtuali o quando un driver grafico non si carica, Omarchy disattiva animazioni, sfocatura e ombre per quella sessione e te lo dice una volta con una notifica. _Aspetto > Animazioni attive_ le ripristina, e Omarchy lo ricorda anche per le sessioni successive.

Per controllare un interruttore da uno script, usa `omarchy toggle enabled`, che risponde con il suo codice di uscita:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La maggior parte degli interruttori è un file flag sotto `~/.local/state/omarchy/toggles/`. I flag prendono il nome dallo stato disattivato (`screensaver-off`, `suspend-off`, `bar-off`), quindi la loro presenza significa che la funzionalità è disattivata.

### Indicatori nella barra superiore

Quando una modalità è attiva, compare un piccolo glifo al centro della barra superiore, accanto all'orologio. Fai clic su di esso per disattivare di nuovo la modalità. Vedi [indicatori](09-the-top-bar.md#indicators) per sapere cosa significa ciascuno e come mantenerli sempre visibili.

### Luce notturna

La luce notturna riscalda lo schermo a 4000K, e riattivando l'interruttore lo riporta a 6500K. Attivala dal menu degli interruttori (`Super + Ctrl + O`) o con `omarchy toggle nightlight`. È gestita da un programma chiamato hyprsunset, che l'interruttore avvia per te se non è già in esecuzione.

Per impostazione predefinita, lo schermo resta intatto finché non chiedi il calore. Se preferisci che cambi in base all'orologio, apri _Configurazione > Config > Hyprsunset_ e sostituisci il profilo con un profilo orario:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Poi avvia hyprsunset all'accesso aggiungendo `o.launch_on_start("hyprsunset")` a `~/.config/hypr/autostart.lua`. La coppia 4000K/6500K usata dall'interruttore è fissa, quindi _Configurazione > Config > Hyprsunset_ è anche il posto dove andare se vuoi una temperatura diversa.

### Non disturbare

`Super + Ctrl + Alt + ,` silenzia le notifiche, e l'indicatore della campana barrata resta nella barra superiore mentre è attivo. Non si perde nulla: le notifiche silenziate vengono trattenute, e `Super + Shift + Alt + ,` rimette sullo schermo le ultime. Vedi [silenziare le notifiche](12-notices.md#silencing-notifications) per sapere cosa passa comunque.

### Inattività

Quando smetti di usare la macchina, il salvaschermo si avvia dopo due minuti e mezzo e lo schermo si blocca dopo cinque. I tempi sono un blocco `idle` di primo livello in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Entrambi i numeri sono secondi contati dal momento in cui sei diventato inattivo, non uno dall'altro. Quindi, con le impostazioni predefinite, la schermata di blocco prende il controllo a cinque minuti, che il salvaschermo sia partito o no. Salva il file e la shell acquisisce subito i nuovi tempi.

Se chiudi il salvaschermo prima della scadenza del blocco, conta come attività e il blocco in sospeso viene annullato. Non resti bloccato fuori per aver dato un'occhiata alla tua macchina.

Per smettere del tutto di bloccare per inattività, `Super + Ctrl + I` (o `omarchy toggle idle`) attiva il restare attivo, e nella barra superiore compare l'indicatore della tazzina di caffè. È quello da premere prima di una lunga presentazione o di una compilazione che vuoi osservare. Premilo di nuovo per tornare alla normalità. `omarchy toggle idle status` stampa lo stato attuale come JSON se ti serve da uno script.

Qui si parla di blocco e salvaschermo, non di alimentazione. Sospensione e ibernazione hanno la loro configurazione in [sospensione del sistema](37-system-sleep.md).

### Il salvaschermo

Il salvaschermo di Omarchy è arte ASCII che passa attraverso effetti di testo casuali, un'istanza per monitor. Qualsiasi tasto, clic, scorrimento o movimento del mouse lo chiude.

Puoi avviarlo su richiesta da _Sistema > Salvaschermo_ (`Super + Esc` apre il menu Sistema), che lo forza anche se hai disattivato il salvaschermo per inattività. Per impostazione predefinita non ha una scorciatoia propria.

`omarchy toggle screensaver` è ciò che disattiva quello per inattività, se preferisci passare direttamente dal lavoro al blocco.

Il logo che disegna puoi cambiarlo tu, sotto _Aspetto > Marchio > Salvaschermo_. Carica un png o svg e Omarchy lo converte in ASCII. Vedi [marchio](42-branding.md).

Quello si chiama Terminal Effects, ed è quello predefinito, ma non è l'unico. Scegli _Medusa_ sotto _Aspetto > Salvaschermo_ per meduse traslucide che nuotano verso la luce, nei colori del tuo tema. Sceglierne uno lo mostra subito.

_Installa_ sotto l'elenco ne aggiunge uno da un repository git (`omarchy screensaver install <url>`), e _Aggiorna_ e _Rimuovi_ compaiono quando ne hai alcuni tuoi. Oppure fai creare uno da zero al tuo agente: chiedi tostapane volanti, un campo stellato o qualsiasi cosa ricordi con affetto, e la skill omarchy-make-screensaver se ne occupa da lì. Un salvaschermo creato da qualcun altro è codice in esecuzione sulla tua macchina, come un [plugin](46-shell-plugins.md), quindi installa solo da persone di cui ti fidi. Su una macchina senza GPU con cui disegnare, come la maggior parte delle macchine virtuali, Omarchy mostra Terminal Effects qualunque cosa tu abbia scelto.

### La schermata di blocco

`Super + Ctrl + L` blocca la macchina. Questo esegue la schermata di blocco dalla shell di Omarchy, oscura il display, reimposta il layout della tastiera sul primo in modo da non digitare la password nell'alfabeto sbagliato e, se lo hai in esecuzione, blocca 1Password all'uscita.

La schermata di blocco accetta una password, e accetterà anche un'impronta digitale una volta che ne avrai configurata una. Questo, e gli altri modi per autenticarti, sono trattati in [autenticazione hardware](38-hardware-authentication.md).

`omarchy lock screen layout` sceglie il suo aspetto: `field` per il solo campo password, `clock` per un grande orologio sopra di esso, `corner` per un piccolo orologio nell'angolo, o `splash` per la stessa schermata che sblocca il tuo disco. `omarchy lock screen blur off` lascia lo sfondo nitido, e `omarchy-shell lock preview` mostra il risultato senza bloccare. Alcuni temi portano una schermata di blocco propria, e la tua torna quando passi al tema successivo.
