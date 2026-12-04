# Ikkilik yuklash bilan o'rnatish

Omarchy ni Windows yoki boshqa o'rnatmalar yoniga bitta bo'limga o'rnatishingiz mumkin.

Ushbu o'rnatish usuli ham sukut bo'yicha bo'lim uchun LUKS shifrlash bilan birga keladi, shuning uchun u amalda to'liq diskka o'rnatishdan farq qilmaydi va shunchaki diskda bo'sh joy mavjud bo'lishini talab qiladi.

## Windows da joy bo'shatish

Windows yoniga o'rnatish uchun Start menyusida `disk management` deb yozing va **Create and format hard disk partitions** parametrini tanlang.

 ![dual-boot-1](images/dual-boot-1.webp)

Agar Windows BitLocker dan foydalansa, avval [uni o'chiring](#bitlocker). Keyin bo'limni sichqonchaning o'ng tugmasi bilan bosing va **Shrink Volume** ni tanlang.

![dual-boot-2](images/dual-boot-2.webp)

 Hajmni qancha qisqartirmoqchi ekaningizni kiriting. E'tibor bering, bu yuklash bo'limini ham o'z ichiga olgan holda kelajakdagi Omarchy o'rnatmangizning hajmi bo'ladi.

 ![dual-boot-3](images/dual-boot-3.webp)

Tugallaganingizdan so'ng, taxminan shunday ko'rinishni ko'rishingiz kerak, bu yerda 50GB lik qism ushbu misolda Omarchy ni o'rnatadigan joyimizdir.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy ni o'rnatish

Omarchy ni o'rnatish jarayoni amalda odatdagisi bilan bir xil. Diskingizni tanlaganingizdan so'ng, sizga **Free space install** parametri beriladi. To'liq diskni tozalab tashlashning oldini olish uchun shu parametrni tanlang.

 ![dual-boot-5](images/dual-boot-5.webp)

Hammasi to'g'ri ekanini tasdiqlang va o'rnatish odatdagidek tugashini kuting.
 ![dual-boot-6](images/dual-boot-6.webp)

## Yuklashda OT ni tanlash

Qaysi yuklash menyusiga ega ekaningizni ko'rish uchun `omarchy-boot-backend` ni ishga tushiring:

- **`systemd-boot`:** Windows menyuda o'zidan paydo bo'ladi. Agar menyu chiqmasa, kompyuter ishga tushayotganda `Space` ni bosib turing. Agar Windows ro'yxatda bo'lmasa, uning o'rniga kompyuteringizning o'z yuklash menyusidan Windows Boot Manager ni tanlang.
- **`limine`:** Windows ni menyuga qo'shish uchun `limine-scan` ni ishga tushiring. Menyu ni ochish uchun Limine ishga tushishi bilanoq istalgan tugmani bosing.

## BitLocker

O'rnatuvchi disk hali ham BitLocker dan foydalansa to'xtaydi. Windows da **Control Panel > BitLocker Drive Encryption** bo'limida shu diskdagi har bir disk uchun BitLocker ni o'chiring, yoki **Settings > Privacy & security > Device encryption** ni o'chiring. Hajmni qisqartirishdan oldin shifrni yechish tugashini kuting. BitLocker ni to'xtatib turish yetarli emas.

 ![dual-boot-7](images/dual-boot-7.webp)

Agar keyinroq BitLocker ni yana yoqsangiz, Secure Boot ni sozlashdan oldin [uni to'xtatib turing](48-security.md#windows-and-bitlocker).

## Windows ni qayta o'rnatish

Agar ushbu kompyuter Windows bilan birga kelgan bo'lsa, uning mahsulot kaliti proshivkada saqlanadi. Uni chop etish uchun `omarchy windows key` ni ishga tushiring, shunda Windows ni ushbu mashinaga qachon qayta o'rnatsangiz ham uni yana faollashtirishingiz mumkin.
