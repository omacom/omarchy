# Mac qo'llab-quvvatlash

## Apple Silicon uchun Omarchy

Apple Silicon uchun Omarchy — rasmiy Omacom yechimi bo'lib, ilk bor Omarchy 4.5 bilan chiqarilgan. U macOS yoniga o'rnatiladi va Mac ishga tushganda ikkisidan birini tanlaysiz.

Omarchy Mac haqida xabarnoma oldingizmi? [Omarchy Mac'dan kelish](#coming-from-omarchy-mac) bo'limiga o'ting.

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

M4 va undan yangi Mac'lar hali qo'llab-quvvatlanmaydi. M4 qo'llab-quvvatlashi edge kanalida sinovdan o'tkazilmoqda va keyingi bo'lib keladi. O'rnatuvchi biror narsani o'zgartirishdan oldin Mac'ingizni tekshiradi.

Har qanday Apple Silicon Mac'da, jumladan M4 va undan yangilarida ham, Omarchy'ni [Try Omarchy](https://github.com/omacom/try-omarchy) bilan virtual mashinada ishlatishingiz mumkin.

### Sizga nima kerak

- macOS 15 Sequoia yoki undan yangiroq versiya hamda administrator hisobi
- Omarchy uchun bo'sh disk maydoni. O'rnatuvchi o'lcham taklif qiladi va uni o'zgartirishga imkon beradi.
- Mac'ingizning zaxira nusxasi, quvvat va internet aloqasi. O'rnatish bir necha gigabayt yuklab oladi.

### O'rnatish

Siz macOS'dan o'rnatasiz. Omarchy Installer'ni [Homebrew](https://brew.sh) bilan o'rnating:

```sh
brew install omacom/mac/omarchy
```

Yoki Omarchy Installer'ni [omarchy.org](https://omarchy.org/#install)dan yuklab olib, uni oching.

O'rnatuvchi Mac'ingizni tekshiradi, sizga rejani ko'rsatadi va macOS bo'limini kichraytirish orqali Omarchy uchun joy ochadi. macOS diskda qoladi va USB disk kerak emas. Birinchi bosqich tugagach, u sizni macOS Recovery'da sozlashni yakunlash bo'yicha yo'naltiradi: o'chiring, "Loading startup options" paydo bo'lguncha quvvat tugmasini bosib turing, Omarchy'ni tanlang va qadamlarga amal qiling.

Birinchi yuklashda Omarchy diskini shifrlaydigan parol so'raydi. Tiklash kaliti yo'q: agar parolni unutsangiz, Omarchy fayllaringizni tiklab bo'lmaydi.

Keyinchalik Omarchy va macOS o'rtasida almashish uchun o'chiring, so'ng ishga tushirish variantlari paydo bo'lguncha quvvat tugmasini bosib turing va bittasini tanlang.

### Omarchy Mac'dan kelish

Omarchy Mac endi Apple Silicon uchun Omarchy tarkibiga kiradi va uni ishlatgan har bir Mac qo'llab-quvvatlanadi. Hozirgi o'rnatmangiz ishlashda davom etadi va uning tizim paketlari hali ham yangilanadi, lekin u boshqa Omarchy yangilanishlarini olmaydi. Muddat yo'q va joyida yangilash ham yo'q: siz zaxira nusxa yaratasiz, eski o'rnatmani olib tashlaysiz, yangidan o'rnatasiz va tiklaysiz. 2 dan 5 gacha bo'lgan qadamlar macOS'da amalga oshiriladi, shuning uchun qayta ishga tushirishdan oldin ushbu sahifani telefoningizda oching.

1. **Omarchy'dan, Mac'dan tashqariga zaxira nusxa yarating.** Eski o'rnatmani olib tashlash uni o'chiradi va macOS Omarchy diskini o'qiy olmaydi. Uy papkangizni tashqi diskka yoki boshqa kompyuterga nusxalang, SSH va GPG kalitlari, brauzer profillari va push qilinmagan ishlarni ham qo'shib. Paketlar ro'yxatingizni `pacman -Qqe > ~/packages.txt` bilan saqlang. macOS'ning ham zaxira nusxasini yarating, chunki olib tashlash ham, o'rnatish ham uning diskini qayta o'lchaydi.
2. **Mac'ingizni macOS'da ishga tushiring.** O'chiring, ishga tushirish variantlari paydo bo'lguncha quvvat tugmasini bosib turing va macOS'ni tanlang.
3. **Omarchy Installer'ni o'rnating**, [O'rnatish](#installing) bo'limida ko'rsatilganidek.
4. **Eski o'rnatmani olib tashlang.** Omarchy Installer'ni oching va Installation > Remove Omarchy'ni tanlang. U nimani o'chirishini ko'rsatadi va joyni macOS'ga qaytaradi. Agar u o'rnatmangizni tanimasa, diskni o'zgartirmasdan to'xtaydi. Bo'limlarni qo'lda o'chirish o'rniga [Discord](https://discord.gg/tXFUdasqhY)da yordam so'rang, chunki bu macOS'ni o'chirib yuborishi mumkin.
5. **Apple Silicon uchun Omarchy'ni o'rnating**, o'rnatuvchi bilan.
6. **Fayllaringizni tiklang.** Sozlamalaringizni `~/.config`'ning hammasini yangi standart sozlamalar ustiga nusxalash o'rniga, birma-bir qaytarib olib keling, chunki eski sozlamalar ularni bekor qilishi mumkin.

### Bilish foydali

- M1 va M2 MacBook'larda uyqudan uyg'otish uchun qopqoqni oching yoki quvvat tugmasini bosing.
- Apple Silicon uchun Omarchy'da boshqa barcha Omarchy mashinalaridagi kabi barqaror kanal mavjud. Omarchy menyusidagi _Update > Channel_ ostida almashtiring.
- Savollar yoki muammolar: [Discord](https://discord.gg/tXFUdasqhY)imizda so'rang.

[O'rnatuvchining README fayli](https://github.com/omacom/omarchy-mac-installer#readme) reliz kanallari, o'rnatuvchini yangilash va Omarchy'ni olib tashlashni qamrab oladi.

## Intel Mac'lar

Oddiy testda biz 2019 yilgi MacBook Pro'ga shunchaki Omarchy o'rnatish orqali 36% unumdorlik o'sishiga erisha oldik.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Mac'ga Omarchy o'rnatish

Omarchy hozircha o'rnatilgan **yagona** OS bo'lishni qo'llab-quvvatlaydi. O'rnatish paytida disk tozalanadi va MacOS endi yuklanmaydi.

Agar xohlasangiz, uni keyinroq Internet Recovery orqali tiklashingiz mumkin.

Ushbu qism uchun siz allaqachon [Boshlash](02-getting-started.md) bo'limini ko'rib chiqdingiz va USB diskingiz tayyor deb faraz qilamiz. Agar unday bo'lmasa, hoziroq buni qiling.

#### Secure Boot'ni o'chirib qo'yish

Yuklanadigan USB'ni ham, OS'ni ham yuklash uchun Apple Secure Boot'ini o'chirib qo'yish kerak. Uni o'chirish uchun quyidagilarni bajaring:

1. Mac'ingizni o'chiring
2. Uni yoqing va yuklash ekrani paydo bo'lguncha _darhol_ Command-R'ni bosib turing
3. Foydalanuvchingizni tanlang va so'ralsa parolingizni kiriting
4. Tiklash ekraniga kirgach, menyu panelidan **Utilities > Startup Security Utility**'ni tanlang
5. Autentifikatsiya uchun so'ralganda parolingizni kiriting
6. Secure Boot variantlaridan "No Security"'ni tanlang
7. External Boot variantlaridan "Allow booting from external or removable media"'ni tanlang

#### O'rnatishni boshlash

1. USB diskni soling
2. Mac'ingizni qayta ishga tushiring va yuklash qurilmalari ekrani paydo bo'lguncha _darhol_ Option'ni bosib turing
3. To'q sariq EFI Boot qurilmasini tanlang
4. [Odatdagidek o'rnatish](02-getting-started.md) bilan davom eting

O'rnatuvchi Mac apparat ta'minotini aniqlaydi va kerakli tuzatishlarni avtomatik qo'llaydi: Broadcom Wi-Fi drayverlari va proshivkasi, Broadcom 1570'li mashinalardagi FaceTime HD kamera drayveri (uning proshivkasi Mac onlayn bo'lgach Apple'dan yuklab olinadi, chunki o'rnatuvchi oflayn ishlaydi), unga muhtoj MacBook modellaridagi SPI klaviatura drayveri va o'sha modellar uchun NVMe suspend tuzatishi.

### Ma'lum cheklovlar

Hamjamiyat a'zolari ushbu qiyinchiliklarga yechimlar ustida doimiy ishlamoqda, shuning uchun agar bular siz uchun muammo bo'lsa, [Discord](https://discord.gg/tXFUdasqhY)imizdagi #omarchy-on-other kanaliga qo'shiling va ularni hal qilishning dolzarb usullari bor-yo'qligini ko'ring.

#### FaceTime HD kamera

Kamera drayveri Mac gibernatsiyaga o'tganda yuklangan bo'lsa, mashinani osib qo'yadi, shuning uchun u avval tushiriladi. Ilova kamerani ochib turgan paytda uni tushirib bo'lmaydi, shuning uchun gibernatsiya ilova nomi ko'rsatilgan bildirishnoma bilan bekor qilinadi: uni yoping va yana gibernatsiya qiling. Bunga batareya kritik darajada bo'lganda avtomatik gibernatsiya qilish ham kiradi, shuningdek suspend-then-hibernate ham, u suspend qilishidan oldin rad etiladi. Oddiy suspend'ni esa kamera ochiq paytda drayverning o'zi bildirishnomasiz rad etadi.

Kameraning proshivkasi Apple'dan yuklab olinadi, shuning uchun kamera faqat Mac onlayn bo'lgandan keyingina ishlaydi. Yuklab olish yuklash paytida boshlanadi va tarmoq muammo bo'lib turgan paytda har 15 daqiqada qayta uriniladi; agar Apple fayli o'zgargan bo'lsa, u to'xtaydi va Omarchy yangilanishini kutadi. Agar kamera paydo bo'lmasa, `journalctl -u facetimehd-firmware-fetcher` nima uchunligini aytadi, `sudo systemctl restart facetimehd-firmware-fetcher` yana urinib ko'radi va agar yuklab olish tugagan bo'lsa-yu, kamera hali ham bo'lmasa, qayta yuklash drayverni yuklaydi.

#### T1 chipli qurilmalar

Apple T1 chipi 2016 yil oxirida taqdim etilgan va faqat Touch Bar'li birinchi avlod MacBook Pro modellarida ishlatilgan.
- MacBook Pro 13-inch (2016, ikkita Thunderbolt 3 porti) – Model: A1706
- MacBook Pro 13-inch (2016, to'rtta Thunderbolt 3 porti) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Ma'lum muammolar

- Touch Bar ishlamaydi
- Ovoz ishlamaydi

#### T2 chipli qurilmalar

Apple T2 Security Chip 2017 yilda taqdim etilgan. T2 chipi 2020 yildan boshlab Apple silicon (M-seriyali chiplar)ga o'tish bilan to'xtatilgan.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, to'rtta Thunderbolt 3 porti) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, ikkita Thunderbolt 3 porti) – Model: A2159
- MacBook Pro 13-inch (2019, to'rtta Thunderbolt 3 porti) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, ikkita Thunderbolt 3 porti) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Ushbu modellarda o'rnatuvchi avtomatik ravishda patchlangan `linux-t2` yadrosini, T2 audio konfiguratsiyasini, Apple'ning Broadcom Wi-Fi/Bluetooth proshivkasini va `t2fanrd` orqali ventilyator boshqaruvini o'rnatadi. Touch Bar yadroning o'rnatilgan Boot Camp uslubidagi qo'llab-quvvatlashida ishlaydi.

#### iMac Retina 5K (2017)

2017 yilgi 27-inch iMac'da T2 chipi yo'q, shuning uchun o'rnatuvchi uni boshqa Intel Mac'lar kabi sozlaydi.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Ma'lum muammolar

- Displey o'zining asl 5120×2880 o'lchamida ishlamaydi: panel ikkita plitkadan iborat va standart drayver faqat bittasini yoritadi
- Ovoz ishlamaydi
- Yorqinlik boshqaruvi hech qanday ta'sir ko'rsatmaydi
- Uyqu mashinani osib qo'yadi; faqat quvvatni o'chirib-yoqish uni tiklaydi

Ushbu model uchun hamjamiyat patcheri displey, ovoz va yorqinlikni tuzatadi: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
