# Колдоого алынган жабдуулар жана виртуалдык машиналар

Intel же AMD процессору бар PC'де Omarchy'ни [Omarchy'ни орнотуу](02-getting-started.md) бөлүмүндө жазылгандай x86 ISO менен орнотосуз. Бул бөлүм калганынын баарын камтыйт: Omarchy колдогон ARM машиналары жана Mac'тар, аны виртуалдык машинада кантип сынап көрүү жана аны андан ары өнүктүргөн коомчулук долбоорлору.

## Колдоого алынган машиналар

| Машина | Кантип орнотуу | Эскертүүлөр |
| --- | --- | --- |
| Apple Silicon Mac'тар (M1, M2, M3 жана MacBook Neo) | macOS ичинен, macOS'тун жанына | [Apple Silicon үчүн Omarchy](05-mac-support.md#omarchy-for-apple-silicon) бөлүмүн караңыз |
| Intel Mac'тар | x86 ISO | macOS'тун ордун басат. [Intel Mac'тар](05-mac-support.md#intel-macs) бөлүмүн караңыз |
| NVIDIA RTX Spark ноутбуктары | ARM ISO | [Төмөндө](#nvidia-rtx-spark-laptops) караңыз |
| NVIDIA DGX Spark | ARM ISO | [Төмөндө](#nvidia-dgx-spark) караңыз |
| Snapdragon ноутбуктары | Snapdragon ISO | [Төмөндө](#snapdragon-laptops) караңыз |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth жана 1440p'ге чейинки дисплейлер |

### NVIDIA RTX Spark ноутбуктары

ASUS ProArt P14 жана Dell XPS 16 Creator Edition толук колдоого алынат. [Omarchy'ни орнотуу](02-getting-started.md) бөлүмүндөгүдөй ARM ISO менен орнотуңуз.

Адегенде ноутбуктун микропрограммасын жаңыртыңыз: чыгарылышка чейинки микропрограммада NVIDIA GPU иштей албайт, ошондо иш тактасын анын ордуна процессор тартат.

### NVIDIA DGX Spark

DGX Spark толук Omarchy иш тактасын иштетет, ошондуктан ал [жергиликтүү моделдер](32-ai.md#local-models) үчүн кутуча гана эмес, күнүмдүк компьютериңиз да боло алат. ARM ISO менен орнотуңуз. Бул машинада уйку режими жана терең уйку өчүрүлгөн, [кубат, уйку жана терең уйку](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) бөлүмүн караңыз.

### Snapdragon ноутбуктары

Snapdragon ISO менен орнотуңуз. Omarchy моделиңиз үчүн үн, батарея жана графика микропрограммаларын орнотот, ошондуктан ал эч качан Windows орнотулбаган машинада да иштейт.

| Канчалык жакшы | Моделдер |
| --- | --- |
| Эң жакшы колдоого алынат | ASUS Zenbook A14 жана Zenbook A16 |
| Алардан кийин эле | Lenovo Yoga Slim 7x |
| Булар да иштейт | ASUS Zenbook 14, Vivobook S 15 жана S 16, ProArt PZ13; Lenovo IdeaPad Slim 5x жана IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 жана Surface Pro 11; HP OmniBook X 14 жана OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Кененирээк [Are We ARM Yet?](https://arewearmyet.com/) сайтын караңыз.

### Raspberry Pi 4

Raspberry Pi 4 Model B Omarchy'ни ARM ISO'дон иштетет, Bluetooth жана 1440p'ге чейинки дисплейлер менен.

## Виртуалдык машиналар

Виртуалдык машина (VM) дискиңизге эч нерсе орнотпостон, Omarchy'ни учурда колдонуп жаткан операциялык тутумуңуздун ичинде сынап көрүүгө мүмкүндүк берет.

| Кайда | Кантип |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 же андан жаңы версиясы бар каалаган Apple Silicon Mac'та Omarchy'ни виртуалдык машинада иштетет, macOS'тун жанына эч нерсени бөлүп же орнотуунун кереги жок |
| VirtualBox | [Omarchy'ни анын ичинде да иштетсеңиз болот](https://github.com/omacom/omarchy/discussions/176), бирок өндүрүмдүүлүгү анча жакшы болбосо керек |
| Windows 11'деги VMware Workstation | [Omarchy анын ичинде да орнотулуп көрүлгөн](https://github.com/omacom/omarchy/discussions/572) |

Omarchy'ни чыныгы PC'де да орнотпостон сынап көрсөңүз болот: [Omarchy'ни орнотуу](02-getting-started.md) бөлүмүндө жазылгандай, орноткучтун куттуктоо экранында `Space` басыңыз.

## Коомчулук долбоорлору

Буларды Omarchy өзү эмес, коомчулуктун мүчөлөрү жасаган.

### Steam Deck

Steam Deck Arch'та иштейт, демек Omarchy'ни Steam Deck'иңизде иштетсеңиз болот. Altynbek Orumbayev'дин [муну кантип жасоо боюнча толук орнотуу скрипти жана түшүндүрмөсү](https://github.com/aorumbayev/deckarchy) бар. Сонун эмеспи!

### NixOS

Omarchy чындыгында Arch + Hyprland, бирок Henry Sipp [орнотуунун маңызын NixOS'ко көчүргөн](https://github.com/henrysipp/omarchy-nix). Ошондуктан nix'ке берилип калган болсоңуз, бул жакшы башталыш. Ал Omarchy'нин акыркы өзгөрүүлөрүнөн артта калбай жаңыланып турушу да, турбашы да мүмкүн, бирок баары бир абдан кызык!

## Башка бир нерсе!

Эгер Omarchy'ни бул жерде камтылбаган конфигурацияда иштетүүгө аракет кылып жатсаңыз, [коомчулуктун Discord'ундагы](https://discord.gg/tXFUdasqhY) #omarchy-on-other каналына кошулуңуз.
