# Ondersteunde hardware & virtuele machines

Op een pc met een Intel- of AMD-processor installeer je Omarchy met de x86 ISO zoals beschreven in [Omarchy installeren](02-getting-started.md). Dit hoofdstuk behandelt al het andere: de ARM-machines en Macs die Omarchy ondersteunt, hoe je het uitprobeert in een virtuele machine, en de communityprojecten die het nog verder brengen.

## Ondersteunde machines

| Machine | Hoe te installeren | Opmerkingen |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3 en de MacBook Neo) | Vanuit macOS, naast macOS | Zie [Omarchy voor Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Vervangt macOS. Zie [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-laptops | ARM ISO | Zie [hieronder](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Zie [hieronder](#nvidia-dgx-spark) |
| Snapdragon-laptops | Snapdragon ISO | Zie [hieronder](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth en beeldschermen tot 1440p |

### NVIDIA RTX Spark-laptops

De ASUS ProArt P14 en de Dell XPS 16 Creator Edition worden volledig ondersteund. Installeer met de ARM ISO, zoals in [Omarchy installeren](02-getting-started.md).

Werk eerst de firmware van de laptop bij: met pre-release firmware kan de NVIDIA GPU niet starten en wordt het bureaublad in plaats daarvan door de processor getekend.

### NVIDIA DGX Spark

De DGX Spark draait het volledige Omarchy-bureaublad, dus het kan zowel je computer voor elke dag zijn als een machine voor [lokale modellen](32-ai.md#local-models). Installeer met de ARM ISO. De sluimerstand en slaapstand zijn op deze machine uitgeschakeld, zie [stroom, slaap en slaapstand](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-laptops

Installeer met de Snapdragon ISO. Omarchy installeert de firmware voor geluid, accu en graphics voor jouw model, dus het werkt zelfs op een machine waar nooit Windows op heeft gestaan.

| Hoe goed | Modellen |
| --- | --- |
| Best ondersteund | ASUS Zenbook A14 en Zenbook A16 |
| Vlak daarachter | Lenovo Yoga Slim 7x |
| Werken ook | ASUS Zenbook 14, Vivobook S 15 en S 16, en ProArt PZ13; Lenovo IdeaPad Slim 5x en IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 en Surface Pro 11; HP OmniBook X 14 en OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Zie [Are We ARM Yet?](https://arewearmyet.com/) voor meer informatie.

### Raspberry Pi 4

De Raspberry Pi 4 Model B draait Omarchy vanaf de ARM ISO, met Bluetooth en beeldschermen tot 1440p.

## Virtuele machines

Met een virtuele machine (VM) kun je Omarchy uitproberen binnen het besturingssysteem dat je al draait, zonder iets op je schijf te installeren.

| Waar | Hoe |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) draait Omarchy in een virtuele machine op elke Apple Silicon Mac met macOS 15 of nieuwer, zonder iets te partitioneren of naast macOS te installeren |
| VirtualBox | [Je kunt Omarchy daar ook in draaien](https://github.com/omacom/omarchy/discussions/176), maar de prestaties zullen waarschijnlijk niet geweldig zijn |
| VMware Workstation op Windows 11 | [Omarchy is daar ook in opgezet](https://github.com/omacom/omarchy/discussions/572) |

Je kunt Omarchy ook op een echte pc uitproberen zonder het te installeren: druk op `Space` op het welkomstscherm van het installatieprogramma, zoals beschreven in [Omarchy installeren](02-getting-started.md).

## Communityprojecten

Deze zijn gemaakt door leden van de community, niet door Omarchy zelf.

### Steam Deck

De Steam Deck draait op Arch, wat betekent dat je Omarchy op je Steam Deck kunt draaien. Altynbek Orumbayev heeft [een volledig installatiescript en uitleg over hoe je dat doet](https://github.com/aorumbayev/deckarchy). Hoe cool is dat!

### NixOS

Omarchy is eigenlijk Arch + Hyprland, maar Henry Sipp heeft [de essentie van de setup naar NixOS geport](https://github.com/henrysipp/omarchy-nix). Dus als je nix-pilled bent, is dit een goed startpunt. Het blijft misschien wel of misschien niet up-to-date met de nieuwste Omarchy-wijzigingen, maar het is toch behoorlijk cool!

## Iets anders!

Als je Omarchy aan de praat probeert te krijgen op een configuratie die hier niet wordt behandeld, sluit je dan aan bij het kanaal #omarchy-on-other op [de community-Discord](https://discord.gg/tXFUdasqhY).
