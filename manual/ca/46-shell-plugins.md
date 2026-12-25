# Plugins de la shell

Gairebé tot el que veus a l'escriptori d'Omarchy és un plugin: la barra superior i cada giny que hi ha, els panells que en despleguen, les superposicions a pantalla completa com el selector d'emoji i el gestor del porta-retalls, el menú d'Omarchy mateix, la pantalla de bloqueig i els serveis en segon pla que vigilen la teva bateria i t'escalfen la pantalla a la nit. Tots s'executen dins d'un únic programa de llarga durada anomenat `omarchy-shell`, construït sobre Quickshell.

Això t'importa perquè significa que pots desactivar parts de l'escriptori, substituir-les, afegir-ne que han fet altres persones o escriure les teves, sense tocar ni una línia del codi font d'Omarchy.

N'hi ha de dues menes:

- **Plugins integrats** vénen amb Omarchy i viuen a `$OMARCHY_PATH/shell/plugins/`. Els seus ids comencen tots per `omarchy.`, com `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Aquest prefix està reservat, de manera que el plugin de ningú més no el pot reclamar.
- **Plugins de tercers** són qualsevol cosa que afegeixis tu mateix, els teus propis experiments o alguna cosa que hagis trobat en línia. Viuen a `~/.config/omarchy/plugins/` i obtenen una vista més limitada de la shell que els integrats.

## Veure què tens

```
omarchy plugin list
```

Això imprimeix cada plugin amb el seu id, si està activat, si és integrat o de tercers, les seves menes i el seu nom visible. Afegeix `--json` si ho estàs passant a alguna altra cosa.

## Activar-los i desactivar-los

Utilitza _Setup > Plugins_ al menú d'Omarchy (`Super + Space`), que té Enable, Disable, Add, Clone i Remove, cadascun amb un selector que només ofereix els plugins que tenen sentit per a aquella acció. O des del terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barra mateixa és un plugin sense estat desactivat. Sempre hi ha exactament una barra, així que la substitueixes activant-ne una altra. On se situen els ginys a la barra es tracta a [la barra superior](09-the-top-bar.md).

## Afegir un plugin que ha fet algú altre

Comença a [plugins.omarchy.org](https://plugins.omarchy.org), el mercat de plugins de la shell d'Omarchy. Un plugin de tercers és simplement un repositori git amb un `manifest.json` a l'arrel, de manera que n'afegeixes un amb la seva URL, des de _Setup > Plugins > Add_ o des del terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Abans de fer res, et mostra la URL i et demana que ho confirmis. Pren-t'ho seriosament: un plugin és codi sense aïllament que s'executa dins del teu escriptori, amb tot allò a què pot arribar el teu compte d'usuari. Omarchy manté els seus serveis d'autenticació fora de l'abast d'un plugin de tercers, però aquesta és l'única barrera. Afegeix només repositoris que estiguis disposat a executar, i llegeix-los abans d'activar-los.

Afegir un plugin només copia fitxers. Descarrega el repositori, comprova que és un plugin vàlid, es nega si un altre plugin ja reclama el mateix id i el mou a `~/.config/omarchy/plugins/<id>/`. Mai no executa res del plugin, mai no executa un ganxo d'instal·lació i mai no demana sudo. Sense `--enable`, pregunta si el vols activat ara, i pots dir que no i anar a llegir el codi primer.

Per dir on va un giny de barra, dona-li una col·locació: `--section tray`, `--index 2` o `--before`/`--after` un altre giny. Això l'activa just allà, sense preguntar.

### Actualitzar

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sense id, actualitza tots els plugins que has afegit des de git. Et mostra el diff abans d'aplicar-lo, es nega a actualitzar si tens canvis locals que no pot avançar en fast-forward i fa marxa enrere si la nova versió no supera la validació.

### Eliminar

```
omarchy plugin remove acme.weather
```

L'eliminació desactiva primer el plugin i després l'esborra si venia de git (el repositori continua en línia) o el desenllaça si és un enllaç simbòlic. Una carpeta de plugin feta a mà sense repositori git es mou a una còpia de seguretat amb marca de temps dins del directori de plugins en lloc d'esborrar-se directament.

## Clonar un integrat per modificar-lo

Aquesta és la meva part preferida. Si vols canviar com es comporta un giny integrat, no editis els fitxers de sota `$OMARCHY_PATH`. Pertanyen al paquet i la propera actualització els sobreescriurà. Clona'l, en canvi:

```
omarchy plugin clone omarchy.clock
```

Això copia tot el plugin a `~/.config/omarchy/plugins/dhh.clock` (el teu nom d'usuari, no el meu), el reanomena a "My Clock", l'activa i canvia la shell de l'integrat a la teva còpia, mantenint la posició i la configuració d'un giny de barra existent. Afegeix `--edit` per obrir el nou directori al teu `$EDITOR` immediatament, que és el que fa per tu _Setup > Plugins > Clone_ del menú.

El prefix del nom d'usuari fa que l'id del teu clon sigui teu, de manera que compartir-lo no xoca amb el de ningú més. Tot allò que es referia a `omarchy.clock` es redirigeix al teu clon, de manera que no cal actualitzar res més. I si ho fas malbé, `omarchy plugin remove dhh.clock` torna a posar l'integrat.

Desar un fitxer en qualsevol lloc de sota `~/.config/omarchy/plugins/` recarrega el plugin automàticament, de manera que pots deixar l'editor obert i veure com arriben els teus canvis.

## Escriure'n un de teu

Un plugin és un directori amb un `manifest.json` i una mica de QML, el llenguatge amb què s'escriuen les interfícies de Quickshell. El manifest declara `schemaVersion: 1`, un `id`, `name`, `version`, una o més `kinds` i un objecte `entryPoints` que apunta al fitxer QML de cada mena:

| Tipus | Què és |
|------|------------|
| `bar-widget` | Un component que la barra activa pot col·locar en una secció |
| `panel` | Una finestra flotant persistent o convocada |
| `overlay` | Una superposició a pantalla completa |
| `menu` | Una superfície de menú convocada |
| `service` | Un singleton sense interfície gràfica |
| `bar` | Una barra completa que substitueix la integrada |

Un plugin pot declarar diverses menes alhora: el plugin de mitjans és alhora un `service` i un `bar-widget`. Els ginys de barra obtenen un bloc `barWidget` addicional amb un nom visible, una categoria, un `defaultSection` opcional i `allowMultiple`, que diu si té sentit tenir-ne més d'un a la barra. La majoria de ginys el posen a `false`; els separadors i els indicadors el posen a `true`.

Abans de publicar res, comprova-ho:

```
omarchy plugin validate ./my-plugin
```

Això executa les mateixes comprovacions que fa la shell en el moment de carregar: la versió de l'esquema, els camps obligatoris, un id que no estigui reservat, punts d'entrada que siguin rutes relatives segures i que existeixin de debò, un punt d'entrada per a cada mena que hagis reclamat i cap enllaç simbòlic enlloc dins de la carpeta.

Per al desenvolupament de plugins, consulta la [referència de la shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i el [catàleg de plugins propis](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Què poden i no poden fer els plugins de tercers

- Un plugin de tercers obté una interfície limitada al seu propi servei i cicle de vida, sense accés directe als serveis d'autenticació. Els plugins visuals continuen compartint l'escena QML de la shell, i tot el codi dels plugins s'executa amb tot allò a què pot arribar el teu compte d'usuari.
- Un clon d'un integrat manté només la configuració i les crides d'interfície d'usuari que necessitava l'original.
- Una barra de substitució pot mostrar ginys instal·lats, però un giny de tercers que depèn del seu propi servei en segon pla pot tenir una funcionalitat reduïda allà, perquè la barra no té permís per demanar el servei en directe d'un altre plugin. Torna a la `omarchy.bar` integrada si un giny com aquest necessita el seu servei company.

### Com s'emmagatzema l'estat d'activació

L'estat d'activació viu a `~/.config/omarchy/shell.json`. Un plugin de tercers està activat exactament quan el seu id apareix en algun lloc d'aquell fitxer: com a entrada de disposició de la barra, com a entrada a `plugins[]` o com a `bar.id`. Els plugins integrats que no són ginys de barra funcionen a l'inrevés: estan activats per defecte i només es desactiven si apareixen llistats a `disabledPlugins[]`.

## Compartir el teu amb el món

Un cop hagis fet alguna cosa que t'agradi, posa-la en un repositori git públic. Aquest és tot el mecanisme de distribució: qualsevol pot executar aleshores `omarchy plugin add` contra la teva URL i tenir-ho en funcionament en segons.

Per ajudar la gent a trobar-lo de debò, llista'l a [plugins.omarchy.org](https://plugins.omarchy.org). També és el primer lloc on mirar quan et preguntes si algú ja ha creat el giny que estàs a punt d'escriure. Navega-hi abans de començar!
