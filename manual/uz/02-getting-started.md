# Omarchy'ni o'rnatish

Apple Silicon Mac'da siz buning o'rniga macOS'dan o'rnatasiz, ISO ham, USB fleshkasi ham kerak emas. Qarang: [Apple Silicon uchun Omarchy](05-mac-support.md#omarchy-for-apple-silicon).

Boshqa qo'llab-quvvatlanadigan mashinalarda Omarchy eng tez zamonaviy mashinalarda bir daqiqadan kamroq vaqtda, hatto eski kompyuterda ham 5 daqiqadan ortiq bo'lmagan vaqtda USB fleshkadan o'rnatiladi. O'rnatish har doim to'liq shifrlangan bo'ladi va to'liq diskka o'rnatish tanlangan diskni tozalaydi, shuning uchun mavjudidan foydalanishdan oldin zaxira nusxa olishni unutmang!

1. Mashinangiz uchun [Omarchy ISO'sini yuklab oling](https://omarchy.org/) (quyidagi [qaysi ISO](#which-iso) bo'limiga qarang).
2. Uni USB fleshkaga yozing. Windows'da [Rufus](https://rufus.ie/), Mac'da [balenaEtcher](https://etcher.balena.io/) yoki Linux'da [caligula](https://github.com/ifd3f/caligula)dan foydalaning.
3. UEFI sozlamalaringizda (eski PC'lar BIOS deb ataydigan proshivka ekranida) **Secure Boot**ni o'chiring, lekin **TPM 2.0**ni yoqilgan holda qoldiring. Omarchy Secure Boot'ni qo'llab-quvvatlaydi, lekin USB fleshkasi hali u yoqilgan holda ishga tusha olmaydi, shuning uchun Omarchy o'rnatilgandan keyin uni [sozlaysiz](49-security.md#secure-boot).
4. Fleshkadan ishga tushiring.
5. Konfiguratsiya savollariga javob bering va ularni mana bunday tasdiqlang:

![Javoblaringizning o'rnatuvchi ko'rib chiqish jadvali, pastda Yes va "No, change it" bilan](images/install-config.webp)

6. O'rnatish uchun disk tanlang, orqaga suyaning va o'rnatish tomoshasini kuzating.

![Omarchy 2.51 soniyada o'rnatilganini xabar qilayotgan o'rnatuvchi, Reboot Now tugmasi bilan](images/install-done.webp)

Endi Omarchy'dan foydalanishga tayyorsiz!

O'rnatishga tayyor emasmisiz? Disklaringizga tegmasdan to'liq Omarchy ish stolini sinab ko'rish uchun o'rnatuvchining xush kelibsiz ekranida `Space` ni bosing. Mashinangizning uskunasi va drayverlari seans uchun sozlanadi, shuning uchun Wi-Fi, ovoz, mavzular va ilovalarni rostdan sinab ko'rishingiz mumkin.

### Qaysi ISO

Uchta ISO bor, shuning uchun mashinangizga mosini tanlang:

- **x86** Intel yoki AMD protsessorli PC'lar uchun.
- **ARM** NVIDIA DGX Spark, ASUS va Dell'dan RTX Spark noutbuklari va Raspberry Pi 4 uchun.
- **Snapdragon** Qualcomm Snapdragon protsessorli noutbuklar uchun.

Materik Xitoyda buning o'rniga China nashrining ISO'larini [omarchy.cn](https://omarchy.cn/)dan yuklab oling.

### To'liq disk yoki dual boot

O'rnatuvchi ikki xil o'rnatishni taklif qiladi:

- **To'liq diskka o'rnatish** butun diskni egallaydi va uni tozalaydi.
- **Bo'sh joyga o'rnatish** Omarchy'ni diskdagi ajratilmagan joyga qo'yadi. Windows yoki boshqa OS yonida dual boot qilish shunday amalga oshiriladi. Avval Windows'da BitLocker'ni o'chirishingiz kerak bo'ladi. Qarang: [dual-boot install](04-dual-boot-install.md).

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq disk shifrlashi ishga tushirishda Bluetooth klaviaturadan parol kiritishga ruxsat bermaydi, xuddi PC'da BIOS'ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingizdek. Sizga 2.4ghz dongle ishlatadigan yoki kabelli klaviatura kerak bo'ladi (bu kechikish bo'yicha ham ancha yoqimli!). Men shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)ni juda yaxshi ko'raman!

### Boshqa egasi uchun o'rnatish

Agar mashinani boshqa birov uchun (oila a'zosi, yangi xodim, xaridor) sozlayotgan bo'lsangiz, shaxsiy savollarga ular nomidan javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviaturani tanlash) `Ctrl + C` ni bosing, shunda Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi.

Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlashlar (klaviatura tartibi, foydalanuvchi nomi, parol) mashina birinchi marta ishga tushguncha qoldiriladi. Disk baribir shifrlangan bo'ladi va yangi egasi o'sha birinchi ishga tushirishda tanlagan parol shifrlash paroliga ham aylanadi.

Allaqachon ishlatib kelayotgan mashinangizni ham qayta o'rnatmasdan topshirishingiz mumkin. Qarang: [kompyuterni tiklash](49-security.md).

### Nazoratsiz o'rnatishlar

ISO konfiguratsiyasi ikkinchi diskda berilsa, klaviaturasiz va ustasiz butunlay o'zi ham o'rnatilishi mumkin. Bu — Omarchy'ga VM'lar va mashinalar parki uchun asosiy obraz sifatida qarash usuli. Qarang: [nazoratsiz o'rnatishlar](06-unattended-installs.md).

### Shifrlash

Shifrlashsiz o'rnatish imkoni yo'q. Bu yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun xavfsiz, mas'uliyatli tanlov. Uskunangizga kira oladigan kimdir ma'lumotlaringizga ham kira olishini xohlamaysiz-ku!

Disk parolini yozadigan hech kim bo'lmasdan ishga tushishi kerak bo'lgan mashina, masalan masofaviy mashina yoki agentga topshirganingiz uchun, buning o'rniga [Passwordless login](49-security.md#passwordless-login)ni yoqing.

### Til

Omarchy omarchy.org'dagi bilan bir xil to'plam — 50 ta tilda so'zlashadi va standart til ingliz tili. Almashtirish uchun Omarchy menyusini oching va _Setup > Region > Language_ bo'limiga o'ting yoki terminalda `omarchy language <code>` buyrug'ini ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy'ning o'z bildirishnomalari darhol tilni o'zgartiradi va undan keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizda almashadi.

![Omarchy menyusining English, Catalan, Greek, Polish va Sinhala tillari o'rtasida almashishi](images/language-menu.webp)

Tilni saqlab qolish, lekin sanalar, vaqtlar, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqadagidek yozish uchun (masalan, ingliz tili, lekin Yevropa sanalari va 24 soatlik soat bilan) _Setup > Region > Formats_ ostidan mintaqani tanlang, bu yerda har bir tanlov namuna ko'rsatadi, yoki `omarchy region formats <code>` buyrug'ini ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Same as language_ tilning o'z formatlariga qaytaradi. Til almashishidagi kabi, bu undan keyin ochadigan ilovalaringizga yetib boradi.

Omarchy ikkita nashrda chiqadi. China nashrida Omarchy'ning China ko'zgulari (yangilanishlar yuklab olinadigan serverlar) va bloklanganlarining o'rniga materik Xitoyda ishlaydigan ilovalar, ularning tezkor tugmalari bilan birga bor. Global nashr esa qolgan hamma narsa. O'rnatuvchi China nashrini materik Xitoy vaqt zonasiga qarab tanlaydi.

Almashtirish uchun _Setup > Region > Edition_ ostidan _China_ yoki _Global_ ni tanlang, yoki `omarchy region set cn` yoki `omarchy region set global` buyrug'ini ishga tushiring. U nashrning ilovalari va tezkor tugmalarini qo'shadi va tizimni uning ko'zgularidan darhol yangilaydi; npm, pip va Go kabi dasturchi vositalari keyingi qayta ishga tushirishingizdan keyin ergashadi.

### Qotib qolsangiz yordam

Agar qotib qolsangiz, odatda [jamiyat Discord](https://omarchy.org/discord)dagi _#omarchy-help_ kanalida yordam berishga tayyor kishini topishingiz mumkin.
