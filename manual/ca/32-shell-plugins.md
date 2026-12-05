# Connectors de la shell

L'escriptori d'Omarchy s'executa com un únic procés Quickshell de llarga durada anomenat `omarchy-shell`, i gairebé tot el que veus a la pantalla és un connector a dins seu. La barra és un connector. També ho són els panells que en despleguen, les superposicions a pantalla completa com el selector d'emoji i el gestor del porta-retalls, el menú d'Omarchy mateix, la pantalla de bloqueig, el quadre de diàleg de polkit i els serveis sense interfície que vigilen la bateria i escalfen la pantalla a la nit.

Això no és només un detall d'implementació. Significa que pots desactivar peces de l'escriptori, canviar-les per unes altres o escriure'n de teves sense tocar ni una línia del codi font d'Omarchy.

Els connectors de primera part vénen amb Omarchy i es troben a `$OMARCHY_PATH/shell/plugins/`. Qualsevol cosa que hi afegeixis tu — els teus experiments o alguna cosa que hagis trobat a GitHub — es troba a `~/.config/omarchy/plugins/`. Tots dos es descobreixen de la mateixa manera en iniciar, però els integrats reben interfícies de la shell de confiança, mentre que els connectors de tercers reben una interfície limitada, restringida al seu propi servei i cicle de vida. Els clons dels integrats conserven només la configuració específica de l'origen i les crides a la UI necessàries per al comportament original.

## Veure què tens

```
omarchy plugin list
```

Això mostra tots els connectors descoberts amb el seu id, si està activat, si és de primera part o de tercers, els seus tipus i el seu nom visible. Afegeix-hi `--json` si ho has de passar a alguna altra cosa.

Els ids de connector tenen un espai de noms. Els integrats comencen tots amb `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — i aquest espai de noms està reservat, de manera que un connector de tercers no el pot reclamar mai.

## Activar-los i desactivar-los

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

O fes servir el menú: _Configuració > Connectors_ té Activar, Desactivar, Afegir, Clonar i Eliminar, cadascun amb un selector que només ofereix els connectors que tenen sentit per a aquella acció.

L'estat d'activació es desa a `~/.config/omarchy/shell.json`, i la regla difereix lleugerament entre els dos tipus de connector. Un connector de tercers està activat exactament quan el seu id apareix en algun lloc d'aquell fitxer — com una entrada de la disposició de la barra, com una entrada de `plugins[]` o com a `bar.id`. Els connectors de primera part que no són ginys de la barra funcionen a l'inrevés: estan activats per defecte i només es desactiven si apareixen a `disabledPlugins[]`.

Un connector de barra completa no té cap estat desactivat. Sempre hi ha exactament una barra, de manera que el substitueixes activant-ne una altra. La col·locació dels ginys de la barra es tracta a [la barra superior](05-the-top-bar.md).

## Afegir un connector des de git

Un connector de tercers és simplement un repositori git amb un `manifest.json` a l'arrel.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Abans de fer res, t'indica clarament que els connectors s'executen com a codi arbitrari, sense aïllament, dins del teu procés de shell de llarga durada, et mostra l'URL i et demana que ho confirmis. Pren-t'ho seriosament. La interfície dels connectors de tercers no exposa directament els serveis d'autenticació, i una barra de substitució rep només capacitats limitades per a la UI configurada que no sigui d'autenticació. Els connectors visuals continuen compartint l'escena QML de la shell i poden recórrer els objectes pare ordinaris, mentre que tot el codi dels connectors s'executa amb tot allò a què pot accedir el teu compte d'usuari. L'estat d'autenticació es protegeix per separat mantenint aquests serveis fora del graf d'objectes amfitrió accessible. Afegeix només repositoris que estiguis disposat a executar, i llegeix-los abans d'activar-los.

Una barra de substitució pot renderitzar els ginys instal·lats, però els ginys de tercers basats en serveis hi poden tenir una funcionalitat reduïda perquè la barra no té permís per demanar l'objecte de servei actiu d'un altre connector. Torna a la integrada `omarchy.bar` si un giny així necessita el seu servei complementari.

Després clona el repositori en un directori provisional, valida el manifest, rebutja la instal·lació si un altre connector ja reclama aquell id i el mou a `~/.config/omarchy/plugins/<id>/`. Sense `--enable` et pregunta si el vols activat ara, i pots dir que no i anar a llegir el codi primer. Per indicar on va un giny de la barra, dona-li una ubicació — `--section tray`, `--index 2` o `--before`/`--after` d'un altre giny — i s'activa just allà, sense fer preguntes. Mai no executa res del connector, mai no executa un hook d'instal·lació i mai no demana sudo — clona fitxers, comprova el manifest i canvia un bit per IPC.

Actualitzar és fer un pull amb fast-forward d'aquella mateixa còpia de treball:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sense cap id, actualitza tots els connectors gestionats amb git que tinguis. Et mostra el diff abans d'aplicar-lo, rebutja l'actualització si tens canvis locals que no pot superar amb fast-forward i fa marxa enrere si la nova revisió no supera la validació.

```
omarchy plugin remove acme.weather
```

L'eliminació desactiva primer el connector i després l'esborra si és una còpia de treball de git (el repositori continua sent a l'origen) o el desenllaça si és un enllaç simbòlic. Una carpeta de connector feta a mà sense repositori git es mou a una còpia de seguretat amb marca de temps dins del directori de connectors en lloc d'esborrar-se directament.

## Clonar un connector integrat per modificar-lo

Aquesta és la meva part preferida. Si vols canviar com es comporta un giny integrat, no editis els fitxers de sota de `$OMARCHY_PATH` — pertanyen al paquet i la propera actualització els sobreescriurà. Clona'l:

```
omarchy plugin clone omarchy.clock
```

Això copia tot el connector a `~/.config/omarchy/plugins/dhh.clock` (el teu nom d'usuari, no el meu), el reanomena a "El meu rellotge", l'activa i canvia la shell de l'integrat a la teva còpia — mantenint la posició i la configuració d'un giny de la barra existent. Afegeix-hi `--edit` per obrir de seguida el nou directori amb el teu `$EDITOR`, que és el que fa per tu el menú _Configuració > Connectors > Clona un connector_.

El prefix del nom d'usuari fa que l'id del teu clon sigui teu, de manera que compartir-lo no col·lideix amb el de ningú altre. Les crides fetes a l'id integrat original es redirigeixen al teu clon, de manera que no cal actualitzar res que fes referència a `omarchy.clock`. I si ho fas tot un embolic, `omarchy plugin remove dhh.clock` torna a posar l'integrat.

Desar un fitxer en qualsevol lloc de sota de `~/.config/omarchy/plugins/` torna a carregar automàticament el codi del connector, de manera que pots deixar l'editor obert i veure com arriben els teus canvis.

## Escriure el teu

Un connector és un directori amb un `manifest.json` i una mica de QML. El manifest declara `schemaVersion: 1`, un `id`, `name`, `version`, un o diversos `kinds` i un objecte `entryPoints` que apunta al fitxer QML de cada tipus:

| Tipus | Què és |
|------|------------|
| `bar-widget` | Un component que la barra activa pot col·locar en una secció |
| `panel` | Una finestra flotant persistent o invocada |
| `overlay` | Una superposició a pantalla completa |
| `menu` | Una superfície de menú invocada |
| `service` | Un singleton sense interfície i sense UI |
| `bar` | Una barra completa que substitueix la integrada |

Un connector pot declarar diversos tipus alhora — el connector multimèdia és tant un `service` com un `bar-widget`. Els ginys de la barra reben un bloc `barWidget` addicional amb un nom visible, una categoria, un `defaultSection` opcional i `allowMultiple`, que indica si té sentit tenir-ne més d'un a la barra. La majoria de ginys el posen a `false`; els separadors i els indicadors el posen a `true`.

Abans de publicar res, comprova-ho:

```
omarchy plugin validate ./my-plugin
```

Això executa les mateixes comprovacions que fa la shell en carregar: la versió de l'esquema, els camps obligatoris, un id que no estigui reservat, punts d'entrada que siguin camins relatius segurs i que existeixin de debò, un punt d'entrada per a cada tipus que hagis reclamat i cap enllaç simbòlic enlloc dins de la carpeta.

Per al desenvolupament de connectors, consulta la [referència de la shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i el [catàleg de connectors de primera part](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Compartir el teu amb el món

Quan hagis fet alguna cosa que t'agradi, posa-la en un repositori git públic. Aquest és tot el mecanisme de distribució — llavors qualsevol pot executar `omarchy plugin add` amb el teu URL i tenir-ho funcionant en segons.

Per ajudar la gent a trobar-lo de debò, llista'l a [plugins.omarchy.org](https://plugins.omarchy.org). Aquest és el mercat de connectors de la shell d'Omarchy, i és el primer lloc on mirar quan et preguntes si algú ja ha creat el giny que estàs a punt d'escriure. Fes-hi una ullada abans de començar!
