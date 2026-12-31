# Qo‘llab-quvvatlanadigan apparat ta’minoti va virtual mashinalar

Intel yoki AMD protsessoriga ega kompyuterda siz Omarchy’ni [Omarchy’ni o‘rnatish](02-getting-started.md) bo‘limida tavsiflanganidek x86 ISO yordamida o‘rnatasiz. Bu bob qolgan barcha narsalarni qamrab oladi: Omarchy qo‘llab-quvvatlaydigan ARM mashinalari va Mac kompyuterlari, uni virtual mashinada qanday sinab ko‘rish va uni yanada rivojlantiradigan hamjamiyat loyihalari.

## Qo‘llab-quvvatlanadigan mashinalar

| Mashina | Qanday o‘rnatiladi | Izohlar |
| --- | --- | --- |
| Apple Silicon Mac kompyuterlari (M1, M2, M3 va MacBook Neo) | macOS ichidan, macOS yoniga | Qarang: [Apple Silicon uchun Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac kompyuterlari | x86 ISO | macOS o‘rnini bosadi. Qarang: [Intel Mac kompyuterlari](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark noutbuklari | ARM ISO | Qarang: [quyida](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Qarang: [quyida](#nvidia-dgx-spark) |
| Snapdragon noutbuklari | Snapdragon ISO | Qarang: [quyida](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth va 1440p gacha bo‘lgan displeylar |

### NVIDIA RTX Spark noutbuklari

ASUS ProArt P14 va Dell XPS 16 Creator Edition to‘liq qo‘llab-quvvatlanadi. [Omarchy’ni o‘rnatish](02-getting-started.md) bo‘limidagi kabi ARM ISO yordamida o‘rnating.

Avval noutbukning mikrodasturini yangilang: relizdan oldingi mikrodasturda NVIDIA GPU ishga tusha olmaydi va ish stoli o‘rniga protsessor tomonidan chiziladi.

### NVIDIA DGX Spark

DGX Spark to‘liq Omarchy ish stolini ishga tushiradi, shuning uchun u [mahalliy modellar](32-ai.md#local-models) uchun quti bo‘lish bilan birga kundalik kompyuteringiz ham bo‘lishi mumkin. ARM ISO yordamida o‘rnating. Bu mashinada vaqtincha to‘xtatish va gibernatsiya o‘chirib qo‘yilgan, qarang: [quvvat, uyqu va gibernatsiya](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon noutbuklari

Snapdragon ISO yordamida o‘rnating. Omarchy modelingiz uchun ovoz, batareya va grafika mikrodasturini o‘rnatadi, shuning uchun u hatto hech qachon Windows o‘rnatilmagan mashinada ham ishlaydi.

Eng yaxshi tanlovlar — **ASUS Zenbook A14** va **Zenbook A16**, ularning ortidan esa **Lenovo Yoga Slim 7x** keladi. Barcha tasdiqlangan modellar:

| Avlod | Modellar |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) va Zenbook A16; HP OmniBook Ultra 14 va OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 va Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" va 15") va Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 va S 16 hamda ProArt PZ13; Dell XPS 13 9345 (Googlebook ham kiradi) va Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 va OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x va IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" va 15"), Surface Pro 11 va Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" va 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Batafsil ma’lumot uchun qarang: [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO yordamida Omarchy’ni ishga tushiradi, Bluetooth va 1440p gacha bo‘lgan displeylarni qo‘llab-quvvatlaydi.

## Virtual mashinalar

Virtual mashina (VM) Omarchy’ni hech narsa diskingizga o‘rnatmasdan, allaqachon ishlatayotgan operatsion tizimingiz ichida sinab ko‘rish imkonini beradi.

| Qayerda | Qanday |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 yoki undan yangiroq versiyaga ega har qanday Apple Silicon Mac kompyuterida Omarchy’ni virtual mashinada ishga tushiradi, bunda hech narsani bo‘lish yoki macOS yoniga o‘rnatish shart emas |
| VirtualBox | [Omarchy’ni uning ichida ham ishga tushirishingiz mumkin](https://github.com/omacom/omarchy/discussions/176), lekin unumdorlik ehtimol uncha yaxshi bo‘lmaydi |
| Windows 11’dagi VMware Workstation | [Omarchy uning ichida ham o‘rnatilgan](https://github.com/omacom/omarchy/discussions/572) |

Omarchy’ni haqiqiy kompyuterda uni o‘rnatmasdan ham sinab ko‘rishingiz mumkin: [Omarchy’ni o‘rnatish](02-getting-started.md) bo‘limida tavsiflanganidek, o‘rnatuvchining xush kelibsiz ekranida `Space` tugmasini bosing.

## Hamjamiyat loyihalari

Bular Omarchy’ning o‘zi tomonidan emas, hamjamiyat a’zolari tomonidan yaratilgan.

### Steam Deck

Steam Deck Arch’da ishlaydi, bu esa Steam Deck’ingizda Omarchy’ni ishga tushirishingiz mumkinligini anglatadi. Altynbek Orumbayevda [buni qanday qilish bo‘yicha to‘liq o‘rnatish skripti va tushuntirishi](https://github.com/aorumbayev/deckarchy) bor. Bu qanchalik zo‘r!

### NixOS

Omarchy aslida Arch + Hyprland, lekin Henry Sipp [sozlamaning mohiyatini NixOS’ga ko‘chirgan](https://github.com/henrysipp/omarchy-nix). Shunday qilib, agar siz nix-pilled bo‘lsangiz, bu yaxshi boshlang‘ich nuqta. U Omarchy’ning so‘nggi o‘zgarishlaridan xabardor bo‘lishi ham, bo‘lmasligi ham mumkin, lekin baribir juda zo‘r!

## Boshqa narsa!

Agar siz Omarchy’ni bu yerda ko‘rsatilmagan konfiguratsiyada ishga tushirishga harakat qilayotgan bo‘lsangiz, [hamjamiyat Discord](https://discord.gg/tXFUdasqhY)’idagi #omarchy-on-other kanaliga qo‘shiling.
