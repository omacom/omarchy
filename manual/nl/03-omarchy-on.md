# Ondersteunde hardware en virtuele machines

Op een pc met een Intel- of AMD-processor installeer je Omarchy met de x86 ISO, zoals beschreven in [Omarchy installeren](02-getting-started.md). Dit hoofdstuk behandelt al het andere: de ARM-machines en Macs die Omarchy ondersteunt, hoe je het uitprobeert in een virtuele machine, en de communityprojecten die het verder brengen.

## Ondersteunde machines

| Machine | Zo installeer je het | Opmerkingen |
| --- | --- | --- |
| Apple Silicon-Macs (M1, M2, M3 en de MacBook Neo) | Vanuit macOS, naast macOS | Zie [Omarchy voor Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macs | x86 ISO | Vervangt macOS. Zie [Intel-Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-laptops | ARM ISO | Zie [hieronder](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Zie [hieronder](#nvidia-dgx-spark) |
| Snapdragon-laptops | Snapdragon ISO | Zie [hieronder](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth en schermen tot 1440p |

### NVIDIA RTX Spark-laptops

De ASUS ProArt P14 en de Dell XPS 16 Creator Edition worden volledig ondersteund. Installeer met de ARM ISO, zoals in [Omarchy installeren](02-getting-started.md).

Werk eerst de firmware van de laptop bij: met pre-release firmware kan de NVIDIA GPU niet starten en tekent de processor in plaats daarvan het bureaublad.

### NVIDIA DGX Spark

De DGX Spark draait het volledige Omarchy-bureaublad, dus hij kan je dagelijkse computer zijn én een machine voor [lokale modellen](32-ai.md#local-models). Installeer met de ARM ISO. Slaapstand en sluimerstand zijn op deze machine uitgeschakeld, zie [stroom, slaapstand en sluimerstand](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-laptops

Installeer met de Snapdragon ISO. Omarchy installeert de firmware voor geluid, batterij en graphics voor jouw model, dus het werkt zelfs op een machine waar nooit Windows op heeft gestaan.

De topkeuzes zijn de **ASUS Zenbook A14** en **Zenbook A16**, met de **Lenovo Yoga Slim 7x** er vlak achter. Alle geverifieerde modellen:

| Generatie | Modellen |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Zie [Are We ARM Yet?](https://arewearmyet.com/) voor meer informatie.

### Raspberry Pi 4

De Raspberry Pi 4 Model B draait Omarchy vanaf de ARM ISO, met Bluetooth en schermen tot 1440p.

## Virtuele machines

Met een virtuele machine (VM) probeer je Omarchy uit binnen het besturingssysteem dat je al draait, zonder iets op je schijf te installeren.

| Waar | Hoe |
| --- | --- |
| Apple Silicon-Mac | [Probeer Omarchy](https://github.com/omacom/try-omarchy) draait Omarchy in een virtuele machine op elke Apple Silicon-Mac met macOS 15 of nieuwer, zonder iets te partitioneren of naast macOS te installeren |
| VirtualBox | [Daarin draai je Omarchy ook](https://github.com/omacom/omarchy/discussions/176), maar de prestaties zijn waarschijnlijk niet geweldig |
| VMware Workstation op Windows 11 | [Omarchy is daarin ook al opgezet](https://github.com/omacom/omarchy/discussions/572) |

Je kunt Omarchy ook uitproberen op een echte pc zonder het te installeren: druk op `Space` op het welkomstscherm van het installatieprogramma, zoals beschreven in [Omarchy installeren](02-getting-started.md).

## Communityprojecten

Deze zijn gemaakt door leden van de community, niet door Omarchy zelf.

### Steam Deck

De Steam Deck draait op Arch, en dat betekent dat je Omarchy op je Steam Deck kunt draaien. Altynbek Orumbayev heeft [een volledig installatiescript en uitleg over hoe je dat doet](https://github.com/aorumbayev/deckarchy). Hoe cool is dat!

### NixOS

Omarchy is eigenlijk Arch + Hyprland, maar Henry Sipp heeft [de essentie van de setup geporteerd naar NixOS](https://github.com/henrysipp/omarchy-nix). Dus als je nix-pilled bent, is dit een goed startpunt. Het blijft misschien wel of niet up-to-date met de nieuwste Omarchy-wijzigingen, maar het is toch behoorlijk cool!

## Iets anders!

Als je Omarchy probeert te draaien op een configuratie die hier niet aan bod komt, ga dan naar het kanaal #omarchy-on-other op [de community-Discord](https://discord.gg/tXFUdasqhY).
