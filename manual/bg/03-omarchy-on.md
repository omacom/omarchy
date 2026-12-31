# Поддържан хардуер и виртуални машини

На PC с процесор Intel или AMD инсталирате Omarchy с x86 ISO, както е описано в [Инсталиране на Omarchy](02-getting-started.md). Тази глава обхваща всичко останало: ARM машините и Mac-овете, които Omarchy поддържа, как да го изпробвате във виртуална машина и проектите на общността, които го отвеждат още по-далеч.

## Поддържани машини

| Машина | Как се инсталира | Бележки |
| --- | --- | --- |
| Mac-ове с Apple Silicon (M1, M2, M3 и MacBook Neo) | От macOS, редом с macOS | Вижте [Omarchy за Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac-ове с Intel | x86 ISO | Заменя macOS. Вижте [Mac-ове с Intel](05-mac-support.md#intel-macs) |
| Лаптопи NVIDIA RTX Spark | ARM ISO | Вижте [по-долу](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Вижте [по-долу](#nvidia-dgx-spark) |
| Лаптопи Snapdragon | Snapdragon ISO | Вижте [по-долу](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи до 1440p |

### Лаптопи NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition са напълно поддържани. Инсталирайте с ARM ISO, както в [Инсталиране на Omarchy](02-getting-started.md).

Първо актуализирайте фърмуера на лаптопа: при предварителна версия на фърмуера NVIDIA GPU не може да стартира и работният плот се изчертава вместо това от процесора.

### NVIDIA DGX Spark

DGX Spark работи с пълния работен плот на Omarchy, така че може да бъде всекидневният ви компютър, както и машина за [локални модели](32-ai.md#local-models). Инсталирайте с ARM ISO. На тази машина suspend и хибернацията са изключени, вижте [захранване, сън и хибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Лаптопи Snapdragon

Инсталирайте със Snapdragon ISO. Omarchy инсталира фърмуера за звук, батерия и графика за вашия модел, така че работи дори на машина, на която никога не е имало Windows.

Флагманските избори са **ASUS Zenbook A14** и **Zenbook A16**, а **Lenovo Yoga Slim 7x** е плътно зад тях. Всички проверени модели:

| Поколение | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) и Zenbook A16; HP OmniBook Ultra 14 и OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 и Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" и 15") и Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 и S 16, и ProArt PZ13; Dell XPS 13 9345 (включително Googlebook) и Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 и OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" и 15"), Surface Pro 11 и Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" и 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Вижте [Are We ARM Yet?](https://arewearmyet.com/) за повече.

### Raspberry Pi 4

Raspberry Pi 4 Model B работи с Omarchy от ARM ISO, с Bluetooth и дисплеи до 1440p.

## Виртуални машини

Виртуалната машина (VM) ви позволява да изпробвате Omarchy вътре в операционната система, която вече използвате, без да инсталирате нищо на диска си.

| Къде | Как |
| --- | --- |
| Mac с Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) пуска Omarchy във виртуална машина на всеки Mac с Apple Silicon с macOS 15 или по-нов, без нищо за разделяне на дялове или за инсталиране редом с macOS |
| VirtualBox | [Можете да пуснете Omarchy и в него](https://github.com/omacom/omarchy/discussions/176), но производителността вероятно няма да е страхотна |
| VMware Workstation на Windows 11 | [Omarchy е била настройвана и в него](https://github.com/omacom/omarchy/discussions/572) |

Можете да изпробвате Omarchy и на истинско PC, без да го инсталирате: натиснете `Space` на началния екран на инсталатора, както е описано в [Инсталиране на Omarchy](02-getting-started.md).

## Проекти на общността

Те са създадени от членове на общността, а не от самата Omarchy.

### Steam Deck

Steam Deck работи на Arch, което означава, че можете да пуснете Omarchy на вашия Steam Deck. Altynbek Orumbayev има [цялостен скрипт за настройка и обяснение как се прави](https://github.com/aorumbayev/deckarchy). Колко яко е това!

### NixOS

Omarchy всъщност е Arch + Hyprland, но Henry Sipp е [пренесъл същността на настройката към NixOS](https://github.com/henrysipp/omarchy-nix). Така че ако сте nix-pilled, ето една добра отправна точка. Може да е актуална с последните промени в Omarchy, а може и да не е, но въпреки това е доста яка!

## Нещо друго!

Ако се опитвате да подкарате Omarchy на конфигурация, която не е обхваната тук, присъединете се към канала #omarchy-on-other в [Discord на общността](https://discord.gg/tXFUdasqhY).
