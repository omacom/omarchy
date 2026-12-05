# Omarchy на...

### Apple Silicon Mac рачунари

Omarchy за Apple Silicon ради на M1, M2 и M3 Mac рачунарима и MacBook Neo рачунару и инсталира се поред macOS-а. Погледајте [Omarchy за Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) у поглављу о подршци за Mac.

### Испробајте Omarchy на Mac-у

[Испробајте Omarchy](https://github.com/omacom/try-omarchy) покреће Omarchy у виртуелној машини на било ком Apple Silicon Mac рачунару са macOS 15 или новијим, без икаквог партиционисања или инсталирања поред macOS-а.

### NVIDIA RTX Spark лаптопови

ASUS ProArt P14 и Dell XPS 16 Creator Edition су у потпуности подржани. Инсталирајте помоћу ARM ISO-а, као у [Почетку рада](02-getting-started.md). Прво ажурирајте фирмвер лаптопа: на фирмверу пре званичног издања NVIDIA GPU не може да се покрене, па радну површину уместо њега исцртава процесор.

### NVIDIA DGX Spark

DGX Spark покреће комплетну Omarchy радну површину, тако да вам може бити свакодневни рачунар, као и машина за [локалне моделе](17-ai.md#local-models). Инсталирајте помоћу ARM ISO-а.

### Snapdragon лаптопови

Инсталирајте помоћу Snapdragon ISO-а. ASUS Zenbook A14 и Zenbook A16 су најбоље подржани, а Lenovo Yoga Slim 7x је одмах иза њих. Ови такође раде: ASUS Zenbook 14, Vivobook S 15 и S 16 и ProArt PZ13; Lenovo IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 и Surface Pro 11; HP OmniBook X 14 и OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; и Anduril BlueChip. Погледајте [Are We ARM Yet?](https://arewearmyet.com/) за више информација.

Omarchy инсталира фирмвер за звук, батерију и графику за ваш модел, тако да ради чак и на машини на којој никада није био Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B покреће Omarchy са ARM ISO-а, уз Bluetooth и екране до 1440p.

### VirtualBox

VirtualBox је популаран програм за покретање VM-ова. [И у њему можете да покренете Omarchy](https://github.com/omacom/omarchy/discussions/176). Али перформансе вероватно неће бити сјајне.

### VMware Workstation на Windows 11

Још један популаран програм за покретање VM-ова за Windows. [Omarchy је подешен и унутар њега](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck ради на Arch-у, што значи да можете да покренете Omarchy на свом Steam Deck-у. Altynbek Orumbayev има [комплетну скрипту за подешавање и објашњење како се то ради](https://github.com/aorumbayev/deckarchy). Како је то кул!

### NixOS

Omarchy је у ствари Arch + Hyprland, али је Henry Sipp [пренео суштину овог подешавања на NixOS](https://github.com/henrysipp/omarchy-nix). Па ако сте се навукли на Nix, ово је добра полазна тачка. Можда ће, а можда и неће остати у корак са најновијим Omarchy променама, али је ипак прилично кул!

### Нешто друго!

Ако покушавате да натерате Omarchy да ради на конфигурацији која није подразумевана, требало би да се придружите каналу #omarchy-on-other на [Discord-у наше заједнице](https://discord.gg/tXFUdasqhY).
