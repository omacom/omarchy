# Dual Boot orqali o'rnatish

Omarchy'ni Windows yoki boshqa o'rnatilgan tizimlar bilan yonma-yon, bitta bo'limga o'rnatishingiz mumkin.

Bu o'rnatish usuli bo'limni baribir LUKS bilan shifrlaydi, shuning uchun u amalda butun diskka o'rnatishdan farq qilmaydi va shunchaki diskda bo'sh joy mavjud bo'lishini talab qiladi.

## Windows'da joy ajratish

Windows bilan yonma-yon o'rnatish uchun Start menyusida `disk management` deb yozing va **Qattiq disk bo'limlarini yaratish va formatlash** variantini tanlang.

 ![dual-boot-1](images/dual-boot-1.webp)

Agar Windows BitLocker'dan foydalansa, avval [uni o'chiring](#bitlocker). Keyin bo'lim ustiga o'ng tugmani bosing va **Hajmni qisqartirish** ni tanlang.

![dual-boot-2](images/dual-boot-2.webp)

 Hajmni qancha qisqartirmoqchi ekaningizni kiriting. Eslatib o'tamiz: bu sizning kelgusi Omarchy o'rnatishingizning, yuklash bo'limini ham qo'shib hisoblagandagi, hajmi bo'ladi.

 ![dual-boot-3](images/dual-boot-3.webp)

Tugatganingizda, shunga o'xshash narsani ko'rishingiz kerak; bu misolda 50GB lik qismga Omarchy'ni o'rnatamiz.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy'ni o'rnatish

Omarchy'ni o'rnatish jarayoni amalda odatdagidek kechadi. Diskingizni tanlaganingizdan so'ng, sizga **Bo'sh joyga o'rnatish** varianti taklif etiladi. Butun diskni tozalab tashlamaslik uchun shu variantni tanlang.

 ![dual-boot-5](images/dual-boot-5.webp)

Hammasi to'g'ri ekanini tasdiqlang va o'rnatish odatdagidek tugashini kuting.
 ![dual-boot-6](images/dual-boot-6.webp)

## Yuklash paytida operatsion tizimingizni tanlash

Qaysi yuklash menyusiga ega ekaningizni ko'rish uchun `omarchy-boot-backend` buyrug'ini ishga tushiring:

- **`systemd-boot`:** Windows menyuda o'zi paydo bo'ladi. Agar menyu chiqmasa, kompyuter ishga tushayotganda `Space` tugmasini bosib turing. Agar Windows ro'yxatda bo'lmasa, uning o'rniga kompyuteringizning o'z yuklash menyusidan Windows Boot Manager'ni tanlang.
- **`limine`:** Windows'ni menyuga qo'shish uchun `limine-scan` buyrug'ini ishga tushiring. Menyu ochilishi uchun Limine ishga tushishi bilanoq istalgan tugmani bosing.

## BitLocker

Agar diskda hali ham BitLocker ishlatilayotgan bo'lsa, o'rnatuvchi to'xtaydi. Windows'da o'sha diskdagi har bir disk uchun **Boshqaruv paneli > BitLocker Drive Encryption** bo'limida BitLocker'ni o'chiring yoki **Sozlamalar > Maxfiylik va xavfsizlik > Qurilmani shifrlash** ni o'chiring. Hajmni qisqartirishdan oldin shifrni yechish tugashini kuting. BitLocker'ni to'xtatib turishning o'zi yetarli emas.

 ![dual-boot-7](images/dual-boot-7.webp)

Agar keyinroq BitLocker'ni qayta yoqsangiz, Windows'ni Omarchy menyusidan emas, kompyuteringizning o'z yuklash menyusidan ishga tushiring. Omarchy menyusidan ishga tushirilganda, Windows BitLocker tiklash kalitini so'raydi. Va Secure Boot'ni sozlashdan oldin [BitLocker'ni to'xtatib turing](48-security.md#windows-and-bitlocker).

## Windows'ni qayta o'rnatish

Agar bu kompyuter Windows bilan birga kelgan bo'lsa, uning mahsulot kaliti proshivkada saqlanadi. Uni chop etish uchun `omarchy windows key` buyrug'ini ishga tushiring, shunda Windows'ni shu mashinada qachonlardir qayta o'rnatsangiz, uni yana faollashtira olasiz.
