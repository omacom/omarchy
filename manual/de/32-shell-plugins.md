# Shell-Plugins

Der Omarchy-Desktop läuft als ein einziger langlebiger Quickshell-Prozess namens `omarchy-shell`, und fast alles, was du auf dem Bildschirm siehst, ist ein Plugin darin. Die Leiste ist ein Plugin. Ebenso die Panels, die von ihr herunterklappen, die Vollbild-Overlays wie die Emoji-Auswahl und der Zwischenablage-Manager, das Omarchy-Menü selbst, der Sperrbildschirm, der Polkit-Dialog und die kopflosen Dienste, die deinen Akku überwachen und deinen Bildschirm nachts aufwärmen.

Das ist nicht nur ein Implementierungsdetail. Es bedeutet, dass du Teile des Desktops abschalten, sie austauschen oder deine eigenen schreiben kannst, ohne eine Zeile von Omarchys Quellcode anzufassen.

Die First-Party-Plugins werden mit Omarchy ausgeliefert und liegen in `$OMARCHY_PATH/shell/plugins/`. Alles, was du selbst hinzufügst — deine eigenen Experimente oder etwas, das du auf GitHub gefunden hast — liegt in `~/.config/omarchy/plugins/`. Beide werden beim Start auf dieselbe Weise entdeckt, aber Built-ins erhalten vertrauenswürdige Shell-Schnittstellen, während Third-Party-Plugins eine begrenzte Schnittstelle erhalten, die auf ihren eigenen Dienst und Lebenszyklus beschränkt ist. Klone von Built-ins behalten nur die quellspezifische Konfiguration und die UI-Aufrufe, die für das ursprüngliche Verhalten nötig sind.

## Sehen, was du hast

```
omarchy plugin list
```

Das gibt jedes entdeckte Plugin mit seiner ID aus, ob es aktiviert ist, ob es First-Party oder Third-Party ist, seinen Arten und seinem Anzeigenamen. Füge `--json` hinzu, wenn du es an etwas anderes übergibst.

Plugin-IDs haben einen Namensraum. Die Built-ins beginnen alle mit `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — und dieser Namensraum ist reserviert, sodass ein Third-Party-Plugin ihn niemals beanspruchen kann.

## Sie ein- und ausschalten

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Oder nutze das Menü: _Setup > Plugins_ hat Enable, Disable, Add, Clone und Remove, jeweils mit einer Auswahl, die nur die Plugins anbietet, die für diese Aktion sinnvoll sind.

Der Aktivierungszustand wird in `~/.config/omarchy/shell.json` gespeichert, und die Regel unterscheidet sich leicht für die beiden Arten von Plugins. Ein Third-Party-Plugin ist genau dann aktiviert, wenn seine ID irgendwo in dieser Datei auftaucht — als Eintrag im Bar-Layout, als Eintrag in `plugins[]` oder als `bar.id`. First-Party-Plugins, die keine Bar-Widgets sind, sind andersherum: Sie sind standardmäßig an und werden nur ausgeschaltet, indem sie in `disabledPlugins[]` aufgeführt werden.

Ein vollständiges Bar-Plugin hat überhaupt keinen Aus-Zustand. Es gibt immer genau eine Leiste, also ersetzt du sie, indem du eine andere aktivierst. Die Platzierung von Bar-Widgets wird in [die obere Leiste](05-the-top-bar.md) behandelt.

## Ein Plugin aus git hinzufügen

Ein Third-Party-Plugin ist einfach ein Git-Repo mit einer `manifest.json` in seinem Wurzelverzeichnis.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bevor es irgendetwas tut, sagt es dir klar und deutlich, dass Plugins als beliebiger, nicht in einer Sandbox laufender Code innerhalb deines langlebigen Shell-Prozesses ausgeführt werden, zeigt dir die URL und bittet dich um Bestätigung. Nimm das ernst. Die Third-Party-Plugin-Schnittstelle gibt Authentifizierungsdienste nicht direkt frei, und eine Ersatzleiste erhält nur begrenzte Fähigkeiten für konfigurierte Nicht-Authentifizierungs-UI. Visuelle Plugins teilen sich weiterhin die QML-Szene der Shell und können gewöhnliche übergeordnete Objekte durchlaufen, während der gesamte Plugin-Code mit allem läuft, worauf dein Benutzerkonto zugreifen kann. Der Authentifizierungszustand wird separat geschützt, indem diese Dienste außerhalb des erreichbaren Host-Objektgraphen gehalten werden. Füge nur Repos hinzu, die du ausführen willst, und lies sie, bevor du sie aktivierst.

Eine Ersatzleiste kann installierte Widgets rendern, aber dienstgestützte Third-Party-Widgets haben dort möglicherweise eingeschränkte Funktionalität, weil die Leiste nicht das Live-Dienstobjekt eines anderen Plugins anfordern darf. Wechsle zurück zur eingebauten `omarchy.bar`, wenn ein solches Widget seinen Begleitdienst benötigt.

Anschließend klont es das Repo in ein Staging-Verzeichnis, validiert das Manifest, verweigert die Installation, wenn ein anderes Plugin diese ID bereits beansprucht, und verschiebt es nach `~/.config/omarchy/plugins/<id>/`. Ohne `--enable` fragt es, ob du es jetzt aktivieren willst, und du kannst Nein sagen und zuerst den Code lesen. Um anzugeben, wo ein Bar-Widget hingeht, gib ihm eine Platzierung — `--section tray`, `--index 2` oder `--before`/`--after` ein anderes Widget — wodurch es genau dort aktiviert wird, ohne weitere Fragen. Es führt niemals etwas aus dem Plugin aus, führt niemals einen Install-Hook aus und fragt niemals nach sudo — es klont Dateien, prüft das Manifest und schaltet ein Bit per IPC um.

Aktualisieren ist ein Fast-Forward-Pull desselben Checkouts:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ohne ID aktualisiert es jedes git-verwaltete Plugin, das du hast. Es zeigt dir den Diff vor dem Anwenden, verweigert die Aktualisierung, wenn du lokale Änderungen hast, an denen es nicht fast-forwarden kann, und macht ein Rollback, wenn die neue Revision die Validierung nicht besteht.

```
omarchy plugin remove acme.weather
```

Beim Entfernen wird das Plugin zuerst deaktiviert und dann gelöscht, wenn es ein Git-Checkout ist (das Repo ist noch upstream), oder die Verknüpfung wird aufgehoben, wenn es ein Symlink ist. Ein von Hand erstellter Plugin-Ordner ohne Git-Repo wird stattdessen in ein zeitgestempeltes Backup innerhalb des Plugin-Verzeichnisses verschoben, statt direkt gelöscht zu werden.

## Ein Built-in klonen, um es zu ändern

Das ist mein Lieblingsteil. Wenn du ändern willst, wie sich ein eingebautes Widget verhält, bearbeite nicht die Dateien unter `$OMARCHY_PATH` — diese gehören zum Paket und das nächste Update wird sie überschreiben. Klone es stattdessen:

```
omarchy plugin clone omarchy.clock
```

Das kopiert das gesamte Plugin nach `~/.config/omarchy/plugins/dhh.clock` (dein Benutzername, nicht meiner), benennt es in "My Clock" um, aktiviert es und schaltet die Shell vom Built-in zu deiner Kopie um — wobei die Position und die Einstellungen eines vorhandenen Bar-Widgets erhalten bleiben. Füge `--edit` hinzu, um das neue Verzeichnis sofort in deinem `$EDITOR` zu öffnen, was das Menü _Setup > Plugins > Clone Plugin_ für dich tut.

Das Benutzernamen-Präfix sorgt dafür, dass die ID deines Klons deine bleibt, sodass das Teilen nicht mit der von jemand anderem kollidiert. Aufrufe an die ursprüngliche Built-in-ID werden an deinen Klon weitergeleitet, sodass nichts, was auf `omarchy.clock` verwiesen hat, aktualisiert werden muss. Und wenn du Mist baust, stellt `omarchy plugin remove dhh.clock` das Built-in wieder her.

Das Speichern einer Datei irgendwo unter `~/.config/omarchy/plugins/` lädt den Plugin-Code automatisch neu, sodass du den Editor offen lassen und beobachten kannst, wie deine Änderungen landen.

## Deine eigenen schreiben

Ein Plugin ist ein Verzeichnis mit einer `manifest.json` und etwas QML. Das Manifest deklariert `schemaVersion: 1`, eine `id`, `name`, `version`, eine oder mehrere `kinds` und ein `entryPoints`-Objekt, das für jede Art auf die QML-Datei zeigt:

| Art | Was es ist |
|------|------------|
| `bar-widget` | Eine Komponente, die die aktive Leiste in einen Abschnitt einfügen kann |
| `panel` | Ein persistentes oder aufgerufenes schwebendes Fenster |
| `overlay` | Ein Vollbild-Overlay |
| `menu` | Eine aufgerufene Menüoberfläche |
| `service` | Ein kopfloses Singleton ohne UI |
| `bar` | Eine vollständige Leiste, die die eingebaute ersetzt |

Ein Plugin kann mehrere Arten gleichzeitig deklarieren — das Media-Plugin ist sowohl ein `service` als auch ein `bar-widget`. Bar-Widgets erhalten einen zusätzlichen `barWidget`-Block mit einem Anzeigenamen, einer Kategorie, einem optionalen `defaultSection` und `allowMultiple`, das angibt, ob es sinnvoll ist, mehr als eines auf der Leiste zu haben. Die meisten Widgets setzen es auf `false`; Abstandshalter und Indikatoren setzen es auf `true`.

Bevor du irgendetwas veröffentlichst, prüfe es:

```
omarchy plugin validate ./my-plugin
```

Das führt dieselben Prüfungen aus, die die Shell zur Ladezeit durchführt: die Schema-Version, die erforderlichen Felder, eine ID, die nicht reserviert ist, Einstiegspunkte, die sichere relative Pfade sind und tatsächlich existieren, einen Einstiegspunkt für jede von dir beanspruchte Art und keine Symlinks irgendwo innerhalb des Ordners.

Für die Plugin-Entwicklung siehe die [Shell-Referenz](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) und den [First-Party-Plugin-Katalog](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Deine mit der Welt teilen

Sobald du etwas gemacht hast, das dir gefällt, stelle es in ein öffentliches Git-Repo. Das ist der gesamte Verteilungsmechanismus — jeder kann dann `omarchy plugin add` mit deiner URL ausführen und es in Sekunden am Laufen haben.

Damit Leute es tatsächlich finden, trage es bei [plugins.omarchy.org](https://plugins.omarchy.org) ein. Das ist der Marktplatz für Omarchy-Shell-Plugins und der erste Ort, an dem du nachsehen solltest, wenn du dich fragst, ob jemand bereits das Widget gebaut hat, das du gerade schreiben willst. Durchsuche ihn, bevor du anfängst!
