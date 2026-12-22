# Подржани хардвер и виртуелне машине

На PC рачунару са Intel или AMD процесором, Omarchy инсталирате помоћу x86 ISO-а као што је описано у [Инсталирање Omarchy-ја](02-getting-started.md). Ово поглавље покрива све остало: ARM машине и Mac рачунаре које Omarchy подржава, како да га испробате у виртуелној машини и пројекте заједнице који га воде даље.

## Подржане машине

| Машина | Како се инсталира | Напомене |
| --- | --- | --- |
| Apple Silicon Mac рачунари (M1, M2, M3 и MacBook Neo) | Из macOS-а, поред macOS-а | Погледајте [Omarchy за Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac рачунари | x86 ISO | Замењује macOS. Погледајте [Intel Mac рачунари](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark лаптопови | ARM ISO | Погледајте [испод](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Погледајте [испод](#nvidia-dgx-spark) |
| Snapdragon лаптопови | Snapdragon ISO | Погледајте [испод](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и екрани до 1440p |

### NVIDIA RTX Spark лаптопови

ASUS ProArt P14 и Dell XPS 16 Creator Edition су у потпуности подржани. Инсталирајте помоћу ARM ISO-а, као у [Инсталирање Omarchy-ја](02-getting-started.md).

Прво ажурирајте фирмвер лаптопа: на претпродукцијском фирмверу NVIDIA GPU не може да се покрене, па радну површину уместо тога исцртава процесор.

### NVIDIA DGX Spark

DGX Spark покреће комплетну Omarchy радну површину, тако да вам може бити свакодневни рачунар, као и машина за [локалне моделе](32-ai.md#local-models). Инсталирајте помоћу ARM ISO-а. Суспендовање и хибернација су искључени на овој машини, погледајте [напајање, спавање и хибернација](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon лаптопови

Инсталирајте помоћу Snapdragon ISO-а. Omarchy инсталира фирмвер за звук, батерију и графику за ваш модел, тако да ради чак и на машини на којој никада није био Windows.

| Колико добро | Модели |
| --- | --- |
| Најбоље подржани | ASUS Zenbook A14 и Zenbook A16 |
| Одмах иза њих | Lenovo Yoga Slim 7x |
| Такође раде | ASUS Zenbook 14, Vivobook S 15 и S 16 и ProArt PZ13; Lenovo IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 и Surface Pro 11; HP OmniBook X 14 и OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

За више информација погледајте [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B покреће Omarchy са ARM ISO-а, уз Bluetooth и екране до 1440p.

## Виртуелне машине

Виртуелна машина (VM) вам омогућава да испробате Omarchy унутар оперативног система који већ користите, без инсталирања било чега на диск.

| Где | Како |
| --- | --- |
| Apple Silicon Mac | [Испробајте Omarchy](https://github.com/omacom/try-omarchy) покреће Omarchy у виртуелној машини на било ком Apple Silicon Mac рачунару са macOS 15 или новијим, без икаквог партиционисања или инсталирања поред macOS-а |
| VirtualBox | [Omarchy можете покренути и унутар њега](https://github.com/omacom/omarchy/discussions/176), али перформансе вероватно неће бити сјајне |
| VMware Workstation на Windows 11 | [Omarchy је подешен и унутар њега](https://github.com/omacom/omarchy/discussions/572) |

Omarchy можете испробати и на правом PC рачунару без инсталирања: притисните `Space` на почетном екрану инсталатера, као што је описано у [Инсталирање Omarchy-ја](02-getting-started.md).

## Пројекти заједнице

Ове су направили чланови заједнице, а не сам Omarchy.

### Steam Deck

Steam Deck ради на Arch-у, што значи да Omarchy можете покренути на свом Steam Deck-у. Altynbek Orumbayev има [комплетну скрипту за подешавање и објашњење како се то ради](https://github.com/aorumbayev/deckarchy). Колико је то кул!

### NixOS

Omarchy је заправо Arch + Hyprland, али је Henry Sipp [пренео суштину овог подешавања на NixOS](https://github.com/henrysipp/omarchy-nix). Дакле, ако сте се навукли на Nix, ово је добра полазна тачка. Можда ће, а можда и неће, остати у току са најновијим променама у Omarchy-ју, али је свеједно прилично кул!

## Нешто друго!

Ако покушавате да покренете Omarchy на конфигурацији која овде није обрађена, придружите се каналу #omarchy-on-other на [Discord-у заједнице](https://discord.gg/tXFUdasqhY).
