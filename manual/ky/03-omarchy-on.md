# Колдоого алынган жабдуулар жана виртуалдык машиналар

Intel же AMD процессору бар PC'де Omarchy'ни [Omarchy'ни орнотуу](02-getting-started.md) бөлүмүндө жазылгандай x86 ISO менен орнотосуз. Бул бөлүм калганынын баарын камтыйт: Omarchy колдогон ARM машиналары жана Mac'тар жана аны виртуалдык машинада кантип сынап көрүү.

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

ASUS ProArt P14 жана Dell XPS 16 Creator Edition толук колдоого алынат. [Omarchy'ни орнотуу](02-getting-started.md) бөлүмүндөгүдөй ARM ISO менен орнотуңуз. MSI, Lenovo жана HP'нин RTX Spark машиналарын да жакында тастыктоонун үстүндө иштеп жатабыз.

Адегенде ноутбуктун микропрограммасын жаңыртыңыз: чыгарылышка чейинки микропрограммада NVIDIA GPU иштей албайт, ошондо иш тактасын анын ордуна процессор тартат.

### NVIDIA DGX Spark

DGX Spark толук Omarchy иш тактасын иштетет, ошондуктан ал [жергиликтүү моделдер](32-ai.md#local-models) үчүн кутуча гана эмес, күнүмдүк компьютериңиз да боло алат. ARM ISO менен орнотуңуз. Бул машинада уйку режими жана терең уйку өчүрүлгөн, [кубат, уйку жана терең уйку](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) бөлүмүн караңыз.

### Snapdragon ноутбуктары

Snapdragon ISO менен орнотуңуз. Omarchy моделиңиз үчүн үн, батарея жана графика микропрограммаларын орнотот, ошондуктан ал эч качан Windows орнотулбаган машинада да иштейт.

Эң мыкты тандоолор — **ASUS Zenbook A14** жана **Zenbook A16**, ошондой эле **Lenovo Yoga Slim 7x**. Текшерилген бардык моделдер:

| Муун | Моделдер |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) жана Zenbook A16; HP OmniBook Ultra 14 жана OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) жана IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" жана 15") жана Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 жана S 16, ProArt PZ13; Dell XPS 13 9345 (Googlebook да) жана Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 жана OmniBook 3 (14-hz0 жана 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x жана IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" жана 15"), Surface Pro 11 жана Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" жана 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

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

Omarchy'ни мурунтан колдонуп жатасызбы? Omamox анын ичинде дагы Omarchy машиналарын иштетет, бул бир нерсени сынап көрүү же агентке өз компьютерин берүү үчүн ыңгайлуу. Аны `omarchy pkg add omamox` менен орнотуп, андан кийин `omarchy vm open` иштетиңиз.

Omarchy'ни чыныгы PC'де да орнотпостон сынап көрсөңүз болот: [Omarchy'ни орнотуу](02-getting-started.md) бөлүмүндө жазылгандай, орноткучтун куттуктоо экранында `Space` басыңыз.

## Башка бир нерсе!

Эгер Omarchy'ни бул жерде камтылбаган конфигурацияда иштетүүгө аракет кылып жатсаңыз, [коомчулуктун Discord'ундагы](https://discord.gg/tXFUdasqhY) #omarchy-on-other каналына кошулуңуз.
