# Ishni boshlash

Omarchy ISO yordamida o'rnatiladi. Siz butun diskni egallaydigan to'liq diskka o'rnatish yoki Omarchy ni diskdagi ajratilmagan joyga qo'yadigan bo'sh joyga o'rnatish o'rtasida tanlov qilishingiz mumkin — Windows yoki boshqa OS yonida ikkita tizimni yonma-yon yuklash shunday amalga oshiriladi (qarang: [ikkita tizimni yonma-yon o'rnatish](50-dual-boot-install.md) — e'tibor bering, avval Windows da BitLocker ni o'chirishingiz kerak bo'ladi). Har qanday holatda ham o'rnatish sukut bo'yicha to'liq shifrlash bilan bo'ladi, to'liq disk varianti esa tanlangan diskni butunlay o'chirib yuboradi, shuning uchun mavjud diskdan foydalansangiz, avval zaxira nusxasini olib qo'yishni unutmang!

Apple Silicon Mac da siz buning o'rniga macOS dan o'rnatasiz, ISO ham, USB stick ham kerak emas. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO sini yuklab oling](https://omarchy.org/), uni USB stick ga yozing (Windows da [Rufus](https://rufus.ie/) dan, Mac da [balenaEtcher](https://etcher.balena.io/) dan yoki Linux da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va shu stick dan yuklang.

_BIOS da Secure Boot va/yoki TPM ni o'chirishingiz shart. Omarchy ni o'rnata olish uchun ularni o'chirishingiz kerak. Ular Windows va Microsoft bilan bog'liq Linux distributivlari uchun mo'ljallangan Microsoft xavfsizlik sxemalaridir._

Keyin konfiguratsiya savollariga javob bering va ularni mana bunday tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o'rnatish uchun diskni tanlang, orqaga suyanib o'tiring va o'rnatish shousini tomosha qiling. Eng tezkor zamonaviy mashinalarda buni bir daqiqadan kam vaqtda bajarish mumkin, lekin eskiroq kompyuterda ham 5 daqiqadan ko'p vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi siz Omarchy ga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq disk shifrlashi ishga tushishda Bluetooth klaviaturadan parol kiritishingizga ruxsat bermaydi. Xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingizdek. Sizga 2.4ghz dongle yoki kabel ishlatadigan klaviatura kerak bo'ladi (kabel kechikish jihatidan ham ancha yoqimli!). Men shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) ni juda yaxshi ko'raman!

### Boshqa egasi uchun o'rnatish

Agar siz mashinani boshqa birov — oila a'zosi, yangi xodim, xaridor — uchun sozlayotgan bo'lsangiz, shaxsiy savollarga uning nomidan javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviatura tanlovi) `Ctrl + C` ni bosing, shunda Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlashlar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklanguniga qadar qoldiriladi. Disk sukut bo'yicha baribir shifrlanadi, yangi egasi o'sha birinchi yuklanishda tanlagan parol esa shifrlash paroliga ham aylanadi. (Siz allaqachon foydalanib kelayotgan mashinani qayta o'rnatmasdan ham topshirish mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Nazoratsiz o'rnatishlar

ISO, konfiguratsiyasi ikkinchi diskda berilsa, butunlay o'zi ham o'rnatilishi mumkin — klaviatura ham kerak emas, usta ham kerak emas. Omarchy ga VMs va mashinalar parki uchun bazaviy obraz sifatida qarashning yo'li shu. Qarang: [nazoratsiz o'rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy hamisha shifrlash bilan o'rnatiladi. Yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun bu xavfsiz, mas'uliyatli tanlovdir. Qurilmangizga kira oladigan kimdir ma'lumotlaringizga ham kira olishini xohlamaysiz!

Disk parolini teradigan hech kim yo'q joyda yuklanishi kerak bo'lgan mashina uchun, masalan masofaviy mashina yoki agent ga topshirgan mashinangiz uchun, buning o'rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 tilda gapiradi — omarchy.org dagi xuddi shu to'plam — va sukut bo'yicha ingliz tili turadi. Almashtirish uchun Omarchy menyusini oching va _Setup > Region > Language_ ga o'ting, yoki terminalda `omarchy language <code>` ni ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy ning o'z bildirishnomalari darhol tilni o'zgartiradi, undan keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

Tilni saqlab qolish, lekin sanalar, vaqtlar, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqa uslubida yozish uchun (aytaylik, Yevropa sanalari va 24 soatlik soatga ega ingliz tili), _Setup > Region > Formats_ ostida mintaqani tanlang, u yerda har bir tanlov namuna ko'rsatadi, yoki `omarchy region formats <code>` ni ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Same as language_ tilning o'z formatlariga qaytaradi. Tilni almashtirish kabi, u ham undan keyin ochadigan ilovalaringizga yetib boradi.

Omarchy ikkita nashrda chiqadi. China nashrida Omarchy ning China mirror lari va materik China da bloklangan ilovalar o'rnida ishlaydigan ilovalar, ularning tezkor tugmalari bilan birga bor; global nashr esa qolgan hamma narsadir. O'rnatuvchi China nashrini materik China vaqt zonasiga qarab tanlaydi. Almashtirish uchun _Setup > Region > Edition_ ostida _China_ yoki _Global_ ni tanlang, yoki `omarchy region set cn` yoki `omarchy region set global` ni ishga tushiring. U nashrning ilovalari va tezkor tugmalarini qo'shadi va tizimni uning mirror laridan darhol yangilaydi; npm, pip va Go kabi dasturchi vositalari keyingi qayta ishga tushirishingizdan keyin ergashadi. Apple Silicon da Asahi paketlari baribir GitHub dan keladi, shuning uchun u yerda yangilash uchun GitHub ga yetib borish mumkin bo'lishi kerak.

### Qotib qolsangiz yordam

Agar qotib qolsangiz, odatda [hamjamiyat Discord](https://omarchy.org/discord) dagi _#omarchy-help_ kanalida yordam berishga tayyor kimnidir topishingiz mumkin.
