# Matériel pris en charge et machines virtuelles

Sur un PC équipé d’un processeur Intel ou AMD, vous installez Omarchy avec l’ISO x86 comme décrit dans [Installation d’Omarchy](02-getting-started.md). Ce chapitre couvre tout le reste : les machines ARM et les Mac pris en charge par Omarchy, comment l’essayer dans une machine virtuelle, et les projets communautaires qui vont plus loin.

## Machines prises en charge

| Machine | Installation | Remarques |
| --- | --- | --- |
| Mac Apple Silicon (M1, M2, M3 et le MacBook Neo) | Depuis macOS, à côté de macOS | Voir [Omarchy pour Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac Intel | ISO x86 | Remplace macOS. Voir [Mac Intel](05-mac-support.md#intel-macs) |
| Portables NVIDIA RTX Spark | ISO ARM | Voir [ci-dessous](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Voir [ci-dessous](#nvidia-dgx-spark) |
| Portables Snapdragon | ISO Snapdragon | Voir [ci-dessous](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth et écrans jusqu’à 1440p |

### Portables NVIDIA RTX Spark

L’ASUS ProArt P14 et le Dell XPS 16 Creator Edition sont entièrement pris en charge. Installez avec l’ISO ARM, comme dans [Installation d’Omarchy](02-getting-started.md).

Mettez d’abord à jour le firmware du portable : avec un firmware de préversion, le GPU NVIDIA ne peut pas démarrer, et le bureau est affiché par le processeur à la place.

### NVIDIA DGX Spark

Le DGX Spark fait tourner le bureau Omarchy complet, donc il peut être votre ordinateur du quotidien aussi bien qu’une machine pour les [modèles locaux](32-ai.md#local-models). Installez avec l’ISO ARM. La mise en veille et l’hibernation sont désactivées sur cette machine, voir [alimentation, veille et hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Portables Snapdragon

Installez avec l’ISO Snapdragon. Omarchy installe les firmwares audio, de batterie et graphiques pour votre modèle, donc ça fonctionne même sur une machine qui n’a jamais eu Windows.

Les choix phares sont l’**ASUS Zenbook A14** et le **Zenbook A16**, avec le **Lenovo Yoga Slim 7x** juste derrière. Tous les modèles vérifiés :

| Génération | Modèles |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) et Zenbook A16; HP OmniBook Ultra 14 et OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 et Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" et 15") et Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 et S 16, et ProArt PZ13; Dell XPS 13 9345 (y compris Googlebook) et Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 et OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x et IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" et 15"), Surface Pro 11 et Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" et 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Voir [Are We ARM Yet?](https://arewearmyet.com/) pour en savoir plus.

### Raspberry Pi 4

Le Raspberry Pi 4 Model B fait tourner Omarchy depuis l’ISO ARM, avec Bluetooth et des écrans jusqu’à 1440p.

## Machines virtuelles

Une machine virtuelle (VM) vous permet d’essayer Omarchy à l’intérieur du système d’exploitation que vous utilisez déjà, sans rien installer sur votre disque.

| Où | Comment |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) fait tourner Omarchy dans une machine virtuelle sur n’importe quel Mac Apple Silicon avec macOS 15 ou plus récent, sans rien à partitionner ni à installer à côté de macOS |
| VirtualBox | [Vous pouvez aussi faire tourner Omarchy dedans](https://github.com/omacom/omarchy/discussions/176), mais les performances ne seront probablement pas terribles |
| VMware Workstation sur Windows 11 | [Omarchy a aussi été installé là-dedans](https://github.com/omacom/omarchy/discussions/572) |

Vous pouvez aussi essayer Omarchy sur un vrai PC sans l’installer : appuyez sur `Space` sur l’écran d’accueil de l’installeur, comme décrit dans [Installation d’Omarchy](02-getting-started.md).

## Projets communautaires

Ceux-ci sont réalisés par des membres de la communauté, pas par Omarchy lui-même.

### Steam Deck

Le Steam Deck tourne sous Arch, ce qui signifie que vous pouvez faire tourner Omarchy sur votre Steam Deck. Altynbek Orumbayev propose [un script d’installation complet et des explications sur la façon de procéder](https://github.com/aorumbayev/deckarchy). C’est pas génial, ça !

### NixOS

Omarchy, c’est en réalité Arch + Hyprland, mais Henry Sipp a [porté l’essentiel de la configuration vers NixOS](https://github.com/henrysipp/omarchy-nix). Donc si vous avez été nix-pilled, voici un bon point de départ. Elle restera peut-être à jour avec les derniers changements d’Omarchy, ou peut-être pas, mais c’est quand même plutôt cool !

## Autre chose !

Si vous essayez de faire tourner Omarchy sur une configuration qui n’est pas couverte ici, rejoignez le salon #omarchy-on-other sur [le Discord de la communauté](https://discord.gg/tXFUdasqhY).
