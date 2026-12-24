# Shell-Plugins

Fast alles, was du auf dem Omarchy-Desktop siehst, ist ein Plugin: die obere Leiste und jedes Widget darauf, die Panels, die von ihr herunterklappen, die Vollbild-Overlays wie die Emoji-Auswahl und die Zwischenablageverwaltung, das Omarchy-Menü selbst, der Sperrbildschirm und die Hintergrunddienste, die deinen Akku im Blick behalten und deinen Bildschirm nachts wärmer machen. Sie alle laufen in einem einzigen langlebigen Programm namens `omarchy-shell`, das auf Quickshell aufbaut.

Das ist für dich wichtig, weil du dadurch Teile des Desktops abschalten, austauschen, von anderen erstellte hinzufügen oder deine eigenen schreiben kannst, ohne eine einzige Zeile von Omarchys Quellcode anzufassen.

Es gibt zwei Arten:

- **Integrierte Plugins** werden mit Omarchy ausgeliefert und liegen in `$OMARCHY_PATH/shell/plugins/`. Ihre IDs beginnen alle mit `omarchy.`, zum Beispiel `omarchy.clock`, `omarchy.network` und `omarchy.notifications`. Dieses Präfix ist reserviert, sodass kein fremdes Plugin es für sich beanspruchen kann.
- **Plugins von Drittanbietern** sind alles, was du selbst hinzufügst, deine eigenen Experimente oder etwas, das du online gefunden hast. Sie liegen in `~/.config/omarchy/plugins/` und erhalten eine stärker eingeschränkte Sicht auf die Shell als die integrierten.

## Sehen, was du hast

```
omarchy plugin list
```

Das gibt jedes Plugin mit seiner ID aus, ob es aktiviert ist, ob es integriert ist oder von einem Drittanbieter stammt, seine Arten und seinen Anzeigenamen. Füge `--json` hinzu, wenn du die Ausgabe an etwas anderes weitergeben willst.

## Sie ein- und ausschalten

Verwende _Setup > Plugins_ im Omarchy-Menü (`Super + Space`), das Enable, Disable, Add, Clone und Remove bietet, jeweils mit einer Auswahl, die nur die Plugins anbietet, die für diese Aktion sinnvoll sind. Oder vom Terminal aus:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Die Leiste selbst ist ein Plugin ohne Aus-Zustand. Es gibt immer genau eine Leiste, du ersetzt sie also, indem du eine andere aktivierst. Wo Widgets auf der Leiste sitzen, wird in [der oberen Leiste](09-the-top-bar.md) behandelt.

## Ein Plugin hinzufügen, das jemand anderes erstellt hat

Beginne bei [plugins.omarchy.org](https://plugins.omarchy.org), dem Marktplatz für Omarchy-Shell-Plugins. Ein Drittanbieter-Plugin ist einfach ein Git-Repo mit einer `manifest.json` in seinem Stammverzeichnis, du fügst also eines über seine URL hinzu, über _Setup > Plugins > Add Plugin_ oder das Terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bevor es irgendetwas tut, zeigt es dir die URL und bittet dich um Bestätigung. Nimm das ernst: Ein Plugin ist nicht in einer Sandbox isolierter Code, der in deinem Desktop läuft, mit allem, worauf dein Benutzerkonto zugreifen kann. Omarchy hält seine Authentifizierungsdienste außerhalb der Reichweite eines Drittanbieter-Plugins, aber das ist die einzige Mauer. Füge nur Repos hinzu, die du auszuführen bereit bist, und lies sie, bevor du sie aktivierst.

Ein Plugin hinzuzufügen kopiert nur Dateien. Es lädt das Repo herunter, prüft, ob es ein gültiges Plugin ist, verweigert die Installation, wenn ein anderes Plugin bereits dieselbe ID beansprucht, und verschiebt es nach `~/.config/omarchy/plugins/<id>/`. Es führt niemals etwas aus dem Plugin aus, führt niemals einen Installations-Hook aus und fragt niemals nach sudo. Ohne `--enable` fragt es, ob du es jetzt einschalten willst, und du kannst Nein sagen und zuerst den Code lesen.

Um anzugeben, wo ein Leisten-Widget hingeht, gib ihm eine Platzierung: `--section tray`, `--index 2` oder `--before`/`--after` ein anderes Widget. Dadurch wird es direkt dort eingeschaltet, ohne zu fragen.

### Aktualisieren

```
omarchy plugin update acme.weather
omarchy plugin update
```

Mit keiner ID aktualisiert es jedes Plugin, das du aus Git hinzugefügt hast. Es zeigt dir den Diff, bevor es ihn anwendet, verweigert die Aktualisierung, wenn du lokale Änderungen hast, an denen es nicht per Fast-Forward vorbeikommt, und macht sie rückgängig, wenn die neue Version die Validierung nicht besteht.

### Entfernen

```
omarchy plugin remove acme.weather
```

Das Entfernen deaktiviert das Plugin zuerst und löscht es dann, wenn es aus Git stammt (das Repo ist noch online), oder hebt seine Verknüpfung auf, wenn es ein Symlink ist. Ein von Hand erstellter Plugin-Ordner ohne Git-Repo wird stattdessen in ein mit einem Zeitstempel versehenes Backup innerhalb des Plugin-Verzeichnisses verschoben, statt direkt gelöscht zu werden.

## Ein integriertes Plugin klonen, um es zu ändern

Das ist mein Lieblingsteil. Wenn du ändern willst, wie sich ein integriertes Widget verhält, bearbeite nicht die Dateien unter `$OMARCHY_PATH`. Die gehören zum Paket, und das nächste Update überschreibt sie. Klone es stattdessen:

```
omarchy plugin clone omarchy.clock
```

Das kopiert das gesamte Plugin nach `~/.config/omarchy/plugins/dhh.clock` (dein Benutzername, nicht meiner), benennt es in „Meine Uhr“ um, aktiviert es und schaltet die Shell vom integrierten Plugin auf deine Kopie um, wobei Position und Einstellungen eines vorhandenen Leisten-Widgets erhalten bleiben. Füge `--edit` hinzu, um das neue Verzeichnis sofort in deinem `$EDITOR` zu öffnen, was das _Setup > Plugins > Clone Plugin_ des Menüs für dich tut.

Das Präfix mit dem Benutzernamen sorgt dafür, dass die ID deines Klons deine bleibt, sodass das Teilen nicht mit der von jemand anderem kollidiert. Alles, was auf `omarchy.clock` verwies, wird zu deinem Klon geleitet, sodass nichts anderes aktualisiert werden muss. Und wenn du es vermasselst, stellt `omarchy plugin remove dhh.clock` das integrierte Plugin wieder her.

Das Speichern einer Datei irgendwo unter `~/.config/omarchy/plugins/` lädt das Plugin automatisch neu, du kannst den Editor also offen lassen und zusehen, wie deine Änderungen landen.

## Deine eigenen schreiben

Ein Plugin ist ein Verzeichnis mit einer `manifest.json` und etwas QML, der Sprache, in der Quickshell-Oberflächen geschrieben werden. Das Manifest deklariert `schemaVersion: 1`, eine `id`, `name`, `version`, eine oder mehrere `kinds` und ein `entryPoints`-Objekt, das für jede Art auf die QML-Datei zeigt:

| Art | Was es ist |
|------|------------|
| `bar-widget` | Eine Komponente, die die aktive Leiste in einen Bereich einfügen kann |
| `panel` | Ein dauerhaftes oder aufgerufenes schwebendes Fenster |
| `overlay` | Ein Vollbild-Overlay |
| `menu` | Eine aufgerufene Menüoberfläche |
| `service` | Ein Singleton ohne Benutzeroberfläche, das im Hintergrund läuft |
| `bar` | Eine vollständige Leiste, die die integrierte ersetzt |

Ein Plugin kann mehrere Arten gleichzeitig deklarieren: Das Medien-Plugin ist sowohl ein `service` als auch ein `bar-widget`. Leisten-Widgets erhalten einen zusätzlichen `barWidget`-Block mit einem Anzeigenamen, einer Kategorie, einem optionalen `defaultSection` und `allowMultiple`, das angibt, ob es sinnvoll ist, mehr als eines davon auf der Leiste zu haben. Die meisten Widgets setzen es auf `false`; Abstandshalter und Indikatoren setzen es auf `true`.

Bevor du irgendetwas veröffentlichst, prüfe es:

```
omarchy plugin validate ./my-plugin
```

Das führt dieselben Prüfungen aus wie die Shell zur Ladezeit: die Schema-Version, die erforderlichen Felder, eine ID, die nicht reserviert ist, Einstiegspunkte, die sichere relative Pfade sind und tatsächlich existieren, einen Einstiegspunkt für jede beanspruchte Art und keine Symlinks irgendwo innerhalb des Ordners.

Für die Plugin-Entwicklung siehe die [Shell-Referenz](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) und den [Katalog der First-Party-Plugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Was Drittanbieter-Plugins tun können und was nicht

- Ein Drittanbieter-Plugin erhält eine auf seinen eigenen Dienst und Lebenszyklus beschränkte Schnittstelle, ohne direkten Zugriff auf Authentifizierungsdienste. Visuelle Plugins teilen sich weiterhin die QML-Szene der Shell, und der gesamte Plugin-Code läuft mit allem, worauf dein Benutzerkonto zugreifen kann.
- Ein Klon eines integrierten Plugins behält nur die Konfigurations- und UI-Aufrufe, die sein Original benötigte.
- Eine Ersatzleiste kann installierte Widgets anzeigen, aber ein Drittanbieter-Widget, das von seinem eigenen Hintergrunddienst abhängt, hat dort möglicherweise eine eingeschränkte Funktionalität, weil die Leiste den Live-Dienst eines anderen Plugins nicht anfordern darf. Wechsle zurück zur integrierten `omarchy.bar`, wenn ein solches Widget seinen Begleitdienst benötigt.

### Wie der Aktivierungszustand gespeichert wird

Der Aktivierungszustand liegt in `~/.config/omarchy/shell.json`. Ein Drittanbieter-Plugin ist genau dann aktiviert, wenn seine ID irgendwo in dieser Datei auftaucht: als Eintrag im Leisten-Layout, als Eintrag in `plugins[]` oder als `bar.id`. Bei integrierten Plugins, die keine Leisten-Widgets sind, ist es umgekehrt: Sie sind standardmäßig eingeschaltet und werden nur ausgeschaltet, indem sie in `disabledPlugins[]` aufgeführt werden.

## Deines mit der Welt teilen

Sobald du etwas erstellt hast, das dir gefällt, lege es in ein öffentliches Git-Repo. Das ist der gesamte Verteilungsmechanismus: Jeder kann dann `omarchy plugin add` mit deiner URL ausführen und es in wenigen Sekunden am Laufen haben.

Um Menschen zu helfen, es tatsächlich zu finden, trage es bei [plugins.omarchy.org](https://plugins.omarchy.org) ein. Das ist auch der erste Ort, an dem du nachsehen solltest, wenn du dich fragst, ob jemand das Widget, das du gerade schreiben willst, schon gebaut hat. Sieh dich dort um, bevor du anfängst!
