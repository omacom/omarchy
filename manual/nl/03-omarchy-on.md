# Ondersteunde hardware & virtuele machines

Op een pc met een Intel- of AMD-processor installeer je Omarchy met de x86 ISO, zoals beschreven in [Omarchy installeren](02-getting-started.md). Dit hoofdstuk behandelt alles wat er nog overblijft: de ARM-machines en Macs die Omarchy ondersteunt, en hoe je het uitprobeert in een virtuele machine.

## Ondersteunde machines

| Machine | Hoe te installeren | Opmerkingen |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3 en de MacBook Neo) | Vanuit macOS, naast macOS | Zie [Omarchy voor Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Vervangt macOS. Zie [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptops | ARM ISO | Zie [hieronder](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Zie [hieronder](#nvidia-dgx-spark) |
| Snapdragon laptops | Snapdragon ISO | Zie [hieronder](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth en beeldschermen tot 1440p |

### NVIDIA RTX Spark laptops

De ASUS ProArt P14 en de Dell XPS 16 Creator Edition worden volledig ondersteund. Installeer met de ARM ISO, zoals in [Omarchy installeren](02-getting-started.md). We werken eraan om binnenkort ook de RTX Spark-machines van MSI, Lenovo en HP gecertificeerd te krijgen.

Werk eerst de firmware van de laptop bij: met pre-release firmware kan de NVIDIA GPU niet starten, en wordt het bureaublad in plaats daarvan getekend door de processor.

### NVIDIA DGX Spark

De DGX Spark draait het volledige Omarchy-bureaublad, dus hij kan je computer voor elke dag zijn én een machine voor [lokale modellen](32-ai.md#local-models). Installeer met de ARM ISO. Stand-by en sluimerstand zijn op deze machine uitgeschakeld, zie [stroom, slaapstand en sluimerstand](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Installeer met de Snapdragon ISO. Omarchy installeert de firmware voor geluid, batterij en graphics voor jouw model, zodat het zelfs werkt op een machine waar nooit Windows op heeft gestaan.

De topkeuzes zijn de **ASUS Zenbook A14** en **Zenbook A16**, en de **Lenovo Yoga Slim 7x**. Alle geverifieerde modellen:

| Generatie | Modellen |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) en Zenbook A16; HP OmniBook Ultra 14 en OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) en IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" en 15") en Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 en S 16, en ProArt PZ13; Dell XPS 13 9345 (inclusief Googlebook) en Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 en OmniBook 3 (14-hz0 en 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x en IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" en 15"), Surface Pro 11 en Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" en 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Zie [Are We ARM Yet?](https://arewearmyet.com/) voor meer informatie.

### Raspberry Pi 4

De Raspberry Pi 4 Model B draait Omarchy vanaf de ARM ISO, met Bluetooth en beeldschermen tot 1440p.

## Virtuele machines

Met een virtuele machine (VM) kun je Omarchy uitproberen binnen het besturingssysteem dat je al draait, zonder iets op je schijf te installeren.

| Waar | Hoe |
| --- | --- |
| Apple Silicon Mac | [Probeer Omarchy](https://github.com/omacom/try-omarchy) draait Omarchy in een virtuele machine op elke Apple Silicon Mac met macOS 15 of nieuwer, zonder iets te partitioneren of naast macOS te installeren |
| VirtualBox | [Je kunt Omarchy daar ook in draaien](https://github.com/omacom/omarchy/discussions/176), maar de prestaties zullen waarschijnlijk niet geweldig zijn |
| VMware Workstation op Windows 11 | [Omarchy is daar ook in opgezet](https://github.com/omacom/omarchy/discussions/572) |

Draai je Omarchy al? Omamox draait meer Omarchy-machines daarbinnen, wat handig is om iets uit te proberen of een agent een eigen computer te geven. Installeer het met `omarchy pkg add omamox` en voer daarna `omarchy vm open` uit.

Je kunt Omarchy ook uitproberen op een echte pc zonder het te installeren: druk op `Space` op het welkomstscherm van het installatieprogramma, zoals beschreven in [Omarchy installeren](02-getting-started.md).

## Iets anders!

Als je Omarchy probeert te draaien op een configuratie die hier niet wordt behandeld, kom dan naar het #omarchy-on-other kanaal op [de community Discord](https://discord.gg/tXFUdasqhY).
