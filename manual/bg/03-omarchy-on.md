# Поддържан хардуер и виртуални машини

На PC с процесор Intel или AMD инсталирате Omarchy с x86 ISO, както е описано в [Инсталиране на Omarchy](02-getting-started.md). Тази глава обхваща всичко останало: ARM машините и Mac-овете, които Omarchy поддържа, как да го пробвате във виртуална машина и проектите на общността, които го отвеждат още по-далеч.

## Поддържани машини

| Машина | Как се инсталира | Бележки |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, and the MacBook Neo) | От macOS, редом с macOS | Вижте [Omarchy за Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Замества macOS. Вижте [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptops | ARM ISO | Вижте [по-долу](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Вижте [по-долу](#nvidia-dgx-spark) |
| Snapdragon laptops | Snapdragon ISO | Вижте [по-долу](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи до 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 и Dell XPS 16 Creator Edition се поддържат напълно. Инсталирайте с ARM ISO, както е описано в [Инсталиране на Omarchy](02-getting-started.md).

Първо актуализирайте фърмуера на лаптопа: при предварителен фърмуер NVIDIA GPU не може да стартира и работният плот вместо това се изчертава от процесора.

### NVIDIA DGX Spark

DGX Spark изпълнява пълния работен плот на Omarchy, така че може да бъде вашият ежедневен компютър, както и машина за [локални модели](32-ai.md#local-models). Инсталирайте с ARM ISO. Приостановяването и хибернацията са изключени на тази машина, вижте [захранване, сън и хибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Инсталирайте със Snapdragon ISO. Omarchy инсталира фърмуера за звука, батерията и графиката за вашия модел, така че работи дори на машина, на която никога не е имало Windows.

Водещите избори са **ASUS Zenbook A14** и **Zenbook A16**, а **Lenovo Yoga Slim 7x** е плътно зад тях. Всички проверени модели:

| Поколение | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Вижте [Are We ARM Yet?](https://arewearmyet.com/) за повече информация.

### Raspberry Pi 4

Raspberry Pi 4 Model B изпълнява Omarchy от ARM ISO, с Bluetooth и дисплеи до 1440p.

## Виртуални машини

Виртуалната машина (VM) ви позволява да пробвате Omarchy в операционната система, която вече използвате, без да инсталирате нищо на диска си.

| Къде | Как |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) изпълнява Omarchy във виртуална машина на всеки Apple Silicon Mac с macOS 15 или по-нов, без нищо за разделяне или инсталиране редом с macOS |
| VirtualBox | [Можете да изпълнявате Omarchy и в това](https://github.com/omacom/omarchy/discussions/176), но производителността вероятно няма да е страхотна |
| VMware Workstation on Windows 11 | [Omarchy е настройван и в това](https://github.com/omacom/omarchy/discussions/572) |

Можете също да пробвате Omarchy на истинско PC, без да го инсталирате: натиснете `Space` на началния екран на инсталатора, както е описано в [Инсталиране на Omarchy](02-getting-started.md).

## Проекти на общността

Те са направени от членове на общността, а не от самото Omarchy.

### Steam Deck

Steam Deck работи на Arch, което означава, че можете да изпълнявате Omarchy на вашия Steam Deck. Altynbek Orumbayev има [пълен скрипт за настройка и обяснение как да го направите](https://github.com/aorumbayev/deckarchy). Колко яко е това!

### NixOS

Omarchy всъщност е Arch + Hyprland, но Henry Sipp е [пренесъл същността на настройката към NixOS](https://github.com/henrysipp/omarchy-nix). Така че, ако сте се запалили по Nix, ето една добра отправна точка. Може да е актуално спрямо най-новите промени в Omarchy, а може и да не е, но въпреки това е доста яко!

## Нещо друго!

Ако се опитвате да подкарате Omarchy на конфигурация, която не е обхваната тук, присъединете се към канала #omarchy-on-other в [Discord на общността](https://discord.gg/tXFUdasqhY).
