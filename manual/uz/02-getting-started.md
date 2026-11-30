# Boshlash

Omarchy ISO yordamida o'rnatiladi. Siz butun diskni egallaydigan to'liq diskka o'rnatishni yoki Omarchy'ni diskdagi ajratilmagan joyga qo'yadigan bo'sh joyga o'rnatishni tanlashingiz mumkin — Windows yoki boshqa OS yonida dual boot qilish shunday amalga oshiriladi (qarang: [dual-boot o'rnatish](50-dual-boot-install.md) — e'tibor bering, avval Windows'da BitLocker'ni o'chirishingiz kerak bo'ladi). Har qanday holatda ham, o'rnatish sukut bo'yicha to'liq shifrlash bilan amalga oshiriladi va to'liq disk varianti tanlangan diskni tozalab tashlaydi, shuning uchun mavjud diskdan foydalanayotgan bo'lsangiz, avval zaxira nusxasini olganingizga ishonch hosil qiling!

Apple Silicon Mac'da esa siz ISO yoki USB fleshkasiz, macOS'ning o'zidan o'rnatasiz. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO'sini yuklab oling](https://omarchy.org/), uni USB fleshkaga yozing (Windows'da [Rufus](https://rufus.ie/), Mac'da [balenaEtcher](https://etcher.balena.io/) yoki Linux'da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va fleshkadan yuklaning.

_BIOS'da Secure Boot va/yoki TPM'ni o'chirishingiz shart. Omarchy'ni o'rnata olishingiz uchun bularni o'chirishingiz kerak. Bular Windows va Microsoft'ga aloqador Linux distributivlari uchun mo'ljallangan Microsoft xavfsizlik sxemalaridir._

Keyin konfiguratsiya savollariga javob bering va ularni mana bunday tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o'rnatish uchun diskni tanlang, orqaga suyanib o'tiring va o'rnatish tomoshasini kuzating. Eng tez zamonaviy mashinalarda buni bir daqiqadan kam vaqtda bajarish mumkin, lekin eskiroq kompyuterda ham bu 5 daqiqadan ortiq vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi Omarchy'dan foydalanishga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq disk shifrlashi ishga tushganda parolni Bluetooth klaviaturadan kiritishingizga ruxsat bermaydi. Xuddi PC'da BIOS'ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingiz kabi. Sizga yo 2.4ghz dongle ishlatadigan, yo kabel bilan ulanadigan klaviatura kerak bo'ladi (kechikish jihatidan ham bu ancha yoqimliroq!). Menga shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) juda yoqadi!

### Boshqa egasi uchun o'rnatish

Agar mashinani boshqa birov — oila a'zosi, yangi xodim, xaridor — uchun sozlayotgan bo'lsangiz, shaxsiy savollarga uning nomidan javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviaturani tanlash) `Ctrl + C` ni bosing va Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlashlar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklangunicha qoldiriladi. Disk hali ham sukut bo'yicha shifrlanadi va yangi egasi o'sha birinchi yuklanishda tanlagan parol shifrlash paroliga ham aylanadi. (Siz allaqachon foydalanib kelayotgan mashinani ham qayta o'rnatmasdan topshirish mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Nazoratsiz o'rnatishlar

ISO, unga ikkinchi diskda o'z konfiguratsiyasi berilganda, butunlay o'zicha ham o'rnatilishi mumkin — na klaviatura kerak, na sehrgar. Omarchy'ga VM'lar va mashinalar parki uchun asosiy obraz sifatida munosabatda bo'lish usuli shu. Qarang: [nazoratsiz o'rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy har doim shifrlash bilan o'rnatiladi. Yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun bu xavfsiz, mas'uliyatli tanlovdir. Qurilmangizga kira oladigan kimdir ma'lumotlaringizga ham kira olishini xohlamaysiz-ku!

Disk parolini teradigan hech kim bo'lmagan holda yuklanishi kerak bo'lgan mashina uchun, masalan masofadagi mashina yoki siz agentga topshirgan mashina uchun, buning o'rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 tilda gapiradi — omarchy.org'dagi huddi shu to'plam — va English sukut bo'yicha tanlangan. Almashtirish uchun Omarchy menyusini oching va _Setup > Region > Language_ bo'limiga o'ting yoki terminalda `omarchy language <code>` ni ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy'ning o'z bildirishnomalari tilni darhol o'zgartiradi va undan keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

Tilni saqlab qolish, lekin sana, vaqt, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqa yozganidek yozish uchun (aytaylik, Yevropa sanalari va 24 soatlik soat bilan English), _Setup > Region > Formats_ ostidan mintaqani tanlang, bu yerda har bir tanlov namuna ko'rsatadi, yoki `omarchy region formats <code>` ni ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Same as language_ tilning o'z formatlariga qaytaradi. Tilni almashtirish kabi, bu ham undan keyin ochadigan ilovalaringizga yetib boradi.

Omarchy ikki nashrda keladi. China nashrida Omarchy'ning China mirror'lari va bloklangan ilovalar o'rniga materik China'da ishlaydigan ilovalar, ularning hotkey'lari bilan birga bor; global nashr esa qolgan hamma narsadir. O'rnatuvchi China nashrini materik China vaqt mintaqasidan tanlaydi. Almashtirish uchun _Setup > Region > Edition_ ostidan _China_ yoki _Global_ ni tanlang yoki `omarchy region set cn` yoki `omarchy region set global` ni ishga tushiring. U nashrning ilovalari va hotkey'larini qo'shadi va tizimni uning mirror'laridan darhol yangilaydi; npm, pip va Go kabi developer vositalari keyingi qayta ishga tushirishingizdan keyin ergashadi. ARM mashinalarida tizim paketlari global mirror'lardan kelishda davom etadi, chunki China'nikilar hozircha faqat x86 paketlarini olib yuradi.

### Qotib qolsangiz yordam

Agar qotib qolsangiz, odatda [hamjamiyat Discord](https://omarchy.org/discord) dagi _#omarchy-help_ kanalida yordam berishga tayyor kimnidir topishingiz mumkin.
