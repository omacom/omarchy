# Dual Boot o'rnatish

Omarchy ni Windows yoki boshqa o'rnatilgan tizimlar yoniga bitta bo'limga o'rnatishingiz mumkin.

Ushbu o'rnatish usuli ham sukut bo'yicha bo'lim uchun LUKS shifrlash bilan birga keladi, shuning uchun u to'liq diskka o'rnatishdan aslida farq qilmaydi va shunchaki diskda bo'sh joy mavjud bo'lishini talab qiladi.

## Windows'da joy ajratish

Windows yoniga o'rnatish uchun Start menyusida `disk management` deb yozing va **Create and format hard disk partitions** variantini tanlang.

 ![dual-boot-1](images/dual-boot-1.webp)

Kerakli bo'limni toping, uning ustiga sichqonchaning o'ng tugmasini bosing va **Shrink Volume** ni tanlang.

![dual-boot-2](images/dual-boot-2.webp)

 Bo'limni qancha hajmga kichraytirmoqchi ekanligingizni kiriting. E'tibor bering, bu kelajakdagi Omarchy o'rnatmangizning boot bo'limini ham o'z ichiga olgan hajmi bo'ladi.

 ![dual-boot-3](images/dual-boot-3.webp)

Tugatganingizdan so'ng, shunga o'xshash narsani ko'rishingiz kerak, bu yerda 50GB bo'lim ushbu misolda Omarchy ni o'rnatadigan joyimizdir.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy ni o'rnatish

Omarchy ni o'rnatish jarayoni aslida odatdagidek bir xil. Diskingizni tanlaganingizdan so'ng, sizga **Free space install** varianti taklif etiladi. To'liq diskni tozalab tashlashning oldini olish uchun o'sha variantni tanlang.

 ![dual-boot-5](images/dual-boot-5.webp)

Hammasi to'g'ri ekanligini tasdiqlang va o'rnatish odatdagidek tugashini kuting.
 ![dual-boot-6](images/dual-boot-6.webp)

## Boshqa o'rnatilgan tizimlarni yuklagichga qo'shish

Omarchy ni o'rnatishni tugatganingizda, endi sukut bo'yicha Limine yuklagichi ishlatilayotganini sezasiz. Uning yordamida Windows kabi boshqa o'rnatilgan tizimlaringiz uchun ham Limine ga variantlar qo'shishingiz mumkin.

Boshqa operatsion tizimlarni qo'shish uchun `limine-scan` ni ishga tushiring va kerakli yozuvlarni Limine konfiguratsiyangizga qo'shish uchun ko'rsatmalarga amal qiling. Yuklanish menyusi sukut bo'yicha yashirin bo'lib qoladi va bir soniyadan so'ng Omarchy ni ishga tushiradi. Windows yoki boshqa yozuvni tanlash uchun Limine ishga tushishi bilanoq istalgan tugmani bosing; menyu paydo bo'lganda, yozuvni tanlash uchun strelka tugmalaridan foydalaning va Enter ni bosing. Agar tugmani bosishingizdan oldin Omarchy ishga tushib ketsa, kompyuterni qayta ishga tushiring va yana urinib ko'ring.

## Bitlocker

Shuni ta'kidlash kerakki, ushbu o'rnatish usuli Bitlocker bilan mos kelmaydi, chunki u faqat bo'limni emas, balki butun diskni shifrlaydi. Agar Bitlocker yoqilganligi haqida xatolikka duch kelsangiz, Windows ga yuklaning, **Settings -> Privacy & Security -> Device encryption** ga o'ting va Bitlocker ni o'chiring. Diskni deshifrlash biroz vaqt olishi mumkin.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows'ni qayta o'rnatish

Agar ushbu kompyuter Windows bilan birga kelgan bo'lsa, uning mahsulot kaliti firmware da saqlanadi. Uni chop etish uchun `omarchy windows key` ni ishga tushiring, shunda ushbu mashinada Windows ni qachonlardir qayta o'rnatsangiz, uni yana faollashtirishingiz mumkin bo'ladi.
