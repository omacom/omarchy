# Terminal-Apps

Eine TUI (terminal user interface) ist eine Vollbild-App, die im Terminal läuft und über die Tastatur gesteuert wird. Omarchy setzt auf sie, weil sie schnell sind, deinem Theme folgen und über SSH genauso funktionieren. Diese hier sind bereits installiert.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) ist eine wunderbare Alternative zu so etwas wie der Anwendung GitHub Desktop und läuft im Terminal.

Du kannst es direkt ausführen, indem du in ein beliebiges von Git verwaltetes Verzeichnis gehst und `lazygit` ausführst. Oder du kannst es in [Neovim](30-neovim.md) ausführen, wo es mit `Space G G` gestartet werden kann.

Mit `Tab` hüpfst du zwischen den verschiedenen Bereichen hin und her. Im Bereich Files wählst du mit `Space` Dateien zum Stagen aus, und dann kannst du mit `c` einen neuen Commit erstellen. Mit `?` siehst du alle verfügbaren Befehle.

## Btop

[Btop](https://github.com/aristocratos/btop) ist ein wunderschöner Ressourcenmanager, der Speicher-, CPU-, Festplatten- und Netzwerkauslastung anzeigt. Er listet auch alle aktiven Prozesse auf und erlaubt dir, sie zu verwalten.

Omarchy nennt ihn Activity Monitor (den Task Manager, wenn du von Windows kommst), und du startest ihn über den App-Launcher oder mit `Super + Shift + T`. Er öffnet sich als schwebendes Fenster, das du mit `Super + T` kacheln kannst.

## Herdr

[Herdr](https://herdr.dev) ist ein Terminal-Workspace-Manager, gemacht für den Betrieb von Coding-[Agenten](32-ai.md). Er gibt dir Workspaces, Tabs und Bereiche und hält sie alle in einer persistenten Sitzung am Laufen, von der du dich trennen und zu der du später zurückkehren kannst, ganz ähnlich wie [Tmux](25-terminal.md#tmux).

Du startest ihn (oder verbindest dich erneut mit deiner bestehenden Sitzung) über den App-Launcher oder mit `Super + Ctrl + Return`. Omarchy liefert eine Herdr-Konfiguration aus, die seine Tmux-Konfiguration widerspiegelt, also ist die Prefix-Taste auch hier `Ctrl + Space`. Du kannst alle Hotkeys mit `Super + Ctrl + K` durchsuchen.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) zeigt Systeminformationen wie Kernel-Version, Uptime, Theme, CPU, Speicher und mehr. Es ist ein Nachfolger des beliebten neofetch-Tools.

Omarchy hat das als _System > Info_ im Omarchy-Menü (`Super + Space`) verpackt.

## Cliamp

[Cliamp](https://www.cliamp.stream/) ist ein Retro-Musikplayer für das Terminal, inspiriert von Winamp 2.x, komplett mit eingebauten Radiosendern für Lo-Fi-Beats. Starte ihn mit `Super + Shift + Alt + M` oder aus dem Omarchy-Menü unter _Apps_. Drücke `?` für die vollständige Liste der Tasten.

## Was ist mit Wi-Fi und Bluetooth?

Du wirst keine TUIs für Wi-Fi und Bluetooth finden. Diese Aufgaben gehören zu den Panels in [der oberen Leiste](09-the-top-bar.md#the-panels). Klicke auf das Wi-Fi-Symbol in der oberen Leiste (oder drücke `Super + Ctrl + N`), um Netzwerke zu sehen und dich zu verbinden, und klicke auf das Bluetooth-Symbol (oder drücke `Super + Ctrl + B`), um Geräte zu koppeln und zu verbinden. Siehe [Netzwerk](36-networking.md) für mehr.

## Eigene hinzufügen

Jedes Terminalprogramm kann die volle App-Behandlung bekommen. Gehe zu _Installieren > TUI_ im Omarchy-Menü (`Super + Space`), gib ihm einen Namen, einen Startbefehl, einen Fensterstil und ein Symbol, und es wird im App-Launcher wie jede andere Anwendung angezeigt. Du kannst es unter _Entfernen > TUI_ wieder entfernen.
