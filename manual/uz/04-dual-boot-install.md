# Windows bilan Dual Boot

Omarchy-ni Windows (yoki boshqa OT) bilan bir xil diskda yonma-yon o'rnatishingiz va kompyuter ishga tushganda ular orasidan tanlashingiz mumkin. Omarchy-ga faqat ajratilmagan joy kerak, siz uni Windows-ni kichraytirish orqali yaratasiz. Omarchy tomoni xuddi to'liq diskka o'rnatishdagi kabi, standart Linux disk shifrlashi — LUKS bilan shifrlanadi.

Hammasi to'rt bosqichdan iborat:

1. Agar Windows-da [BitLocker](#bitlocker) yoqilgan bo'lsa, uni o'chiring.
2. Windows bo'limini kichraytirish orqali [joy ajrating](#making-space-on-windows).
3. [Omarchy-ni](#installing-omarchy) bo'sh joyga o'rnating.
4. Yuklanishda [OT-ingizni tanlang](#choosing-your-os-at-boot).

Boshlashdan oldin yo'qotishga ko'zingiz qiymaydigan barcha narsaning zaxira nusxasini oling. Bo'limlar o'lchamini o'zgartirish odatiy ish, lekin bu baribir diskingizdagi jarrohlik amaliyoti.

## BitLocker

BitLocker — Windows-ning disk shifrlashi, agar disk hali ham undan foydalansa, Omarchy o'rnatuvchisi to'xtaydi. Shuning uchun avval uni o'chiring:

1. Windows-da o'sha diskdagi har bir disk uchun **Control Panel > BitLocker Drive Encryption** orqali BitLocker-ni o'chiring, yoki **Settings > Privacy & security > Device encryption**-ni o'chiring.
2. Bo'limni kichraytirishdan oldin shifrni yechish tugashini kuting.

Bu yerda BitLocker-ni to'xtatib turish yetarli emas. (To'xtatib turish — [Secure Boot-ni sozlash](49-security.md#windows-and-bitlocker) oldidan qiladigan ishingiz, bu boshqa vazifa.)

![Device encryption o'chirilgan Windows Settings](images/dual-boot-7.webp)

## Windows-da joy ajratish

1. Start menyusida `disk management` deb yozing va **Create and format hard disk partitions** variantini tanlang.

   ![Windows start menyusida "disk management" qidirilmoqda](images/dual-boot-1.webp)

2. Windows bo'limini sichqonchaning o'ng tugmasi bilan bosing va **Shrink Volume**-ni tanlang.

   ![Disk Management-da C: bo'limini sichqonchaning o'ng tugmasi bilan bosib, Shrink Volume tanlanmoqda](images/dual-boot-2.webp)

3. Bo'limni qancha kichraytirmoqchi ekaningizni kiriting. Bu kelajakdagi Omarchy o'rnatishingizning o'lchami bo'ladi, uning yuklanish bo'limi ham shunga kiradi.

   ![Kichraytirish miqdori sifatida 51200 MB kiritilgan Shrink muloqot oynasi](images/dual-boot-3.webp)

Tugatganingizda shunga o'xshash narsani ko'rishingiz kerak, bu misolda 50GB bo'lim — Omarchy o'rnatiladigan joy.

![Disk Management-da C: bo'limidan keyin 50 GB ajratilmagan joy ko'rinmoqda](images/dual-boot-4.webp)

## Omarchy-ni o'rnatish

Omarchy USB fleshkasidan yuklaning va [Omarchy-ni o'rnatish](02-getting-started.md)-dagi kabi o'rnatuvchidan o'ting. Yagona farq diskingizni tanlaganingizdan keyin paydo bo'ladi: sizga **Free space install** varianti beriladi. O'rnatuvchi butun diskni tozalab tashlamasligi uchun uni tanlang.

!["Free space install (alongside existing data)" tanlangan o'rnatuvchi](images/dual-boot-5.webp)

Hammasi to'g'ri ekanini tasdiqlang va odatdagidek o'rnatish tugashini kuting.

![O'rnatuvchi Omarchy-ni 50 GB bo'sh joyga o'rnatishni tasdiqlashni so'ramoqda](images/dual-boot-6.webp)

## Yuklanishda OT-ingizni tanlash

Omarchy va Windows orasidan qanday tanlashingiz bootloader-ingizga, operatsion tizimni ishga tushiradigan kichik dasturga bog'liq. Qaysi biri sizda ekanini ko'rish uchun `omarchy boot backend` buyrug'ini ishga tushiring:

| U nimani chiqaradi | Windows-ga qanday o'tish mumkin |
| --- | --- |
| `systemd-boot` | Windows yuklanish menyusida o'zi paydo bo'ladi. Agar menyu chiqmasa, kompyuter ishga tushayotganda `Space`-ni bosib turing. Agar Windows ro'yxatda bo'lmasa, uning o'rniga kompyuteringizning o'z yuklanish menyusidan Windows Boot Manager-ni tanlang. |
| `limine` | Windows-ni menyuga qo'shish uchun `limine-scan` buyrug'ini ishga tushiring. Menyuni ochish uchun Limine ishga tushishi bilanoq istalgan tugmani bosing. |

## BitLocker-ni qayta yoqish

Agar keyinroq BitLocker-ni qayta yoqsangiz, Windows-ni Omarchy menyusidan emas, kompyuteringizning o'z yuklanish menyusidan ishga tushiring. Omarchy menyusidan ishga tushirilganda, Windows BitLocker tiklash kalitini so'raydi.

Agar keyin Secure Boot-ni sozlasangiz, undan oldin [BitLocker-ni to'xtatib turing](49-security.md#windows-and-bitlocker).

## Windows-ni qayta o'rnatish

Agar bu kompyuter Windows bilan birga kelgan bo'lsa, uning mahsulot kaliti proshivkada saqlanadi. Uni chop etish uchun `omarchy windows key` buyrug'ini ishga tushiring, shunda Windows-ni bu mashinaga qachonlardir qayta o'rnatsangiz, uni yana faollashtira olasiz.
