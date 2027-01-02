# Поддържан хардуер и виртуални машини

На PC с процесор Intel или AMD инсталирате Omarchy с x86 ISO, както е описано в [Инсталиране на Omarchy](02-getting-started.md). Тази глава обхваща всичко останало: ARM машините и Mac компютрите, които Omarchy поддържа, и как да го изпробвате във виртуална машина.

## Поддържани машини

| Машина | Как се инсталира | Бележки |
| --- | --- | --- |
| Mac компютри с Apple Silicon (M1, M2, M3 и MacBook Neo) | От macOS, до macOS | Вижте [Omarchy за Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac компютри с Intel | x86 ISO | Замества macOS. Вижте [Mac компютри с Intel](05-mac-support.md#intel-macs) |
| Лаптопи NVIDIA RTX Spark | ARM ISO | Вижте [по-долу](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Вижте [по-долу](#nvidia-dgx-spark) |
| Лаптопи Snapdragon | Snapdragon ISO | Вижте [по-долу](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи до 1440p |

### Лаптопи NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition са напълно поддържани. Инсталирайте с ARM ISO, както в [Инсталиране на Omarchy](02-getting-started.md). Работим и по това скоро да сертифицираме RTX Spark машините от MSI, Lenovo и HP.

Първо актуализирайте фърмуера на лаптопа: при предварителния фърмуер NVIDIA GPU не може да стартира и работният плот се изчертава от процесора вместо това.

### NVIDIA DGX Spark

DGX Spark работи с пълния работен плот на Omarchy, така че може да е всекидневният ви компютър, както и машина за [локални модели](32-ai.md#local-models). Инсталирайте с ARM ISO. Приостановяването и хибернацията са изключени на тази машина, вижте [захранване, сън и хибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Лаптопи Snapdragon

Инсталирайте със Snapdragon ISO. Omarchy инсталира фърмуера за звука, батерията и графиката за вашия модел, така че работи дори на машина, на която никога не е имало Windows.

Водещите предложения са **ASUS Zenbook A14** и **Zenbook A16**, както и **Lenovo Yoga Slim 7x**. Всички проверени модели:

| Поколение | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) и Zenbook A16; HP OmniBook Ultra 14 и OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) и IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" и 15") и Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 и S 16, и ProArt PZ13; Dell XPS 13 9345 (включително Googlebook) и Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 и OmniBook 3 (14-hz0 и 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" и 15"), Surface Pro 11 и Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" и 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Вижте [Are We ARM Yet?](https://arewearmyet.com/) за повече.

### Raspberry Pi 4

Raspberry Pi 4 Model B работи с Omarchy от ARM ISO, с Bluetooth и дисплеи до 1440p.

## Виртуални машини

Виртуалната машина (VM) ви позволява да изпробвате Omarchy вътре в операционната система, която вече използвате, без да инсталирате нищо на диска си.

| Къде | Как |
| --- | --- |
| Mac с Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) изпълнява Omarchy във виртуална машина на всеки Mac с Apple Silicon с macOS 15 или по-нов, без нищо за разделяне на дялове или инсталиране до macOS |
| VirtualBox | [Можете да стартирате Omarchy и в това](https://github.com/omacom/omarchy/discussions/176), но производителността вероятно няма да е страхотна |
| VMware Workstation на Windows 11 | [Omarchy е настройван и вътре в това](https://github.com/omacom/omarchy/discussions/572) |

Вече сте на Omarchy? Omamox изпълнява още Omarchy машини вътре в него, което е удобно, за да изпробвате нещо или да дадете на агент компютър само за него. Инсталирайте го с `omarchy pkg add omamox`, след това изпълнете `omarchy vm open`.

Можете също да изпробвате Omarchy на истински PC, без да го инсталирате: натиснете `Space` на приветствения екран на инсталатора, както е описано в [Инсталиране на Omarchy](02-getting-started.md).

## Нещо друго!

Ако се опитвате да подкарате Omarchy на конфигурация, която не е обхваната тук, присъединете се към канала #omarchy-on-other в [общностния Discord](https://discord.gg/tXFUdasqhY).
