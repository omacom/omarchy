# Matériel pris en charge et machines virtuelles

Sur un PC avec un processeur Intel ou AMD, vous installez Omarchy avec l'ISO x86 comme décrit dans [Installer Omarchy](02-getting-started.md). Ce chapitre couvre tout le reste : les machines ARM et les Macs qu'Omarchy prend en charge, et comment l'essayer dans une machine virtuelle.

## Machines prises en charge

| Machine | Comment l'installer | Remarques |
| --- | --- | --- |
| Macs Apple Silicon (M1, M2, M3, et le MacBook Neo) | Depuis macOS, à côté de macOS | Voir [Omarchy pour Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macs Intel | ISO x86 | Remplace macOS. Voir [Macs Intel](05-mac-support.md#intel-macs) |
| Ordinateurs portables NVIDIA RTX Spark | ISO ARM | Voir [ci-dessous](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Voir [ci-dessous](#nvidia-dgx-spark) |
| Ordinateurs portables Snapdragon | ISO Snapdragon | Voir [ci-dessous](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth et écrans jusqu'à 1440p |

### NVIDIA RTX Spark laptops

L'ASUS ProArt P14 et le Dell XPS 16 Creator Edition sont entièrement pris en charge. Installez avec l'ISO ARM, comme dans [Installer Omarchy](02-getting-started.md). Nous travaillons aussi à faire certifier bientôt les machines RTX Spark de MSI, Lenovo et HP.

Mettez d'abord à jour le firmware de l'ordinateur portable : avec un firmware de préversion, le GPU NVIDIA ne peut pas démarrer, et le bureau est dessiné par le processeur à la place.

### NVIDIA DGX Spark

Le DGX Spark fait tourner le bureau Omarchy complet, donc il peut être votre ordinateur du quotidien aussi bien qu'une machine pour les [modèles locaux](32-ai.md#local-models). Installez avec l'ISO ARM. La mise en veille et l'hibernation sont désactivées sur cette machine, voir [alimentation, veille et hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Installez avec l'ISO Snapdragon. Omarchy installe le firmware audio, batterie et graphique pour votre modèle, donc ça marche même sur une machine qui n'a jamais eu Windows.

Les choix phares sont l'**ASUS Zenbook A14** et le **Zenbook A16**, ainsi que le **Lenovo Yoga Slim 7x**. Tous les modèles vérifiés :

| Génération | Modèles |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) et Zenbook A16; HP OmniBook Ultra 14 et OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), et IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" et 15") et Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, et S 16, et ProArt PZ13; Dell XPS 13 9345 (y compris Googlebook) et Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, et OmniBook 3 (14-hz0 et 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, et IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" et 15"), Surface Pro 11, et Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" et 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Voir [Are We ARM Yet?](https://arewearmyet.com/) pour en savoir plus.

### Raspberry Pi 4

Le Raspberry Pi 4 Model B fait tourner Omarchy depuis l'ISO ARM, avec Bluetooth et des écrans jusqu'à 1440p.

## Machines virtuelles

Une machine virtuelle (VM) vous permet d'essayer Omarchy à l'intérieur du système d'exploitation que vous utilisez déjà, sans rien installer sur votre disque.

| Où | Comment |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) fait tourner Omarchy dans une machine virtuelle sur tout Mac Apple Silicon avec macOS 15 ou plus récent, sans rien à partitionner ni à installer à côté de macOS |
| VirtualBox | [Vous pouvez aussi faire tourner Omarchy là-dedans](https://github.com/omacom/omarchy/discussions/176), mais les performances ne seront probablement pas géniales |
| VMware Workstation sur Windows 11 | [Omarchy a aussi été installé là-dedans](https://github.com/omacom/omarchy/discussions/572) |

Déjà sur Omarchy ? Omamox fait tourner d'autres machines Omarchy à l'intérieur, ce qui est pratique pour essayer quelque chose ou donner à un agent un ordinateur rien qu'à lui. Installez-le avec `omarchy pkg add omamox`, puis lancez `omarchy vm open`.

Vous pouvez aussi essayer Omarchy sur un vrai PC sans l'installer : appuyez sur `Space` sur l'écran d'accueil de l'installateur, comme décrit dans [Installer Omarchy](02-getting-started.md).

## Autre chose !

Si vous essayez de faire tourner Omarchy sur une configuration qui n'est pas couverte ici, rejoignez le canal #omarchy-on-other sur [le Discord de la communauté](https://discord.gg/tXFUdasqhY).
