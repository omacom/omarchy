# Mac qoʻllab-quvvatlovi

Omarchy ikkala turdagi Mac’da ham ishlaydi, lekin ikkita oʻrnatish usulining umumiyligi kam:

- **[Apple Silicon Mac’lar](#omarchy-for-apple-silicon)** (M1, M2, M3 va MacBook Neo) macOS’dan oʻrnatiladi, Omarchy esa macOS yonida yashaydi.
- **[Intel Mac’lar](#intel-macs)** PC kabi USB flesh-diskidan oʻrnatiladi, Omarchy esa macOS oʻrnini egallaydi.

Omarchy Mac haqida xabar oldingizmi? [Omarchy Mac’dan kelish](#coming-from-omarchy-mac) boʻlimiga oʻting.

## Apple Silicon uchun Omarchy

Apple Silicon uchun Omarchy — rasmiy Omacom yechimi. U macOS yoniga oʻrnatiladi, Mac ishga tushganda esa ikkisidan birini tanlaysiz.

U quyidagi Mac’larda ishlaydi:

| Mac | Chiplar |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 va undan yangi Mac’lar hali qoʻllab-quvvatlanmaydi. M4 qoʻllab-quvvatlovi edge kanalida sinovdan oʻtmoqda va keyingi navbatda keladi. Oʻrnatuvchi biror narsani oʻzgartirishdan oldin Mac’ingizni tekshiradi.

Har qanday Apple Silicon Mac’da, jumladan M4 va undan yangilarida ham, [Try Omarchy](https://github.com/omacom/try-omarchy) yordamida Omarchy’ni virtual mashinada ishga tushirishingiz mumkin.

### Sizga nima kerak

- macOS 15 Sequoia yoki undan yangisi va administrator hisobi
- Omarchy uchun boʻsh disk joyi. Oʻrnatuvchi oʻlcham taklif qiladi va uni oʻzgartirishga imkon beradi.
- Mac’ingizning zaxira nusxasi, quvvat va internet aloqasi. Oʻrnatish bir necha gigabayt yuklab oladi.

### Oʻrnatish

Siz macOS’dan oʻrnatasiz. macOS diskda qoladi va USB disk kerak emas.

1. Omarchy Installer’ni oling. Uni [Homebrew](https://brew.sh) bilan oʻrnating:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Yoki uni [omarchy.org](https://omarchy.org/#install) saytidan yuklab olib, oching.

2. Oʻrnatuvchini ishga tushiring. U Mac’ingizni tekshiradi, rejani koʻrsatadi va macOS boʻlimini kichraytirish orqali Omarchy uchun joy ochadi.
3. Birinchi bosqich tugagach, oʻrnatuvchi koʻrsatmalariga amal qilib, sozlashni macOS Recovery’da yakunlang: oʻchiring, "Loading startup options" yozuvi paydo boʻlguncha quvvat tugmasini bosib turing, Omarchy’ni tanlang va bosqichlarni bajaring.
4. Birinchi yuklanishda Omarchy diskini shifrlaydigan parolni tanlang. Tiklash kaliti yoʻq: parolni unutsangiz, Omarchy fayllaringizni tiklab boʻlmaydi.

### Omarchy va macOS oʻrtasida almashish

Oʻchiring, soʻng ishga tushirish variantlari paydo boʻlguncha quvvat tugmasini bosib turing va bittasini tanlang.

### Bilish foydali

- M1 va M2 MacBook’larda qopqoqni ochish yoki quvvat tugmasini bosish orqali uyqudan uygʻoting.
- Yangi oʻrnatishlar edge [kanal](47-updates.md#four-channels)da boshlanadi. Har bir boshqa Omarchy mashinasidagi kabi barqaror kanal ham bor: Omarchy menyusida _Update > Channel_ ostida almashing.
- Kutish rejimi va Secure Boot Apple Silicon Mac’larda mavjud emas.
- Savollar yoki muammolar: [Discord](https://discord.gg/tXFUdasqhY)da soʻrang.

[Oʻrnatuvchining README](https://github.com/omacom/omarchy-mac-installer#readme)si chiqarilish kanallari, oʻrnatuvchini yangilash va Omarchy’ni olib tashlashni qamrab oladi.

## Intel Mac’lar

Oddiy testda 2019-yilgi MacBook Pro faqat Omarchy oʻrnatish bilan unumdorlikda 36% yutdi.

![Xuddi shu testlar toʻplami macOS’da 396 soniyada va Omarchy’da 253 soniyada tugashi](images/macbook-omarchy.webp)

Intel Mac’da Omarchy oʻrnatilgan **yagona** OS boʻlishi kerak. Oʻrnatish paytida disk tozalanadi va macOS endi yuklanmaydi. Xohlasangiz, keyinroq Internet Recovery orqali macOS’ni tiklashingiz mumkin.

### Intel Mac’ga oʻrnatish

Avval [Omarchy’ni oʻrnatish](02-getting-started.md)ni oʻqing va x86 ISO yozilgan USB flesh-diskingizni tayyorlab qoʻying. Keyin Mac’ga xos ikkita qism bor: Mac’ga USB’dan yuklanishga ruxsat berish va flesh-diskdan ishga tushirish.

#### 1. Secure Boot’ni oʻchiring

USB flesh-diskni ham, Omarchy’ning oʻzini ham yuklash uchun Apple Secure Boot oʻchirilgan boʻlishi kerak:

1. Mac’ingizni oʻchiring.
2. Uni yoqing va yuklanish ekrani paydo boʻlguncha _darhol_ `Cmd + R` ni bosib turing.
3. Foydalanuvchingizni tanlang va soʻralsa, parolingizni kiriting.
4. Tiklash ekraniga kirgach, menyu satridan _Utilities > Startup Security Utility_ ni tanlang.
5. Autentifikatsiya uchun soʻralganda parolingizni kiriting.
6. Secure Boot variantlaridan **No Security** ni tanlang.
7. External Boot variantlaridan **Allow booting from external or removable media** ni tanlang.

#### 2. Oʻrnatishni boshlang

1. USB flesh-diskni joylang.
2. Mac’ingizni qayta ishga tushiring va yuklash qurilmalari ekrani koʻringuncha _darhol_ `Option` ni bosib turing.
3. Toʻq sariq EFI Boot qurilmasini tanlang.
4. [Oʻrnatishni odatdagidek](02-getting-started.md) davom ettiring.

Oʻrnatuvchi Mac uskunasini aniqlaydi va kerakli tuzatishlarni avtomatik qoʻllaydi:

- Broadcom Wi-Fi drayverlari va proshivkasi.
- Broadcom 1570 li mashinalarda FaceTime HD kamera drayveri. Uning proshivkasi Mac onlayn boʻlgach Apple’dan yuklab olinadi, chunki oʻrnatuvchi oflayn ishlaydi.
- U kerak boʻlgan MacBook modellarida SPI klaviatura drayveri va oʻsha modellar uchun NVMe uyqu rejimi tuzatishi.

### Qaysi Intel Mac’lar ishlaydi va qanchalik yaxshi

Nima ishlashi asosan Mac’da qaysi Apple xavfsizlik chipi borligiga bogʻliq.

| Mac | Model | Chip | Nimani kutish kerak |
| --- | --- | --- | --- |
| MacBook Pro 13 dyuymli (2011) | A1278 (MacBookPro8,1) | Yoʻq | Avtomatik sozlanadi |
| MacBook Pro 13 dyuymli (2016, ikkita Thunderbolt 3 porti) | A1706 | T1 | Touch Bar va ovoz ishlamaydi |
| MacBook Pro 13 dyuymli (2016, toʻrtta Thunderbolt 3 porti) | A1708 | T1 | Touch Bar va ovoz ishlamaydi |
| MacBook Pro 15 dyuymli (2016) | A1707 | T1 | Touch Bar va ovoz ishlamaydi |
| iMac (Retina 5K, 27 dyuymli, 2017) | A1419 | Yoʻq | [Quyiga](#imac-retina-5k-2017) qarang |
| iMac Pro (2017) | A1862 | T2 | Avtomatik sozlanadi |
| MacBook Pro 13 dyuymli (2018, toʻrtta Thunderbolt 3 porti) | A1989 | T2 | Avtomatik sozlanadi |
| MacBook Pro 15 dyuymli (2018) | A1990 | T2 | Avtomatik sozlanadi |
| MacBook Air (Retina, 13 dyuymli, 2018) | A1932 | T2 | Avtomatik sozlanadi |
| Mac mini (2018) | A1998 | T2 | Avtomatik sozlanadi |
| MacBook Pro 13 dyuymli (2019, ikkita Thunderbolt 3 porti) | A2159 | T2 | Avtomatik sozlanadi |
| MacBook Pro 13 dyuymli (2019, toʻrtta Thunderbolt 3 porti) | A2178 | T2 | Avtomatik sozlanadi |
| MacBook Pro 15 dyuymli (2019) | A1990 | T2 | Avtomatik sozlanadi |
| iMac (Retina 5K, 27 dyuymli, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Avtomatik sozlanadi |
| MacBook Pro 13 dyuymli (2020, ikkita Thunderbolt 3 porti) | A2265 | T2 | Avtomatik sozlanadi |
| MacBook Pro 15 dyuymli (2020) | A1990 | T2 | Avtomatik sozlanadi |

T1 chipi faqat 2016-yil oxiridan chiqqan Touch Bar’li birinchi avlod MacBook Pro modellarida ishlatilgan. T2 chipi 2017-yilda uning ortidan keldi va 2020-yilda Apple Silicon’ga oʻtishgacha davom etdi.

T2 modellarida oʻrnatuvchi avtomatik ravishda tuzatilgan `linux-t2` yadrosini, T2 audio konfiguratsiyasini, Apple Broadcom Wi-Fi/Bluetooth proshivkasini va `t2fanrd` orqali ventilator boshqaruvini sozlaydi. Touch Bar yadroning oʻrnatilgan Boot Camp uslubidagi qoʻllab-quvvatlovi asosida ishlaydi.

Hamjamiyat qolgan kamchiliklar ustida doimiy ishlayapti, shuning uchun ulardan biri siz uchun muammo boʻlsa, [Discord](https://discord.gg/tXFUdasqhY)dagi #omarchy-on-other kanaliga qoʻshiling va dolzarb tuzatish bor-yoʻqligini koʻring.

#### iMac Retina 5K (2017)

2017-yilgi 27 dyuymli iMac’da T2 chipi yoʻq, shuning uchun oʻrnatuvchi uni boshqa Intel Mac’lar kabi sozlaydi. Unda quyidagi maʼlum muammolar bor:

- Displey oʻzining asl 5120×2880 oʻlchamida ishlamaydi: panel ikkita plitkadan iborat va standart drayver faqat bittasini yoritadi.
- Ovoz ishlamaydi.
- Yorqinlik boshqaruvi hech qanday taʼsir koʻrsatmaydi.
- Uyqu rejimi mashinani osib qoʻyadi va faqat quvvatni oʻchirib-yoqish uni tiklaydi.

Ushbu model uchun hamjamiyat patcheri displey, ovoz va yorqinlikni tuzatadi: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamerasi

Intel Mac’lardagi oʻrnatilgan kamera haqida bilish kerak boʻlgan ikki narsa:

**U faqat Mac onlayn boʻlgandan keyin ishlaydi.** Kamera proshivkasi Apple’dan yuklab olinadi. Yuklab olish yuklanishda boshlanadi va muammo tarmoqda boʻlsa, har 15 daqiqada qayta uriniladi; agar Apple fayli oʻzgargan boʻlsa, u toʻxtaydi va Omarchy yangilanishini kutadi. Agar kamera paydo boʻlmasa:

| Buyruq | Nima qiladi |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Yuklab olish nima uchun muvaffaqiyatsiz boʻlganini aytadi |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Yuklab olishni yana urinib koʻradi |

Agar yuklab olish tugagan boʻlsa-yu, kamera hamon yoʻq boʻlsa, drayverni yuklash uchun qayta yuklang.

**Kutish rejimiga oʻtishdan oldin kamera ilovalarini yoping.** Agar Mac kutish rejimiga oʻtganda kamera drayveri yuklangan boʻlsa, u mashinani osib qoʻyadi, shuning uchun Omarchy avval uni tushiradi va ilova kamerani ochib turgan paytda uni tushirib boʻlmaydi. Bunday holatda kutish rejimi ilova nomini koʻrsatadigan bildirishnoma bilan bekor qilinadi: uni yoping va yana kutish rejimiga oʻting. Bunga batareya kritik darajada boʻlganda avtomatik kutish rejimiga oʻtish ham kiradi, shuningdek avval uyqu, keyin kutish rejimi ham — u uyquga oʻtishdan oldin rad etiladi. Oddiy uyqu rejimi kamera ochiq boʻlganda drayverning oʻzi tomonidan bildirishnomasiz rad etiladi.

## Omarchy Mac’dan kelish

Apple Silicon Mac’lar uchun oldingi Omarchy boʻlgan Omarchy Mac endi Apple Silicon uchun Omarchy’ning bir qismi va uni ishga tushirgan har bir Mac qoʻllab-quvvatlanadi. Hozirgi oʻrnatishingiz ishlashda davom etadi va uning tizim paketlari hamon yangilanadi, lekin u endi Omarchy yangilanishlarini olmaydi.

Muddat yoʻq va joyida yangilash ham yoʻq: siz zaxira nusxa yaratasiz, eski oʻrnatishni olib tashlaysiz, yangidan oʻrnatasiz va tiklaysiz. 2-dan 5-gacha boʻlgan bosqichlar macOS’da sodir boʻladi, shuning uchun qayta ishga tushirishdan oldin ushbu sahifani telefoningizda oching.

1. **Omarchy’dan, Mac’dan tashqariga zaxira qiling.** Eski oʻrnatishni olib tashlash uni oʻchirib yuboradi va macOS Omarchy diskini oʻqiy olmaydi. Uy papkangizni tashqi diskka yoki boshqa kompyuterga nusxalang, jumladan SSH va GPG kalitlari, brauzer profillari va yuborilmagan ishlar. Paketlar roʻyxatingizni `pacman -Qqe > ~/packages.txt` bilan saqlang. macOS’ning ham zaxirasini yarating, chunki olib tashlash ham, oʻrnatish ham uning diskini qayta oʻlchaydi.
2. **Mac’ingizni macOS’da ishga tushiring.** Oʻchiring, ishga tushirish variantlari paydo boʻlguncha quvvat tugmasini bosib turing va macOS’ni tanlang.
3. [Oʻrnatish](#installing) boʻlimida koʻrsatilganidek **Omarchy Installer’ni oʻrnating**.
4. **Eski oʻrnatishni olib tashlang.** Omarchy Installer’ni oching va _Installation > Remove Omarchy_ ni tanlang. U nimani oʻchirishini koʻrsatadi va joyni macOS’ga qaytaradi. Agar u oʻrnatishingizni tanimasa, diskni oʻzgartirmasdan toʻxtaydi. Boʻlimlarni qoʻlda oʻchirish oʻrniga [Discord](https://discord.gg/tXFUdasqhY)da yordam soʻrang, chunki bu macOS’ni oʻchirib yuborishi mumkin.
5. Oʻrnatuvchi bilan **Apple Silicon uchun Omarchy’ni oʻrnating**.
6. **Fayllaringizni tiklang.** Butun `~/.config` ni yangi standart qiymatlar ustiga nusxalash oʻrniga sozlamalaringizni bir parcha-bir parcha qilib qaytaring, chunki eski sozlamalar ularni bekor qilishi mumkin.
