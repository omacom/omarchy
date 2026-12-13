# Поддържан хардуер и виртуални машини

На PC с процесор Intel или AMD инсталирате Omarchy с x86 ISO, както е описано в [Инсталиране на Omarchy](02-getting-started.md). Тази глава обхваща всичко останало: ARM машините и Mac-овете, които Omarchy поддържа, как да го изпробвате във виртуална машина и общностните проекти, които го развиват още повече.

## Поддържани машини

| Машина | Как се инсталира | Бележки |
| --- | --- | --- |
| Mac-ове с Apple Silicon (M1, M2, M3 и MacBook Neo) | От macOS, до macOS | Вижте [Omarchy за Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac-ове с Intel | x86 ISO | Заменя macOS. Вижте [Mac-ове с Intel](05-mac-support.md#intel-macs) |
| Лаптопи NVIDIA RTX Spark | ARM ISO | Вижте [по-долу](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Вижте [по-долу](#nvidia-dgx-spark) |
| Лаптопи Snapdragon | Snapdragon ISO | Вижте [по-долу](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи до 1440p |

### Лаптопи NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition се поддържат изцяло. Инсталирайте с ARM ISO, както в [Инсталиране на Omarchy](02-getting-started.md).

Първо актуализирайте фърмуера на лаптопа: при предварителен фърмуер NVIDIA GPU не може да стартира и работният плот се изчертава от процесора вместо това.

### NVIDIA DGX Spark

DGX Spark работи с пълния работен плот на Omarchy, така че може да бъде както вашият всекидневен компютър, така и машина за [локални модели](32-ai.md#local-models). Инсталирайте с ARM ISO. Приспиването и хибернацията са изключени на тази машина, вижте [захранване, приспиване и хибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Лаптопи Snapdragon

Инсталирайте със Snapdragon ISO. Omarchy инсталира фърмуера за звук, батерия и графика за вашия модел, така че работи дори на машина, на която никога не е имало Windows.

| Колко добре | Модели |
| --- | --- |
| Най-добре поддържани | ASUS Zenbook A14 и Zenbook A16 |
| Непосредствено след тях | Lenovo Yoga Slim 7x |
| Също работят | ASUS Zenbook 14, Vivobook S 15 и S 16, и ProArt PZ13; Lenovo IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 и Surface Pro 11; HP OmniBook X 14 и OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Вижте [Are We ARM Yet?](https://arewearmyet.com/) за повече.

### Raspberry Pi 4

Raspberry Pi 4 Model B работи с Omarchy от ARM ISO, с Bluetooth и дисплеи до 1440p.

## Виртуални машини

Виртуалната машина (VM) ви позволява да изпробвате Omarchy вътре в операционната система, която вече използвате, без да инсталирате нищо на диска си.

| Къде | Как |
| --- | --- |
| Mac с Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) работи с Omarchy във виртуална машина на всеки Mac с Apple Silicon с macOS 15 или по-нов, без нищо за разделяне или инсталиране до macOS |
| VirtualBox | [Можете да стартирате Omarchy и в това](https://github.com/omacom/omarchy/discussions/176), но производителността вероятно няма да е страхотна |
| VMware Workstation на Windows 11 | [Omarchy е настройван и в това](https://github.com/omacom/omarchy/discussions/572) |

Можете да изпробвате Omarchy и на истински PC, без да го инсталирате: натиснете `Space` на приветствения екран на инсталатора, както е описано в [Инсталиране на Omarchy](02-getting-started.md).

## Общностни проекти

Те са направени от членове на общността, а не от самия Omarchy.

### Steam Deck

Steam Deck работи на Arch, което означава, че можете да стартирате Omarchy на вашия Steam Deck. Altynbek Orumbayev има [пълен скрипт за настройка и обяснение как се прави](https://github.com/aorumbayev/deckarchy). Колко яко е това!

### NixOS

Omarchy всъщност е Arch + Hyprland, но Henry Sipp е [пренесъл същността на настройката към NixOS](https://github.com/henrysipp/omarchy-nix). Така че, ако сте се никс-пилирали, това е добра отправна точка. Може да е актуално или да не е спрямо последните промени в Omarchy, но все пак е доста яко!

## Нещо друго!

Ако се опитвате да подкарате Omarchy на конфигурация, която не е обхваната тук, присъединете се към канала #omarchy-on-other в [общностния Discord](https://discord.gg/tXFUdasqhY).
