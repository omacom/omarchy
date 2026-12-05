# Skrinshotlar va yozib olish

Ekrandan olib bo'ladigan hamma narsa Print Screen tugmasiga bog'langan. Tugmaning o'zi rasm oladi, modifikatorlar esa yozuv, rang yoki hudud ichidagi matnni oladi. Klaviaturangizda Print Screen tugmasi umuman bo'lmasa, `Super + Ctrl + Alt + C` xuddi shu skrinshotni oladi, `Super + Ctrl + C` esa butun to'plamni menyu sifatida ochadi.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Skrinshot |
| `Super + Ctrl + Alt + C` | Skrinshot |
| `Alt + Print Screen` | Ekranni yozib olish (yoki ishlayotganini to'xtatish) |
| `Super + Shift + Ctrl + Alt + C` | Menyuni o'tkazib yuborib, audiosiz ekranni yozib olish (to'xtatish uchun yana bosing) |
| `Super + Print Screen` | Rang tanlagich |
| `Super + Ctrl + Print Screen` | Hududdan matn ajratib olish |
| `Super + Ctrl + C` | Tasvirga olish menyusi |
| `Super + Ctrl + .` | Rasm yoki videoni transkodlash |

## Skrinshotlar

`Print Screen` (yoki `Super + Ctrl + Alt + C`) ni bosing va Omasnap uning qoplamasi paydo bo'lishidan oldin fokusdagi monitorni tasvirga oladi, shuning uchun nishan olayotganingizda hech narsa ostingizda siljimaydi. Erkin shakldagi hududni tortib tanlang, oynani tasvirga olish uchun uni bosing yoki butun monitorni tasvirga olish uchun ochiq joyni bosing. Aylanadigan hududni tasvirga olish uchun chizishdan oldin `S` ni bosing. Fikringiz o'zgardimi? Omasnap ni yopish uchun xuddi shu tugmani yana bosing.

Hududni tanlaganingizdan keyin Omasnap tasvirni saqlaydi, uni almashish buferiga nusxalaydi va saqlangan ekran yozuvidagi kabi uning eskizi bilan bildirishnoma ko'rsatadi. Saqlangan tasvirni rasm ko'rish dasturingizda ko'rish uchun Open ni, unga izoh qo'shish uchun Edit ni tanlang.

Izoh muharriri o'qlar, chiziqlar, shakllar, ajratib ko'rsatishlar, raqamlangan belgilar, matn va xavfsiz tahrirlarni chizishi; tasvirning bir qismini qirqishi yoki kesib olishi; uning matnini OCR qilishi; va fon qo'shishi mumkin. Muharrirda tayyor PNG ni nusxalash va saqlash uchun `Enter` ni, saqlamasdan nusxalash uchun `Ctrl + C` ni yoki nusxalamasdan saqlash uchun `Ctrl + S` ni bosing.

Saqlangan skrinshotlar sukut bo'yicha `~/Pictures/Screenshots` ga tushadi va `screenshot-2026-08-13_14-22-05-firefox.png` kabi nomga ega bo'ladi. Boshqa katalogdan foydalanish uchun `OMASNAP_SCREENSHOT_DIR` ni o'rnating — sessiya muhit o'zgaruvchilarini qayerga qo'yish haqida [FAQ sahifasiga](46-faq.md) qarang. Omasnap birinchi tasvirni saqlaganda katalogni yaratadi. Avtomatik saqlashni o'chirish uchun `~/.config/omasnap/omasnap.conf` da `[output] autosave = false` ni o'rnating; shunda tasvirlar faqat nusxalanadi va 7 soniya davomida oldindan ko'rishda ko'rsatiladi, uni pin tugmasi yoki `Ctrl + P` bilan ekranda ushlab qolishingiz mumkin.

Terminaldan `omarchy screenshot` xuddi shu qoplamani ochadi va siz uning boshlang'ich rejimini tanlashingiz mumkin: `omarchy capture screenshot region`, `windows`, `fullscreen` yoki `scroll`. `copy` yoki `save` dan iborat ikkinchi argument tasvirni to'g'ridan-to'g'ri o'sha manzilga yuboradi. Chiqarishdan oldin tahrirlash uchun to'liq ekranli muharrir uchun `omarchy screenshot --editor=overlay` dan yoki alohida oyna uchun `omarchy screenshot --editor=window` dan foydalaning.

### Tanlagichni klaviaturadan boshqarish

Tanlov ochiq turganda sichqonchadan umuman foydalanishingiz shart emas:

| Key | Function |
| --- | -------- |
| `S` | Aylanadigan hudud rejimini yoqish/o'chirish |
| `Super + Arrow keys` | Oyna rejimida oynalar orasida harakatlanish |
| `Return` | Belgilangan oynani tasvirga olish |
| `Ctrl + A` | Fokusdagi butun monitorni tasvirga olish |
| `R` | Ushbu sessiyada chizilgan oxirgi hududni tiklash |
| `Esc` | Omasnap ni yopish |

Bu bog'lanishlar faqat Omasnap ochiq bo'lgandagina mavjud, shuning uchun ular o'zingizning konfiguratsiyangizdagi hech narsa bilan to'qnashib qola olmaydi.

## Ekranni yozib olish

`Alt + Print Screen` _Trigger > Capture > Screenrecord_ ni ochadi, u ovoz yo'lida nimani xohlashingizni so'raydi: audio yo'q, ish stoli audiosi, ish stoli plyus mikrofon yoki ish stoli plyus mikrofon plyus veb-kamera. Oxirgisi faqat kamerangiz haqiqatan ham ulangan bo'lsa paydo bo'ladi. Bittasini tanlang va Omarchy ning yozib olish tanlagichi hududni tortib tanlash yoki oyna yoxud monitorni bosish imkonini beradi. Menyuni o'tkazib yuborib, darhol audiosiz yozib olishni boshlash uchun `Super + Shift + Ctrl + Alt + C` ni bosing.

Yozib olish gpu-screen-recorder da ishlaydi, u GPU da 60fps da kodlaydi va zarurat bo'lsa CPU ga qaytadi. 4K dan kattaroq har qanday narsa 4K da yoziladi, shuning uchun fayl hamma joyda o'ynaydi. U qo'llab-quvvatlamaydigan GPU larda, masalan Apple Silicon dagilarda, Omarchy o'rniga wf-recorder bilan yozib oladi. Natija `~/Videos` dagi MP4 bo'ladi va `screenrecording-2026-08-13_14-22-05.mp4` deb nomlanadi. Buni o'zgartirish uchun `OMARCHY_SCREENRECORD_DIR` ni o'rnating — lekin shuni yodda tutingki, skrinshot katalogidan farqli o'laroq, bu katalog oldindan mavjud bo'lishi kerak, aks holda yozuv boshlanishdan bosh tortadi.

Yozib olayotganingizda panelda kichkina indikator paydo bo'ladi. To'xtatish uchun uni bosing. Shuningdek, yana `Alt + Print Screen` bilan yoki _Trigger > Capture > Screenrecord_ ostidagi _Stop Screenrecording_ bandi bilan ham to'xtatishingiz mumkin, u faqat biror narsa haqiqatan ham yozib olinayotgandagina paydo bo'ladi.

To'xtatish faylni sizga topshirishdan oldin biroz tartibga soladi: birinchi kadr qirqiladi va agar audio bo'lsa, u -14 LUFS ga normallashtiriladi, eng boshidagi PipeWire tasvirga olish shovqini o'chiriladi. Keyin yozuvdan olingan eskiz bilan bildirishnoma paydo bo'ladi. Faylni Omaview da o'ynash uchun _Open_ ni yoki uni Omacut da qirqish uchun _Cut_ ni tanlang.

### Veb-kamera qoplamasi

Veb-kamera bilan yozib olganingizda kamera yozib olayotgan narsangizning pastki o'ng burchagida mahkamlangan, qirqilgan portret oyna sifatida paydo bo'ladi. Agar u sizga kerakli narsaning ustida turgan bo'lsa, uni shu zahoti o'lchamini o'zgartiring:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Veb-kamera qoplamasini kichraytirish |
| `Super + Alt + ]` | Veb-kamera qoplamasini kattalashtirish |

Uchta o'lcham bor — kichik, o'rta va katta — va tezkor tugmalar ular orasida qadam tashlaydi. O'rta sukut bo'yicha hisoblanadi. Ular yozuvga mutanosib, shuning uchun 1080p monitorni yoki 6K monitorni yozib olishingizdan qat'i nazar, kamera kadrning bir xil ulushini egallaydi. Va agar siz butun displey o'rniga hududni yozib olgan bo'lsangiz, qoplama monitor burchagiga emas, o'sha hududning burchagiga bog'lanadi, shuning uchun u tasvir ichida qoladi.

Uni to'g'ridan-to'g'ri `omarchy-capture-webcam-resize small` bilan ham chaqirishingiz mumkin yoki o'rtaga qaytish uchun `reset` dan foydalanishingiz mumkin.

## Matn, QR kodlar va ranglar

`Super + Ctrl + Print Screen` hududni tanlaydi va uni almashish buferiga OCR qiladi. Bu [Matn ajratib olish va diktovka](11-text-extraction-dictation.md) da to'g'ri yoritilgan.

_Trigger > Capture > QR Code_ QR kodlar uchun xuddi shu nayrangni qiladi. Ichida kod bor hududni tanlang va dekodlangan qiymat almashish buferiga tushadi. U faqat QR kodlarni qidiradi — aks holda zich ekran mazmuni shtrix-kod deb xato aniqlanib ketaveradi. Bilish arziydi: dekodlangan qiymat almashish buferiga tushadi va boshqa hech qayerga tushmaydi. U chop etilmaydi, u bildirishnomada yo'q va u maxfiy deb belgilangan, shuning uchun u [almashish buferi tarixida](08-unified-clipboard-history.md) qolib ketmaydi. QR kodlar muntazam ravishda sirlarni tashiydi — masalan, 2FA o'rnatish kodi ortidagi `otpauth://` URI — va siz buni logda xohlamaysiz. Qo'yish baribir yaxshi ishlaydi.

`Super + Print Screen` (yoki _Trigger > Capture > Color_) kursorni tomizg'ichga aylantiradi. Ekrandagi istalgan narsani bosing va rang almashish buferiga tushadi. Tanlamasdan chiqib ketish uchun tezkor tugmani yana bosing.

## Ulashishdan oldin transkodlash

4K ekran yozuvi yoki telefoningizdan olingan xom HEIC ko'pincha shunchaki yuborish uchun juda katta bo'ladi. `Super + Ctrl + .` (yoki _Trigger > Transcode_) buni tuzatadi. U sizga `~/Pictures` va `~/Videos` ustidan noaniq fayl tanlagichni taklif qiladi, keyin format va o'lchamni so'raydi.

Rasmlar kenglikni 3160, 2160 va 1080 pikselda cheklaydigan yuqori, o'rta yoki past darajada jpg yoki png ga o'tadi. Videolar 4k, 1080p yoki 720p da mp4 yoki animatsiyalangan gif ga o'tadi. O'zgartirilgan fayl nomida o'lcham bilan asl nusxaning yoniga yoziladi — `demo-1080p.mp4` — va yo'l fayl URI si sifatida almashish buferiga nusxalanadi, shuning uchun uni fayl tashlashni qabul qiladigan dasturga to'g'ridan-to'g'ri qo'yishingiz mumkin.

Agar nimani xohlashingizni oldindan bilsangiz, u terminaldan ham ishlaydi: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Yana `omarchy transcode ascii` ham bor, u tasvirni ASCII san'atiga aylantiradi — u asosan [brending](41-branding.md) uchun.

## Uni biror joyga yuborish

Faylni olganingizdan keyin `Super + Ctrl + S` Share menyusini ochadi va uni LocalSend orqali tarmog'ingizdagi boshqa qurilmaga yuboradi. Bu haqida [GUIlar](22-guis.md) ga qarang.
