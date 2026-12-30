# Von Mac oder Windows kommen

Wenn du Jahre mit macOS oder Windows verbracht hast, kennen deine Finger hundert Dinge, von denen dein Gehirn vergessen hat, dass es sie je gelernt hat. Dieses Kapitel ist die Übersetzungsschicht: wohin diese Instinkte in Omarchy wandern. Die Funktionen selbst werden anderswo ausführlich behandelt. Das hier ist nur die Karte.

### Super ist das Zentrum von allem

Das gesamte Muskelgedächtnis, das du dir rund um Cmd oder die Windows-Taste aufgebaut hast, überträgt sich auf eine Taste: Super. Das ist die Windows-Taste auf einer PC-Tastatur, und sie ist der Anker für fast jeden Hotkey in Omarchy.

Dein Reflex zu Spotlight oder Raycast oder zum Startmenü wird zu `Super + Space`. Das öffnet das Omarchy-Menü, das Apps startet, Einstellungen ändert, Software installiert, den Bildschirm aufnimmt und so ziemlich alles andere auch tut. Fang einfach an zu tippen, um zu filtern. `Super + Alt + Space` zeigt jede App in einem Raster, so wie es Launchpad tut. Siehe [Fenster & Arbeitsbereiche](08-navigation.md).

### Keine Desktop-Symbole, und das Dock bleibt aus dem Weg

Es gibt keine Symbole, die du auf dem Desktop anordnen könntest. Es gibt ein Dock, aber es verbirgt sich, sobald ein Arbeitsbereich ein Fenster hat, bis du den Zeiger an seine Bildschirmkante schiebst (die untere, es sei denn, du verschiebst es). Siehe [das Dock](08-navigation.md#the-dock).

Apps starten über einen Hotkey oder über das Menü: `Super + Return` für das Terminal, `Super + Shift + Return` für den Browser und `Super + K` für eine Liste von allem, was zugeordnet ist.

Das einzige dauerhafte Stück UI ist [die obere Leiste](09-the-top-bar.md), die abdeckt, was früher die Menüleiste, die Taskleiste und das Notification Center für dich getan haben. Fast jedes Widget darauf tut bei Links-, Rechts- und Mittelklick etwas.

### Fenster platzieren sich selbst

Die größte Umstellung im Kopf: Du ziehst keine Fenster herum und rastest sie nicht in Bildschirmhälften ein. Öffne ein Fenster, und es nimmt den ganzen Bildschirm ein. Öffne ein zweites, und sie teilen ihn sich. Du fischst nie ein Fenster unter einem anderen hervor, weil Fenster sich nicht überlappen.

Wenn du wirklich ein schwebendes Fenster brauchst, schaltet `Super + T` das aktive Fenster aus dem Tiling heraus (und wieder zurück). Aber gib dem Tiling zuerst eine echte Chance. Es ist das Herz des Ganzen. [Fenster & Arbeitsbereiche](08-navigation.md) führt dich hindurch.

Arbeitsbereiche werden sich vertraut anfühlen: Sie sind macOS Spaces oder virtuelle Desktops von Windows, nur dass du sie tatsächlich benutzen wirst, weil `Super + 1/2/3/4` direkt zu einem springt und `Super + Shift + 1/2/3/4` das aktive Fenster dorthin schickt. Keine Animationsverzögerung, nur sofortige Sprünge. Das bedeutet, dass du vielleicht nicht einmal mehrere Monitore brauchst, falls du vorher daran gewöhnt warst.

### Kopieren und Einfügen funktionieren einfach

Auf dem Mac hattest du überall Cmd + C. Unter Windows hattest du überall Ctrl + C, außer im Terminal, wo es dein Programm beendet. Omarchy gibt dir `Super + C`, `Super + X` und `Super + V`, und sie funktionieren überall, auch im Terminal. Kein separater Reflex, den du für die Shell lernen musst.

Windows-Leute: Dein Verlauf der Zwischenablage mit Win + V lebt auf `Super + Ctrl + V`, und er hält Bilder ebenso wie Text. Siehe [Zwischenablage](11-unified-clipboard-history.md).

### Die Übersetzungstabelle

| Wonach du greifst | In Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Startmenü | `Super + Space`, das Omarchy-Menü |
| AirDrop | LocalSend, über `Super + Ctrl + S`. Siehe [Desktop-Apps](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` oder `Print Screen`. Siehe [Screenshots & Aufnahme](14-screenshots-recording.md) |
| Bildschirm in einem Anruf teilen | Starte es aus dem Anruf heraus, dann wähle einen Bildschirm, ein Fenster oder einen Bereich. Siehe [Bildschirmfreigabe](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Drucker & Scanner | _Print Settings_ im App-Raster (`Super + Alt + Space`). Siehe [wie füge ich einen Drucker hinzu?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Verlauf der Benachrichtigungen auf `Super + Shift + Alt + ,` |
| Time Machine (für das System) | Automatische [System-Snapshots](48-system-snapshots.md) bei jedem Update |
| App Store / einen Installer herunterladen | _Install_ im Menü, oder `omarchy pkg add`. Siehe [andere Pakete](17-other-packages.md) |
| Systemeinstellungen / Systemsteuerung | _Setup_ im Menü, das einfache Konfigurationsdateien bearbeitet. Siehe [Dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, auf `Super + Shift + F`. Siehe [Desktop-Apps](20-guis.md#files) |
| Safari / Edge | Google Chrome auf `Super + Shift + Return`; wähle einen anderen unter _Setup > Defaults > Browser_. Siehe [Browser](18-browsers.md) |
| Vorschau / Fotos | Omaview für Bilder, Video und Musik, Document Viewer für PDFs. Siehe [Desktop-Apps](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, auf `Super + Shift + N`; wähle einen anderen unter _Setup > Defaults > Editor_ |

### Manches ist wirklich anders

Viele Einstellungen leben in Textdateien, die du bearbeitest, nicht in Panels, durch die du dich klickst. Das klingt primitiv, bis du erkennst, dass es bedeutet, dass jede Anpassung gesehen, auf deinen nächsten Rechner kopiert und in Versionskontrolle gelegt werden kann. Das _Setup_-Menü setzt dich direkt in die richtige Datei und startet neu, was neu gestartet werden muss, wenn du fertig bist.

Updates kommen über einen Befehl, _Update > Omarchy_, der Omarchy selbst und jedes Paket auf dem System aktualisiert und vorher einen Snapshot nimmt. Keine Updater pro App, die dich zufällig nerven. Siehe [Updates](47-updates.md).

Software kommt von einem Paketmanager, nicht aus heruntergeladenen Installern. Siehe [andere Pakete](17-other-packages.md).

Und wenn du ein Fenster schließt, beendet sich die App tatsächlich. Es gibt kein macOS-Limbo, in dem das Programm ohne Fenster weiterläuft. `Super + W` (oder `Super + Q`, falls das das Fingergedächtnis ist, mit dem du angekommen bist) bedeutet weg.

### Auf Mac-Hardware

Omarchy läuft gut auf Intel Macs und auf M1, M2 und M3 Macs mit Omarchy for Apple Silicon. Siehe [Mac-Unterstützung](05-mac-support.md). Und die Tastatur ist freundlich zu dir: Omarchy ordnet nichts neu zu, und Linux behandelt die Command-Taste als Super, also sitzt Super genau dort, wo Cmd immer war. Dein Daumen wird den Umzug nicht bemerken.

### Gib dem Ganzen zwei Wochen

Die Instinkte übertragen sich schneller, als du denkst. Überfliege das Kapitel [Hotkeys](10-hotkeys.md) einmal, und wann immer dir eine Zuordnung nicht einfällt, drücke `Super + K`. Es zeigt dir alle. Das ist der einzige Hotkey, den du dir tatsächlich merken musst.
