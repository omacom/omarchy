# Mac qo'llab-quvvatlashi

Omarchy har ikki turdagi Mac'da ham ishlaydi, lekin ikkita o'rnatishning bir-biri bilan umumiyligi kam:

- **[Apple Silicon Mac'lar](#omarchy-for-apple-silicon)** (M1, M2, M3 va MacBook Neo) macOS'dan o'rnatiladi va Omarchy macOS yonida yashaydi.
- **[Intel Mac'lar](#intel-macs)** PC kabi USB fleshkadan o'rnatiladi va Omarchy macOS o'rnini egallaydi.

Omarchy Mac haqida xabar oldingizmi? [Omarchy Mac'dan kelish](#coming-from-omarchy-mac)ga o'ting.

## Omarchy for Apple Silicon

Omarchy for Apple Silicon — rasmiy Omacom yechimi. U macOS yoniga o'rnatiladi va Mac ishga tushganda ikkisidan birini tanlaysiz.

U ushbu Mac'larda ishlaydi:

| Mac | Chiplar |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 va undan yangi Mac'lar hali qo'llab-quvvatlanmaydi. M4 qo'llab-quvvatlashi edge kanalida sinovdan o'tmoqda va keyingi navbatda keladi. O'rnatuvchi biror narsani o'zgartirishdan oldin Mac'ingizni tekshiradi.

Har qanday Apple Silicon Mac'da, jumladan M4 va undan yangilarida ham, Omarchy'ni [Try Omarchy](https://github.com/omacom/try-omarchy) yordamida virtual mashinada ishga tushirishingiz mumkin.

### Sizga nima kerak

- macOS 15 Sequoia yoki undan yangisi hamda administrator hisobi
- Omarchy uchun bo'sh disk joyi. O'rnatuvchi o'lcham taklif qiladi va uni o'zgartirishga ruxsat beradi.
- Mac'ingizning zaxira nusxasi, quvvat va internet aloqasi. O'rnatish bir necha gigabayt yuklab oladi.

### O'rnatish

Siz macOS'dan o'rnatasiz. macOS diskda qoladi va USB disk kerak emas.

1. Omarchy Installer'ni oling. Uni [Homebrew](https://brew.sh) bilan o'rnating:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Yoki uni [omarchy.org](https://omarchy.org/#install)dan yuklab olib, oching.

2. O'rnatuvchini ishga tushiring. U Mac'ingizni tekshiradi, sizga rejani ko'rsatadi va macOS bo'limini kichraytirish orqali Omarchy uchun joy bo'shatadi.
3. Birinchi bosqich tugagach, o'rnatuvchi sizni yo'naltirganidek, sozlashni macOS Recovery'da yakunlang: o'chiring, "Loading startup options" yozuvi paydo bo'lguncha quvvat tugmasini bosib turing, Omarchy'ni tanlang va qadamlarga amal qiling.
4. Birinchi yuklanishda Omarchy diskini shifrlaydigan parolni tanlang. Tiklash kaliti yo'q: parolni unutsangiz, Omarchy fayllaringizni tiklab bo'lmaydi.

### Omarchy va macOS o'rtasida almashish

O'chiring, so'ng ishga tushirish variantlari paydo bo'lguncha quvvat tugmasini bosib turing va ulardan birini tanlang.

### Bilish foydali

- M1 va M2 MacBook'larda uyqudan uyg'otish uchun qopqoqni oching yoki quvvat tugmasini bosing.
- Yangi o'rnatishlar edge [kanal](47-updates.md#four-channels)da boshlanadi. Har bir boshqa Omarchy mashinasidagi kabi barqaror kanal ham bor: Omarchy menyusida _Update > Channel_ ostida almashing.
- Apple Silicon Mac'larda Hibernation va Secure Boot mavjud emas.
- Savollar yoki muammolar: [Discord](https://discord.gg/tXFUdasqhY)da so'rang.

[O'rnatuvchining README](https://github.com/omacom/omarchy-mac-installer#readme)si chiqarish kanallari, o'rnatuvchini yangilash va Omarchy'ni olib tashlashni qamrab oladi.

## Intel Macs

Oddiy bir testda 2019-yilgi MacBook Pro shunchaki Omarchy o'rnatishning o'zi bilan 36% unumdorlikka erishdi.

![Xuddi shu testlar to'plami macOS'da 396 soniyada va Omarchy'da 253 soniyada tugashi](images/macbook-omarchy.webp)

Intel Mac'da Omarchy o'rnatilgan **yagona** OS bo'lishi kerak. O'rnatish davomida disk tozalanadi va macOS endi yuklanmaydi. Xohlasangiz, keyinroq macOS'ni Internet Recovery orqali baribir tiklashingiz mumkin.

### Intel Mac'ga o'rnatish

Avval [Installing Omarchy](02-getting-started.md)ni o'qing va x86 ISO yozilgan USB fleshkangizni tayyorlab qo'ying. Keyin Mac'ga xos ikkita qism bor: Mac'ga USB'dan yuklanishiga ruxsat berish va fleshkadan boshlash.

#### 1. Secure Boot'ni o'chirish

USB fleshkadan ham, Omarchy'ning o'zidan ham yuklanish uchun Apple'ning Secure Boot'i o'chirilgan bo'lishi kerak:

1. Mac'ingizni o'chiring.
2. Uni yoqing va yuklanish ekrani paydo bo'lguncha _darhol_ `Cmd + R`ni bosib turing.
3. Foydalanuvchingizni tanlang va so'ralsa, parolingizni kiriting.
4. Tiklash ekraniga kirgach, menyu satridan _Utilities > Startup Security Utility_ni tanlang.
5. Tasdiqlash so'ralganda parolingizni kiriting.
6. Secure Boot variantlaridan **No Security**ni tanlang.
7. External Boot variantlaridan **Allow booting from external or removable media**ni tanlang.

#### 2. O'rnatishni boshlash

1. USB fleshkani tiqing.
2. Mac'ingizni qayta ishga tushiring va yuklanish qurilmalari ekrani paydo bo'lguncha _darhol_ `Option`ni bosib turing.
3. To'q sariq EFI Boot qurilmasini tanlang.
4. [O'rnatishni odatdagidek](02-getting-started.md) davom ettiring.

O'rnatuvchi Mac uskunasini aniqlaydi va kerakli tuzatishlarni avtomatik qo'llaydi:

- Broadcom Wi-Fi drayverlari va proshivkasi.
- Broadcom 1570'li mashinalarda FaceTime HD kamera drayveri. Uning proshivkasi Mac onlayn bo'lgach Apple'dan yuklab olinadi, chunki o'rnatuvchi oflayn ishlaydi.
- Unga muhtoj MacBook modellarida SPI klaviatura drayveri va o'sha modellar uchun NVMe uyqu rejimi tuzatishi.

### Qaysi Intel Mac'lar ishlaydi va qanchalik yaxshi

Nima ishlashi asosan Mac'da qaysi Apple xavfsizlik chipi borligiga bog'liq.

| Mac | Model | Chip | Nimani kutish kerak |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar va ovoz ishlamaydi |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar va ovoz ishlamaydi |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar va ovoz ishlamaydi |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Yo'q | [Pastga](#imac-retina-5k-2017) qarang |
| iMac Pro (2017) | A1862 | T2 | Avtomatik sozlanadi |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Avtomatik sozlanadi |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Avtomatik sozlanadi |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Avtomatik sozlanadi |
| Mac mini (2018) | A1998 | T2 | Avtomatik sozlanadi |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Avtomatik sozlanadi |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Avtomatik sozlanadi |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Avtomatik sozlanadi |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 va iMac20,2) | T2 | Avtomatik sozlanadi |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Avtomatik sozlanadi |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Avtomatik sozlanadi |

T1 chipi faqat 2016-yil oxiridan boshlab Touch Bar'li birinchi avlod MacBook Pro modellarida ishlatilgan. T2 chipi 2017-yilda uning ortidan keldi va 2020-yilda Apple Silicon'ga o'tguncha davom etdi.

T2 modellarida o'rnatuvchi tuzatilgan `linux-t2` yadrosini, T2 audio konfiguratsiyasini, Apple'ning Broadcom Wi-Fi/Bluetooth proshivkasini va `t2fanrd` orqali ventilyator boshqaruvini avtomatik sozlaydi. Touch Bar yadroning o'rnatilgan Boot Camp uslubidagi qo'llab-quvvatlashida ishlaydi.

Hamjamiyat qolgan kamchiliklar ustida doimiy ishlamoqda, shuning uchun ulardan biri siz uchun muammo bo'lsa, [Discord](https://discord.gg/tXFUdasqhY)dagi #omarchy-on-other'ga qo'shiling va dolzarb tuzatish bor-yo'qligini ko'ring.

#### iMac Retina 5K (2017)

2017-yilgi 27 dyuymli iMac'da T2 chipi yo'q, shuning uchun o'rnatuvchi uni boshqa Intel Mac'lar kabi sozlaydi. Unda quyidagi ma'lum muammolar bor:

- Displey o'zining tabiiy 5120×2880 o'lchamida ishlamaydi: panel ikkita plitkadan iborat va standart drayver faqat bittasini yoritadi.
- Ovoz ishlamaydi.
- Yorqinlik boshqaruvi hech qanday ta'sir ko'rsatmaydi.
- Uyqu mashinani osib qo'yadi va faqat quvvatni o'chirib-yoqish uni tiklaydi.

Ushbu model uchun hamjamiyat patcheri displey, ovoz va yorqinlikni tuzatadi: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamerasi

Intel Mac'lardagi o'rnatilgan kamera haqida bilish kerak bo'lgan ikkita narsa:

**U faqat Mac onlayn bo'lgandan keyin ishlaydi.** Kameraning proshivkasi Apple'dan yuklab olinadi. Yuklab olish yuklanishda boshlanadi va tarmoq muammo bo'lib turgan paytda har 15 daqiqada qayta uriniladi; agar Apple fayli o'zgargan bo'lsa, u to'xtaydi va Omarchy yangilanishini kutadi. Agar kamera ko'rinmasa:

| Buyruq | U nima qiladi |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Yuklab olish nima uchun muvaffaqiyatsiz bo'lganini aytadi |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Yuklab olishni yana urinib ko'radi |

Agar yuklab olish tugagan bo'lsa-yu, kamera hali ham yo'q bo'lsa, drayverni yuklash uchun qayta yuklang.

**Hibernatsiyadan oldin kamera ilovalarini yoping.** Agar Mac hibernatsiya qilganda kamera drayveri yuklangan bo'lsa, u mashinani osib qo'yadi, shuning uchun Omarchy avval uni tushiradi va ilova kamerani ochib turgan paytda uni tushirib bo'lmaydi. Bunday holda hibernatsiya ilova nomini ko'rsatadigan bildirishnoma bilan bekor qilinadi: uni yoping va yana hibernatsiya qiling. Bunga batareya kritik darajada bo'lganda avtomatik hibernatsiya ham kiradi, shuningdek suspend-then-hibernate ham, u uyquga ketishidan oldin rad etiladi. Oddiy uyqu rejimi kamera ochiq bo'lgan paytda bildirishnomasiz drayverning o'zi tomonidan rad etiladi.

## Omarchy Mac'dan kelish

Omarchy Mac, Apple Silicon Mac'lar uchun oldingi Omarchy, endi Omarchy for Apple Silicon'ning bir qismi va uni ishga tushirgan har bir Mac qo'llab-quvvatlanadi. Joriy o'rnatishingiz ishlashda davom etadi va uning tizim paketlari hali ham yangilanadi, lekin u endi Omarchy yangilanishlarini olmaydi.

Muddat ham, joyida yangilash ham yo'q: siz zaxira nusxa yaratasiz, eski o'rnatishni olib tashlaysiz, yangidan o'rnatasiz va tiklaysiz. 2 dan 5 gacha bo'lgan qadamlar macOS'da amalga oshiriladi, shuning uchun qayta ishga tushirishdan oldin bu sahifani telefoningizda oching.

1. **Omarchy'dan, Mac'dan tashqariga zaxira nusxa yarating.** Eski o'rnatishni olib tashlash uni o'chiradi va macOS Omarchy diskini o'qiy olmaydi. Uy papkangizni tashqi diskka yoki boshqa kompyuterga nusxalang, jumladan SSH va GPG kalitlari, brauzer profillari va yuborilmagan ishlarni ham. Paketlar ro'yxatingizni `pacman -Qqe > ~/packages.txt` bilan saqlang. macOS'ning ham zaxira nusxasini yarating, chunki olib tashlash ham, o'rnatish ham uning diskini qayta o'lchaydi.
2. **Mac'ingizni macOS'da ishga tushiring.** O'chiring, ishga tushirish variantlari paydo bo'lguncha quvvat tugmasini bosib turing va macOS'ni tanlang.
3. **Omarchy Installer'ni o'rnating** — [O'rnatish](#installing)da ko'rsatilganidek.
4. **Eski o'rnatishni olib tashlang.** Omarchy Installer'ni oching va _Installation > Remove Omarchy_ni tanlang. U nimani o'chirishini ko'rsatadi va joyni macOS'ga qaytaradi. Agar u o'rnatishingizni tanimasa, diskni o'zgartirmasdan to'xtaydi. Bo'limlarni qo'lda o'chirish o'rniga [Discord](https://discord.gg/tXFUdasqhY)da yordam so'rang, chunki bu macOS'ni o'chirib yuborishi mumkin.
5. O'rnatuvchi bilan **Omarchy for Apple Silicon'ni o'rnating**.
6. **Fayllaringizni tiklang.** Barcha `~/.config`ni yangi standart sozlamalar ustiga nusxalash o'rniga sozlamalaringizni birma-bir qaytarib keling, chunki eski sozlamalar ularni bekor qilishi mumkin.
