# Ishni boshlash

Omarchy ISO yordamida o'rnatiladi. Siz butun diskni egallaydigan to'liq diskka o'rnatish bilan diskdagi ajratilmagan joyga Omarchy ni o'rnatadigan bo'sh joyga o'rnatish o'rtasidan birini tanlashingiz mumkin — Windows yoki boshqa OS yonida qo'sh yuklash shunday amalga oshiriladi (qarang: [qo'sh yuklash o'rnatishi](50-dual-boot-install.md) — e'tibor bering, avval Windows da BitLocker ni o'chirib qo'yishingiz kerak bo'ladi). Har qanday holatda ham o'rnatish sukut bo'yicha to'liq shifrlash bilan amalga oshiriladi va to'liq disk varianti tanlangan diskdagi hamma narsani o'chirib tashlaydi, shuning uchun mavjud diskdan foydalanishdan oldin albatta zaxira nusxasini oling!

Apple Silicon Mac da siz buning o'rniga macOS dan o'rnatasiz, hech qanday ISO yoki USB fleshkasiz. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO ni yuklab oling](https://omarchy.org/), uni USB fleshkaga yozing (Windows da [Rufus](https://rufus.ie/) dan, Mac da [balenaEtcher](https://etcher.balena.io/) dan yoki Linux da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va fleshka orqali yuklang.

USB fleshkadan yuklashdan oldin UEFI sozlamalarida **Secure Boot** ni o'chiring, lekin **TPM 2.0** ni yoqilgan holda qoldiring. Omarchy o'rnatilgandan keyin [Secure Boot ni sozlashingiz](48-security.md#secure-boot) mumkin.

Keyin konfiguratsiya savollariga javob bering va ularni quyidagicha tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o'rnatish uchun diskni tanlang, bemalol o'tiring va o'rnatish shousini tomosha qiling. Bu eng tezkor zamonaviy mashinalarda bir daqiqadan kam vaqt ichida tugashi mumkin, lekin hatto eski kompyuterda ham 5 daqiqadan ko'p vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi Omarchy dan foydalanishga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq disk shifrlashi ishga tushishda Bluetooth klaviaturadan parolni kiritishingizga ruxsat bermaydi. Xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingizdek. Sizga 2.4ghz dongle yoki kabeldan foydalanadigan klaviatura kerak bo'ladi (baribir kechikish jihatidan kabel ancha yoqimli!). Men shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) ni juda yaxshi ko'raman!

### Boshqa egasi uchun o'rnatish

Agar mashinani boshqa birov — oila a'zosi, yangi xodim, xaridor — uchun sozlayotgan bo'lsangiz, shaxsiy savollarga ularning nomidan javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviatura tanlash) `Ctrl + C` ni bosing, shunda Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlashlar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklangunga qadar qoldiriladi. Disk baribir shifrlangan bo'ladi va yangi egasi o'sha birinchi yuklashda tanlaydigan parol shifrlash paroliga ham aylanadi. (Allaqachon foydalanib kelayotgan mashinangizni qayta o'rnatmasdan ham topshirishingiz mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Nazoratsiz o'rnatishlar

ISO konfiguratsiyasi ikkinchi diskda berilsa, butunlay o'zi ham o'rnatilishi mumkin — klaviaturasiz, o'rnatish ustasisiz. Omarchy ga VM lar va mashinalar parki uchun asosiy obraz sifatida qarashning yo'li shu. Qarang: [nazoratsiz o'rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy har doim shifrlash bilan o'rnatiladi. Bu yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun xavfsiz, mas'uliyatli tanlov. Uskunangizga kira oladigan kimdir ma'lumotlaringizga ham kira olishini xohlamaysiz-ku!

Disk parolini kiritadigan hech kim bo'lmagan holda yuklanishi kerak bo'lgan mashina uchun, masalan masofaviy mashina yoki agentga topshirgan mashinangiz uchun, buning o'rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 tilda gapiradi — omarchy.org dagi xuddi shu to'plam — va ingliz tili sukut bo'yicha tildir. Almashtirish uchun Omarchy menyusini oching va _Sozlash > Mintaqa > Til_ bo'limiga o'ting, yoki terminalda `omarchy language <code>` buyrug'ini ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy ning o'z bildirishnomalari tilni darhol o'zgartiradi va keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

Tilni saqlab qolib, sanalar, vaqtlar, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqa uslubida yozish uchun (aytaylik, Yevropa sanalari va 24 soatlik soat bilan ingliz tili), _Sozlash > Mintaqa > Formatlar_ ostidan mintaqani tanlang, bu yerda har bir tanlov namunani ko'rsatadi, yoki `omarchy region formats <code>` buyrug'ini ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Til bilan bir xil_ tilning o'z formatlariga qaytaradi. Tilni almashtirish kabi, bu ham keyin ochadigan ilovalaringizga yetib boradi.

Omarchy ikki nashrda chiqadi. China nashrida Omarchy ning China mirrorlari hamda bloklangan ilovalar o'rniga materik Xitoyda ishlaydigan ilovalar ularning tezkor tugmalari bilan birga mavjud; global nashr esa qolganlarning barchasidir. O'rnatuvchi China nashrini materik Xitoy vaqt mintaqasiga qarab tanlaydi. Almashtirish uchun _Sozlash > Mintaqa > Nashr_ ostidan _China_ yoki _Global_ ni tanlang, yoki `omarchy region set cn` yoki `omarchy region set global` buyrug'ini ishga tushiring. U nashrning ilovalari va tezkor tugmalarini qo'shadi va tizimni uning mirrorlaridan darhol yangilaydi; npm, pip va Go kabi ishlab chiquvchi vositalari keyingi qayta ishga tushirishingizdan keyin ergashadi.

### Qotib qolsangiz yordam

Agar qotib qolsangiz, odatda [hamjamiyat Discord](https://omarchy.org/discord) dagi _#omarchy-help_ kanalida yordam berishga tayyor kishini topishingiz mumkin.
