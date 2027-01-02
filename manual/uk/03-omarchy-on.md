# Підтримуване обладнання та віртуальні машини

На PC з процесором Intel або AMD ви встановлюєте Omarchy за допомогою ISO для x86, як описано в розділі [Встановлення Omarchy](02-getting-started.md). У цьому розділі розглянуто все інше: машини на ARM та комп’ютери Mac, які підтримує Omarchy, а також те, як спробувати її у віртуальній машині.

## Підтримувані машини

| Машина | Як встановити | Примітки |
| --- | --- | --- |
| Комп’ютери Mac на Apple Silicon (M1, M2, M3 та MacBook Neo) | З macOS, поруч із macOS | Див. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Комп’ютери Mac на Intel | ISO для x86 | Замінює macOS. Див. [Комп’ютери Mac на Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ISO для ARM | Див. [нижче](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO для ARM | Див. [нижче](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | ISO для Snapdragon | Див. [нижче](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO для ARM | Bluetooth і дисплеї до 1440p |

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 і Dell XPS 16 Creator Edition повністю підтримуються. Встановлюйте за допомогою ISO для ARM, як у розділі [Встановлення Omarchy](02-getting-started.md). Ми також працюємо над тим, щоб незабаром сертифікувати машини RTX Spark від MSI, Lenovo та HP.

Спершу оновіть прошивку ноутбука: на передрелізній прошивці GPU NVIDIA не може запуститися, і робочий стіл натомість малює процесор.

### NVIDIA DGX Spark

DGX Spark запускає повноцінний робочий стіл Omarchy, тож він може бути вашим повсякденним комп’ютером, а також машиною для [локальних моделей](32-ai.md#local-models). Встановлюйте за допомогою ISO для ARM. Режим призупинення та гібернація на цій машині вимкнені, див. [живлення, сон і гібернація](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ноутбуки Snapdragon

Встановлюйте за допомогою ISO для Snapdragon. Omarchy встановлює прошивки звуку, акумулятора та графіки для вашої моделі, тож усе працює навіть на машині, на якій ніколи не було Windows.

Флагманський вибір — **ASUS Zenbook A14** і **Zenbook A16**, а також **Lenovo Yoga Slim 7x**. Усі перевірені моделі:

| Покоління | Моделі |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) та Zenbook A16; HP OmniBook Ultra 14 та OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) та IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" та 15") та Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 та S 16, а також ProArt PZ13; Dell XPS 13 9345 (зокрема Googlebook) та Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 та OmniBook 3 (14-hz0 та 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x та IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" та 15"), Surface Pro 11 та Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" та 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Більше див. на [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B запускає Omarchy з ISO для ARM, з Bluetooth і дисплеями до 1440p.

## Віртуальні машини

Віртуальна машина (VM) дає змогу спробувати Omarchy всередині операційної системи, яку ви вже використовуєте, без встановлення будь-чого на диск.

| Де | Як |
| --- | --- |
| Mac на Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускає Omarchy у віртуальній машині на будь-якому Mac на Apple Silicon з macOS 15 або новішою, без потреби щось розбивати на розділи чи встановлювати поруч із macOS |
| VirtualBox | [Omarchy можна запустити і всередині нього](https://github.com/omacom/omarchy/discussions/176), але продуктивність, імовірно, буде не дуже |
| VMware Workstation на Windows 11 | [Omarchy також налаштовували всередині нього](https://github.com/omacom/omarchy/discussions/572) |

Вже на Omarchy? Omamox запускає всередині неї додаткові машини Omarchy, що зручно, коли треба щось випробувати або дати агенту власний комп’ютер. Встановіть його командою `omarchy pkg add omamox`, а потім запустіть `omarchy vm open`.

Ви також можете спробувати Omarchy на реальному PC без встановлення: натисніть `Space` на екрані привітання інсталятора, як описано в розділі [Встановлення Omarchy](02-getting-started.md).

## Щось інше!

Якщо ви намагаєтеся запустити Omarchy на конфігурації, якої тут не описано, долучайтеся до каналу #omarchy-on-other у [Discord спільноти](https://discord.gg/tXFUdasqhY).
