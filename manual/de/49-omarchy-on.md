# Omarchy auf ...

### Macs mit Apple Silicon

Omarchy für Apple Silicon läuft auf M1-, M2- und M3-Macs sowie dem MacBook Neo und lässt sich neben macOS installieren. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) im Kapitel zur Mac-Unterstützung.

### Omarchy auf einem Mac ausprobieren

[Omarchy ausprobieren](https://github.com/omacom/try-omarchy) lässt Omarchy in einer virtuellen Maschine auf jedem Mac mit Apple Silicon und macOS 15 oder neuer laufen, ganz ohne etwas partitionieren oder neben macOS installieren zu müssen.

### NVIDIA RTX Spark Laptops

Das ASUS ProArt P14 und das Dell XPS 16 Creator Edition werden vollständig unterstützt. Installiere mit der ARM ISO, wie unter [Erste Schritte](02-getting-started.md) beschrieben. Aktualisiere zuerst die Firmware des Laptops: Mit Pre-Release-Firmware kann die NVIDIA GPU nicht starten, und der Desktop wird stattdessen vom Prozessor gezeichnet.

### NVIDIA DGX Spark

Auf dem DGX Spark läuft der komplette Omarchy-Desktop, sodass er sowohl dein Alltagsrechner als auch eine Kiste für [lokale Modelle](17-ai.md#local-models) sein kann. Installiere mit der ARM ISO.

### Snapdragon Laptops

Installiere mit der Snapdragon ISO. Das ASUS Zenbook A14 und das Zenbook A16 werden am besten unterstützt, dicht gefolgt vom Lenovo Yoga Slim 7x. Diese funktionieren ebenfalls: das ASUS Zenbook 14, das Vivobook S 15 und S 16 sowie das ProArt PZ13; das Lenovo IdeaPad Slim 5x und der IdeaCentre Mini; das Microsoft Surface Laptop 7, das Surface Laptop 8 und das Surface Pro 11; das HP OmniBook X 14 und das OmniBook 3; das Acer Aspire 16 AI; das Samsung Galaxy Book4 Edge 14; und der Anduril BlueChip. Mehr dazu unter [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy installiert die Sound-, Akku- und Grafik-Firmware für dein Modell, sodass es selbst auf einer Maschine funktioniert, auf der noch nie Windows lief.

### Raspberry Pi 4

Der Raspberry Pi 4 Model B lässt Omarchy von der ARM ISO laufen, mit Bluetooth und Displays bis zu 1440p.

### VirtualBox

VirtualBox ist ein beliebter VM-Runner. [Darin kannst du Omarchy ebenfalls laufen lassen](https://github.com/omacom/omarchy/discussions/176). Die Performance wird aber wahrscheinlich nicht großartig sein.

### VMware Workstation on Windows 11

Ein weiterer beliebter VM-Runner für Windows. [Auch darin wurde Omarchy bereits eingerichtet](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Das Steam Deck läuft mit Arch, was bedeutet, dass du Omarchy auch auf deinem Steam Deck laufen lassen kannst. Altynbek Orumbayev hat [ein komplettes Setup-Skript samt Erklärung, wie es geht](https://github.com/aorumbayev/deckarchy). Wie cool ist das denn!

### NixOS

Omarchy ist eigentlich Arch + Hyprland, aber Henry Sipp hat [das Wesentliche des Setups auf NixOS portiert](https://github.com/henrysipp/omarchy-nix). Wenn du also nix-pilled bist, ist das hier ein guter Ausgangspunkt. Ob es mit den neuesten Omarchy-Änderungen Schritt hält oder nicht, ziemlich cool ist es trotzdem!

### Etwas anderes!

Wenn du versuchst, Omarchy auf einer Konfiguration zum Laufen zu bringen, die nicht die Standardkonfiguration ist, solltest du dem Kanal #omarchy-on-other auf [unserem Community-Discord](https://discord.gg/tXFUdasqhY) beitreten.
