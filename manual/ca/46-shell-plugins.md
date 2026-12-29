# Connectors de la shell

Gairebé tot el que veus a l'escriptori d'Omarchy és un connector: la barra superior i cada giny que hi ha, els panells que se'n despleguen, les superposicions a pantalla completa com el selector d'emojis i el gestor del porta-retalls, el mateix menú d'Omarchy, la pantalla de bloqueig i els serveis en segon pla que vigilen la bateria i escalfen la pantalla a la nit. Tots s'executen dins d'un únic programa de llarga durada anomenat `omarchy-shell`, construït sobre Quickshell.

Això t'importa perquè significa que pots desactivar peces de l'escriptori, substituir-les, afegir-ne de fetes per altra gent o escriure les teves pròpies, sense tocar ni una línia del codi font d'Omarchy.

N'hi ha de dos tipus:

- **Connectors integrats**: s'inclouen amb Omarchy i viuen a `$OMARCHY_PATH/shell/plugins/`. Tots els seus identificadors comencen per `omarchy.`, com `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Aquest prefix està reservat, així que el connector de ningú més el pot reclamar.
- **Connectors de tercers**: són tot allò que afegeixes tu mateix, els teus propis experiments o alguna cosa que has trobat en línia. Viuen a `~/.config/omarchy/plugins/` i reben una vista de la shell més limitada que els integrats.

## Veure què tens

```
omarchy plugin list
```

Això imprimeix cada connector amb el seu identificador, si està activat, si és integrat o de tercers, els seus tipus i el seu nom visible. Afegeix `--json` si ho vols passar a alguna altra cosa.

## Activar-los i desactivar-los

Fes servir _Configuració > Connectors_ al menú d'Omarchy (`Super + Space`), que té Activar, Desactivar, Afegir, Clonar i Eliminar, cadascuna amb un selector que només ofereix els connectors que tenen sentit per a aquella acció. O des del terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra en si és un connector sense estat desactivat. Sempre hi ha exactament una barra, així que la substitueixes activant-ne una altra. On se situen els ginys a la barra s'explica a [la barra superior](09-the-top-bar.md).

Les sol·licituds d'autorització de l'escriptori d'Omarchy (Polkit) necessiten la pantalla de bloqueig per confirmar que estàs desbloquejat. Si desactives `omarchy.lock` sense un substitut que funcioni, l'escriptori rebutja les sol·licituds sense mostrar cap sol·licitud, fins i tot mentre estàs fent servir l'escriptori. Executa `omarchy plugin enable omarchy.lock` i torna a provar l'acció. Això no canvia com funciona `sudo` en un terminal.

## Afegir un connector fet per algú altre

Comença per [plugins.omarchy.org](https://plugins.omarchy.org), el mercat de connectors de la shell d'Omarchy. Un connector de tercers és simplement un repositori git amb un `manifest.json` a l'arrel, així que n'afegeixes un amb el seu URL, des de _Configuració > Connectors > Afegir_ o des del terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Abans de fer res, et mostra l'URL i et demana que ho confirmis. Pren-t'ho seriosament: un connector és codi sense aïllament que s'executa dins del teu escriptori, amb tot allò a què pot arribar el teu compte d'usuari. Omarchy manté els seus serveis d'autenticació fora de l'abast d'un connector de tercers, però aquesta és l'única barrera. Afegeix només repositoris que estiguis disposat a executar, i llegeix-los abans d'activar-los.

Afegir un connector només copia fitxers. Descarrega el repositori, comprova que és un connector vàlid, es nega si un altre connector ja reclama el mateix identificador i el mou a `~/.config/omarchy/plugins/<id>/`. Mai executa res del connector, mai executa un ganxo d'instal·lació i mai demana sudo. Sense `--enable` et pregunta si el vols activat ara, i pots dir que no i anar a llegir el codi primer.

Per indicar on va un giny de la barra, dona-li una ubicació: `--section tray`, `--index 2`, o `--before`/`--after` un altre giny. Això l'activa just allà, sense preguntar.

### Actualitzar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sense cap identificador, actualitza tots els connectors que has afegit des de git. Et mostra el diff abans d'aplicar-lo, es nega a actualitzar si tens canvis locals que no pot superar amb un fast-forward, i fa marxa enrere si la nova versió no supera la validació.

### Eliminar

```
omarchy plugin remove acme.weather
```

L'eliminació desactiva primer el connector i després l'esborra si venia de git (el repositori continua en línia), o el desenllaça si és un enllaç simbòlic. Una carpeta de connector feta a mà sense cap repositori git es mou a una còpia de seguretat amb marca de temps dins del directori de connectors en lloc de ser esborrada directament.

## Clonar un connector integrat per modificar-lo

Aquesta és la meva part preferida. Si vols canviar com es comporta un giny integrat, no editis els fitxers de sota `$OMARCHY_PATH`. Aquells pertanyen al paquet i la propera actualització els sobreescriurà. Clona'l, en canvi:

```
omarchy plugin clone omarchy.clock
```

Això copia tot el connector a `~/.config/omarchy/plugins/dhh.clock` (el teu nom d'usuari, no el meu), el reanomena a "My Clock", l'activa i canvia la shell de l'integrat a la teva còpia, mantenint la posició i la configuració d'un giny de la barra existent. Afegeix `--edit` per obrir el nou directori al teu `$EDITOR` immediatament, que és el que fa per tu _Configuració > Connectors > Clonar_ del menú.

El prefix amb el nom d'usuari fa que l'identificador del teu clon sigui teu, així que compartir-lo no col·lisiona amb el de ningú més. Tot allò que feia referència a `omarchy.clock` es redirigeix al teu clon, així que no cal actualitzar res més. I si ho fas malbé, `omarchy plugin remove dhh.clock` torna a posar l'integrat.

Desar un fitxer en qualsevol lloc de sota `~/.config/omarchy/plugins/` recarrega el connector automàticament, així que pots deixar l'editor obert i veure com arriben els teus canvis.

## Escriure el teu propi

Un connector és un directori amb un `manifest.json` i una mica de QML, el llenguatge en què estan escrites les interfícies de Quickshell. El manifest declara `schemaVersion: 1`, un `id`, `name`, `version`, un o més `kinds`, i un objecte `entryPoints` que apunta al fitxer QML de cada tipus:

| Tipus | Què és |
|------|------------|
| `bar-widget` | Un component que la barra activa pot deixar anar en una secció |
| `panel` | Una finestra flotant persistent o convocada |
| `overlay` | Una superposició a pantalla completa |
| `menu` | Una superfície de menú convocada |
| `service` | Un singleton sense interfície gràfica i sense interfície d'usuari |
| `bar` | Una barra completa que substitueix la integrada |

Un connector pot declarar diversos tipus alhora: el connector de multimèdia és tant un `service` com un `bar-widget`. Els ginys de la barra reben un bloc `barWidget` addicional amb un nom visible, una categoria, un `defaultSection` opcional i `allowMultiple`, que indica si té sentit tenir-ne més d'un a la barra. La majoria de ginys el posen a `false`; els separadors i els indicadors el posen a `true`.

Abans de publicar res, comprova-ho:

```
omarchy plugin validate ./my-plugin
```

Això executa les mateixes comprovacions que fa la shell en carregar: la versió de l'esquema, els camps obligatoris, un identificador que no estigui reservat, punts d'entrada que siguin rutes relatives segures i que existeixin de veritat, un punt d'entrada per a cada tipus que hagis declarat, i cap enllaç simbòlic enlloc dins de la carpeta.

Per al desenvolupament de connectors, consulta la [referència de la shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i el [catàleg de connectors de primera part](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Què poden i què no poden fer els connectors de tercers

- Un connector de tercers rep una interfície limitada al seu propi servei i cicle de vida, sense accés directe als serveis d'autenticació. Els connectors visuals continuen compartint l'escena QML de la shell, i tot el codi dels connectors s'executa amb tot allò a què pot arribar el teu compte d'usuari.
- Un clon d'un connector integrat conserva només la configuració i les crides d'interfície d'usuari que necessitava l'original.
- Una barra de substitució pot mostrar els ginys instal·lats, però un giny de tercers que depèn del seu propi servei en segon pla pot tenir-hi una funcionalitat reduïda, perquè la barra no té permís per sol·licitar el servei actiu d'un altre connector. Torna a la `omarchy.bar` integrada si un giny com aquest necessita el seu servei complementari.

### Com es desa l'estat d'activació

L'estat d'activació viu a `~/.config/omarchy/shell.json`. Un connector de tercers està activat exactament quan el seu identificador apareix en algun lloc d'aquest fitxer: com a entrada de la disposició de la barra, com a entrada a `plugins[]`, o com a `bar.id`. Els connectors integrats que no són ginys de la barra funcionen al revés: estan activats per defecte i només es desactiven si apareixen a `disabledPlugins[]`.

## Compartir el teu amb el món

Un cop hagis fet alguna cosa que t'agradi, posa-la en un repositori git públic. Aquest és tot el mecanisme de distribució: llavors qualsevol pot executar `omarchy plugin add` contra el teu URL i tenir-ho funcionant en segons.

Per ajudar la gent a trobar-lo de debò, llista'l a [plugins.omarchy.org](https://plugins.omarchy.org). També és el primer lloc on mirar quan et preguntes si algú ja ha construït el giny que estàs a punt d'escriure. Fulleja'l abans de començar!
