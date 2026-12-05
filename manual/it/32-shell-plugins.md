# Plugin della shell

Il desktop Omarchy funziona come un unico processo Quickshell a lunga durata chiamato `omarchy-shell`, e quasi tutto ciò che vedi sullo schermo è un plugin al suo interno. La barra è un plugin. Lo sono anche i pannelli che scendono da essa, le sovrapposizioni a schermo intero come il selettore di emoji e il gestore degli appunti, il menu Omarchy stesso, la schermata di blocco, la finestra di dialogo polkit e i servizi headless che monitorano la batteria e riscaldano lo schermo di notte.

Non è solo un dettaglio di implementazione. Significa che puoi disattivare parti del desktop, sostituirle o scriverne di tue senza toccare una riga del codice sorgente di Omarchy.

I plugin di prima parte vengono forniti con Omarchy e si trovano in `$OMARCHY_PATH/shell/plugins/`. Qualsiasi cosa aggiungi tu — i tuoi esperimenti, o qualcosa che hai trovato su GitHub — si trova in `~/.config/omarchy/plugins/`. Entrambi vengono rilevati allo stesso modo all'avvio, ma i plugin integrati ricevono interfacce della shell fidate, mentre i plugin di terze parti ricevono un'interfaccia limitata, circoscritta al proprio servizio e al proprio ciclo di vita. I cloni dei plugin integrati conservano solo la configurazione specifica della sorgente e le chiamate UI necessarie per il comportamento originale.

## Vedere cosa hai

```
omarchy plugin list
```

Questo comando stampa ogni plugin rilevato con il suo id, se è abilitato, se è di prima parte o di terze parti, i suoi tipi e il suo nome visualizzato. Aggiungi `--json` se lo stai passando a qualcos'altro.

Gli id dei plugin hanno uno spazio dei nomi. Quelli integrati iniziano tutti con `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — e quello spazio dei nomi è riservato, quindi un plugin di terze parti non può mai rivendicarlo.

## Attivarli e disattivarli

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Oppure usa il menu: _Setup > Plugins_ ha Enable, Disable, Add, Clone e Remove, ciascuno con un selettore che offre solo i plugin sensati per quell'azione.

Lo stato di abilitazione è memorizzato in `~/.config/omarchy/shell.json`, e la regola è leggermente diversa per i due tipi di plugin. Un plugin di terze parti è abilitato esattamente quando il suo id appare da qualche parte in quel file — come voce del layout della barra, come voce in `plugins[]`, o come `bar.id`. I plugin di prima parte che non sono widget della barra funzionano al contrario: sono attivi per impostazione predefinita e si disattivano solo se elencati in `disabledPlugins[]`.

Un plugin barra completa non ha alcuno stato di disattivazione. C'è sempre esattamente una barra, quindi la sostituisci abilitandone un'altra. Il posizionamento dei widget della barra è trattato in [la barra superiore](05-the-top-bar.md).

## Aggiungere un plugin da git

Un plugin di terze parti è semplicemente un repo git con un `manifest.json` alla sua radice.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prima di fare qualsiasi cosa, ti dice chiaramente che i plugin vengono eseguiti come codice arbitrario, senza sandbox, all'interno del processo della shell a lunga durata, ti mostra l'URL e ti chiede conferma. Prendilo sul serio. L'interfaccia dei plugin di terze parti non espone direttamente i servizi di autenticazione, e una barra sostitutiva riceve solo capacità limitate per l'UI configurata non di autenticazione. I plugin visivi condividono comunque la scena QML della shell e possono risalire gli oggetti padre ordinari, mentre tutto il codice dei plugin viene eseguito con tutto ciò a cui il tuo account utente può accedere. Lo stato di autenticazione è protetto separatamente mantenendo quei servizi al di fuori del grafo degli oggetti host raggiungibili. Aggiungi solo repo che sei disposto a eseguire, e leggili prima di abilitarli.

Una barra sostitutiva può renderizzare i widget installati, ma i widget di terze parti basati su servizi potrebbero avere funzionalità ridotte lì, perché alla barra non è consentito richiedere l'oggetto servizio live di un altro plugin. Torna alla barra integrata `omarchy.bar` se un widget del genere ha bisogno del suo servizio complementare.

Poi clona il repo in una directory di staging, convalida il manifest, rifiuta l'installazione se un altro plugin rivendica già quell'id e lo sposta in `~/.config/omarchy/plugins/<id>/`. Senza `--enable` ti chiede se vuoi attivarlo subito, e puoi dire di no e andare prima a leggere il codice. Per dire dove va un widget della barra, dagli un posizionamento — `--section tray`, `--index 2`, o `--before`/`--after` un altro widget — che lo attiva proprio lì, senza fare domande. Non esegue mai nulla dal plugin, non esegue mai un hook di installazione e non chiede mai sudo — clona i file, controlla il manifest e attiva un bit tramite IPC.

L'aggiornamento è un pull fast-forward dello stesso checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Senza id aggiorna ogni plugin gestito tramite git che hai. Ti mostra il diff prima di applicarlo, rifiuta l'aggiornamento se hai modifiche locali che non può superare con un fast-forward e fa rollback se la nuova revisione non supera la convalida.

```
omarchy plugin remove acme.weather
```

La rimozione disabilita prima il plugin, poi lo elimina se è un checkout git (il repo è ancora upstream) o lo scollega se è un symlink. Una cartella di plugin creata a mano senza repo git viene spostata in un backup con timestamp all'interno della directory dei plugin invece di essere eliminata definitivamente.

## Clonare un plugin integrato per modificarlo

Questa è la mia parte preferita. Se vuoi cambiare il comportamento di un widget integrato, non modificare i file in `$OMARCHY_PATH` — appartengono al pacchetto e il prossimo aggiornamento li sovrascriverà. Clonalo invece:

```
omarchy plugin clone omarchy.clock
```

Questo copia l'intero plugin in `~/.config/omarchy/plugins/dhh.clock` (il tuo nome utente, non il mio), lo rinomina in "My Clock", lo abilita e commuta la shell da quello integrato alla tua copia — mantenendo posizione e impostazioni di un widget della barra esistente. Aggiungi `--edit` per aprire subito la nuova directory nel tuo `$EDITOR`, che è ciò che fa per te il menu _Setup > Plugins > Clone Plugin_.

Il prefisso con il nome utente mantiene tuo l'id del tuo clone, così condividerlo non entra in conflitto con quello di nessun altro. Le chiamate all'id originale integrato vengono instradate al tuo clone, quindi nulla che faceva riferimento a `omarchy.clock` deve essere aggiornato. E se fai un pasticcio, `omarchy plugin remove dhh.clock` ripristina quello integrato.

Salvare un file ovunque in `~/.config/omarchy/plugins/` ricarica automaticamente il codice del plugin, così puoi lasciare l'editor aperto e guardare le tue modifiche applicarsi.

## Scrivere un plugin tuo

Un plugin è una directory con un `manifest.json` e del QML. Il manifest dichiara `schemaVersion: 1`, un `id`, `name`, `version`, uno o più `kinds` e un oggetto `entryPoints` che punta al file QML per ciascun tipo:

| Tipo | Che cos'è |
|------|------------|
| `bar-widget` | Un componente che la barra attiva può inserire in una sezione |
| `panel` | Una finestra mobile persistente o richiamabile |
| `overlay` | Una sovrapposizione a schermo intero |
| `menu` | Una superficie di menu richiamabile |
| `service` | Un singleton headless senza UI |
| `bar` | Una barra completa che sostituisce quella integrata |

Un plugin può dichiarare più tipi contemporaneamente — il plugin media è sia un `service` sia un `bar-widget`. I widget della barra ricevono un blocco `barWidget` aggiuntivo con un nome visualizzato, una categoria, un `defaultSection` opzionale e `allowMultiple`, che dice se ha senso averne più di uno sulla barra. La maggior parte dei widget lo imposta su `false`; spaziatori e indicatori lo impostano su `true`.

Prima di pubblicare qualsiasi cosa, controllalo:

```
omarchy plugin validate ./my-plugin
```

Questo esegue gli stessi controlli che la shell fa al momento del caricamento: la versione dello schema, i campi obbligatori, un id non riservato, entry point che sono percorsi relativi sicuri ed esistono davvero, un entry point per ogni tipo che hai dichiarato e nessun symlink in nessuna parte della cartella.

Per lo sviluppo di plugin, vedi il [riferimento della shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e il [catalogo dei plugin di prima parte](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Condividere il tuo con il mondo

Una volta che hai creato qualcosa che ti piace, mettilo in un repo git pubblico. È tutto il meccanismo di distribuzione — chiunque può poi eseguire `omarchy plugin add` sul tuo URL e averlo in funzione in pochi secondi.

Per aiutare le persone a trovarlo davvero, elencalo su [plugins.omarchy.org](https://plugins.omarchy.org). È il marketplace per i plugin della shell Omarchy, ed è il primo posto in cui guardare quando ti chiedi se qualcuno ha già creato il widget che stai per scrivere. Dagli un'occhiata prima di iniziare!
