# Ishni boshlash

Omarchy ISO yordamida o'rnatiladi. Siz butun diskni egallaydigan to'liq diskka o'rnatish bilan diskdagi ajratilmagan bo'sh joyga Omarchy'ni joylashtiradigan bo'sh joyga o'rnatish orasidan birini tanlashingiz mumkin — Windows yoki boshqa OT bilan yonma-yon ikkita tizimni ishlatish shunday amalga oshiriladi (qarang: [ikkita tizimni yonma-yon o'rnatish](50-dual-boot-install.md) — e'tibor bering, avval Windows'da BitLocker'ni o'chirib qo'yishingiz kerak bo'ladi). Har qanday holatda ham o'rnatish har doim to'liq shifrlangan bo'ladi, to'liq diskka o'rnatish varianti esa tanlangan diskni butunlay tozalab tashlaydi, shuning uchun mavjud diskdan foydalanishdan oldin, albatta, zaxira nusxa yarating!

Apple Silicon protsessorli Mac'da siz buning o'rniga macOS'dan o'rnatasiz, ISO ham, USB fleshka ham kerak bo'lmaydi. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO faylini yuklab oling](https://omarchy.org/), uni USB fleshkaga yozing (Windows'da [Rufus](https://rufus.ie/) dan, Mac'da [balenaEtcher](https://etcher.balena.io/) dan, Linux'da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va fleshkadan yuklaning.

ISO'ning uchta varianti bor, shuning uchun mashinangizga mosini tanlang:

- **x86** — Intel yoki AMD protsessorli kompyuterlar uchun.
- **ARM** — NVIDIA DGX Spark, ASUS va Dell kompaniyalarining RTX Spark noutbuklari hamda Raspberry Pi 4 uchun.
- **Snapdragon** — Qualcomm Snapdragon protsessorli noutbuklar uchun.

Materik Xitoyda buning o'rniga China nashrining ISO fayllarini [omarchy.cn](https://omarchy.cn/) saytidan yuklab oling.

Omarchy Secure Boot'ni qo'llab-quvvatlaydi va Omarchy o'rnatilgandan keyin [uni sozlab olasiz](48-security.md#secure-boot). USB fleshkaning o'zi hali u yoqilgan holda ishga tusha olmaydi, shuning uchun fleshkadan yuklanishdan oldin UEFI sozlamalarida **Secure Boot**'ni o'chirib qo'ying, lekin **TPM 2.0**'ni yoqilgan holda qoldiring.

Hali o'rnatishga tayyor emasmisiz? To'liq Omarchy ish stolini disklaringizga tegmasdan sinab ko'rish uchun o'rnatuvchining xush kelibsiz ekranida `Space` tugmasini bosing. Mashinangizning uskunasi va drayverlari seans uchun sozlanadi, shuning uchun siz Wi-Fi, ovoz, mavzular va ilovalarni haqiqatan ham sinab ko'rishingiz mumkin.

Keyin konfiguratsiya savollariga javob bering va ularni quyidagicha tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o'rnatish uchun diskni tanlang, orqaga suyanib o'tiring va o'rnatish shousini tomosha qiling. U eng tezkor zamonaviy mashinalarda bir daqiqadan kam vaqt ichida tugashi mumkin, lekin eski kompyuterda ham 5 daqiqadan ko'p vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi Omarchy'dan foydalanishga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq diskni shifrlash ishga tushirish vaqtida Bluetooth klaviaturadan parolni kiritishingizga imkon bermaydi. Xuddi kompyuterda BIOS'ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingizdek. Sizga yo 2.4ghz dongle ishlatadigan, yo kabel orqali ulanadigan klaviatura kerak bo'ladi (kechikish jihatidan ham bu ancha yaxshi!). Men shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) ni juda yaxshi ko'raman!

### Boshqa egasi uchun o'rnatish

Agar mashinani boshqa birov — oila a'zosi, yangi xodim, xaridor — uchun sozlayotgan bo'lsangiz, shaxsiy savollarga uning o'rniga javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviatura tanlash ekranida) `Ctrl + C` ni bosing, shunda Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlashlar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklanguncha qoldiriladi. Disk baribir shifrlangan bo'ladi va yangi egasining o'sha birinchi yuklanishda tanlagan paroli shifrlash paroliga ham aylanadi. (Siz allaqachon foydalanib kelayotgan mashinani qayta o'rnatmasdan ham topshirish mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Ishtiroksiz o'rnatishlar

ISO shuningdek, konfiguratsiyasi ikkinchi diskda berilgan bo'lsa, butunlay o'z-o'zidan — klaviaturasiz ham, o'rnatish ustasisiz ham — o'rnatilishi mumkin. Omarchy'ga VM'lar va mashinalar parki uchun asosiy obraz sifatida munosabatda bo'lishning yo'li shudir. Qarang: [ishtiroksiz o'rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy har doim shifrlash bilan o'rnatiladi. Bu yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun xavfsiz, mas'uliyatli tanlovdir. Uskunangizga kira oladigan birovning ma'lumotlaringizga ham kira olishini xohlamaysiz-ku!

Disk parolini yozish uchun hech kim yo'q joyda yuklanishi kerak bo'lgan mashina, masalan, masofadagi mashina yoki siz agentga topshirgan mashina uchun buning o'rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 ta tilda gapiradi — omarchy.org saytidagi bilan bir xil to'plamda — va standart til ingliz tilidir. Almashtirish uchun Omarchy menyusini oching va _Sozlash > Mintaqa > Til_ bo'limiga o'ting yoki terminalda `omarchy language <code>` buyrug'ini ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy'ning o'z bildirishnomalari tilni darhol o'zgartiradi va keyin ochadigan har bir ilovangiz ham shunga moslashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

Tilni saqlab qolib, sanalar, vaqtlar, raqamlar, pullar, birliklar va qog'oz o'lchamlarini boshqa mintaqadagi kabi yozish uchun (masalan, ingliz tili, lekin Yevropa sanalari va 24 soatlik soat bilan) _Sozlash > Mintaqa > Formatlar_ ostida mintaqani tanlang; u yerda har bir tanlov namuna bilan ko'rsatiladi, yoki `omarchy region formats <code>` buyrug'ini ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Til bilan bir xil_ bandi tilning o'z formatlariga qaytaradi. Tilni almashtirish kabi, bu ham keyin ochadigan ilovalaringizga ta'sir qiladi.

Omarchy ikkita nashrda chiqadi. China nashrida Omarchy'ning Xitoy mirrorlari hamda bloklangan ilovalarning o'rniga materik Xitoyda ishlaydigan ilovalar, ularning tezkor tugmalari bilan birga bor; global nashri esa qolgan hamma narsadir. O'rnatuvchi China nashrini materik Xitoy vaqt mintaqasiga qarab tanlaydi. Almashtirish uchun _Sozlash > Mintaqa > Nashr_ ostida _Xitoy_ yoki _Global_ ni tanlang, yoki `omarchy region set cn` yoxud `omarchy region set global` buyrug'ini ishga tushiring. U nashrning ilovalari va tezkor tugmalarini qo'shadi va tizimni uning mirrorlaridan darhol yangilaydi; npm, pip va Go kabi ishlab chiquvchi vositalari keyingi qayta ishga tushirishingizdan keyin moslashadi.

### Qotib qolsangiz, yordam

Agar qotib qolsangiz, odatda [hamjamiyatning Discord serveri](https://omarchy.org/discord) dagi _#omarchy-help_ kanalida yordam berishga tayyor kishini topishingiz mumkin.
