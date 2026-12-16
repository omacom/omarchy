# Skrinshotlar va ekran yozuvi

Ekraningizdan olishingiz mumkin bo'lgan hamma narsa `Print Screen` tugmasiga bog'langan. Tugmaning o'zi rasm oladi, modifikatorlar esa yozuv, rang yoki soha ichidagi matnni oladi. Agar klaviaturangizda umuman `Print Screen` tugmasi bo'lmasa, `Super + Ctrl + Alt + C` o'sha skrinshotni oladi, `Super + Ctrl + C` esa butun to'plamni menyu sifatida ochadi.

| Tezkor tugma | Vazifasi |
| ------ | -------- |
| `Print Screen` | Skrinshot |
| `Super + Ctrl + Alt + C` | Skrinshot |
| `Alt + Print Screen` | Ekran yozuvi (yoki ishlayotganini to'xtatish) |
| `Super + Shift + Ctrl + Alt + C` | Menyuni o'tkazib yuborib, ovozsiz ekran yozuvi (to'xtatish uchun yana bosing) |
| `Super + Print Screen` | Rang tanlagich |
| `Super + Ctrl + Print Screen` | Sohadan matn ajratib olish |
| `Super + Ctrl + C` | Suratga olish menyusi |
| `Super + Ctrl + .` | Rasm yoki videoni transkodlash |

## Skrinshotlar

`Print Screen` (yoki `Super + Ctrl + Alt + C`) ni bosing va Omarchy ning skrinshot vositasi Omasnap, uning ustki qatlami paydo bo'lishidan oldin fokusdagi monitorni suratga oladi, shuning uchun siz mo'ljal olayotganingizda hech narsa siljimaydi. Erkin shakldagi sohani sudrab belgilang, suratga olish uchun oynani bosing yoki butun monitorni suratga olish uchun bo'sh joyni bosing. Aylantiriladigan sohani suratga olish uchun chizishdan oldin `S` ni bosing. Fikringiz o'zgardimi? Omasnap ni yopish uchun o'sha tugmani yana bosing.

Sohani tanlaganingizdan keyin Omasnap suratni saqlaydi, uni almashuv buferiga nusxalaydi va saqlangan ekran yozuvidagi kabi uning eskizchasi bilan bildirishnoma ko'rsatadi. Saqlangan suratni tasvir ko'ruvchingizda ko'rish uchun Open ni, unga izoh qo'shish uchun Edit ni tanlang.

Izoh muharriri o'qlar, chiziqlar, shakllar, ajratib ko'rsatishlar, raqamlangan belgilar, matn va xavfsiz yashirishlar chiza oladi. Shuningdek, u tasvirning bir qismini qirqishi yoki kesib olishi, uning matnini ajratib olishi va orqa fon qo'shishi ham mumkin. Muharrirda tayyor PNG ni nusxalash va saqlash uchun `Return` ni, saqlamasdan nusxalash uchun `Ctrl + C` ni yoki nusxalamasdan saqlash uchun `Ctrl + S` ni bosing.

Saqlangan skrinshotlar sukut bo'yicha `~/Pictures/Screenshots` ga tushadi, nomi masalan `screenshot-2026-08-13_14-22-05-firefox.png` bo'ladi. Boshqa katalog ishlatish uchun `OMASNAP_SCREENSHOT_DIR` muhit o'zgaruvchisini o'rnating. Muhit o'zgaruvchilarini qayerga qo'yish kerakligini [FAQ](51-faq.md) dan ko'ring. Omasnap birinchi suratni saqlaganda katalogni yaratadi. Avtomatik saqlashni o'chirish uchun `~/.config/omasnap/omasnap.conf` da `[output] autosave = false` ni o'rnating; suratlar keyin faqat nusxalanadi va 7 soniya davomida oldindan ko'rishda ko'rsatiladi, uni uning qadash tugmasi yoki `Ctrl + P` bilan ekranda ushlab qolishingiz mumkin.

Terminaldan `omarchy screenshot` o'sha ustki qatlamni ochadi va siz uning boshlang'ich rejimini tanlashingiz mumkin: `omarchy capture screenshot region`, `windows`, `fullscreen` yoki `scroll`. `copy` yoki `save` ikkinchi argumenti suratni to'g'ridan-to'g'ri o'sha manzilga yuboradi. Chiqarishdan oldin tahrirlash uchun to'liq ekran muharriri uchun `omarchy screenshot --editor=overlay` dan yoki alohida oyna uchun `omarchy screenshot --editor=window` dan foydalaning.

### Tanlovchini klaviaturadan boshqarish

Tanlov ochiq turganda sichqonchani umuman ishlatishingiz shart emas:

| Tugma | Vazifasi |
| --- | -------- |
| `S` | Aylantiriladigan soha rejimini yoqish/o'chirish |
| `Super + Arrow keys` | Window rejimida oynalar orasida harakatlanish |
| `Return` | Ajratib ko'rsatilgan oynani suratga olish |
| `Ctrl + A` | To'liq fokusdagi monitorni suratga olish |
| `R` | Bu sessiyada chizilgan oxirgi sohani tiklash |
| `Esc` | Omasnap ni yopish |

Bu bog'lamlar faqat Omasnap ochiq bo'lgandagina mavjud, shuning uchun ular o'zingizning konfiguratsiyangizdagi hech narsa bilan to'qnash kela olmaydi.

## Ekran yozuvi

`Alt + Print Screen` _Trigger > Capture > Screenrecord_ ni ochadi, u saundtrekda nimani xohlashingizni so'raydi: ovoz yo'q, ish stoli ovozi, ish stoli plyus mikrofon yoki ish stoli plyus mikrofon plyus veb-kamera. Oxirgisi faqat sizda chindan ham kamera ulangan bo'lsa paydo bo'ladi. Birini tanlang va Omarchy ning yozuv tanlovchisi sizga sohani sudrab belgilash yoki oyna yoki monitorni bosish imkonini beradi. Menyuni o'tkazib yuborib, darhol ovozsiz yozishni boshlash uchun `Super + Shift + Ctrl + Alt + C` ni bosing.

Natija `~/Videos` dagi MP4 bo'ladi, nomi `screenrecording-2026-08-13_14-22-05.mp4`. Uni o'zgartirish uchun `OMARCHY_SCREENRECORD_DIR` ni o'rnating, lekin e'tibor bering, skrinshot katalogidan farqli ravishda bu katalog oldindan mavjud bo'lishi kerak, aks holda yozuv boshlanishdan bosh tortadi.

Yozuv gpu-screen-recorder da ishlaydi, u GPU da 60fps da kodlaydi va kerak bo'lsa CPU ga o'tadi. 4K dan kattaroq har qanday narsa 4K da yoziladi, shuning uchun fayl hamma joyda o'ynaydi. U qo'llab-quvvatlamaydigan GPU larda, masalan Apple Silicon nikida, Omarchy o'rniga wf-recorder bilan yozadi.

Yozayotganingizda yuqori panelda kichkina ko'rsatkich paydo bo'ladi. To'xtatish uchun uni bosing. Shuningdek, yana `Alt + Print Screen` bilan yoki _Trigger > Capture > Screenrecord_ ostidagi _Stop Screenrecording_ bandi bilan to'xtatishingiz mumkin, u faqat chindan ham nimadir yozilayotganda paydo bo'ladi.

To'xtatish faylni sizga topshirishdan oldin ozgina tartibga soladi: birinchi kadr qirqiladi va agar ovoz bo'lsa, uning balandligi tenglashtiriladi (-14 LUFS gacha) va eng boshidagi qarsillash o'chiriladi. Keyin yozuvdan eskizcha bilan bildirishnoma paydo bo'ladi. Faylni Omaview da o'ynatish uchun _Open_ ni yoki uni Omacut da qirqish uchun _Cut_ ni tanlang.

### Veb-kamera ustki qatlami

Veb-kamera bilan yozganingizda kamera siz yozayotgan narsaning pastki o'ng burchagida qadalgan, qirqilgan portret oyna sifatida paydo bo'ladi. Agar u sizga kerakli narsaning ustida turgan bo'lsa, uni shu zahoti o'lchamini o'zgartiring:

| Tezkor tugma | Vazifasi |
| ------ | -------- |
| `Super + Alt + [` | Veb-kamera ustki qatlamini kichraytirish |
| `Super + Alt + ]` | Veb-kamera ustki qatlamini kattalashtirish |

Uchta o'lcham bor (kichik, o'rta va katta) va tezkor tugmalar ular orasida qadam tashlaydi. O'rta sukut bo'yicha. Ular yozuvga mutanosib, shuning uchun siz 1080p monitorni yoki 6K monitorni yozayotganingizdan qat'i nazar, kamera kadrning bir xil ulushini egallaydi. Va agar siz butun displey o'rniga sohani yozgan bo'lsangiz, ustki qatlam monitornikiga emas, o'sha sohaning burchagiga bog'lanadi, shuning uchun u surat ichida qoladi.

Uni `omarchy capture webcam resize small` bilan to'g'ridan-to'g'ri ham chaqirishingiz yoki o'rtaga qaytish uchun `reset` dan foydalanishingiz mumkin.

## Qo'ng'iroqda ekraningizni ulashish

Video qo'ng'iroqda ulashish tugmasini bosganingizda, bu brauzerda yoki veb-ilova sifatida Google Meet, Zoom, Teams yoki Slack da bo'ladimi, Omarchy o'z tanlovchisini ochadi va narigi tomon nima ko'rishi kerakligini so'raydi. U sizning mavzungizga ergashadi va har bir tanlovning oldindan ko'rinishini ko'rsatadi.

1. Qo'ng'iroqdan ulashishni boshlang, boshqa har qanday tizimda qilganingizdek.
2. Nimani ulashishni tanlang: ekranlaringizdan biri (tanlovchi o'sha varaqda ochiladi), bitta oyna yoki sudrab belgilagan sohangiz.
3. Oldindan ko'rinishni bosing. Bitta bosish kifoya.

Ulashishni qo'ng'iroqning o'zidan to'xtating.

O'sha tanlovchi ekraningizni suratga olishni so'raydigan boshqa har qanday ilova uchun ham paydo bo'ladi.

## Matn, QR kodlar va ranglar

`Super + Ctrl + Print Screen` sohani tanlaydi va undagi matnni almashuv buferiga qo'yadi. Bu [matn ajratib olish](15-text-extraction-dictation.md#text-extraction) da yoritilgan.

_Trigger > Capture > QR Code_ QR kodlar uchun o'sha hiylani qiladi. Ichida kod bor sohani tanlang va shifri ochilgan qiymat almashuv buferiga tushadi. U faqat QR kodlarni qidiradi, boshqa shtrix-kodlarni emas.

Shifri ochilgan qiymat almashuv buferiga tushadi va boshqa hech qayerga emas. U chop etilmaydi, u bildirishnomada yo'q va u [almashuv buferi tarixi](11-unified-clipboard-history.md#clipboard-history) da qolib ketmaydi. QR kodlar muntazam ravishda sirlarni tashiydi, masalan ikki faktorli autentifikatsiyani sozlash kodini, va siz buni jurnalda bo'lishini xohlamaysiz. Qo'yish baribir yaxshi ishlaydi.

`Super + Print Screen` (yoki _Trigger > Capture > Color_) kursorni tomizg'ichga aylantiradi. Ekrandagi istalgan narsani bosing va rang almashuv buferiga tushadi. Tanlamasdan orqaga qaytish uchun tezkor tugmani yana bosing.

## Ulashishdan oldin transkodlash

4K ekran yozuvi yoki telefoningizdan olingan xom HEIC ko'pincha shunchaki yuborish uchun juda katta. `Super + Ctrl + .` (yoki _Trigger > Transcode_) buni tuzatadi. U sizga `~/Pictures` va `~/Videos` ustidan loyqa fayl tanlovchisini taklif qiladi, keyin format va o'lcham so'raydi.

Rasmlar yuqori, o'rta yoki pastda jpg yoki png ga o'tadi, ular kenglikni 3160, 2160 va 1080 pikselda cheklaydi. Videolar 4k, 1080p yoki 720p da mp4 yoki animatsiyalangan gif ga o'tadi. O'zgartirilgan fayl asl fayl yoniga nomida o'lcham bilan yoziladi (`demo-1080p.mp4`) va yo'l fayl URI sifatida almashuv buferiga nusxalanadi, shuning uchun uni fayl tashlashlarni qabul qiladigan ilovaga to'g'ridan-to'g'ri qo'yishingiz mumkin.

U terminaldan ham ishlaydi, agar nima xohlashingizni oldindan bilsangiz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Shuningdek, tasvirni ASCII san'atiga aylantiradigan `omarchy transcode ascii` ham bor. U asosan [brending](42-branding.md) uchun.

## Uni biror joyga yuborish

Faylni olganingizdan keyin `Super + Ctrl + S` Share menyusini ochadi va uni LocalSend orqali tarmog'ingizdagi boshqa qurilmaga yuboradi. Bu haqda [LocalSend](20-guis.md#localsend) ga qarang.
