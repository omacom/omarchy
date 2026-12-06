# Qo'llab-quvvatlanadigan uskuna va virtual mashinalar

Intel yoki AMD protsessoriga ega PC'da siz Omarchy'ni [Omarchy'ni o'rnatish](02-getting-started.md) bo'limida tasvirlanganidek x86 ISO bilan o'rnatasiz. Bu bob qolgan hamma narsani qamrab oladi: Omarchy qo'llab-quvvatlaydigan ARM mashinalari va Mac'lar, uni virtual mashinada qanday sinab ko'rish va uni yanada ilgari suradigan hamjamiyat loyihalari.

## Qo'llab-quvvatlanadigan mashinalar

| Mashina | Qanday o'rnatiladi | Izohlar |
| --- | --- | --- |
| Apple Silicon Mac'lar (M1, M2, M3 va MacBook Neo) | macOS ichidan, macOS yoniga | [Apple Silicon uchun Omarchy](05-mac-support.md#omarchy-for-apple-silicon) ga qarang |
| Intel Mac'lar | x86 ISO | macOS o'rnini bosadi. [Intel Mac'lar](05-mac-support.md#intel-macs) ga qarang |
| NVIDIA RTX Spark noutbuklari | ARM ISO | [Quyida](#nvidia-rtx-spark-laptops) ga qarang |
| NVIDIA DGX Spark | ARM ISO | [Quyida](#nvidia-dgx-spark) ga qarang |
| Snapdragon noutbuklari | Snapdragon ISO | [Quyida](#snapdragon-laptops) ga qarang |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth va 1440p gacha bo'lgan displeylar |

### NVIDIA RTX Spark noutbuklari

ASUS ProArt P14 va Dell XPS 16 Creator Edition to'liq qo'llab-quvvatlanadi. [Omarchy'ni o'rnatish](02-getting-started.md) bo'limidagi kabi ARM ISO bilan o'rnating.

Avval noutbukning firmware'ini yangilang: pre-release firmware'da NVIDIA GPU ishga tusha olmaydi va ish stoli uning o'rniga protsessor tomonidan chiziladi.

### NVIDIA DGX Spark

DGX Spark to'liq Omarchy ish stolini ishga tushiradi, shuning uchun u [mahalliy modellar](32-ai.md#local-models) uchun quti bo'lish bilan birga kundalik kompyuteringiz ham bo'lishi mumkin. ARM ISO bilan o'rnating. Bu mashinada uyquga ketish va gibernatsiya o'chirilgan, [quvvat, uyqu va gibernatsiya](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) ga qarang.

### Snapdragon noutbuklari

Snapdragon ISO bilan o'rnating. Omarchy modelingiz uchun ovoz, batareya va grafika firmware'ini o'rnatadi, shuning uchun u hatto hech qachon Windows o'rnatilmagan mashinada ham ishlaydi.

| Qanchalik yaxshi | Modellar |
| --- | --- |
| Eng yaxshi qo'llab-quvvatlanadigan | ASUS Zenbook A14 va Zenbook A16 |
| Undan keyingi o'rinda | Lenovo Yoga Slim 7x |
| Shuningdek ishlaydi | ASUS Zenbook 14, Vivobook S 15 va S 16, va ProArt PZ13; Lenovo IdeaPad Slim 5x va IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, va Surface Pro 11; HP OmniBook X 14 va OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Batafsil ma'lumot uchun [Are We ARM Yet?](https://arewearmyet.com/) ga qarang.

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO'dan Omarchy'ni ishga tushiradi, Bluetooth va 1440p gacha bo'lgan displeylar bilan.

## Virtual mashinalar

Virtual mashina (VM) sizga diskka hech narsa o'rnatmasdan, allaqachon ishlatayotgan operatsion tizimingiz ichida Omarchy'ni sinab ko'rish imkonini beradi.

| Qayerda | Qanday |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 yoki undan yangiroq versiyaga ega har qanday Apple Silicon Mac'da Omarchy'ni virtual mashinada ishga tushiradi, macOS yoniga hech narsani bo'lish yoki o'rnatish shart emas |
| VirtualBox | [Omarchy'ni uning ichida ham ishga tushirishingiz mumkin](https://github.com/omacom/omarchy/discussions/176), lekin unumdorlik ehtimol ajoyib bo'lmaydi |
| Windows 11'dagi VMware Workstation | [Omarchy uning ichida ham o'rnatilgan](https://github.com/omacom/omarchy/discussions/572) |

Shuningdek, Omarchy'ni haqiqiy PC'da uni o'rnatmasdan sinab ko'rishingiz mumkin: [Omarchy'ni o'rnatish](02-getting-started.md) bo'limida tasvirlanganidek, o'rnatuvchining xush kelibsiz ekranida `Space` tugmasini bosing.

## Hamjamiyat loyihalari

Bularni Omarchy'ning o'zi emas, hamjamiyat a'zolari yaratgan.

### Steam Deck

Steam Deck Arch'da ishlaydi, ya'ni siz Steam Deck'ingizda Omarchy'ni ishga tushirishingiz mumkin. Altynbek Orumbayevda [buni qanday qilish bo'yicha to'liq o'rnatish skripti va tushuntirishi](https://github.com/aorumbayev/deckarchy) bor. Qanday zo'r-a!

### NixOS

Omarchy aslida Arch + Hyprland, lekin Henry Sipp [sozlamaning mohiyatini NixOS'ga ko'chirgan](https://github.com/henrysipp/omarchy-nix). Shunday qilib, agar siz nix-pilled bo'lgan bo'lsangiz, bu yaxshi boshlang'ich nuqta. U so'nggi Omarchy o'zgarishlari bilan hamnafas bo'lishi ham, bo'lmasligi ham mumkin, lekin baribir ancha zo'r!

## Yana boshqa narsa!

Agar siz Omarchy'ni bu yerda yoritilmagan konfiguratsiyada ishga tushirishga harakat qilayotgan bo'lsangiz, [hamjamiyat Discord](https://discord.gg/tXFUdasqhY) dagi #omarchy-on-other kanaliga qo'shiling.
