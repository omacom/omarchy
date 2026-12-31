# Skrinshotlar va ekran yozuvi

Ekrandan tortib olish mumkin bo‘lgan hamma narsa `Print Screen` tugmasiga bog‘langan. Bu tugmaning o‘zi rasm oladi, modifikatorlar bilan esa yozuv, rang yoki soha ichidagi matn olinadi. Agar klaviaturangizda `Print Screen` tugmasi umuman bo‘lmasa, `Super + Ctrl + Alt + C` xuddi shu skrinshotni oladi, `Super + Ctrl + C` esa butun to‘plamni menyu sifatida ochadi.

| Tugmalar birikmasi | Vazifasi |
| ------ | -------- |
| `Print Screen` | Skrinshot |
| `Super + Ctrl + Alt + C` | Skrinshot |
| `Alt + Print Screen` | Ekran yozuvi (yoki ishlayotganini to‘xtatish) |
| `Super + Shift + Ctrl + Alt + C` | Menyuni o‘tkazib yuborib, audiosiz ekran yozuvi (to‘xtatish uchun yana bosing) |
| `Super + Print Screen` | Rang tanlagich |
| `Super + Ctrl + Print Screen` | Sohadan matnni ajratib olish |
| `Super + Ctrl + C` | Tasvirga olish menyusi |
| `Super + Ctrl + .` | Rasm yoki videoni transkodlash |

## Skrinshotlar

`Print Screen` (yoki `Super + Ctrl + Alt + C`) tugmasini bossangiz, Omarchy skrinshot vositasi Omasnap o‘z qatlami paydo bo‘lishidan oldin fokusdagi monitorni suratga oladi, shu sababli mo‘ljallayotganingizda hech narsa ostingizda siljib ketmaydi. Erkin shakldagi sohani tortib belgilang, oynani suratga olish uchun uni bosing yoki butun monitorni suratga olish uchun ochiq joyni bosing. Aylanadigan sohani suratga olish uchun chizishdan oldin `S` ni bosing. Fikringiz o‘zgardimi? Omasnap ni yopish uchun xuddi shu tugmani yana bosing.

Sohani tanlaganingizdan keyin Omasnap suratni saqlaydi, uni almashinuv buferiga nusxalaydi va saqlangan ekran yozuvida bo‘lganidek, uning eskizi bilan bildirishnoma ko‘rsatadi. Saqlangan suratni rasm ko‘ruvchingizda ko‘rish uchun Open ni, unga izoh qo‘shish uchun Edit ni tanlang.

Izoh muharriri o‘qlar, chiziqlar, shakllar, ajratib ko‘rsatishlar, raqamlangan belgilar, matn va xavfsiz tahrirlab yashirishlarni chiza oladi. U shuningdek rasmning bir qismini kesib olishi yoki qirqishi, undagi matnni ajratib olishi va fon qo‘shishi mumkin. Muharrirda tayyor PNG ni nusxalash va saqlash uchun `Return` ni, saqlamasdan nusxalash uchun `Ctrl + C` ni yoki nusxalamasdan saqlash uchun `Ctrl + S` ni bosing.

Saqlangan skrinshotlar odatiy holatda `~/Pictures/Screenshots` ga tushadi va `screenshot-2026-08-13_14-22-05-firefox.png` kabi nomga ega bo‘ladi. Boshqa katalogdan foydalanish uchun `OMASNAP_SCREENSHOT_DIR` muhit o‘zgaruvchisini o‘rnating. Muhit o‘zgaruvchilarini qayerga yozish kerakligi uchun [ko‘p beriladigan savollar](51-faq.md) ga qarang. Omasnap birinchi suratni saqlaganida katalogni yaratadi. Avtomatik saqlashni o‘chirish uchun `~/.config/omasnap/omasnap.conf` da `[output] autosave = false` ni o‘rnating; suratlar u holda faqat nusxalanadi va 7 soniya davomida oldindan ko‘rinishda ko‘rsatiladi, uni qadash tugmasi yoki `Ctrl + P` bilan ekranda ushlab qolishingiz mumkin.

Terminaldan `omarchy screenshot` xuddi shu qatlamni ochadi va siz uning boshlang‘ich rejimini tanlashingiz mumkin: `omarchy capture screenshot region`, `windows`, `fullscreen` yoki `scroll`. `copy` yoki `save` ikkinchi argumenti suratni to‘g‘ridan-to‘g‘ri o‘sha manzilga yuboradi. Chiqarishdan oldin tahrirlash uchun to‘liq ekranli muharrir uchun `omarchy screenshot --editor=overlay` dan yoki alohida oyna uchun `omarchy screenshot --editor=window` dan foydalaning.

### Klaviaturadan tanlagichni boshqarish

Tanlov ochiq turganida sichqonchani umuman ishlatishingiz shart emas:

| Tugma | Vazifasi |
| --- | -------- |
| `S` | Aylanadigan soha rejimini yoqish/o‘chirish |
| `Super + Arrow keys` | Oyna rejimida oynalar o‘rtasida harakatlanish |
| `Return` | Belgilangan oynani suratga olish |
| `Ctrl + A` | Fokusdagi butun monitorni suratga olish |
| `R` | Ushbu sessiyada chizilgan oxirgi sohani tiklash |
| `Esc` | Omasnap ni yopish |

Ushbu bog‘lanishlar faqat Omasnap ochiq bo‘lgandagina mavjud, shuning uchun ular o‘zingizning konfiguratsiyangizdagi hech narsa bilan to‘qnash kelmaydi.

## Ekran yozuvi

`Alt + Print Screen` _Trigger > Capture > Screenrecord_ ni ochadi, u saundtrekda nima bo‘lishini so‘raydi: audiosiz, ish stoli audiosi, ish stoli plyus mikrofon yoki ish stoli plyus mikrofon plyus veb-kamera. Oxirgisi faqat kamerangiz haqiqatan ham ulangan bo‘lsagina chiqadi. Birini tanlang va Omarchy yozuv tanlagichi sohani tortib belgilash yoki oyna yoxud monitorni bosish imkonini beradi. Menyuni o‘tkazib yuborib, darhol audiosiz yozishni boshlash uchun `Super + Shift + Ctrl + Alt + C` ni bosing.

Natija `~/Videos` dagi `screenrecording-2026-08-13_14-22-05.mp4` nomli MP4 bo‘ladi. Uni o‘zgartirish uchun `OMARCHY_SCREENRECORD_DIR` ni o‘rnating, lekin shuni yodda tutingki, skrinshot katalogidan farqli o‘laroq, bu katalog oldindan mavjud bo‘lishi kerak, aks holda yozuv boshlanishdan bosh tortadi.

Yozuv gpu-screen-recorder da ishlaydi, u GPU da 60fps da kodlaydi va zarur bo‘lsa CPU ga qaytadi. 4K dan katta har qanday narsa 4K da yoziladi, shu sababli fayl hamma joyda o‘ynaydi. U qo‘llab-quvvatlamaydigan GPU larda, masalan Apple Silicon dagilarda, Omarchy uning o‘rniga wf-recorder bilan yozadi.

Yozayotganingizda yuqori panelda kichkina indikator paydo bo‘ladi. To‘xtatish uchun uni bosing. Shuningdek `Alt + Print Screen` ni yana bosib yoki _Trigger > Capture > Screenrecord_ ostidagi _Stop Screenrecording_ bandi bilan to‘xtatishingiz mumkin, u faqat nimadir haqiqatan ham yozilayotganda paydo bo‘ladi.

To‘xtatish faylni sizga topshirishdan oldin ozgina tartibga soladi: birinchi kadr kesib tashlanadi va audio bo‘lsa, uning balandligi tenglashtiriladi (-14 LUFS gacha) va eng boshidagi paqillash ovozi o‘chiriladi. Keyin yozuvdan eskiz bilan bildirishnoma paydo bo‘ladi. Faylni Omaview da o‘ynash uchun _Open_ ni yoki uni Omacut da kesish uchun _Cut_ ni tanlang.

### Ko‘rinadigan tezkor tugmalar

Skrinkast qilyapsizmi? _Trigger > Toggle > Visible Hotkeys On_ ni yoqing (yoki `omarchy toggle visible-hotkeys` ni ishga tushiring) va bosgan har bir tezkor tugmangiz ekranda tugmalar qatori sifatida chiqadi. Faqat `Super`, `Ctrl` yoki `Alt` bilan birikmalar ko‘rsatiladi, yozayotganingiz hech qachon ko‘rsatilmaydi, shu sababli parol yozuvga tushib qolmaydi. Xuddi shu joydagi _Visible Hotkeys Off_ uni yana o‘chiradi.

### Veb-kamera qatlami

Veb-kamera bilan yozganingizda, kamera yozayotgan narsangizning pastki o‘ng burchagida qadalgan, kesilgan portret oyna sifatida paydo bo‘ladi. Agar u sizga kerakli narsaning ustida turgan bo‘lsa, uni shu zahoti o‘lchamini o‘zgartiring:

| Tugmalar birikmasi | Vazifasi |
| ------ | -------- |
| `Super + Alt + [` | Veb-kamera qatlamini kichraytirish |
| `Super + Alt + ]` | Veb-kamera qatlamini kattalashtirish |

Uchta o‘lcham bor (kichik, o‘rta va katta) va tezkor tugmalar ular o‘rtasida qadamlaydi. O‘rta — odatiy o‘lcham. Ular yozuvga mutanosib, shu sababli 1080p monitorni yoki 6K monitorni yozishingizdan qat’i nazar, kamera kadrning bir xil ulushini egallaydi. Va agar siz butun displey o‘rniga sohani yozgan bo‘lsangiz, qatlam monitor burchagiga emas, o‘sha soha burchagiga bog‘lanadi, shu sababli u surat ichida qoladi.

Uni to‘g‘ridan-to‘g‘ri `omarchy capture webcam resize small` bilan ham chaqirishingiz mumkin yoki o‘rta o‘lchamga qaytish uchun `reset` dan foydalaning.

## Qo‘ng‘iroqda ekraningizni ulashish

Video qo‘ng‘iroqda ulashish tugmasini bosganingizda, bu brauzerda yoki veb-ilova sifatida Google Meet, Zoom, Teams yoki Slack da bo‘ladimi, Omarchy o‘z tanlagichini ochadi va boshqa tomon nima ko‘rishi kerakligini so‘raydi. U sizning mavzungizga mos keladi va har bir tanlovning oldindan ko‘rinishini ko‘rsatadi.

1. Qo‘ng‘iroqdan ulashishni boshlang, boshqa har qanday tizimda bo‘lgani kabi.
2. Nima ulashishni tanlang: ekranlaringizdan biri (tanlagich o‘sha yorliqda ochiladi), bitta oyna yoki tortib belgilagan sohangiz.
3. Oldindan ko‘rinishni bosing. Bitta bosish kifoya.

Ulashishni to‘xtatishni qo‘ng‘iroqning o‘zidan bajaring.

Xuddi shu tanlagich ekraningizni suratga olishni so‘ragan boshqa har qanday ilova uchun ham chiqadi.

## Matn, QR kodlar va ranglar

`Super + Ctrl + Print Screen` sohani tanlaydi va undagi matnni almashinuv buferiga qo‘yadi. Bu [matnni ajratib olish](15-text-extraction-dictation.md#text-extraction) da yoritilgan.

_Trigger > Capture > QR Code_ QR kodlar uchun xuddi shu hiylani qiladi. Kod bor sohani tanlang va dekodlangan qiymat almashinuv buferiga o‘tadi. U faqat QR kodlarni qidiradi, boshqa shtrix-kodlarni emas.

Dekodlangan qiymat faqat almashinuv buferiga boradi va boshqa hech qayerga bormaydi. U chop etilmaydi, bildirishnomada bo‘lmaydi va [almashinuv buferi tarixi](11-unified-clipboard-history.md#clipboard-history) da saqlanib qolmaydi. QR kodlar muntazam ravishda sirlarni, masalan ikki faktorli autentifikatsiyani sozlash kodini tashiydi va siz buni jurnalda bo‘lishini xohlamaysiz. Joylashtirish baribir bemalol ishlaydi.

`Super + Print Screen` (yoki _Trigger > Capture > Color_) kursorni tomizg‘ichga aylantiradi. Ekrandagi har qanday narsani bosing va rang almashinuv buferiga tushadi. Tanlamasdan chiqib ketish uchun tezkor tugmani yana bosing.

## Ulashishdan oldin transkodlash

4K ekran yozuvi yoki telefoningizdagi xom HEIC ko‘pincha shunchaki yuborish uchun juda katta bo‘ladi. `Super + Ctrl + .` (yoki _Trigger > Transcode_) buni tuzatadi. U sizga `~/Pictures` va `~/Videos` bo‘yicha loyqa fayl tanlagichni taklif qiladi, keyin format va o‘lchamni so‘raydi.

Rasmlar yuqori, o‘rta yoki past darajada jpg yoki png ga o‘tadi, ular kenglikni 3160, 2160 va 1080 pikselda cheklaydi. Videolar 4k, 1080p yoki 720p da mp4 yoki animatsiyali gif ga o‘tadi. O‘zgartirilgan fayl asl fayl yoniga uning nomida o‘lcham ko‘rsatilgan holda yoziladi (`demo-1080p.mp4`) va yo‘l fayl URI si sifatida almashinuv buferiga nusxalanadi, shu sababli uni fayl tashlashni qabul qiladigan ilovaga to‘g‘ridan-to‘g‘ri joylashtirishingiz mumkin.

U terminaldan ham ishlaydi, agar nima xohlayotganingizni oldindan bilsangiz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Shuningdek `omarchy transcode ascii` ham bor, u rasmni ASCII san’atiga aylantiradi. U asosan [brending](42-branding.md) uchun.

## Uni qayoqqadir yuborish

Faylni olganingizdan keyin `Super + Ctrl + S` Share menyusini ochadi va uni LocalSend orqali tarmog‘ingizdagi boshqa qurilmaga yuboradi. Buning uchun [LocalSend](20-guis.md#localsend) ga qarang.
