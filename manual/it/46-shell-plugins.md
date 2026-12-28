# Plugin della shell

Quasi tutto ciò che vedi sul desktop Omarchy è un plugin: la barra superiore e ogni widget su di essa, i pannelli che scendono da essa, le sovrapposizioni a schermo intero come il selettore di emoji e il gestore degli appunti, il menu Omarchy stesso, la schermata di blocco e i servizi in background che monitorano la tua batteria e rendono lo schermo più caldo di notte. Funzionano tutti all'interno di un unico programma a lunga esecuzione chiamato `omarchy-shell`, basato su Quickshell.

Questo conta per te perché significa che puoi disattivare parti del desktop, sostituirle, aggiungerne altre create da altre persone o scriverne di tue, senza toccare una riga del codice sorgente di Omarchy.

Ce ne sono di due tipi:

- **I plugin integrati** vengono forniti con Omarchy e si trovano in `$OMARCHY_PATH/shell/plugins/`. I loro id iniziano tutti con `omarchy.`, come `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Quel prefisso è riservato, quindi il plugin di nessun altro può rivendicarlo.
- **I plugin di terze parti** sono tutto ciò che aggiungi tu, i tuoi esperimenti o qualcosa che hai trovato online. Si trovano in `~/.config/omarchy/plugins/` e hanno una vista più limitata della shell rispetto a quelli integrati.

## Vedere cosa hai

```
omarchy plugin list
```

Questo stampa ogni plugin con il suo id, se è abilitato, se è integrato o di terze parti, i suoi tipi e il suo nome visualizzato. Aggiungi `--json` se lo stai passando a qualcos'altro.

## Attivarli e disattivarli

Usa _Setup > Plugins_ nel menu Omarchy (`Super + Space`), che offre Enable, Disable, Add, Clone e Remove, ciascuno con un selettore che propone solo i plugin sensati per quell'azione. Oppure dal terminale:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra stessa è un plugin senza stato di disattivazione. C'è sempre esattamente una barra, quindi la sostituisci abilitandone un'altra. La posizione dei widget sulla barra è trattata in [la barra superiore](09-the-top-bar.md).

Le richieste di autorizzazione del desktop di Omarchy (Polkit) hanno bisogno della schermata di blocco per confermare che sei sbloccato. Se disabiliti `omarchy.lock` senza una sostituzione funzionante, il desktop rifiuta le richieste senza mostrare alcuna richiesta, anche mentre stai usando il desktop. Esegui `omarchy plugin enable omarchy.lock` e riprova l'azione. Questo non cambia il funzionamento di `sudo` in un terminale.

## Aggiungere un plugin creato da qualcun altro

Inizia da [plugins.omarchy.org](https://plugins.omarchy.org), il marketplace per i plugin della shell di Omarchy. Un plugin di terze parti è semplicemente un repo git con un `manifest.json` alla sua radice, quindi ne aggiungi uno con il suo URL, da _Setup > Plugins > Add_ o dal terminale:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prima di fare qualsiasi cosa, ti mostra l'URL e ti chiede di confermare. Prendilo sul serio: un plugin è codice senza sandbox in esecuzione all'interno del tuo desktop, con accesso a tutto ciò che il tuo account utente può raggiungere. Omarchy tiene i suoi servizi di autenticazione fuori dalla portata di un plugin di terze parti, ma è l'unico muro. Aggiungi solo repo che sei disposto a eseguire e leggili prima di abilitarli.

Aggiungere un plugin copia soltanto i file. Scarica il repo, verifica che sia un plugin valido, si rifiuta se un altro plugin rivendica già lo stesso id e lo sposta in `~/.config/omarchy/plugins/<id>/`. Non esegue mai nulla dal plugin, non esegue mai un hook di installazione e non chiede mai sudo. Senza `--enable` chiede se vuoi attivarlo ora, e puoi dire di no e andare prima a leggere il codice.

Per indicare dove va un widget della barra, dagli una posizione: `--section tray`, `--index 2`, oppure `--before`/`--after` un altro widget. Questo lo attiva proprio lì, senza chiedere.

### Aggiornamento

```
omarchy plugin update acme.weather
omarchy plugin update
```

Senza id aggiorna ogni plugin che hai aggiunto da git. Ti mostra la diff prima di applicarla, si rifiuta di aggiornare se hai modifiche locali che non può superare con un fast-forward e fa il rollback se la nuova versione non supera la convalida.

### Rimozione

```
omarchy plugin remove acme.weather
```

La rimozione prima disabilita il plugin, poi lo elimina se proveniva da git (il repo è ancora online), oppure lo scollega se è un symlink. Una cartella di plugin creata a mano senza un repo git viene spostata in un backup con timestamp all'interno della directory dei plugin invece di essere eliminata definitivamente.

## Clonare un plugin integrato per modificarlo

Questa è la mia parte preferita. Se vuoi cambiare il comportamento di un widget integrato, non modificare i file in `$OMARCHY_PATH`. Appartengono al pacchetto e il prossimo aggiornamento li sovrascriverà. Clonalo invece:

```
omarchy plugin clone omarchy.clock
```

Questo copia l'intero plugin in `~/.config/omarchy/plugins/dhh.clock` (il tuo nome utente, non il mio), lo rinomina in "My Clock", lo abilita e passa la shell da quello integrato alla tua copia, mantenendo la posizione e le impostazioni di un widget della barra esistente. Aggiungi `--edit` per aprire subito la nuova directory nel tuo `$EDITOR`, che è ciò che fa per te la voce _Setup > Plugins > Clone_ del menu.

Il prefisso con il nome utente fa sì che l'id del tuo clone resti tuo, così condividerlo non entra in collisione con quello di nessun altro. Tutto ciò che faceva riferimento a `omarchy.clock` viene instradato al tuo clone, quindi non serve aggiornare nient'altro. E se fai un pasticcio, `omarchy plugin remove dhh.clock` rimette a posto quello integrato.

Salvare un file ovunque in `~/.config/omarchy/plugins/` ricarica il plugin automaticamente, così puoi lasciare l'editor aperto e guardare le tue modifiche prendere effetto.

## Scriverne uno tuo

Un plugin è una directory con un `manifest.json` e un po' di QML, il linguaggio in cui sono scritte le interfacce di Quickshell. Il manifest dichiara `schemaVersion: 1`, un `id`, `name`, `version`, uno o più `kinds` e un oggetto `entryPoints` che punta al file QML per ciascun tipo:

| Tipo | Che cos'è |
|------|------------|
| `bar-widget` | Un componente che la barra attiva può inserire in una sezione |
| `panel` | Una finestra mobile persistente o richiamata |
| `overlay` | Una sovrapposizione a schermo intero |
| `menu` | Una superficie di menu richiamata |
| `service` | Un singleton headless senza UI |
| `bar` | Una barra completa che sostituisce quella integrata |

Un plugin può dichiarare più tipi contemporaneamente: il plugin multimediale è sia un `service` sia un `bar-widget`. I widget della barra ricevono un blocco `barWidget` aggiuntivo con un nome visualizzato, una categoria, un `defaultSection` facoltativo e `allowMultiple`, che indica se ha senso averne più di uno sulla barra. La maggior parte dei widget lo imposta su `false`; i distanziatori e gli indicatori lo impostano su `true`.

Prima di pubblicare qualsiasi cosa, controllalo:

```
omarchy plugin validate ./my-plugin
```

Questo esegue gli stessi controlli che la shell fa al momento del caricamento: la versione dello schema, i campi obbligatori, un id che non sia riservato, punti di ingresso che siano percorsi relativi sicuri ed esistano davvero, un punto di ingresso per ogni tipo che hai dichiarato e nessun symlink da nessuna parte all'interno della cartella.

Per lo sviluppo di plugin, vedi il [riferimento della shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e il [catalogo dei plugin di prima parte](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Cosa possono e non possono fare i plugin di terze parti

- Un plugin di terze parti riceve un'interfaccia limitata al proprio servizio e ciclo di vita, senza accesso diretto ai servizi di autenticazione. I plugin visivi condividono comunque la scena QML della shell e tutto il codice dei plugin viene eseguito con accesso a tutto ciò che il tuo account utente può raggiungere.
- Un clone di un plugin integrato conserva solo la configurazione e le chiamate UI di cui aveva bisogno l'originale.
- Una barra sostitutiva può mostrare i widget installati, ma un widget di terze parti che dipende dal proprio servizio in background potrebbe avere funzionalità ridotte lì, perché la barra non è autorizzata a richiedere il servizio attivo di un altro plugin. Torna a quello integrato `omarchy.bar` se un widget del genere ha bisogno del suo servizio complementare.

### Come viene memorizzato lo stato di abilitazione

Lo stato di abilitazione si trova in `~/.config/omarchy/shell.json`. Un plugin di terze parti è abilitato esattamente quando il suo id appare da qualche parte in quel file: come voce del layout della barra, come voce in `plugins[]`, o come `bar.id`. I plugin integrati che non sono widget della barra funzionano al contrario: sono attivi per impostazione predefinita e si disattivano solo se vengono elencati in `disabledPlugins[]`.

## Condividere il tuo con il mondo

Una volta che hai creato qualcosa che ti piace, mettilo in un repo git pubblico. È tutto qui il meccanismo di distribuzione: chiunque può poi eseguire `omarchy plugin add` sul tuo URL e averlo in esecuzione in pochi secondi.

Per aiutare le persone a trovarlo davvero, inseriscilo su [plugins.omarchy.org](https://plugins.omarchy.org). È anche il primo posto in cui guardare quando ti chiedi se qualcuno ha già creato il widget che stai per scrivere. Sfoglialo prima di iniziare!
