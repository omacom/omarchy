# Omarchy sur...

### Macs Apple Silicon

Omarchy pour Apple Silicon fonctionne sur les Macs M1, M2 et M3 et le MacBook Neo, et s'installe à côté de macOS. Consultez [Omarchy pour Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) dans le chapitre sur la prise en charge Mac.

### Essayer Omarchy sur un Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) exécute Omarchy dans une machine virtuelle sur n'importe quel Mac Apple Silicon sous macOS 15 ou plus récent, sans rien partitionner ni installer à côté de macOS.

### Ordinateurs portables NVIDIA RTX Spark

Les ASUS ProArt P14 et Dell XPS 16 Creator Edition sont entièrement pris en charge. Installez avec l'ISO ARM, comme dans [Premiers pas](02-getting-started.md). Mettez d'abord à jour le firmware de l'ordinateur portable : avec un firmware de préversion, le GPU NVIDIA ne peut pas démarrer, et le bureau est dessiné par le processeur à la place.

### NVIDIA DGX Spark

Le DGX Spark exécute le bureau Omarchy complet, il peut donc être votre ordinateur du quotidien ainsi qu'une machine pour les [modèles locaux](17-ai.md#local-models). Installez avec l'ISO ARM.

### Ordinateurs portables Snapdragon

Installez avec l'ISO Snapdragon. Les ASUS Zenbook A14 et Zenbook A16 sont les mieux pris en charge, avec le Lenovo Yoga Slim 7x juste derrière. Ceux-ci fonctionnent aussi : les ASUS Zenbook 14, Vivobook S 15 et S 16, et ProArt PZ13 ; les Lenovo IdeaPad Slim 5x et IdeaCentre Mini ; les Microsoft Surface Laptop 7, Surface Laptop 8, et Surface Pro 11 ; les HP OmniBook X 14 et OmniBook 3 ; l'Acer Aspire 16 AI ; le Samsung Galaxy Book4 Edge 14 ; et l'Anduril BlueChip. Consultez [Are We ARM Yet?](https://arewearmyet.com/) pour en savoir plus.

Omarchy installe les firmwares audio, batterie et graphique pour votre modèle, il fonctionne donc même sur une machine qui n'a jamais eu Windows.

### Raspberry Pi 4

Le Raspberry Pi 4 Model B exécute Omarchy depuis l'ISO ARM, avec le Bluetooth et des écrans jusqu'à 1440p.

### VirtualBox

VirtualBox est un logiciel de VM populaire. [Vous pouvez aussi exécuter Omarchy dedans](https://github.com/omacom/omarchy/discussions/176). Mais les performances ne seront probablement pas géniales.

### VMware Workstation sur Windows 11

Un autre logiciel de VM populaire pour Windows. [Omarchy a aussi été installé dedans](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Le Steam Deck fonctionne sous Arch, ce qui signifie que vous pouvez exécuter Omarchy sur votre Steam Deck. Altynbek Orumbayev propose [un script d'installation complet et une explication sur la façon de procéder](https://github.com/aorumbayev/deckarchy). Trop cool, non !

### NixOS

Omarchy, c'est vraiment Arch + Hyprland, mais Henry Sipp a [porté l'essence de cette configuration vers NixOS](https://github.com/henrysipp/omarchy-nix). Alors si vous avez été nix-pilled, voici un bon point de départ. Il restera peut-être à jour avec les derniers changements d'Omarchy, ou peut-être pas, mais c'est quand même plutôt cool !

### Autre chose !

Si vous essayez de faire fonctionner Omarchy sur une configuration qui n'est pas celle par défaut, vous devriez rejoindre le canal #omarchy-on-other sur [notre Discord communautaire](https://discord.gg/tXFUdasqhY).
