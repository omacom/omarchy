# Plugin della shell

Quasi tutto ciò che vedi sul desktop Omarchy è un plugin: la barra superiore e ogni widget su di essa, i pannelli che scendono da essa, le sovrapposizioni a schermo intero come il selettore di emoji e il gestore degli appunti, il menu Omarchy stesso, la schermata di blocco e i servizi in background che controllano la batteria e riscaldano lo schermo di notte. Funzionano tutti all'interno di un unico programma a lunga esecuzione chiamato `omarchy-shell`, costruito su Quickshell.

Questo è importante per te perché significa che puoi disattivare parti del desktop, sostituirle, aggiungerne altre create da altre persone o scriverne di tue, senza toccare una riga del codice sorgente di Omarchy.

Ne esistono di due tipi:

- **Plugin integrati** vengono forniti con Omarchy e si trovano in `$OMARCHY_PATH/shell/plugins/`. I loro id iniziano tutti con `omarchy.`, come `omarchy.clock`, `omarchy.network` e `omarchy.notifications`. Questo prefisso è riservato, quindi il plugin di nessun altro può rivendicarlo.
- **Plugin di terze parti** sono tutto ciò che aggiungi tu, i tuoi esperimenti o qualcosa che hai trovato online. Si trovano in `~/.config/omarchy/plugins/`, e hanno una visione della shell più limitata rispetto a quelli integrati.

## Vedere cosa hai

```
omarchy plugin list
```

Questo stampa ogni plugin con il suo id, se è abilitato, se è integrato o di terze parti, i suoi tipi e il suo nome visualizzato. Aggiungi `--json` se lo stai passando a qualcos'altro.

## Attivarli e disattivarli

Usa _Setup > Plugins_ nel menu Omarchy (`Super + Space`), che ha Abilita, Disabilita, Aggiungi, Clona e Rimuovi, ciascuno con un selettore che offre solo i plugin che hanno senso per quell'azione. Oppure dal terminale:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra stessa è un plugin senza stato di disattivazione. C'è sempre esattamente una barra, quindi la sostituisci abilitandone un'altra. Dove si trovano i widget sulla barra è spiegato in [la barra superiore](09-the-top-bar.md).

## Aggiungere un plugin creato da qualcun altro

Parti da [plugins.omarchy.org](https://plugins.omarchy.org), il marketplace per i plugin della shell Omarchy. Un plugin di terze parti è semplicemente un repository git con un `manifest.json` nella sua radice, quindi ne aggiungi uno con il suo URL, da _Setup > Plugins > Add Plugin_ o dal terminale:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Prima di fare qualsiasi cosa, ti mostra l'URL e ti chiede di confermare. Prendilo sul serio: un plugin è codice senza sandbox in esecuzione all'interno del tuo desktop, con accesso a tutto ciò a cui il tuo account utente può arrivare. Omarchy tiene i suoi servizi di autenticazione fuori dalla portata di un plugin di terze parti, ma è l'unico muro. Aggiungi solo repository che sei disposto a eseguire, e leggili prima di abilitarli.

Aggiungere un plugin si limita a copiare file. Scarica il repository, verifica che sia un plugin valido, si rifiuta se un altro plugin rivendica già lo stesso id e lo sposta in `~/.config/omarchy/plugins/<id>/`. Non esegue mai nulla dal plugin, non esegue mai un hook di installazione e non chiede mai sudo. Senza `--enable` chiede se vuoi attivarlo subito, e puoi dire di no e andare prima a leggere il codice.

Per indicare dove va un widget della barra, dagli un posizionamento: `--section tray`, `--index 2`, o `--before`/`--after` un altro widget. Questo lo attiva proprio lì, senza chiedere.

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

La rimozione disabilita prima il plugin, poi lo elimina se proveniva da git (il repository è ancora online), oppure lo scollega se è un symlink. Una cartella di plugin creata a mano senza repository git viene spostata in un backup con timestamp all'interno della directory dei plugin invece di essere eliminata definitivamente.

## Clonare un plugin integrato per modificarlo

Questa è la parte che preferisco. Se vuoi cambiare il comportamento di un widget integrato, non modificare i file sotto `$OMARCHY_PATH`. Appartengono al pacchetto e il prossimo aggiornamento li sovrascriverà. Clonalo invece:

```
omarchy plugin clone omarchy.clock
```

Questo copia l'intero plugin in `~/.config/omarchy/plugins/dhh.clock` (il tuo nome utente, non il mio), lo rinomina in "My Clock", lo abilita e fa passare la shell dall'integrato alla tua copia, mantenendo la posizione e le impostazioni di un widget della barra esistente. Aggiungi `--edit` per aprire subito la nuova directory nel tuo `$EDITOR`, che è ciò che fa per te la voce _Setup > Plugins > Clone Plugin_ del menu.

Il prefisso con il nome utente fa sì che l'id del tuo clone resti tuo, quindi condividerlo non entra in conflitto con quello di nessun altro. Tutto ciò che faceva riferimento a `omarchy.clock` viene instradato al tuo clone, quindi non serve aggiornare nient'altro. E se fai un pasticcio, `omarchy plugin remove dhh.clock` rimette a posto quello integrato.

Salvare un file in qualsiasi punto sotto `~/.config/omarchy/plugins/` ricarica automaticamente il plugin, quindi puoi lasciare l'editor aperto e guardare le tue modifiche andare a segno.

## Scrivere un plugin tuo

Un plugin è una directory con un `manifest.json` e del QML, il linguaggio in cui sono scritte le interfacce Quickshell. Il manifest dichiara `schemaVersion: 1`, un `id`, `name`, `version`, uno o più `kinds` e un oggetto `entryPoints` che punta al file QML per ciascun tipo:

| Tipo | Che cos'è |
|------|------------|
| `bar-widget` | Un componente che la barra attiva può inserire in una sezione |
| `panel` | Una finestra mobile persistente o richiamata |
| `overlay` | Una sovrapposizione a schermo intero |
| `menu` | Una superficie di menu richiamata |
| `service` | Un singleton headless senza interfaccia utente |
| `bar` | Una barra completa che sostituisce quella integrata |

Un plugin può dichiarare più tipi contemporaneamente: il plugin multimediale è sia un `service` che un `bar-widget`. I widget della barra ricevono un blocco `barWidget` extra con un nome visualizzato, una categoria, un `defaultSection` opzionale e `allowMultiple`, che indica se ha senso averne più di uno sulla barra. La maggior parte dei widget lo imposta su `false`; distanziatori e indicatori lo impostano su `true`.

Prima di pubblicare qualsiasi cosa, controllalo:

```
omarchy plugin validate ./my-plugin
```

Esegue gli stessi controlli che la shell fa al momento del caricamento: la versione dello schema, i campi obbligatori, un id non riservato, punti di ingresso che siano percorsi relativi sicuri ed esistano realmente, un punto di ingresso per ogni tipo che hai dichiarato e nessun symlink in nessun punto all'interno della cartella.

Per lo sviluppo di plugin, vedi il [riferimento della shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) e il [catalogo dei plugin di prima parte](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Cosa possono e non possono fare i plugin di terze parti

- Un plugin di terze parti riceve un'interfaccia limitata al proprio servizio e ciclo di vita, senza accesso diretto ai servizi di autenticazione. I plugin visivi condividono comunque la scena QML della shell, e tutto il codice dei plugin viene eseguito con accesso a tutto ciò a cui il tuo account utente può arrivare.
- Un clone di un plugin integrato conserva solo le chiamate di configurazione e UI di cui il suo originale aveva bisogno.
- Una barra sostitutiva può mostrare i widget installati, ma un widget di terze parti che dipende dal proprio servizio in background potrebbe avere funzionalità ridotte lì, perché la barra non è autorizzata a richiedere il servizio attivo di un altro plugin. Torna al `omarchy.bar` integrato se un widget del genere ha bisogno del suo servizio complementare.

### Come viene memorizzato lo stato di abilitazione

Lo stato di abilitazione si trova in `~/.config/omarchy/shell.json`. Un plugin di terze parti è abilitato esattamente quando il suo id compare da qualche parte in quel file: come voce del layout della barra, come voce in `plugins[]` o come `bar.id`. Per i plugin integrati che non sono widget della barra è il contrario: sono attivi per impostazione predefinita e si disattivano solo venendo elencati in `disabledPlugins[]`.

## Condividere il tuo con il mondo

Una volta che hai creato qualcosa che ti piace, mettilo in un repository git pubblico. È tutto qui il meccanismo di distribuzione: chiunque può poi eseguire `omarchy plugin add` sul tuo URL e averlo in funzione in pochi secondi.

Per aiutare le persone a trovarlo davvero, inseriscilo su [plugins.omarchy.org](https://plugins.omarchy.org). È anche il primo posto in cui guardare quando ti chiedi se qualcuno ha già creato il widget che stai per scrivere. Dagli un'occhiata prima di iniziare!
