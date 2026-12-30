# Complements de la shell

Gairebé tot el que veus a l'escriptori d'Omarchy és un complement: la barra superior i cada giny que hi ha, els panells que se'n despleguen, les superposicions a pantalla completa com el selector d'emojis i el gestor del porta-retalls, el menú d'Omarchy mateix, la pantalla de bloqueig i els serveis en segon pla que vigilen la bateria i t'escalfen la pantalla a la nit. Tots s'executen dins d'un únic programa de llarga durada anomenat `omarchy-shell`, construït sobre Quickshell.

Això t'importa perquè significa que pots desactivar peces de l'escriptori, substituir-les, afegir-ne que han fet altres persones o escriure'n de teves, sense tocar ni una línia del codi font d'Omarchy.

N'hi ha de dos tipus:

- Els **complements integrats** vénen amb Omarchy i viuen a `$OMARCHY_PATH/shell/plugins/`. Els seus id comencen tots per `omarchy.`, com `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Aquest prefix està reservat, de manera que el complement de ningú altre no el pot reclamar.
- Els **complements de tercers** són qualsevol cosa que afegeixis tu, experiments teus o alguna cosa que hagis trobat en línia. Viuen a `~/.config/omarchy/plugins/` i tenen una vista de la shell més limitada que els integrats.

## Veure què tens

```
omarchy plugin list
```

Això imprimeix cada complement amb el seu id, si està activat, si és integrat o de tercers, els seus tipus i el seu nom visible. Afegeix `--json` si el vols passar a una altra cosa.

## Activar-los i desactivar-los

Fes servir _Setup > Plugins_ al menú d'Omarchy (`Super + Space`), que té Enable, Disable, Add, Clone i Remove, cadascun amb un selector que només ofereix els complements que tenen sentit per a aquella acció. O des del terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra mateixa és un complement sense estat desactivat. Sempre hi ha exactament una barra, de manera que la substitueixes activant-ne una altra. On seuen els ginys a la barra es tracta a [la barra superior](09-the-top-bar.md).

Les sol·licituds d'autorització de l'escriptori d'Omarchy (Polkit) necessiten la pantalla de bloqueig per confirmar que estàs desbloquejat. Si desactives `omarchy.lock` sense un substitut que funcioni, l'escriptori rebutja les sol·licituds sense mostrar cap sol·licitud de confirmació, fins i tot mentre fas servir l'escriptori. Executa `omarchy plugin enable omarchy.lock` i torna a provar l'acció. Això no canvia com funciona `sudo` en un terminal.

## Afegir un complement que ha fet algú altre

Comença a [plugins.omarchy.org](https://plugins.omarchy.org), el mercat de complements de la shell d'Omarchy. Un complement de tercers és simplement un repositori git amb un `manifest.json` a l'arrel, de manera que n'afegeixes un amb el seu URL, des de _Setup > Plugins > Add_ o des del terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Abans de fer res, et mostra l'URL i et demana que ho confirmis. Pren-t'ho seriosament: un complement és codi sense aïllament que s'executa dins del teu escriptori, amb tot allò a què pot arribar el teu compte d'usuari. Omarchy manté els seus serveis d'autenticació fora de l'abast d'un complement de tercers, però aquesta és l'única paret. Afegeix només repositoris que estiguis disposat a executar, i llegeix-los abans d'activar-los.

Afegir un complement només copia fitxers. Descarrega el repositori, comprova que és un complement vàlid, es nega si un altre complement ja reclama el mateix id, i el mou a `~/.config/omarchy/plugins/<id>/`. Mai no executa res del complement, mai no executa cap ganxo d'instal·lació i mai no demana sudo. Sense `--enable` et pregunta si el vols activat ara, i pots dir que no i anar primer a llegir el codi.

Per dir on va un giny de la barra, dona-li una col·locació: `--section tray`, `--index 2`, o `--before`/`--after` d'un altre giny. Això l'activa allà mateix, sense preguntar.

### Actualitzar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sense cap id actualitza tots els complements que hagis afegit des de git. Et mostra la diferència abans d'aplicar-la i refusa les actualitzacions que sobreescriurien edicions locals o fitxers ignorats. Valida l'actualització juntament amb qualsevol edició local conservada abans de canviar la còpia instal·lada. Si la validació falla, la versió instal·lada i les edicions locals es queden com estaven.

### Eliminar

```
omarchy plugin remove acme.weather
```

L'eliminació primer desactiva el complement, i després l'esborra si venia de git (el repositori encara és en línia), o el desenllaça si és un enllaç simbòlic. Una carpeta de complement feta a mà i sense repositori git es mou a una còpia de seguretat amb marca de temps dins del directori de complements en lloc d'esborrar-se del tot.

## Clonar un complement integrat per modificar-lo

Aquesta és la meva part preferida. Si vols canviar com es comporta un giny integrat, no editis els fitxers de sota `$OMARCHY_PATH`. Aquests pertanyen al paquet i la propera actualització els sobreescriurà. Clona'l, en canvi:

```
omarchy plugin clone omarchy.clock
```

Això copia tot el complement a `~/.config/omarchy/plugins/dhh.clock` (el teu nom d'usuari, no el meu), el reanomena a "My Clock", l'activa i fa que la shell passi de l'integrat a la teva còpia, conservant la posició i la configuració d'un giny de la barra existent. Afegeix `--edit` per obrir el nou directori al teu `$EDITOR` immediatament, que és el que fa per tu el _Setup > Plugins > Clone_ del menú.

El prefix del nom d'usuari fa que l'id del teu clon sigui teu, de manera que compartir-lo no col·lideix amb el de ningú altre. Tot allò que feia referència a `omarchy.clock` es redirigeix al teu clon, de manera que no cal actualitzar res més. I si en fas un embolic, `omarchy plugin remove dhh.clock` torna a posar l'integrat.

Desar un fitxer en qualsevol lloc de sota `~/.config/omarchy/plugins/` torna a carregar el complement automàticament, de manera que pots deixar l'editor obert i mirar com arriben els teus canvis.

## Escriure el teu propi complement

Un complement és un directori amb un `manifest.json` i una mica de QML, el llenguatge amb què s'escriuen les interfícies de Quickshell. El manifest declara `schemaVersion: 1`, un `id`, `name`, `version`, un o més `kinds`, i un objecte `entryPoints` que apunta al fitxer QML de cada tipus:

| Tipus | Què és |
|------|------------|
| `bar-widget` | Un component que la barra activa pot col·locar en una secció |
| `panel` | Una finestra flotant persistent o invocada |
| `overlay` | Una superposició a pantalla completa |
| `menu` | Una superfície de menú invocada |
| `service` | Un singleton sense interfície d'usuari, que s'executa en segon pla |
| `bar` | Una barra completa que substitueix la integrada |

Un complement pot declarar diversos tipus alhora: el complement multimèdia és alhora un `service` i un `bar-widget`. Els ginys de la barra reben un bloc `barWidget` addicional amb un nom visible, una categoria, un `defaultSection` opcional, i `allowMultiple`, que diu si té sentit tenir-ne més d'un a la barra. La majoria de ginys el posen a `false`; els separadors i els indicadors el posen a `true`.

Abans de publicar res, comprova-ho:

```
omarchy plugin validate ./my-plugin
```

Això executa les mateixes comprovacions que fa la shell en carregar: la versió de l'esquema, els camps obligatoris, un id que no estigui reservat, punts d'entrada que siguin camins relatius segurs i que existeixin de debò, un punt d'entrada per a cada tipus que hagis reclamat, i cap enllaç simbòlic enlloc dins de la carpeta.

Per al desenvolupament de complements, consulta la [referència de la shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i el [catàleg de complements propis](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Què poden fer i què no poden fer els complements de tercers

- Un complement de tercers rep una interfície limitada al seu propi servei i cicle de vida, sense accés directe als serveis d'autenticació. Els complements visuals continuen compartint l'escena QML de la shell, i tot el codi de complement s'executa amb tot allò a què pot arribar el teu compte d'usuari.
- Un clon d'un complement integrat conserva només les crides de configuració i d'interfície d'usuari que necessitava l'original.
- Una barra de substitució pot mostrar els ginys instal·lats, però un giny de tercers que depèn del seu propi servei en segon pla pot tenir-hi una funcionalitat reduïda, perquè la barra no té permís per sol·licitar el servei actiu d'un altre complement. Torna a la `omarchy.bar` integrada si un giny així necessita el seu servei company.

### Com es desa l'estat d'activació

L'estat d'activació viu a `~/.config/omarchy/shell.json`. Un complement de tercers està activat exactament quan el seu id apareix en algun lloc d'aquest fitxer: com a entrada de la disposició de la barra, com a entrada a `plugins[]`, o com a `bar.id`. Els complements integrats que no són ginys de la barra funcionen al revés: estan activats per defecte i només es desactiven si apareixen a `disabledPlugins[]`.

## Compartir el teu amb tothom

Un cop hagis fet alguna cosa que t'agradi, posa-la en un repositori git públic. Aquest és tot el mecanisme de distribució: llavors qualsevol pot executar `omarchy plugin add` contra el teu URL i tenir-lo funcionant en segons.

Per ajudar la gent a trobar-lo de debò, llista'l a [plugins.omarchy.org](https://plugins.omarchy.org). També és el primer lloc on mirar quan et preguntes si algú ja ha construït el giny que estàs a punt d'escriure. Fes-hi una ullada abans de començar!
