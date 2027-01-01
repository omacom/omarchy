# Omarchy ni oʻrnatish

Apple Silicon Mac da siz buning oʻrniga macOS dan oʻrnatasiz, ISO ham, USB fleshka ham kerak emas. Qarang: [Apple Silicon uchun Omarchy](05-mac-support.md#omarchy-for-apple-silicon).

Qoʻllab-quvvatlanadigan boshqa mashinalarda Omarchy USB fleshkadan oʻrnatiladi — eng tez zamonaviy mashinalarda atigi bir necha soniyada, hatto eski kompyuterda ham 30 soniyadan koʻp vaqt olmaydi. Oʻrnatish har doim toʻliq shifrlangan boʻladi va toʻliq diskka oʻrnatish tanlangan diskni butunlay tozalab tashlaydi, shuning uchun mavjud diskdan foydalansangiz, avval albatta zaxira nusxasini oling!

1. Mashinangiz uchun [Omarchy ISO sini yuklab oling](https://omarchy.org/) (pastdagi [qaysi ISO](#which-iso) boʻlimiga qarang).
2. Uni USB fleshkaga yozing. Windows da [Rufus](https://rufus.ie/), Mac da [balenaEtcher](https://etcher.balena.io/), Linux da [caligula](https://github.com/ifd3f/caligula) dan foydalaning.
3. UEFI sozlamalarida (eski PC lar BIOS deb ataydigan proshivka ekrani) **Secure Boot** ni oʻchiring, lekin **TPM 2.0** ni yoqilgan holda qoldiring. Omarchy Secure Boot ni qoʻllab-quvvatlaydi, lekin USB fleshkaning oʻzi u yoqilgan holatda hali ishga tusha olmaydi, shuning uchun Omarchy oʻrnatilgandan keyin uni [sozlaysiz](49-security.md#secure-boot).
4. Fleshkadan yuklaning.
5. Konfiguratsiya savollariga javob bering va ularni mana bunday tasdiqlang:

   ![Javoblaringizning oʻrnatuvchi tomonidan koʻrib chiqish jadvali, pastida Ha va "Yoʻq, oʻzgartir" variantlari bilan](images/install-config.webp)

6. Oʻrnatish uchun diskni tanlang, soʻng orqaga suyanib, oʻrnatish shousini tomosha qiling.

   ![Omarchy 2.51 soniyada oʻrnatilganini xabar qilayotgan oʻrnatuvchi, Hozir qayta yuklash tugmasi bilan](images/install-done.webp)

Endi Omarchy dan boshlashga tayyorsiz!

Oʻrnatishga hali tayyor emasmisiz? Disklaringizga tegmasdan toʻliq Omarchy ish stolini sinab koʻrish uchun oʻrnatuvchining xush kelibsiz ekranida `Space` tugmasini bosing. Mashinangizning apparat taʼminoti va drayverlari sessiya uchun sozlanadi, shuning uchun Wi-Fi, ovoz, mavzular va ilovalarni haqiqatan sinab koʻrishingiz mumkin.

### Qaysi ISO

Uchta ISO bor, shuning uchun mashinangizga mosini tanlang:

- **x86** — Intel yoki AMD protsessorli PC lar uchun.
- **ARM** — NVIDIA DGX Spark, ASUS va Dell ning RTX Spark noutbuklari hamda Raspberry Pi 4 uchun.
- **Snapdragon** — Qualcomm Snapdragon protsessorli noutbuklar uchun.

Xitoyning materik qismida boʻlsangiz, buning oʻrniga Xitoy nashri ISO larini [omarchy.cn](https://omarchy.cn/) saytidan yuklab oling.

### Toʻliq disk yoki dual boot

Oʻrnatuvchi ikki xil oʻrnatishni taklif qiladi:

- **Toʻliq diskka oʻrnatish** butun diskni egallaydi va uni tozalab tashlaydi.
- **Boʻsh joyga oʻrnatish** Omarchy ni diskdagi ajratilmagan boʻsh joyga joylashtiradi. Windows yoki boshqa OS yonida dual boot qilish shunday amalga oshiriladi. Avval Windows da BitLocker ni oʻchirishingiz kerak boʻladi. Qarang: [dual-boot oʻrnatish](04-dual-boot-install.md).

### Simli yoki 2.4ghz klaviaturadan foydalaning!

Toʻliq disk shifrlashi ishga tushishda parolni Bluetooth klaviaturadan kiritishingizga yoʻl qoʻymaydi, xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingiz kabi. Sizga yo 2.4ghz dongle dan foydalanadigan, yo kabel bilan ulanadigan klaviatura kerak boʻladi (kabel kechikish jihatidan ham ancha yoqimli!). Menga shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) juda yoqadi!

### Boshqa egasi uchun oʻrnatish

Agar mashinani boshqa birov (oila aʼzosi, yangi xodim, xaridor) uchun sozlayotgan boʻlsangiz, shaxsiy savollarga uning oʻrniga javob bermasligingiz kerak. Oʻrnatuvchining eng birinchi ekranida (klaviaturani tanlash) `Ctrl + C` tugmalarini bosing, shunda Omarchy buning oʻrniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi.

Tizim darhol oʻrnatiladi, lekin barcha shaxsiy sozlashlar (klaviatura tartibi, foydalanuvchi nomi, parol) mashina birinchi marta yuklangunicha qoldiriladi. Disk baribir shifrlangan boʻladi va yangi egasi oʻsha birinchi yuklanishda tanlagan parol shifrlash paroliga ham aylanadi.

Allaqachon foydalanib kelayotgan mashinani ham qayta oʻrnatmasdan topshirish mumkin. Qarang: [kompyuterni tiklash](49-security.md).

### Nazoratsiz oʻrnatishlar

ISO ga uning konfiguratsiyasi ikkinchi diskda berilsa, u klaviaturasiz ham, oʻrnatish ustasisiz ham butunlay oʻzi oʻrnatilishi mumkin. Omarchy ga VM lar va mashinalar parki uchun asosiy obraz sifatida qarashning yoʻli shu. Qarang: [nazoratsiz oʻrnatishlar](06-unattended-installs.md).

### Shifrlash

Shifrlashsiz oʻrnatish varianti yoʻq. Yoʻqolishi yoki oʻgʻirlanishi mumkin boʻlgan har qanday kompyuter uchun bu xavfsiz va masʼuliyatli tanlovdir. Apparat taʼminotingizga kira oladigan kimdir maʼlumotlaringizga ham kira olishini xohlamaysiz-ku!

Disk parolini kiritadigan hech kim yoʻq joyda yuklanishi kerak boʻlgan mashina uchun, masalan masofadagi mashina yoki agentga topshirgan mashinangiz uchun, buning oʻrniga [Parolsiz kirish](49-security.md#passwordless-login) ni yoqing.

### Qiyin vaziyatda qolsangiz yordam

Agar qiyin vaziyatda qolsangiz, [hamjamiyat Discord](https://omarchy.org/discord) idagi _#omarchy-help_ kanalida odatda yordam berishga tayyor kimnidir topishingiz mumkin.
