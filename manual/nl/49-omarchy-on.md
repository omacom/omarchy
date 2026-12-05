# Omarchy op...

### Macs met Apple Silicon

Omarchy voor Apple Silicon draait op M1-, M2- en M3-Macs en de MacBook Neo, en wordt naast macOS geïnstalleerd. Zie [Omarchy voor Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) in het hoofdstuk over Mac-ondersteuning.

### Probeer Omarchy op een Mac

[Probeer Omarchy](https://github.com/omacom/try-omarchy) draait Omarchy in een virtuele machine op elke Mac met Apple Silicon met macOS 15 of nieuwer, zonder dat je iets hoeft te partitioneren of naast macOS hoeft te installeren.

### NVIDIA RTX Spark-laptops

De ASUS ProArt P14 en de Dell XPS 16 Creator Edition worden volledig ondersteund. Installeer met de ARM ISO, zoals in [Aan de slag](02-getting-started.md). Werk eerst de firmware van de laptop bij: op pre-release firmware kan de NVIDIA GPU niet starten, en wordt het bureaublad in plaats daarvan door de processor getekend.

### NVIDIA DGX Spark

De DGX Spark draait het volledige Omarchy-bureaublad, dus hij kan je dagelijkse computer zijn, maar ook een machine voor [lokale modellen](17-ai.md#local-models). Installeer met de ARM ISO.

### Snapdragon-laptops

Installeer met de Snapdragon ISO. De ASUS Zenbook A14 en Zenbook A16 worden het best ondersteund, met de Lenovo Yoga Slim 7x vlak daarachter. Deze werken ook: de ASUS Zenbook 14, Vivobook S 15 en S 16, en ProArt PZ13; de Lenovo IdeaPad Slim 5x en IdeaCentre Mini; de Microsoft Surface Laptop 7, Surface Laptop 8 en Surface Pro 11; de HP OmniBook X 14 en OmniBook 3; de Acer Aspire 16 AI; de Samsung Galaxy Book4 Edge 14; en de Anduril BlueChip. Zie [Are We ARM Yet?](https://arewearmyet.com/) voor meer.

Omarchy installeert de firmware voor geluid, batterij en graphics voor je model, dus het werkt zelfs op een machine waar nooit Windows op heeft gestaan.

### Raspberry Pi 4

De Raspberry Pi 4 Model B draait Omarchy vanaf de ARM ISO, met Bluetooth en schermen tot 1440p.

### VirtualBox

VirtualBox is een populaire VM-runner. [Je kunt Omarchy daar ook in draaien](https://github.com/omacom/omarchy/discussions/176). Maar de prestaties zullen waarschijnlijk niet geweldig zijn.

### VMware Workstation op Windows 11

Nog een populaire VM-runner voor Windows. [Omarchy is ook daarbinnen opgezet](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

De Steam Deck draait op Arch, wat betekent dat je Omarchy op je Steam Deck kunt draaien. Altynbek Orumbayev heeft [een volledig installatiescript en uitleg over hoe je dat doet](https://github.com/aorumbayev/deckarchy). Hoe cool is dat!

### NixOS

Omarchy is eigenlijk Arch + Hyprland, maar Henry Sipp heeft [de essentie van de setup naar NixOS geport](https://github.com/henrysipp/omarchy-nix). Dus als je nix-pilled bent, is dit een goed startpunt. Het blijft misschien wel of niet up-to-date met de nieuwste Omarchy-wijzigingen, maar het is er niet minder cool om!

### Iets anders!

Als je Omarchy probeert te draaien op een configuratie die niet de standaard is, moet je je aansluiten bij het #omarchy-on-other-kanaal op [onze community-Discord](https://discord.gg/tXFUdasqhY).
