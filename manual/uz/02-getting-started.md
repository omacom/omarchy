# Boshlash

Omarchy ISO yordamida o'rnatiladi. Siz butun diskni egallab oladigan to'liq diskka o'rnatishni yoki Omarchy ni diskdagi ajratilmagan joyga qo'yadigan bo'sh joyga o'rnatishni tanlashingiz mumkin — Windows yoki boshqa OT yonida dual boot qilish shunday amalga oshiriladi (qarang: [dual-boot o'rnatish](50-dual-boot-install.md) — e'tibor bering, avval Windows da BitLocker ni o'chirishingiz kerak bo'ladi). Har ikki holatda ham o'rnatish sukut bo'yicha to'liq shifrlash bilan amalga oshiriladi va to'liq disk varianti tanlangan diskni tozalab tashlaydi, shuning uchun mavjud diskni ishlatishdan oldin zaxira nusxa olishni unutmang!

Apple Silicon Mac da siz buning o'rniga macOS dan o'rnatasiz, ISO yoki USB fleshka kerak emas. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO sini yuklab oling](https://omarchy.org/), uni USB fleshkaga yozing (Windows da [Rufus](https://rufus.ie/), Mac da [balenaEtcher](https://etcher.balena.io/) yoki Linux da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va fleshkadan yuklaning.

_Siz BIOS da Secure Boot va/yoki TPM ni o'chirishingiz shart. Omarchy ni o'rnata olish uchun bularni o'chirishingiz kerak. Bular Windows va Microsoft ga aloqador Linux distributivlari uchun mo'ljallangan Microsoft xavfsizlik sxemalaridir._

Keyin konfiguratsiya savollariga javob bering va ularni shunday tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o'rnatish uchun diskni tanlang, orqaga suyaning va o'rnatish shousini tomosha qiling. Bu eng tez zamonaviy mashinalarda bir daqiqadan kam vaqt ichida tugashi mumkin, lekin eski kompyuterda ham 5 daqiqadan ko'p vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi siz Omarchy ga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq disk shifrlashi ishga tushishda Bluetooth klaviaturadan parolni kiritishingizga ruxsat bermaydi. Xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingiz kabi. Sizga 2.4ghz dongle yoki kabel ishlatadigan klaviatura kerak bo'ladi (kabel kechikish jihatidan ham ancha yaxshi!). Menga shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) juda yoqadi!

### Boshqa egasi uchun o'rnatish

Agar siz mashinani boshqa birov uchun — oila a'zosi, yangi xodim, xaridor uchun — sozlayotgan bo'lsangiz, shaxsiy savollarga uning nomidan javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviatura tanlash) `Ctrl + C` ni bosing va Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlashlar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklangunicha qoldiriladi. Disk hali ham shifrlangan bo'ladi va yangi egasi o'sha birinchi yuklanishda tanlagan parol shifrlash paroliga ham aylanadi. (Siz allaqachon ishlatib kelayotgan mashinani ham qayta o'rnatmasdan topshirish mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Ishtiroksiz o'rnatishlar

ISO unga ikkinchi diskda konfiguratsiyasi berilganda, butunlay o'z-o'zidan — klaviaturasiz, ustasiz — ham o'rnatilishi mumkin. VM lar va mashinalar parki uchun Omarchy ni bazaviy obraz sifatida ishlatish yo'li shudir. Qarang: [ishtiroksiz o'rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy har doim shifrlash bilan o'rnatiladi. Bu yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun xavfsiz, mas'uliyatli tanlovdir. Uskunangizga kira oladigan kimdir ma'lumotlaringizni qo'lga kiritishini xohlamaysiz!

Disk parolini kiritadigan hech kim bo'lmagan holda yuklanishi kerak bo'lgan mashina uchun, masalan masofaviy mashina yoki siz agentga topshirgan mashina uchun, buning o'rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 tilda gapiradi — omarchy.org dagi xuddi shu to'plam — va English sukut bo'yicha tildir. Almashtirish uchun Omarchy menyusini oching va _Setup > Region > Language_ ga o'ting yoki terminalda `omarchy language <code>` ni ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy ning o'z bildirishnomalari tilni darhol o'zgartiradi va undan keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

Tilni saqlab qolib, lekin sanalar, vaqtlar, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqa uslubida yozish uchun (masalan, European sanalar va 24 soatlik soat bilan English), _Setup > Region > Formats_ ostida mintaqani tanlang, u yerda har bir tanlov namuna ko'rsatadi, yoki `omarchy region formats <code>` ni ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Same as language_ tilning o'z formatlariga qaytadi. Til almashtirish kabi, bu siz undan keyin ochadigan ilovalarga ham yetib boradi.

Omarchy ikkita nashrda chiqadi. China nashrida Omarchy ning China ko'zgulari va bloklanganlarining o'rniga materik China da ishlaydigan ilovalar, ularning tezkor tugmalari bilan birga bor; global nashr esa qolgan hamma narsadir. O'rnatuvchi China nashrini materik China vaqt mintaqasidan tanlaydi. Almashtirish uchun _Setup > Region > Edition_ ostida _China_ yoki _Global_ ni tanlang yoki `omarchy region set cn` yoki `omarchy region set global` ni ishga tushiring. Bu nashrning ilovalari va tezkor tugmalarini qo'shadi va tizimni uning ko'zgularidan darhol yangilaydi; npm, pip va Go kabi ishlab chiquvchi vositalari keyingi qayta ishga tushirishingizdan keyin ergashadi.

### Qotib qolsangiz yordam

Agar qotib qolsangiz, odatda [hamjamiyat Discord](https://omarchy.org/discord) dagi _#omarchy-help_ kanalida yordam berishga tayyor kimnidir topishingiz mumkin.
