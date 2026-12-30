# Matériel pris en charge et machines virtuelles

Sur un PC équipé d'un processeur Intel ou AMD, vous installez Omarchy avec l'ISO x86, comme décrit dans [Installation d'Omarchy](02-getting-started.md). Ce chapitre couvre tout le reste : les machines ARM et les Macs pris en charge par Omarchy, comment l'essayer dans une machine virtuelle et les projets de la communauté qui vont plus loin.

## Machines prises en charge

| Machine | Comment l'installer | Remarques |
| --- | --- | --- |
| Macs Apple Silicon (M1, M2, M3 et le MacBook Neo) | Depuis macOS, à côté de macOS | Voir [Omarchy pour Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs Intel | ISO x86 | Remplace macOS. Voir [Macs Intel](05-mac-support.md#intel-macs) |
| Ordinateurs portables NVIDIA RTX Spark | ISO ARM | Voir [ci-dessous](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Voir [ci-dessous](#nvidia-dgx-spark) |
| Ordinateurs portables Snapdragon | ISO Snapdragon | Voir [ci-dessous](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth et écrans jusqu'à 1440p |

### Ordinateurs portables NVIDIA RTX Spark

L'ASUS ProArt P14 et le Dell XPS 16 Creator Edition sont entièrement pris en charge. Installez avec l'ISO ARM, comme dans [Installation d'Omarchy](02-getting-started.md).

Mettez d'abord à jour le micrologiciel de l'ordinateur portable : avec un micrologiciel de préversion, le GPU NVIDIA ne peut pas démarrer, et le bureau est dessiné par le processeur à la place.

### NVIDIA DGX Spark

Le DGX Spark exécute le bureau Omarchy complet, donc il peut être votre ordinateur de tous les jours aussi bien qu'une machine pour les [modèles locaux](32-ai.md#local-models). Installez avec l'ISO ARM. La mise en veille et la mise en veille prolongée sont désactivées sur cette machine, voir [alimentation, veille et mise en veille prolongée](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ordinateurs portables Snapdragon

Installez avec l'ISO Snapdragon. Omarchy installe le micrologiciel audio, de batterie et graphique pour votre modèle, donc il fonctionne même sur une machine sur laquelle Windows n'a jamais été installé.

| Niveau de prise en charge | Modèles |
| --- | --- |
| Les mieux pris en charge | ASUS Zenbook A14 et Zenbook A16 |
| Juste derrière | Lenovo Yoga Slim 7x |
| Fonctionnent aussi | ASUS Zenbook 14, Vivobook S 15 et S 16, et ProArt PZ13 ; Lenovo IdeaPad Slim 5x et IdeaCentre Mini ; Microsoft Surface Laptop 7, Surface Laptop 8 et Surface Pro 11 ; HP OmniBook X 14 et OmniBook 3 ; Acer Aspire 16 AI ; Samsung Galaxy Book4 Edge 14 ; Anduril BlueChip |

Voir [Are We ARM Yet?](https://arewearmyet.com/) pour en savoir plus.

### Raspberry Pi 4

Le Raspberry Pi 4 Model B exécute Omarchy depuis l'ISO ARM, avec Bluetooth et des écrans jusqu'à 1440p.

## Machines virtuelles

Une machine virtuelle (VM) vous permet d'essayer Omarchy à l'intérieur du système d'exploitation que vous utilisez déjà, sans rien installer sur votre disque.

| Où | Comment |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) exécute Omarchy dans une machine virtuelle sur tout Mac Apple Silicon sous macOS 15 ou plus récent, sans rien partitionner ni installer à côté de macOS |
| VirtualBox | [Vous pouvez aussi exécuter Omarchy là-dedans](https://github.com/omacom/omarchy/discussions/176), mais les performances ne seront probablement pas géniales |
| VMware Workstation sous Windows 11 | [Omarchy a aussi été installé là-dedans](https://github.com/omacom/omarchy/discussions/572) |

Vous pouvez aussi essayer Omarchy sur un vrai PC sans l'installer : appuyez sur `Space` sur l'écran d'accueil du programme d'installation, comme décrit dans [Installation d'Omarchy](02-getting-started.md).

## Projets de la communauté

Ceux-ci sont créés par des membres de la communauté, pas par Omarchy lui-même.

### Steam Deck

Le Steam Deck fonctionne sous Arch, ce qui signifie que vous pouvez exécuter Omarchy sur votre Steam Deck. Altynbek Orumbayev a [un script d'installation complet et une explication sur la façon de le faire](https://github.com/aorumbayev/deckarchy). C'est tellement cool !

### NixOS

Omarchy, c'est vraiment Arch + Hyprland, mais Henry Sipp a [porté l'essence de cette configuration vers NixOS](https://github.com/henrysipp/omarchy-nix). Donc si vous avez pris la pilule Nix, voici un bon point de départ. Il se peut qu'il reste à jour ou non face aux derniers changements d'Omarchy, mais c'est quand même plutôt cool !

## Autre chose !

Si vous essayez de faire fonctionner Omarchy sur une configuration qui n'est pas couverte ici, rejoignez le canal #omarchy-on-other sur [le Discord de la communauté](https://discord.gg/tXFUdasqhY).
