# Windows bilan Dual Boot

Omarchy-ni Windows (yoki boshqa OT) yoniga bitta diskning o‘zida o‘rnatishingiz mumkin va kompyuter ishga tushganda ular orasidan tanlaysiz. Omarchy-ga faqat ajratilmagan joy kerak bo‘ladi, uni esa Windows-ni kichraytirish orqali yaratasiz. Omarchy tomoni to‘liq diskka o‘rnatishdagi kabi aynan shunday shifrlanadi, LUKS, standart Linux disk shifrlashi bilan.

Hammasi to‘rt qadamdan iborat:

1. Agar yoniq bo‘lsa, Windows-da [BitLocker](#bitlocker)-ni o‘chiring.
2. Windows qismini kichraytirib [joy bo‘shating](#making-space-on-windows).
3. Bo‘sh joyga [Omarchy-ni o‘rnating](#installing-omarchy).
4. Yuklanishda [OT-ingizni tanlang](#choosing-your-os-at-boot).

Boshlashdan oldin yo‘qotishga ko‘zingiz qiymaydigan hamma narsaning zaxira nusxasini oling. Qismlar hajmini o‘zgartirish odatiy ish, lekin bu baribir diskingiz ustidagi jarrohlik amaliyoti.

## BitLocker

BitLocker — Windows-ning disk shifrlashi va disk hali undan foydalanayotgan bo‘lsa, Omarchy o‘rnatuvchisi to‘xtaydi. Shuning uchun avval uni o‘chiring:

1. Windows-da o‘sha diskdagi har bir disk uchun **Control Panel > BitLocker Drive Encryption** bo‘limida BitLocker-ni o‘chiring yoki **Settings > Privacy & security > Device encryption**-ni o‘chiring.
2. Hajmni kichraytirishdan oldin shifr yechilishi tugashini kuting.

Bu yerda BitLocker-ni to‘xtatib turishning o‘zi yetarli emas. (To‘xtatib turish — [Secure Boot-ni sozlash](49-security.md#windows-and-bitlocker)dan oldin qilinadigan ish, u boshqa vazifa.)

![Device encryption o‘chirilgan Windows Settings](images/dual-boot-7.webp)

## Windows-da joy bo‘shatish

1. Start menyusida `disk management` deb yozing va **Create and format hard disk partitions** variantini tanlang.

![Windows start menyusida "disk management" qidiruvi](images/dual-boot-1.webp)

2. Windows qismini sichqonchaning o‘ng tugmasi bilan bosing va **Shrink Volume**-ni tanlang.

![Disk Management-da C: qismini o‘ng tugma bilan bosib Shrink Volume tanlash](images/dual-boot-2.webp)

3. Hajmni qancha kichraytirmoqchi ekanligingizni kiriting. Bu kelajakdagi Omarchy o‘rnatmangizning hajmi bo‘ladi, uning boot qismi ham shu ichida.

![Kichraytirish miqdori sifatida 51200 MB kiritilgan Shrink dialogi](images/dual-boot-3.webp)

Tugatganingizda shunga o‘xshash narsani ko‘rishingiz kerak, bu misolda 50GB qism — Omarchy o‘rnatiladigan joy.

![C: qismidan keyin 50 GB ajratilmagan joy ko‘rinayotgan Disk Management](images/dual-boot-4.webp)

## Omarchy-ni o‘rnatish

Omarchy USB fleshkasidan yuklang va [Omarchy-ni o‘rnatish](02-getting-started.md)-dagi kabi o‘rnatuvchidan o‘ting. Yagona farq diskingizni tanlaganingizdan keyin paydo bo‘ladi: sizga **Free space install** varianti beriladi. O‘rnatuvchi butun diskni tozalab tashlamasligi uchun uni tanlang.

!["Free space install (alongside existing data)" tanlangan o‘rnatuvchi](images/dual-boot-5.webp)

Hammasi to‘g‘ri ekanini tasdiqlang va o‘rnatish odatdagidek tugashini kuting.

![Omarchy-ni 50 GB bo‘sh joyga o‘rnatishni tasdiqlashni so‘rayotgan o‘rnatuvchi](images/dual-boot-6.webp)

## Yuklanishda OT-ingizni tanlash

Omarchy va Windows orasidan qanday tanlashingiz bootloader-ingizga, operatsion tizimni ishga tushiradigan kichik dasturga bog‘liq. Qaysi biri sizda ekanini ko‘rish uchun `omarchy boot backend` buyrug‘ini ishga tushiring:

| U nima chiqaradi | Windows-ga qanday o‘tish mumkin |
| --- | --- |
| `systemd-boot` | Windows boot menyusida o‘zi paydo bo‘ladi. Agar menyu chiqmasa, kompyuter ishga tushayotganda `Space`-ni bosib turing. Agar Windows ro‘yxatda bo‘lmasa, uning o‘rniga kompyuteringizning o‘z boot menyusidan Windows Boot Manager-ni tanlang. |
| `limine` | Windows-ni menyuga qo‘shish uchun `limine-scan` buyrug‘ini ishga tushiring. Menyuni ochish uchun Limine ishga tushishi bilan istalgan tugmani bosing. |

## BitLocker-ni qayta yoqish

Agar keyinroq BitLocker-ni qayta yoqsangiz, Windows-ni Omarchy menyusidan emas, kompyuteringizning o‘z boot menyusidan ishga tushiring. Omarchy menyusidan ishga tushirilganda Windows BitLocker tiklash kalitini so‘raydi.

Va agar keyin Secure Boot-ni sozlasangiz, undan oldin [BitLocker-ni to‘xtatib turing](49-security.md#windows-and-bitlocker).

## Windows-ni qayta o‘rnatish

Agar bu kompyuter Windows bilan birga kelgan bo‘lsa, uning mahsulot kaliti firmware-da saqlangan. Uni chop etish uchun `omarchy windows key` buyrug‘ini ishga tushiring, shunda Windows-ni bu mashinaga qachonlardir qayta o‘rnatsangiz, uni yana faollashtira olasiz.
