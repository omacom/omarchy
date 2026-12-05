# Omarchy на...

### Mac-ове с Apple Silicon

Omarchy за Apple Silicon работи на M1, M2 и M3 Mac-ове и на MacBook Neo, и се инсталира редом с macOS. Вижте [Omarchy за Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) в главата за поддръжка на Mac.

### Опитайте Omarchy на Mac

[Опитайте Omarchy](https://github.com/omacom/try-omarchy) стартира Omarchy във виртуална машина на всеки Apple Silicon Mac с macOS 15 или по-нов, без нищо за разделяне на дялове или инсталиране редом с macOS.

### Лаптопи с NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition се поддържат напълно. Инсталирайте с ARM ISO, както в [Първи стъпки](02-getting-started.md). Първо актуализирайте фърмуера на лаптопа: при предварителен фърмуер NVIDIA GPU не може да стартира и работният плот се изчертава вместо това от процесора.

### NVIDIA DGX Spark

DGX Spark стартира пълния работен плот на Omarchy, така че може да бъде всекидневният ви компютър, както и машина за [локални модели](17-ai.md#local-models). Инсталирайте с ARM ISO.

### Лаптопи със Snapdragon

Инсталирайте със Snapdragon ISO. ASUS Zenbook A14 и Zenbook A16 се поддържат най-добре, а Lenovo Yoga Slim 7x е веднага след тях. Тези също работят: ASUS Zenbook 14, Vivobook S 15 и S 16, и ProArt PZ13; Lenovo IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 и Surface Pro 11; HP OmniBook X 14 и OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; и Anduril BlueChip. Вижте [Are We ARM Yet?](https://arewearmyet.com/) за повече.

Omarchy инсталира фърмуера за звука, батерията и графиката за вашия модел, така че работи дори на машина, на която никога не е имало Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B стартира Omarchy от ARM ISO, с Bluetooth и дисплеи до 1440p.

### VirtualBox

VirtualBox е популярен инструмент за стартиране на VM. [Можете да стартирате Omarchy и в него](https://github.com/omacom/omarchy/discussions/176). Но производителността вероятно няма да е страхотна.

### VMware Workstation на Windows 11

Още един популярен инструмент за стартиране на VM за Windows. [И Omarchy е настройван в него](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck работи с Arch, което означава, че можете да стартирате Omarchy на вашия Steam Deck. Altynbek Orumbayev има [пълен скрипт за настройка и обяснение как се прави](https://github.com/aorumbayev/deckarchy). Колко яко е това!

### NixOS

Omarchy всъщност е Arch + Hyprland, но Henry Sipp е [пренесъл същността на настройката към NixOS](https://github.com/henrysipp/omarchy-nix). Така че, ако сте приели Nix хапчето, ето една добра отправна точка. Може да е актуален, а може и да не е, спрямо най-новите промени в Omarchy, но въпреки това е доста як!

### Нещо друго!

Ако се опитвате да подкарате Omarchy на конфигурация, която не е стандартната, трябва да се присъедините към канала #omarchy-on-other в [нашия общностен Discord](https://discord.gg/tXFUdasqhY).
