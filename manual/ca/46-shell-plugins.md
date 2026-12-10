# Plugins de la shell

Gairebé tot el que veus a l'escriptori d'Omarchy és un plugin: la barra superior i cada giny que hi ha, els panells que se'n despleguen, les superposicions a pantalla completa com el selector d'emojis i el gestor del porta-retalls, el mateix menú d'Omarchy, la pantalla de bloqueig i els serveis en segon pla que vigilen la bateria i t'escalfen la pantalla a la nit. Tots s'executen dins d'un únic programa de llarga durada anomenat `omarchy-shell`, basat en Quickshell.

Això t'importa perquè significa que pots desactivar peces de l'escriptori, substituir-les, afegir-ne que han fet altres persones o escriure les teves, sense tocar ni una línia del codi font d'Omarchy.

N'hi ha de dos tipus:

- **Plugins integrats** venen amb Omarchy i viuen a `$OMARCHY_PATH/shell/plugins/`. Els seus id comencen tots amb `omarchy.`, com `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Aquest prefix està reservat, així que el plugin de ningú més no el pot reclamar.
- **Plugins de tercers** són tot el que afegeixes tu mateix, els teus propis experiments o alguna cosa que has trobat en línia. Viuen a `~/.config/omarchy/plugins/`, i tenen una visió de la shell més limitada que els integrats.

## Veure què tens

```
omarchy plugin list
```

Això mostra tots els plugins amb el seu id, si està activat, si és integrat o de tercers, els seus tipus i el seu nom visible. Afegeix `--json` si ho vols passar a alguna altra cosa.

## Activar-los i desactivar-los

Fes servir _Configuració > Plugins_ al menú d'Omarchy (`Super + Space`), que té Activar, Desactivar, Afegir, Clonar i Eliminar, cadascun amb un selector que només ofereix els plugins que tenen sentit per a aquella acció. O des del terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra en si és un plugin sense estat desactivat. Sempre hi ha exactament una barra, així que la substitueixes activant-ne una altra. On se situen els ginys a la barra es tracta a [la barra superior](09-the-top-bar.md).

## Afegir un plugin que ha fet algú altre

Comença a [plugins.omarchy.org](https://plugins.omarchy.org), el mercat de plugins de la shell d'Omarchy. Un plugin de tercers és simplement un repositori git amb un `manifest.json` a l'arrel, així que n'afegeixes un amb el seu URL, des de _Configuració > Plugins > Afegir plugin_ o des del terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Abans de fer res, et mostra l'URL i et demana que ho confirmis. Pren-t'ho seriosament: un plugin és codi sense aïllament que s'executa dins del teu escriptori, amb tot el que el teu compte d'usuari pot assolir. Omarchy manté els seus serveis d'autenticació fora de l'abast d'un plugin de tercers, però aquesta és l'única barrera. Afegeix només repositoris que estiguis disposat a executar, i llegeix-los abans d'activar-los.

Afegir un plugin només copia fitxers. Descarrega el repositori, comprova que és un plugin vàlid, es nega si un altre plugin ja reclama el mateix id, i el mou a `~/.config/omarchy/plugins/<id>/`. Mai no executa res del plugin, mai no executa un ganxo d'instal·lació, i mai no demana sudo. Sense `--enable` et pregunta si el vols activat ara, i pots dir que no i anar a llegir el codi primer.

Per indicar on va un giny de la barra, dona-li una col·locació: `--section tray`, `--index 2`, o `--before`/`--after` un altre giny. Això l'activa just allà, sense preguntar.

### Actualitzar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sense cap id, actualitza tots els plugins que has afegit des de git. Et mostra el diff abans d'aplicar-lo, es nega a actualitzar si tens canvis locals que no pot avançar en fast-forward, i reverteix si la nova versió no supera la validació.

### Eliminar

```
omarchy plugin remove acme.weather
```

L'eliminació desactiva primer el plugin i després l'esborra si venia de git (el repositori continua en línia), o el desenllaça si és un enllaç simbòlic. Una carpeta de plugin feta a mà sense repositori git es mou a una còpia de seguretat amb marca de temps dins del directori de plugins en comptes d'esborrar-la del tot.

## Clonar un plugin integrat per modificar-lo

Aquesta és la meva part preferida. Si vols canviar com es comporta un giny integrat, no editis els fitxers de `$OMARCHY_PATH`. Pertanyen al paquet i la propera actualització els sobreescriurà. Clona'l, en comptes d'això:

```
omarchy plugin clone omarchy.clock
```

Això copia tot el plugin a `~/.config/omarchy/plugins/dhh.clock` (el teu nom d'usuari, no el meu), el reanomena a "My Clock", l'activa i canvia la shell del plugin integrat a la teva còpia, mantenint la posició i la configuració d'un giny de la barra existent. Afegeix `--edit` per obrir el nou directori al teu `$EDITOR` immediatament, que és el que fa per tu el _Configuració > Plugins > Clonar plugin_ del menú.

El prefix amb el nom d'usuari fa que l'id del teu clon sigui teu, així que compartir-lo no col·lideix amb el de ningú altre. Tot el que feia referència a `omarchy.clock` es redirigeix al teu clon, així que no cal actualitzar res més. I si ho fas tot un embolic, `omarchy plugin remove dhh.clock` torna a posar l'integrat.

Desar un fitxer en qualsevol lloc de `~/.config/omarchy/plugins/` recarrega el plugin automàticament, així que pots deixar l'editor obert i veure com arriben els teus canvis.

## Escriure el teu propi plugin

Un plugin és un directori amb un `manifest.json` i una mica de QML, el llenguatge en què estan escrites les interfícies de Quickshell. El manifest declara `schemaVersion: 1`, un `id`, `name`, `version`, un o diversos `kinds`, i un objecte `entryPoints` que apunta al fitxer QML de cada tipus:

| Tipus | Què és |
|------|------------|
| `bar-widget` | Un component que la barra activa pot col·locar en una secció |
| `panel` | Una finestra flotant persistent o invocada |
| `overlay` | Una superposició a pantalla completa |
| `menu` | Una superfície de menú invocada |
| `service` | Un singleton sense interfície d'usuari |
| `bar` | Una barra completa que substitueix la integrada |

Un plugin pot declarar diversos tipus alhora: el plugin de mitjans és alhora un `service` i un `bar-widget`. Els ginys de la barra reben un bloc `barWidget` addicional amb un nom visible, una categoria, un `defaultSection` opcional i `allowMultiple`, que indica si té sentit tenir-ne més d'un a la barra. La majoria de ginys el posen a `false`; els separadors i els indicadors el posen a `true`.

Abans de publicar res, comprova-ho:

```
omarchy plugin validate ./my-plugin
```

Això executa les mateixes comprovacions que fa la shell en carregar: la versió de l'esquema, els camps obligatoris, un id que no estigui reservat, punts d'entrada que siguin rutes relatives segures i que existeixin de debò, un punt d'entrada per a cada tipus que has declarat, i cap enllaç simbòlic enlloc dins de la carpeta.

Per al desenvolupament de plugins, consulta la [referència de la shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i el [catàleg de plugins propis](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Què poden i què no poden fer els plugins de tercers

- Un plugin de tercers rep una interfície limitada al seu propi servei i cicle de vida, sense accés directe als serveis d'autenticació. Els plugins visuals continuen compartint l'escena QML de la shell, i tot el codi dels plugins s'executa amb tot el que el teu compte d'usuari pot assolir.
- Un clon d'un plugin integrat conserva només les crides de configuració i d'UI que necessitava l'original.
- Una barra de substitució pot mostrar els ginys instal·lats, però un giny de tercers que depèn del seu propi servei en segon pla hi pot tenir una funcionalitat reduïda, perquè la barra no té permís per sol·licitar el servei actiu d'un altre plugin. Torna a la barra integrada `omarchy.bar` si un giny així necessita el seu servei complementari.

### Com es desa l'estat d'activació

L'estat d'activació viu a `~/.config/omarchy/shell.json`. Un plugin de tercers està activat exactament quan el seu id apareix en algun lloc d'aquest fitxer: com a entrada de la disposició de la barra, com a entrada a `plugins[]`, o com a `bar.id`. Els plugins integrats que no són ginys de la barra funcionen a l'inrevés: estan activats per defecte i només es desactiven si apareixen a `disabledPlugins[]`.

## Compartir el teu amb el món

Quan hagis fet alguna cosa que t'agradi, posa-la en un repositori git públic. Aquest és tot el mecanisme de distribució: llavors qualsevol pot executar `omarchy plugin add` amb el teu URL i tenir-ho funcionant en segons.

Per ajudar la gent a trobar-lo de debò, llista'l a [plugins.omarchy.org](https://plugins.omarchy.org). També és el primer lloc on mirar quan et preguntes si algú ja ha construït el giny que estàs a punt d'escriure. Fes-hi una ullada abans de començar!
