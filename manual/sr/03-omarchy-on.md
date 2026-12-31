# Подржани хардвер и виртуелне машине

На PC-у са Intel или AMD процесором, Omarchy инсталирате помоћу x86 ISO-а, као што је описано у [Инсталирање Omarchy-ја](02-getting-started.md). Ово поглавље покрива све остало: ARM машине и Mac-ове које Omarchy подржава, како да га испробате у виртуелној машини и пројекте заједнице који га воде даље.

## Подржане машине

| Машина | Како се инсталира | Напомене |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, and the MacBook Neo) | Из macOS-а, поред macOS-а | Погледајте [Omarchy за Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Замењује macOS. Погледајте [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark лаптопови | ARM ISO | Погледајте [испод](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Погледајте [испод](#nvidia-dgx-spark) |
| Snapdragon лаптопови | Snapdragon ISO | Погледајте [испод](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и екрани до 1440p |

### NVIDIA RTX Spark лаптопови

ASUS ProArt P14 и Dell XPS 16 Creator Edition су у потпуности подржани. Инсталирајте помоћу ARM ISO-а, као у [Инсталирање Omarchy-ја](02-getting-started.md).

Прво ажурирајте фирмвер лаптопа: на фирмверу пре званичног издања NVIDIA GPU не може да се покрене, па радну површину уместо тога црта процесор.

### NVIDIA DGX Spark

DGX Spark покреће целу Omarchy радну површину, па може да вам буде свакодневни рачунар, као и машина за [локалне моделе](32-ai.md#local-models). Инсталирајте помоћу ARM ISO-а. Стање мировања и хибернација су искључени на овој машини, погледајте [напајање, спавање и хибернација](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon лаптопови

Инсталирајте помоћу Snapdragon ISO-а. Omarchy инсталира фирмвер за звук, батерију и графику за ваш модел, па ради чак и на машини на којој никада није био Windows.

Најбољи избори су **ASUS Zenbook A14** и **Zenbook A16**, а одмах иза њих је **Lenovo Yoga Slim 7x**. Сви проверени модели:

| Генерација | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) и Zenbook A16; HP OmniBook Ultra 14 и OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 и Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" и 15") и Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 и S 16, и ProArt PZ13; Dell XPS 13 9345 (укључујући Googlebook) и Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 и OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" и 15"), Surface Pro 11 и Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" и 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Погледајте [Are We ARM Yet?](https://arewearmyet.com/) за више информација.

### Raspberry Pi 4

Raspberry Pi 4 Model B покреће Omarchy са ARM ISO-а, уз Bluetooth и екране до 1440p.

## Виртуелне машине

Виртуелна машина (VM) вам омогућава да испробате Omarchy унутар оперативног система који већ користите, без инсталирања било чега на диск.

| Где | Како |
| --- | --- |
| Apple Silicon Mac | [Испробајте Omarchy](https://github.com/omacom/try-omarchy) покреће Omarchy у виртуелној машини на било ком Apple Silicon Mac-у са macOS 15 или новијим, без икаквог дељења диска на партиције или инсталирања поред macOS-а |
| VirtualBox | [Можете да покренете Omarchy и унутар тога](https://github.com/omacom/omarchy/discussions/176), али перформансе вероватно неће бити сјајне |
| VMware Workstation на Windows 11 | [Omarchy је подешен и унутар тога](https://github.com/omacom/omarchy/discussions/572) |

Можете да испробате Omarchy и на правом PC-у без инсталирања: притисните `Space` на почетном екрану инсталера, као што је описано у [Инсталирање Omarchy-ја](02-getting-started.md).

## Пројекти заједнице

Њих праве чланови заједнице, а не сам Omarchy.

### Steam Deck

Steam Deck ради на Arch-у, што значи да можете да покренете Omarchy на свом Steam Deck-у. Altynbek Orumbayev има [комплетну скрипту за подешавање и објашњење како то да урадите](https://github.com/aorumbayev/deckarchy). Како је то кул!

### NixOS

Omarchy је заправо Arch + Hyprland, али је Henry Sipp [пренео суштину подешавања на NixOS](https://github.com/henrysipp/omarchy-nix). Па ако сте се навукли на Nix, ово је добра полазна тачка. Можда ће, а можда и неће, остати ажуран са најновијим променама у Omarchy-ју, али је ипак прилично кул!

## Нешто друго!

Ако покушавате да натерате Omarchy да ради на конфигурацији која овде није покривена, придружите се каналу #omarchy-on-other на [Discord-у заједнице](https://discord.gg/tXFUdasqhY).
