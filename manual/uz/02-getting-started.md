# Ishni boshlash

Omarchy ISO yordamida o‘rnatiladi. Siz butun diskni egallaydigan to‘liq diskka o‘rnatish bilan diskdagi ajratilmagan bo‘sh joyga Omarchy ni joylashtiradigan bo‘sh joyga o‘rnatish o‘rtasida tanlashingiz mumkin — Windows yoki boshqa OT yonida ikki tizimni yonma-yon yuklash shunday amalga oshiriladi (qarang: [ikki tizimni yonma-yon o‘rnatish](50-dual-boot-install.md) — e’tibor bering, avval Windows da BitLocker ni o‘chirishingiz kerak bo‘ladi). Har ikkala holatda ham o‘rnatish sukut bo‘yicha to‘liq shifrlash bilan amalga oshiriladi, to‘liq disk varianti esa tanlangan diskni butunlay tozalab tashlaydi, shuning uchun mavjud diskdan foydalanishdan oldin albatta zaxira nusxasini oling!

Apple Silicon Mac da esa ISO yoki USB fleshkasiz, to‘g‘ridan-to‘g‘ri macOS dan o‘rnatasiz. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO sini yuklab oling](https://omarchy.org/), uni USB fleshkaga yozing (Windows da [Rufus](https://rufus.ie/), Mac da [balenaEtcher](https://etcher.balena.io/), Linux da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va fleshkadan yuklaning.

_BIOS da Secure Boot va/yoki TPM ni o‘chirishingiz shart. Omarchy ni o‘rnata olishingiz uchun bularni o‘chirishingiz kerak. Bular Windows va Microsoft bilan bog‘liq Linux distributivlari uchun mo‘ljallangan Microsoft xavfsizlik sxemalaridir._

So‘ngra konfiguratsiya savollariga javob bering va ularni mana bunday tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o‘rnatish uchun diskni tanlang, orqaga suyaning va o‘rnatish tomoshasini kuzating. Eng tezkor zamonaviy mashinalarda bu bir daqiqadan kam vaqt olishi mumkin, eskiroq kompyuterda ham 5 daqiqadan ko‘p vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi siz Omarchy dan foydalanishga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To‘liq disk shifrlashi ishga tushishda parolni Bluetooth klaviaturadan kiritishingizga ruxsat bermaydi. Xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingizdek. Sizga yo 2.4ghz dongle ishlatadigan, yo kabel bilan ulanadigan klaviatura kerak bo‘ladi (bu kechikish jihatidan ham ancha yoqimli!). Shaxsan men [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) ni juda yaxshi ko‘raman!

### Boshqa egasi uchun o‘rnatish

Agar mashinani boshqa birov — oila a’zosi, yangi xodim, xaridor — uchun sozlayotgan bo‘lsangiz, shaxsiy savollarga ularning nomidan javob bermasligingiz kerak. O‘rnatuvchining eng birinchi ekranida (klaviaturani tanlash) `Ctrl + C` ni bosing, shunda Omarchy mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o‘rnatiladi, lekin barcha shaxsiy sozlashlar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklanguniga qadar qoldiriladi. Disk baribir sukut bo‘yicha shifrlanadi va yangi egasi o‘sha birinchi yuklanishda tanlagan parol shifrlash paroliga ham aylanadi. (Allaqachon foydalanib kelayotgan mashinangizni qayta o‘rnatmasdan ham topshirishingiz mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Nazoratsiz o‘rnatishlar

ISO unga konfiguratsiyasi ikkinchi diskda berilganda ham butunlay o‘zi o‘rnatilishi mumkin — na klaviatura kerak, na o‘rnatish yordamchisi —. Omarchy ga VM lar va mashinalar parki uchun asosiy obraz sifatida qarashning yo‘li aynan shu. Qarang: [nazoratsiz o‘rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy har doim shifrlash bilan o‘rnatiladi. Bu yo‘qolishi yoki o‘g‘irlanishi mumkin bo‘lgan har qanday kompyuter uchun xavfsiz, mas’uliyatli tanlovdir. Qurilmangizga kira olgan har kim ma’lumotlaringizni qo‘lga kirita olishini istamaysiz-ku!

Disk parolini kiritadigan hech kim bo‘lmagan holda yuklanishi kerak bo‘lgan mashina uchun, masalan, masofadagi mashina yoki agentga topshirgan mashinangiz uchun, buning o‘rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 ta tilda gaplashadi — omarchy.org dagi xuddi o‘sha to‘plam — va sukut bo‘yicha ingliz tili qo‘llaniladi. Almashtirish uchun Omarchy menyusini oching va _Sozlash > Mintaqa > Til_ ga o‘ting yoki terminalda `omarchy language <code>` ni ishga tushiring (`omarchy language list` kodlarni ko‘rsatadi). Menyu, ish stoli va Omarchy ning o‘z bildirishnomalari tilni darhol o‘zgartiradi, undan keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo‘lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

Tilni saqlab qolib, sanalar, vaqtlar, raqamlar, pul, birliklar va qog‘oz o‘lchamlarini boshqa mintaqadagidek yozish uchun (masalan, ingliz tili, lekin Yevropa sanalari va 24 soatlik soat bilan) _Sozlash > Mintaqa > Formatlar_ ostidan mintaqani tanlang, u yerda har bir tanlov namuna bilan ko‘rsatiladi, yoki `omarchy region formats <code>` ni ishga tushiring (`omarchy region formats list` kodlarni ko‘rsatadi). _Til bilan bir xil_ tilning o‘z formatlariga qaytaradi. Til almashtirish kabi, bu ham undan keyin ochadigan ilovalaringizga ta’sir qiladi.

Omarchy ikki xil nashrda chiqadi. Xitoy nashrida Omarchy ning Xitoy mirrorlari hamda materik Xitoyda ishlaydigan ilovalar bloklanganlarining o‘rniga, ularning tezkor tugmalari bilan birga, bo‘ladi; global nashr esa qolgan hamma narsadir. O‘rnatuvchi materik Xitoy vaqt mintaqasiga qarab Xitoy nashrini tanlaydi. Almashtirish uchun _Sozlash > Mintaqa > Nashr_ ostidan _Xitoy_ yoki _Global_ ni tanlang, yoki `omarchy region set cn` yoki `omarchy region set global` ni ishga tushiring. Bu nashrning ilovalari va tezkor tugmalarini qo‘shadi hamda tizimni darhol uning mirrorlaridan yangilaydi; npm, pip va Go kabi dasturchi vositalari keyingi qayta ishga tushirishdan keyin ergashadi.

### Tiqilib qolsangiz, yordam

Agar tiqilib qolsangiz, odatda [hamjamiyat Discord](https://omarchy.org/discord) idagi _#omarchy-help_ kanalida yordam berishga tayyor kishini topishingiz mumkin.
