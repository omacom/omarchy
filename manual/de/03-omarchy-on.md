# Unterstützte Hardware und virtuelle Maschinen

Auf einem PC mit einem Intel- oder AMD-Prozessor installierst du Omarchy mit der x86 ISO, wie in [Omarchy installieren](02-getting-started.md) beschrieben. Dieses Kapitel behandelt alles andere: die ARM-Rechner und Macs, die Omarchy unterstützt, wie du es in einer virtuellen Maschine ausprobierst, und die Community-Projekte, die es noch weiter bringen.

## Unterstützte Rechner

| Rechner | Installation | Hinweise |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3 und der MacBook Neo) | Aus macOS, neben macOS | Siehe [Omarchy für Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Ersetzt macOS. Siehe [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-Laptops | ARM ISO | Siehe [unten](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Siehe [unten](#nvidia-dgx-spark) |
| Snapdragon-Laptops | Snapdragon ISO | Siehe [unten](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth und Displays bis 1440p |

### NVIDIA RTX Spark-Laptops

Die ASUS ProArt P14 und die Dell XPS 16 Creator Edition werden vollständig unterstützt. Installiere mit der ARM ISO, wie in [Omarchy installieren](02-getting-started.md).

Aktualisiere zuerst die Firmware des Laptops: Mit Pre-Release-Firmware kann die NVIDIA GPU nicht starten, und der Desktop wird stattdessen vom Prozessor gezeichnet.

### NVIDIA DGX Spark

Die DGX Spark führt den vollständigen Omarchy-Desktop aus, sie kann also dein Alltagsrechner sein und ebenso eine Kiste für [lokale Modelle](32-ai.md#local-models). Installiere mit der ARM ISO. Standby und Ruhezustand sind auf dieser Maschine deaktiviert, siehe [Energie, Schlaf und Ruhezustand](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-Laptops

Installiere mit der Snapdragon ISO. Omarchy installiert die Sound-, Akku- und Grafik-Firmware für dein Modell, es funktioniert also auch auf einem Rechner, auf dem nie Windows war.

| Wie gut | Modelle |
| --- | --- |
| Am besten unterstützt | ASUS Zenbook A14 und Zenbook A16 |
| Gleich dahinter | Lenovo Yoga Slim 7x |
| Funktionieren ebenfalls | ASUS Zenbook 14, Vivobook S 15 und S 16 und ProArt PZ13; Lenovo IdeaPad Slim 5x und IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 und Surface Pro 11; HP OmniBook X 14 und OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Siehe [Are We ARM Yet?](https://arewearmyet.com/) für mehr.

### Raspberry Pi 4

Der Raspberry Pi 4 Model B führt Omarchy von der ARM ISO aus, mit Bluetooth und Displays bis 1440p.

## Virtuelle Maschinen

Eine virtuelle Maschine (VM) lässt dich Omarchy innerhalb des Betriebssystems ausprobieren, das du bereits nutzt, ohne etwas auf deine Festplatte zu installieren.

| Wo | Wie |
| --- | --- |
| Apple Silicon Mac | [Omarchy ausprobieren](https://github.com/omacom/try-omarchy) führt Omarchy in einer virtuellen Maschine auf jedem Apple Silicon Mac mit macOS 15 oder neuer aus, ohne dass du etwas partitionieren oder neben macOS installieren musst |
| VirtualBox | [Du kannst Omarchy auch darin laufen lassen](https://github.com/omacom/omarchy/discussions/176), aber die Performance wird vermutlich nicht großartig sein |
| VMware Workstation auf Windows 11 | [Omarchy wurde auch darin schon eingerichtet](https://github.com/omacom/omarchy/discussions/572) |

Du kannst Omarchy auch auf einem echten PC ausprobieren, ohne es zu installieren: Drücke auf dem Willkommensbildschirm des Installers `Space`, wie in [Omarchy installieren](02-getting-started.md) beschrieben.

## Community-Projekte

Diese stammen von Mitgliedern der Community, nicht von Omarchy selbst.

### Steam Deck

Die Steam Deck läuft mit Arch, das heißt, du kannst Omarchy auf deiner Steam Deck laufen lassen. Altynbek Orumbayev hat [ein vollständiges Setup-Skript und eine Erklärung, wie das geht](https://github.com/aorumbayev/deckarchy). Wie cool ist das denn!

### NixOS

Omarchy ist eigentlich Arch + Hyprland, aber Henry Sipp hat [das Wesentliche des Setups auf NixOS portiert](https://github.com/henrysipp/omarchy-nix). Wenn du also nix-pilled bist, ist das hier ein guter Ausgangspunkt. Es bleibt vielleicht mit den neuesten Omarchy-Änderungen auf dem neuesten Stand, vielleicht auch nicht, aber es ist trotzdem ziemlich cool!

## Etwas anderes!

Wenn du versuchst, Omarchy auf einer Konfiguration zum Laufen zu bringen, die hier nicht abgedeckt ist, komm in den #omarchy-on-other-Kanal auf [dem Community-Discord](https://discord.gg/tXFUdasqhY).
