# Boshlash

Omarchy ISO yordamida o'rnatiladi. Siz butun diskni egallaydigan to'liq diskka o'rnatish bilan diskdagi ajratilmagan bo'sh joyga Omarchy ni o'rnatadigan bo'sh joyga o'rnatish o'rtasida tanlov qilishingiz mumkin — Windows yoki boshqa OS bilan birga dual boot qilish shunday amalga oshiriladi (qarang: [dual-boot o'rnatilishi](50-dual-boot-install.md) — e'tibor bering, avval Windows da BitLocker ni o'chirishingiz kerak bo'ladi). Har qanday holatda ham o'rnatish sukut bo'yicha to'liq shifrlash bilan amalga oshiriladi va to'liq disk varianti tanlangan diskni butunlay tozalaydi, shuning uchun mavjud diskdan foydalanishdan oldin albatta zaxira nusxasini oling!

Apple Silicon Mac da siz buning o'rniga macOS dan o'rnatasiz, ISO ham, USB fleshka ham kerak emas. Qarang: [Apple Silicon uchun Omarchy](44-mac-support.md#omarchy-for-apple-silicon).

Avval [Omarchy ISO ni yuklab oling](https://omarchy.org/), uni USB fleshkaga yozing (Windows da [Rufus](https://rufus.ie/) dan, Mac da [balenaEtcher](https://etcher.balena.io/) dan yoki Linux da [caligula](https://github.com/ifd3f/caligula) dan foydalaning) va fleshkadan yuklaning.

_BIOS da Secure Boot va/yoki TPM ni o'chirishingiz shart. Omarchy ni o'rnata olishingiz uchun bularni o'chirishingiz kerak. Ular Windows va Microsoft ga aloqador Linux distributivlari uchun mo'ljallangan Microsoft xavfsizlik sxemalaridir._

Keyin konfiguratsiya savollariga javob bering va ularni quyidagicha tasdiqlang:

 ![install-config](images/install-config.webp)

Keyin o'rnatish uchun diskni tanlang va o'rnatish shousini tomosha qilib o'tiring. Bu eng tezkor zamonaviy mashinalarda bir daqiqadan kam vaqtda bajarilishi mumkin, lekin eskiroq kompyuterda ham 5 daqiqadan ko'p vaqt olmasligi kerak.

 ![install-done](images/install-done.webp)

Endi siz Omarchy ga tayyorsiz!

### Simli yoki 2.4ghz klaviaturadan foydalaning!

To'liq disk shifrlashi ishga tushishda Bluetooth klaviaturadan parolni kiritishga ruxsat bermaydi. Xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingiz kabi. Sizga 2.4ghz dongle ishlatadigan yoki kabelli klaviatura kerak bo'ladi (bu kechikish jihatidan ham ancha yoqimli!). Men shaxsan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) ni juda yaxshi ko'raman!

### Boshqa egasi uchun o'rnatish

Agar siz mashinani boshqa birov — oila a'zosi, yangi xodim, xaridor — uchun sozlayotgan bo'lsangiz, shaxsiy savollarga ularning nomidan javob bermasligingiz kerak. O'rnatuvchining eng birinchi ekranida (klaviaturani tanlash) `Ctrl + C` ni bosing va Omarchy buning o'rniga mashinani boshqa egasi uchun tayyorlashni taklif qiladi. Tizim darhol o'rnatiladi, lekin barcha shaxsiy sozlamalar — klaviatura tartibi, foydalanuvchi nomi, parol — mashina birinchi marta yuklanguniga qadar qoldiriladi. Disk hamon sukut bo'yicha shifrlangan bo'ladi va yangi egasi o'sha birinchi yuklanishda tanlagan parol shifrlash paroliga ham aylanadi. (Siz allaqachon foydalanib kelayotgan mashinani ham qayta o'rnatmasdan topshirish mumkin — qarang: [kompyuterni tiklash](48-security.md).)

### Ishtiroksiz o'rnatishlar

ISO o'z konfiguratsiyasi ikkinchi diskda berilsa, butunlay o'zi ham o'rnatilishi mumkin — klaviaturasiz ham, ustasiz ham. Omarchy ga VM lar va mashinalar parki uchun tayanch obraz sifatida qarashning yo'li shudir. Qarang: [ishtiroksiz o'rnatishlar](51-unattended-installs.md).

### Shifrlash

Omarchy har doim shifrlash bilan o'rnatiladi. Bu yo'qolishi yoki o'g'irlanishi mumkin bo'lgan har qanday kompyuter uchun xavfsiz, mas'uliyatli tanlovdir. Uskunangizga kira oladigan kimdir ma'lumotlaringizga ham kira olishini xohlamaysiz-ku!

Disk parolini kiritadigan hech kim bo'lmagan holda yuklanishi kerak bo'lgan mashina, masalan, masofadagi mashina yoki agent ga topshirgan mashinangiz uchun buning o'rniga [Parolsiz kirish](48-security.md#passwordless-login) ni yoqing.

### Til

Omarchy 50 ta tilda gapiradi — omarchy.org dagi xuddi shu to'plam — va English sukut bo'yicha tildir. Almashtirish uchun Omarchy menyusini oching va _Setup > Region > Language_ ga o'ting yoki terminalda `omarchy language <code>` ni ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy ning o'z bildirishnomalari tilni darhol o'zgartiradi va undan keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizda almashadi.

Tilni saqlab qolish, lekin sanalar, vaqtlar, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqa uslubida yozish uchun (aytaylik, European sanalari va 24 soatlik soat bilan English), _Setup > Region > Formats_ ostidan mintaqani tanlang, bu yerda har bir tanlov namunani ko'rsatadi, yoki `omarchy region formats <code>` ni ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Til bilan bir xil_ tilning o'z formatlariga qaytaradi. Tilni almashtirish kabi, bu ham undan keyin ochadigan ilovalaringizga yetib boradi.

### Qotib qolsangiz yordam

Agar qotib qolsangiz, odatda [jamoa Discord](https://omarchy.org/discord) dagi _#omarchy-help_ kanalida yordam berishga tayyor kimnidir topishingiz mumkin.
