# Omarchy башка платформаларда

### Apple Silicon Mac'тар

Apple Silicon үчүн Omarchy M1, M2 жана M3 Mac'тарда жана MacBook Neo'до иштейт жана macOS'тун жанына орнотулат. Mac колдоосу бөлүмүндөгү [Apple Silicon үчүн Omarchy](44-mac-support.md#omarchy-for-apple-silicon) бөлүгүн караңыз.

### Omarchy'ни Mac'та сынап көрүү

[Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 же андан жаңы версиясы бар каалаган Apple Silicon Mac'та Omarchy'ни виртуалдык машинада иштетет, macOS'тун жанына эч нерсени бөлүп же орнотуунун кереги жок.

### NVIDIA RTX Spark ноутбуктары

ASUS ProArt P14 жана Dell XPS 16 Creator Edition толук колдоого алынат. [Баштоо](02-getting-started.md) бөлүмүндөгүдөй ARM ISO менен орнотуңуз. Адегенде ноутбуктун микропрограммасын жаңыртыңыз: чыгарылышка чейинки микропрограммада NVIDIA GPU иштей албайт, ошондо иш тактасын анын ордуна процессор тартат.

### NVIDIA DGX Spark

DGX Spark толук Omarchy иш тактасын иштетет, ошондуктан ал [жергиликтүү моделдер](17-ai.md#local-models) үчүн кутуча гана эмес, күнүмдүк компьютериңиз да боло алат. ARM ISO менен орнотуңуз.

### Snapdragon ноутбуктары

Snapdragon ISO менен орнотуңуз. ASUS Zenbook A14 жана Zenbook A16 эң жакшы колдоого алынат, алардан кийин эле Lenovo Yoga Slim 7x турат. Булар да иштейт: ASUS Zenbook 14, Vivobook S 15 жана S 16, ProArt PZ13; Lenovo IdeaPad Slim 5x жана IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 жана Surface Pro 11; HP OmniBook X 14 жана OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; жана Anduril BlueChip. Кененирээк [Are We ARM Yet?](https://arewearmyet.com/) сайтын караңыз.

Omarchy моделиңиз үчүн үн, батарея жана графика микропрограммаларын орнотот, ошондуктан ал эч качан Windows орнотулбаган машинада да иштейт.

### Raspberry Pi 4

Raspberry Pi 4 Model B Omarchy'ни ARM ISO'дон иштетет, Bluetooth жана 1440p'ге чейинки дисплейлер менен.

### VirtualBox

VirtualBox — VM иштетүү үчүн белгилүү программа. [Omarchy'ни анын ичинде да иштетсеңиз болот](https://github.com/omacom/omarchy/discussions/176). Бирок өндүрүмдүүлүгү анча жакшы болбосо керек.

### Windows 11'деги VMware Workstation

Windows үчүн дагы бир белгилүү VM программасы. [Omarchy анын ичинде да орнотулуп көрүлгөн](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck Arch'та иштейт, демек Omarchy'ни Steam Deck'иңизде иштетсеңиз болот. Altynbek Orumbayev'дин [муну кантип жасоо боюнча толук орнотуу скрипти жана түшүндүрмөсү](https://github.com/aorumbayev/deckarchy) бар. Сонун эмеспи!

### NixOS

Omarchy чындыгында Arch + Hyprland, бирок Henry Sipp [орнотуунун маңызын NixOS'ко көчүргөн](https://github.com/henrysipp/omarchy-nix). Ошондуктан nix'ке берилип калган болсоңуз, бул жакшы башталыш. Ал Omarchy'нин акыркы өзгөрүүлөрүнөн артта калбай жаңыланып турушу да, турбашы да мүмкүн, бирок баары бир абдан кызык!

### Башка бир нерсе!

Эгер Omarchy'ни демейки эмес конфигурацияда иштетүүгө аракет кылып жатсаңыз, [биздин Discord коомчулугубуздагы](https://discord.gg/tXFUdasqhY) #omarchy-on-other каналына кошулушуңуз керек.
