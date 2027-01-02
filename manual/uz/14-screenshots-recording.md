# Skrinshotlar va ekran yozuvi

Ekrandan olish mumkin bo‘lgan hamma narsa `Print Screen` tugmasiga bog‘langan. Tugmaning o‘zi rasm oladi, modifikatorlar esa yozuv, rang yoki hudud ichidagi matnni oladi. Agar klaviaturangizda `Print Screen` tugmasi umuman bo‘lmasa, `Super + Ctrl + Alt + C` xuddi shu skrinshotni oladi, `Super + Ctrl + C` esa butun to‘plamni menyu sifatida ochadi.

| Tugmalar kombinatsiyasi | Vazifasi |
| ------ | -------- |
| `Print Screen` | Skrinshot |
| `Super + Ctrl + Alt + C` | Skrinshot |
| `Alt + Print Screen` | Ekran yozuvi (yoki ishlayotganini to‘xtatish) |
| `Super + Shift + Ctrl + Alt + C` | Menyuni o‘tkazib yuborib, ovozsiz ekran yozuvi (to‘xtatish uchun yana bosing) |
| `Super + Print Screen` | Rang tanlagich |
| `Super + Ctrl + Print Screen` | Hududdan matn ajratib olish |
| `Super + Ctrl + C` | Tasvirga olish menyusi |
| `Super + Ctrl + .` | Rasm yoki videoni qayta kodlash |

## Skrinshotlar

`Print Screen` (yoki `Super + Ctrl + Alt + C`) tugmasini bosing, shunda Omarchy skrinshot vositasi Omasnap uning qoplamasi chiqishidan oldin fokusdagi monitorni tasvirga oladi, shuning uchun nishan olayotganingizda hech narsa siljib ketmaydi. Erkin shakldagi hududni tortib belgilang, oynani tasvirga olish uchun uni bosing yoki butun monitorni tasvirga olish uchun ochiq joyni bosing. Aylanadigan hududni tasvirga olish uchun chizishdan oldin `S` tugmasini bosing. Fikringiz o‘zgardimi? Omasnap ni yopish uchun xuddi shu tugmani yana bosing.

Hududni tanlaganingizdan keyin Omasnap tasvirni saqlaydi, uni almashuv buferiga nusxalaydi va saqlangan ekran yozuvidagi kabi uning eskizi bilan bildirishnoma ko‘rsatadi. Saqlangan tasvirni rasm ko‘rish dasturingizda ko‘rish uchun Open ni, unga izoh qo‘shish uchun esa Edit ni tanlang.

Izoh muharriri o‘qlar, chiziqlar, shakllar, ajratib ko‘rsatishlar, raqamlangan belgilar, matn va xavfsiz tahrirlab yashirishlarni chiza oladi. U shuningdek tasvirning bir qismini kesib olishi yoki qirqishi, uning matnini ajratib olishi va orqa fon qo‘shishi mumkin. Muharrirda tayyor PNG ni nusxalash va saqlash uchun `Return` tugmasini, saqlamasdan nusxalash uchun `Ctrl + C` tugmalarini yoki nusxalamasdan saqlash uchun `Ctrl + S` tugmalarini bosing.

Saqlangan skrinshotlar sukut bo‘yicha `~/Pictures/Screenshots` papkasiga tushadi va `screenshot-2026-08-13_14-22-05-firefox.png` kabi nomga ega bo‘ladi. Boshqa katalogdan foydalanish uchun `OMASNAP_SCREENSHOT_DIR` muhit o‘zgaruvchisini o‘rnating. Muhit o‘zgaruvchilarini qayerga qo‘yish haqida [tez-tez beriladigan savollar](51-faq.md) ga qarang. Omasnap birinchi tasvirni saqlaganida katalogni yaratadi. Avtomatik saqlashni o‘chirish uchun `~/.config/omasnap/omasnap.conf` faylida `[output] autosave = false` ni o‘rnating; shunda tasvirlar faqat nusxalanadi va 7 soniya davomida oldindan ko‘rishda ko‘rsatiladi, uni mahkamlash tugmasi yoki `Ctrl + P` yordamida ekranda qoldirishingiz mumkin.

Terminaldan `omarchy screenshot` xuddi shu qoplamani ochadi va siz uning boshlang‘ich rejimini tanlashingiz mumkin: `omarchy capture screenshot region`, `windows`, `fullscreen` yoki `scroll`. `copy` yoki `save` ikkinchi argumenti tasvirni to‘g‘ridan-to‘g‘ri o‘sha manzilga yuboradi. Chiqarishdan oldin tahrirlash uchun to‘liq ekranli muharrir uchun `omarchy screenshot --editor=overlay` dan yoki alohida oyna uchun `omarchy screenshot --editor=window` dan foydalaning.

### Tanlagichni klaviaturadan boshqarish

Tanlov ochiq turganida sichqonchadan umuman foydalanishingiz shart emas:

| Tugma | Vazifasi |
| --- | -------- |
| `S` | Aylanadigan hudud rejimini yoqish/o‘chirish |
| `Super + Arrow keys` | Window rejimida oynalar orasida harakatlanish |
| `Return` | Ajratib ko‘rsatilgan oynani tasvirga olish |
| `Ctrl + A` | Fokusdagi butun monitorni tasvirga olish |
| `R` | Ushbu sessiyada chizilgan oxirgi hududni tiklash |
| `Esc` | Omasnap ni yopish |

Bu bog‘lanishlar faqat Omasnap ochiq bo‘lganda mavjud, shuning uchun ular o‘z konfiguratsiyangizdagi hech narsa bilan to‘qnashmaydi.

## Ekran yozuvi

`Alt + Print Screen` _Trigger > Capture > Screenrecord_ ni ochadi, u ovoz yo‘lida nima bo‘lishini so‘raydi: ovoz yo‘q, ish stoli ovozi, ish stoli va mikrofon yoki ish stoli, mikrofon va veb-kamera. Oxirgisi faqat kamerangiz haqiqatan ulangan bo‘lsa chiqadi. Birini tanlang, shunda Omarchy yozuv tanlagichi hududni tortib belgilash yoki oyna yoxud monitorni bosish imkonini beradi. Menyuni o‘tkazib yuborib, darhol ovozsiz yozishni boshlash uchun `Super + Shift + Ctrl + Alt + C` tugmalarini bosing.

Natija `~/Videos` papkasidagi MP4 bo‘ladi va `screenrecording-2026-08-13_14-22-05.mp4` deb nomlanadi. Buni o‘zgartirish uchun `OMARCHY_SCREENRECORD_DIR` ni o‘rnating, lekin skrinshot katalogidan farqli ravishda bu katalog oldindan mavjud bo‘lishi kerakligini unutmang, aks holda yozuv boshlanishdan bosh tortadi.

Yozuv gpu-screen-recorder da ishlaydi, u GPU da 60fps tezlikda kodlaydi va zarur bo‘lsa CPU ga qaytadi. 4K dan kattaroq har qanday narsa 4K da yoziladi, shuning uchun fayl hamma joyda o‘ynaydi. U qo‘llab-quvvatlamaydigan GPU larda, masalan Apple Silicon dagilarda, Omarchy o‘rniga wf-recorder bilan yozadi.

Yozayotganingizda yuqori panelda kichkina ko‘rsatkich chiqadi. To‘xtatish uchun uni bosing. Shuningdek `Alt + Print Screen` tugmalarini yana bosib yoki _Trigger > Capture > Screenrecord_ ostidagi _Stop Screenrecording_ bandi bilan to‘xtatishingiz mumkin, u faqat nimadir haqiqatan yozilayotganda chiqadi.

To‘xtatish faylni sizga berishdan oldin biroz tartibga soladi: birinchi kadr kesib tashlanadi, agar ovoz bo‘lsa, uning balandligi bir tekislanadi (-14 LUFS gacha) va eng boshidagi shovqin ovozsizlantiriladi. Keyin yozuvdan olingan eskiz bilan bildirishnoma chiqadi. Faylni Omaview da o‘ynatish uchun _Open_ ni yoki uni Omacut da kesish uchun _Cut_ ni tanlang.

### Ko‘rinadigan tezkor tugmalar

Skrinkast qilyapsizmi? _Trigger > Toggle > Visible Hotkeys On_ ni yoqing (yoki `omarchy toggle visible-hotkeys` ni ishga tushiring), shunda bosgan har bir tezkor tugmangiz ekranda tugmalar qatori sifatida chiqadi. Faqat `Super`, `Ctrl` yoki `Alt` bilan birikmalar ko‘rsatiladi, siz yozgan narsa hech qachon ko‘rsatilmaydi, shuning uchun parol yozuvga tushib qolmaydi. Xuddi shu joydagi _Visible Hotkeys Off_ uni yana o‘chiradi.

### Veb-kamera qoplamasi

Veb-kamera bilan yozganingizda kamera yozayotgan narsangizning pastki o‘ng burchagida mahkamlangan, qirqilgan portret oyna sifatida chiqadi. Agar u kerakli narsangizning ustida turgan bo‘lsa, uni shu zahoti o‘lchamini o‘zgartiring:

| Tugmalar kombinatsiyasi | Vazifasi |
| ------ | -------- |
| `Super + Alt + [` | Veb-kamera qoplamasini kichraytirish |
| `Super + Alt + ]` | Veb-kamera qoplamasini kattalashtirish |

Uchta o‘lcham bor (kichik, o‘rta va katta) va tezkor tugmalar ular orasida qadamlaydi. O‘rta sukut bo‘yicha tanlangan. Ular yozuvga mutanosib, shuning uchun 1080p monitorni yoki 6K monitorni yozishingizdan qat’i nazar kamera kadrning bir xil ulushini egallaydi. Agar butun displey o‘rniga hududni yozgan bo‘lsangiz, qoplama monitor burchagiga emas, o‘sha hududning burchagiga mahkamlanadi, shuning uchun u tasvir ichida qoladi.

Uni to‘g‘ridan-to‘g‘ri `omarchy capture webcam resize small` bilan ham chaqirishingiz yoki o‘rta o‘lchamga qaytish uchun `reset` dan foydalanishingiz mumkin.

## Qo‘ng‘iroqda ekraningizni ulashish

Video qo‘ng‘iroqda ulashish tugmasini bosganingizda, bu brauzerda yoki veb-ilova sifatida Google Meet, Zoom, Teams yoki Slack da bo‘ladimi, Omarchy o‘z tanlagichini ochadi va boshqa tomon nima ko‘rishi kerakligini so‘raydi. U sizning mavzuingizga mos keladi va har bir tanlovning oldindan ko‘rinishini ko‘rsatadi.

1. Qo‘ng‘iroqdan ulashishni boshlang, boshqa har qanday tizimda qilganingizdek.
2. Nimani ulashishni tanlang: ekranlaringizdan biri (tanlagich o‘sha yorliqda ochiladi), bitta oyna yoki tortib belgilagan hududingiz.
3. Oldindan ko‘rinishni bosing. Bitta bosish kifoya.

Ulashishni qo‘ng‘iroqning o‘zidan to‘xtating.

Xuddi shu tanlagich ekraningizni tasvirga olishni so‘ragan boshqa har qanday ilova uchun ham chiqadi.

## Matn, QR kodlar va ranglar

`Super + Ctrl + Print Screen` hududni tanlaydi va undagi matnni almashuv buferiga qo‘yadi. Bu [matnni ajratib olish](15-text-extraction-dictation.md#text-extraction) da yoritilgan.

_Trigger > Capture > QR Code_ QR kodlar uchun xuddi shu usulni qiladi. Ichida kod bor hududni tanlang, shunda dekodlangan qiymat almashuv buferiga tushadi. U faqat QR kodlarni qidiradi, boshqa shtrix-kodlarni emas.

Dekodlangan qiymat almashuv buferiga tushadi va boshqa hech qayerga tushmaydi. U chop etilmaydi, bildirishnomada bo‘lmaydi va [almashuv buferi tarixi](11-unified-clipboard-history.md#clipboard-history) da saqlanib qolmaydi. QR kodlar odatda maxfiy ma’lumotlarni, masalan ikki faktorli autentifikatsiyani sozlash kodini tashiydi va siz buni jurnalda bo‘lishini xohlamaysiz. Qo‘yish baribir yaxshi ishlaydi.

`Super + Print Screen` (yoki _Trigger > Capture > Color_) kursorni tomizg‘ichga aylantiradi. Ekrandagi istalgan narsani bosing, shunda rang almashuv buferiga tushadi. Tanlamasdan chiqib ketish uchun tezkor tugmani yana bosing.

## Ulashishdan oldin qayta kodlash

4K ekran yozuvi yoki telefoningizdan olingan xom HEIC ko‘pincha shunchaki yuborish uchun juda katta bo‘ladi. `Super + Ctrl + .` (yoki _Trigger > Transcode_) buni tuzatadi. U sizga `~/Pictures` va `~/Videos` ustidan loyqa fayl tanlagichni taklif qiladi, keyin format va o‘lchamni so‘raydi.

Rasmlar yuqori, o‘rta yoki past darajada jpg yoki png ga o‘tadi, ular kenglikni 3160, 2160 va 1080 pikselda cheklaydi. Videolar 4k, 1080p yoki 720p da mp4 yoki jonlantirilgan gif ga o‘tadi. O‘zgartirilgan fayl asl fayl yoniga nomida o‘lchami bilan yoziladi (`demo-1080p.mp4`) va yo‘l fayl URI sifatida almashuv buferiga nusxalanadi, shuning uchun uni fayl tashlashni qabul qiladigan ilovaga to‘g‘ridan-to‘g‘ri qo‘yishingiz mumkin.

Agar nimani xohlayotganingizni oldindan bilsangiz, u terminaldan ham ishlaydi: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Shuningdek `omarchy transcode ascii` ham bor, u tasvirni ASCII san’atiga aylantiradi. U asosan [brending](42-branding.md) uchun.

### Masshtabni kattalashtirish va transkripsiya

Yana ikkita buyruq [mahalliy modellar](32-ai.md#local-models) dan foydalanadi, shuning uchun hech narsa mashinangizdan chiqib ketmaydi:

- `omarchy media upscale photo.png --5k` rasmni kattalashtiradi va uni asl fayl yoniga saqlaydi. Avval modelni `omarchy models use best upscale` bilan sozlang.
- `omarchy media transcribe meeting.m4a` yozuv yoki videoda aytilganlarni chop etadi, `omarchy media transcribe talk.mp4 -o talk.srt` esa subtitrlar yaratadi. Avval modelni `omarchy models use best voice` bilan sozlang.

## Uni biror joyga yuborish

Faylni olganingizdan keyin `Super + Ctrl + S` Share menyusini ochadi va uni LocalSend orqali tarmog‘ingizdagi boshqa qurilmaga yuboradi. Bu haqda [LocalSend](20-guis.md#localsend) ga qarang.
