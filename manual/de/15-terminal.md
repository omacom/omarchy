# Terminal

[Foot](https://codeberg.org/dnkl/foot) ist das Standardterminal für Omarchy. Es ist schnell, leichtgewichtig und selbst mit alten Computern kompatibel. Es unterstützt jedoch keine nativen Tabs oder Splits.

Wenn du Tmux verwendest, stört dich das vielleicht nicht, aber wenn nicht, unterstützen wir auch _Alacritty_, _Ghostty_ und _Kitty_ vollständig als Optionen. Wähle deine bevorzugte Option unter _Installieren > Terminal_ im Omarchy-Menü.

Du startest ein neues Terminal mit `Super + Return`. (Diese Tastenkombination zeigt automatisch auf das Terminal, das du über _Installieren > Terminal_ installiert hast, und du kannst unter _Einrichtung > Standardwerte > Terminal_ zwischen installierten Terminals wechseln.)

## Tmux

Tmux bietet eine konsistente, programmierbare Oberfläche für Panes, Fenster (auch Tabs genannt) und wiederaufnehmbare Sessions, unabhängig von deinem Terminal. Es funktioniert sogar auf Remote-Hosts, sodass du denselben Ansatz verwenden kannst, wenn du dich per SSH auf einen Server verbindest.

`Super + Alt + Return` öffnet Tmux in einem neuen Terminal. Beim ersten Mal startet es eine Session namens Work; da Tmux ein persistenter Prozess ist, beendet das Schließen dieses Terminals sie nicht, und dieselbe Tastenkombination bringt dich direkt wieder hinein. Drücke `Ctrl + Space` (die sogenannte Prefix-Taste) und dann `s`, um alle deine aktiven Sessions zu sehen.

Omarchy wird mit einer ergonomisch optimierten Tmux-Konfiguration ausgeliefert, die viele Tastenkombinationen zum Lernen mitbringt, also halte [den Spickzettel griffbereit](07-hotkeys.md#tmux).

## Tmux-Layout-Funktionen

Da Tmux programmierbar ist, können wir Funktionen verwenden, um Layouts zu erstellen. Omarchy wird mit vier verschiedenen Funktionen für gängige Entwickler-Layouts ausgeliefert.

`tdl [agent]` startet eine dreigeteilte, IDE-ähnliche Oberfläche mit deinem Editor auf der linken Seite, deinem gewählten AI-Agenten auf der rechten Seite (wie `c` für opencode oder `cx` für Claude oder `codex` für OpenAI) und dann einem Terminal unten. Der Editor ist das, worauf `$EDITOR` zeigt, also wähle zuerst Neovim (oder einen anderen Terminal-Editor) unter _Einrichtung > Standardwerte > Editor_; Plain, die Standardeinstellung bei neuen Installationen, öffnet sich in einem eigenen Fenster statt in der Pane.

Also würde `tdl c` dies starten (oder einfach `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Du kannst auch einen zweiten Agenten mit `tdl c cx` starten (opencode + claude) (oder einfach `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Es gibt auch `tds`, das ein viergeteiltes Quadrat mit Neovim oben links, einem Live-Diff-Watcher oben rechts, einem Terminal unten links und opencode unten rechts startet. Es benötigt Hunk aus _Installieren > CLI_ und OpenCode aus _Installieren > AI > CLI_.

Du kannst diese Layout-Konfiguration auch für jedes Unterverzeichnis im aktuellen Verzeichnis mit `tdlm [agent]` starten und dann mit `alt + 1/2/3/4/5/...` navigieren:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Schließlich kannst du mit `tsl [panes] [command]` einen Schwarm von Agenten starten. So gibt dir `tsl 4 c` ein viergeteiltes Raster aus opencode-Agenten:

 ![tmux-tsl](images/tmux-tsl.webp)
