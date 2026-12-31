# Qoʻllab-quvvatlanadigan uskunalar va virtual mashinalar

Intel yoki AMD protsessorli PC da siz Omarchy ni [Omarchy ni oʻrnatish](02-getting-started.md) da tasvirlanganidek, x86 ISO bilan oʻrnatasiz. Bu bob qolgan hamma narsani qamrab oladi: Omarchy qoʻllab-quvvatlaydigan ARM mashinalari va Mac lar, uni virtual mashinada qanday sinab koʻrish va uni yanada oldinga olib boradigan hamjamiyat loyihalari.

## Qoʻllab-quvvatlanadigan mashinalar

| Mashina | Qanday oʻrnatiladi | Izohlar |
| --- | --- | --- |
| Apple Silicon Mac lar (M1, M2, M3 va MacBook Neo) | macOS dan, macOS yoniga | Qarang: [Apple Silicon uchun Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac lar | x86 ISO | macOS oʻrnini egallaydi. Qarang: [Intel Mac lar](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark noutbuklari | ARM ISO | Qarang: [quyida](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Qarang: [quyida](#nvidia-dgx-spark) |
| Snapdragon noutbuklari | Snapdragon ISO | Qarang: [quyida](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth va 1440p gacha displeylar |

### NVIDIA RTX Spark noutbuklari

ASUS ProArt P14 va Dell XPS 16 Creator Edition toʻliq qoʻllab-quvvatlanadi. [Omarchy ni oʻrnatish](02-getting-started.md) dagidek, ARM ISO bilan oʻrnating.

Avval noutbukning firmware ini yangilang: chiqarilishdan oldingi firmware da NVIDIA GPU ishga tusha olmaydi va ish stoli uning oʻrniga protsessor tomonidan chiziladi.

### NVIDIA DGX Spark

DGX Spark toʻliq Omarchy ish stolini ishga tushiradi, shuning uchun u [mahalliy modellar](32-ai.md#local-models) uchun quti boʻlish bilan birga kundalik kompyuteringiz ham boʻlishi mumkin. ARM ISO bilan oʻrnating. Bu mashinada suspend va hibernation oʻchirilgan, qarang: [quvvat, uyqu va hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon noutbuklari

Snapdragon ISO bilan oʻrnating. Omarchy modelingiz uchun ovoz, batareya va grafika firmware ini oʻrnatadi, shuning uchun u Windows hech qachon boʻlmagan mashinada ham ishlaydi.

Eng yaxshi tanlovlar — **ASUS Zenbook A14** va **Zenbook A16**, ularning ortidan esa **Lenovo Yoga Slim 7x** keladi. Tasdiqlangan barcha modellar:

| Avlod | Modellar |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) va Zenbook A16; HP OmniBook Ultra 14 va OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) va IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" va 15") va Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 va S 16 hamda ProArt PZ13; Dell XPS 13 9345 (Googlebook ni ham oʻz ichiga oladi) va Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 va OmniBook 3 (14-hz0 va 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x va IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" va 15"), Surface Pro 11 va Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" va 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Batafsil maʼlumot uchun [Are We ARM Yet?](https://arewearmyet.com/) ga qarang.

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO dan Omarchy ni ishga tushiradi, Bluetooth va 1440p gacha displeylar bilan.

## Virtual mashinalar

Virtual mashina (VM) sizga Omarchy ni diskingizga hech narsa oʻrnatmasdan, allaqachon ishlatayotgan operatsion tizimingiz ichida sinab koʻrish imkonini beradi.

| Qayerda | Qanday |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 yoki undan yangiroq oʻrnatilgan har qanday Apple Silicon Mac da Omarchy ni virtual mashinada ishga tushiradi, macOS yoniga hech narsani boʻlish yoki oʻrnatish shart emas |
| VirtualBox | [Omarchy ni uning ichida ham ishga tushirishingiz mumkin](https://github.com/omacom/omarchy/discussions/176), lekin unumdorlik ehtimol ajoyib boʻlmaydi |
| VMware Workstation Windows 11 da | [Omarchy uning ichida ham oʻrnatilgan](https://github.com/omacom/omarchy/discussions/572) |

Omarchy ni haqiqiy PC da oʻrnatmasdan ham sinab koʻrishingiz mumkin: oʻrnatuvchining xush kelibsiz ekranida `Space` tugmasini bosing, [Omarchy ni oʻrnatish](02-getting-started.md) da tasvirlanganidek.

## Hamjamiyat loyihalari

Bularni Omarchy ning oʻzi emas, hamjamiyat aʼzolari yaratgan.

### Steam Deck

Steam Deck Arch da ishlaydi, demak siz Steam Deck ingizda Omarchy ni ishga tushirishingiz mumkin. Altynbek Orumbayev da [buni qanday qilish boʻyicha toʻliq oʻrnatish skripti va tushuntirishi](https://github.com/aorumbayev/deckarchy) bor. Qanday zoʻr-a!

### NixOS

Omarchy aslida Arch + Hyprland, lekin Henry Sipp [sozlamaning mohiyatini NixOS ga koʻchirgan](https://github.com/henrysipp/omarchy-nix). Shunday ekan, agar siz nix-pilled boʻlsangiz, mana sizga yaxshi boshlanish nuqtasi. U Omarchy ning eng soʻnggi oʻzgarishlari bilan hamnafas boʻlishi ham, boʻlmasligi ham mumkin, lekin baribir ancha zoʻr!

## Boshqa narsa bormi!

Agar Omarchy ni bu yerda koʻrsatilmagan konfiguratsiyada ishga tushirishga urinayotgan boʻlsangiz, [hamjamiyat Discord](https://discord.gg/tXFUdasqhY) idagi #omarchy-on-other kanaliga qoʻshiling.
