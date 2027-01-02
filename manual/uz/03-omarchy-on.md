# Qo'llab-quvvatlanadigan uskuna va virtual mashinalar

Intel yoki AMD protsessoriga ega kompyuterda Omarchy'ni [Omarchy'ni o'rnatish](02-getting-started.md) bo'limida tasvirlanganidek x86 ISO bilan o'rnatasiz. Ushbu bob qolgan hamma narsani qamrab oladi: Omarchy qo'llab-quvvatlaydigan ARM mashinalari va Mac'lar, hamda uni virtual mashinada qanday sinab ko'rish mumkinligi.

## Qo'llab-quvvatlanadigan mashinalar

| Mashina | Qanday o'rnatish kerak | Izohlar |
| --- | --- | --- |
| Apple Silicon Mac'lar (M1, M2, M3 va MacBook Neo) | macOS'dan, macOS yoniga | [Apple Silicon uchun Omarchy](05-mac-support.md#omarchy-for-apple-silicon) ga qarang |
| Intel Mac'lar | x86 ISO | macOS o'rnini egallaydi. [Intel Mac'lar](05-mac-support.md#intel-macs) ga qarang |
| NVIDIA RTX Spark noutbuklari | ARM ISO | [Quyiga](#nvidia-rtx-spark-laptops) qarang |
| NVIDIA DGX Spark | ARM ISO | [Quyiga](#nvidia-dgx-spark) qarang |
| Snapdragon noutbuklari | Snapdragon ISO | [Quyiga](#snapdragon-laptops) qarang |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth va 1440p gacha bo'lgan displeylar |

### NVIDIA RTX Spark noutbuklari

ASUS ProArt P14 va Dell XPS 16 Creator Edition to'liq qo'llab-quvvatlanadi. [Omarchy'ni o'rnatish](02-getting-started.md) bo'limidagi kabi ARM ISO bilan o'rnating. MSI, Lenovo va HP'dan RTX Spark mashinalarini ham tez orada sertifikatlash ustida ishlayapmiz.

Avval noutbukning firmware'ini yangilang: chiqishdan oldingi firmware'da NVIDIA GPU ishga tusha olmaydi, ish stoli esa uning o'rniga protsessor tomonidan chiziladi.

### NVIDIA DGX Spark

DGX Spark to'liq Omarchy ish stolini ishga tushiradi, shuning uchun u kundalik kompyuteringiz ham, [mahalliy modellar](32-ai.md#local-models) uchun quti ham bo'lishi mumkin. ARM ISO bilan o'rnating. Ushbu mashinada kutish va gibernatsiya o'chirilgan, [quvvat, uyqu va gibernatsiya](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) ga qarang.

### Snapdragon noutbuklari

Snapdragon ISO bilan o'rnating. Omarchy modelingiz uchun ovoz, batareya va grafika firmware'ini o'rnatadi, shuning uchun u hatto hech qachon Windows bo'lmagan mashinada ham ishlaydi.

Flagman tanlovlar — **ASUS Zenbook A14** va **Zenbook A16**, hamda **Lenovo Yoga Slim 7x**. Barcha tasdiqlangan modellar:

| Avlod | Modellar |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) va Zenbook A16; HP OmniBook Ultra 14 va OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) va IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" va 15") va Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 va S 16, hamda ProArt PZ13; Dell XPS 13 9345 (Googlebook'ni ham o'z ichiga oladi) va Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 va OmniBook 3 (14-hz0 va 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x va IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" va 15"), Surface Pro 11 va Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" va 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Batafsil ma'lumot uchun [Are We ARM Yet?](https://arewearmyet.com/) ga qarang.

### Raspberry Pi 4

Raspberry Pi 4 Model B Omarchy'ni ARM ISO'dan, Bluetooth va 1440p gacha bo'lgan displeylar bilan ishga tushiradi.

## Virtual mashinalar

Virtual mashina (VM) Omarchy'ni diskingizga hech narsa o'rnatmasdan, allaqachon ishlatayotgan operatsion tizimingiz ichida sinab ko'rish imkonini beradi.

| Qayerda | Qanday |
| --- | --- |
| Apple Silicon Mac | [Omarchy'ni sinab ko'ring](https://github.com/omacom/try-omarchy) Omarchy'ni macOS 15 yoki undan yangiroq versiyaga ega har qanday Apple Silicon Mac'da virtual mashinada ishga tushiradi, macOS yoniga hech narsani bo'lish yoki o'rnatish shart emas |
| VirtualBox | [Unda ham Omarchy'ni ishga tushirishingiz mumkin](https://github.com/omacom/omarchy/discussions/176), lekin unumdorlik ehtimol unchalik yaxshi bo'lmaydi |
| Windows 11'dagi VMware Workstation | [Omarchy unda ham o'rnatilgan](https://github.com/omacom/omarchy/discussions/572) |

Allaqachon Omarchy'damisiz? Omamox uning ichida yana Omarchy mashinalarini ishga tushiradi, bu biror narsani sinab ko'rish yoki agentga o'zining alohida kompyuterini berish uchun qulay. Uni `omarchy pkg add omamox` bilan o'rnating, keyin `omarchy vm open` ni ishga tushiring.

Omarchy'ni haqiqiy kompyuterda ham uni o'rnatmasdan sinab ko'rishingiz mumkin: o'rnatuvchining xush kelibsiz ekranida `Space` ni bosing, [Omarchy'ni o'rnatish](02-getting-started.md) bo'limida tasvirlanganidek.

## Boshqa biror narsa!

Agar Omarchy'ni bu yerda ko'rsatilmagan konfiguratsiyada ishga tushirishga harakat qilayotgan bo'lsangiz, [hamjamiyat Discord](https://discord.gg/tXFUdasqhY) dagi #omarchy-on-other kanaliga qo'shiling.
