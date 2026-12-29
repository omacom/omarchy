# Terminal

Das Terminal ist der Ort, an dem du Befehle eingibst, und in Omarchy wirst du es viel benutzen. Du startest ein neues mit `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) ist das Standardterminal für Omarchy. Es ist schnell, leichtgewichtig und sogar mit alten Computern kompatibel. Es unterstützt jedoch keine nativen Tabs oder Splits.

Wenn du [Tmux](#tmux) benutzt, stört dich das vielleicht nicht, aber falls nicht, unterstützt Omarchy auch _Alacritty_, _Ghostty_ und _Kitty_ vollständig als Optionen. Wähle deine bevorzugte Option unter _Install > Terminal_ im Omarchy-Menü. `Super + Return` zeigt automatisch auf das Terminal, das du auf diesem Weg installiert hast, und du kannst unter _Setup > Defaults > Terminal_ zwischen installierten Terminals wechseln.

## Tmux

Tmux teilt ein Terminal in Panes und Fenster (auch Tabs genannt) und lässt sie in einer Session weiterlaufen, nachdem du das Terminal geschlossen hast. Es funktioniert unabhängig von deinem Terminal immer gleich, und sogar auf Remote-Hosts, sodass du beim SSH-Zugriff auf einen Server denselben Ansatz verwenden kannst.

`Super + Alt + Return` öffnet Tmux in einem frischen Terminal. Beim ersten Mal startet es eine Session namens Work. Das Schließen dieses Terminals beendet die Session nicht, und dieselbe Tastenkombination bringt dich direkt wieder dorthin zurück.

Die meisten Tmux-Tastenkombinationen beginnen mit der Prefix-Taste: Drücke `Ctrl + Space`, lasse los und drücke dann die nächste Taste. So zeigt dir `Ctrl + Space` und dann `s` alle deine aktiven Sessions.

Omarchy wird mit einer ergonomisch optimierten Tmux-Konfiguration ausgeliefert, die viele Tastenkombinationen zum Lernen mitbringt, also halte [den Spickzettel griffbereit](10-hotkeys.md#tmux) (`Super + Alt + K` zeigt ihn auf dem Bildschirm).

## Tmux-Layout-Funktionen

Da Tmux programmierbar ist, kann ein einziger Befehl ein ganzes Layout aufbauen. Omarchy wird mit vier Funktionen für gängige Entwickler-Layouts ausgeliefert. Führe sie innerhalb einer Tmux-Session aus. Die Kurzliste steht in den [Shell-Funktionen](28-shell-functions.md#dev-layouts).

`tdl [agent]` startet eine dreigeteilte, IDE-ähnliche Oberfläche mit deinem Editor auf der linken Seite, deinem gewählten [KI-Agenten](32-ai.md) auf der rechten Seite (wie `c` für opencode oder `cx` für Claude oder `codex` für OpenAI) und dann einem Terminal am unteren Rand.

Der Editor ist das, worauf `$EDITOR` zeigt, also wähle zuerst Neovim (oder einen anderen Terminal-Editor) unter _Setup > Defaults > Editor_. Plain, die Standardeinstellung bei Neuinstallationen, öffnet sich in einem eigenen Fenster statt im Pane.

So würde `tdl c` dies starten (oder einfach `ic`):

![Das tdl-Layout: Editor auf der linken Seite, ein Agent auf der rechten Seite und ein Terminal am unteren Rand](images/tmux-tdl.webp)

Du kannst auch einen zweiten Agenten mit `tdl c cx` (opencode + claude) starten (oder einfach `icx`):

![Das tdl-Layout mit zwei Agenten übereinander gestapelt auf der rechten Seite](images/tmux-tdl2.webp)

Es gibt auch `tds`, das ein viergeteiltes Quadrat startet, mit Neovim oben links, einem Live-Diff-Watcher oben rechts, einem Terminal unten links und opencode unten rechts. Es benötigt Hunk aus _Install > CLI_ und OpenCode aus _Install > AI > CLI_.

Du kannst diese Layout-Konfiguration auch für jedes Unterverzeichnis im aktuellen Verzeichnis mit `tdlm [agent]` starten und dann mit `Alt + 1/2/3/4/5/...` navigieren:

![Das tdlm-Layout mit einem Tmux-Fenster pro Projektordner](images/tmux-tdlm.webp)

Schließlich kannst du mit `tsl [panes] [command]` einen Schwarm von Agenten starten. So gibt dir `tsl 4 c` ein viergeteiltes Raster aus opencode-Agenten:

![Das tsl-Layout mit vier Agenten in einem Raster](images/tmux-tsl.webp)
