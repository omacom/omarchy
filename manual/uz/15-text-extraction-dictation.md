# Matn ajratib olish va diktovka

Matnni klaviaturada yozmasdan olishning ikki yo‘li bor: uni ekrandagi istalgan narsadan chiqarib olish yoki gapirib berish.

### Matn ajratib olish

Matn ajratib olish uchun ekranda hududni tanlash uchun `Super + Ctrl + Print Screen` tugmalarini bosing. Ochiq manbali OCR (matnni tanib olish) mexanizmi bo‘lgan Tesseract tanlangan hududni tezda matnga aylantiradi va uni almashuv buferiga joylashtiradi. Keyin shunchaki `Super + V` tugmalarini bosib, uni qo‘yasiz. U Omarchy menyusidagi _Trigger > Capture_ bo‘limida ham bor va qolgan [tasvirga olish vositalari](14-screenshots-recording.md) bilan birga joylashgan.

Bu rasmlarning pastki qismidagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda qulay.

![Tanlangan hududdagi matn almashuv buferiga nusxalanganini tasdiqlaydigan bildirishnoma](images/text-extraction.webp)

### Diktovka

`Right Alt` tugmasini bosib turing va gapiring, aytilgan matn fokusda turgan kiritish maydonida paydo bo‘ladi. Yoki diktovkani boshlash uchun `Alt + Space` tugmalarini bosing, to‘xtatish uchun yana bosing.

To‘rtta diktovka bekendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusidagi _Setup > Dictation > Engine_ orqali bittasini tanlang. Bekendni tanlash, agar kerak bo‘lsa, uni o‘rnatadi va diktovka uchun uni standart bek end qiladi.

| Bekend | U qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillarda yangi o‘rnatishlarda standart bo‘lib, oflayn modellarni yuklab olmasdan bulutli ishlov berishdan foydalanadi | Uning o‘z sozlamalar oynasi bor, u yerda bulutli yoki mahalliy ishlov berishni tanlaysiz. `omarchy update` uni yangilab turadi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vetnam tillarida yangi o‘rnatishlarda standart bo‘lib, ulardan qaysi birida gapirayotganingizni o‘zi eshitib biladi. To‘liq sizning mashinangizda ishlaydi, hech qanday hisob yoki fon xizmati kerak emas. 430MB yuklab olish, Intel Panther Lake’da esa yana taxminan 440MB, u yerda u NPU’da ishlaydi. Shuningdek, "um"larni va yolg‘on boshlanishlarni olib tashlaydi | Hech narsani sozlash shart emas. U siz to‘xtaganingizda hammasini birdaniga yozadi yoki _Setup > Dictation > Live_ bilan siz gapirayotganingizda yozadi. Siz diktovka qilayotgan oynadagi nomlar to‘g‘ri chiqadi, chunki u siz gapirayotganingizda oynani o‘qiydi, hech narsani saqlamaydi va hech yerga yubormaydi. U xato qiladigan boshqa nomlar va atamalarni _Setup > Dictation > Words_ bo‘limida har qatorga bittadan yozing. U tinglayotganida musiqa va videolar to‘xtab turadi, yuqori panelda mikrofon belgisi ko‘rinadi va oyna pastki qismi bo‘ylab yarqirash ovozingizga ergashadi |
| [Voxtype](https://voxtype.io/) | Sizning mashinangizda ishlaydi. 150MB joy egallaydigan asosiy inglizcha modelni yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` faylida |
| [Hex](https://anoma.ly/hex/) | Sizning mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` buyrug‘ini ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` buyrug‘ini ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa o‘zgartiruvchi tugma bilan birga ishlatilganda ham diktovkani boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` tugmasidan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, shu jumladan shunday tartib siz o‘tadigan tartiblardan biri bo‘lganda ham, diktovka qilish uchun uni bir lahza o‘zini bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper’ni tanlash uning o‘zining bosib turish tezkor tugmasini o‘chiradi va uning o‘z almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, shunda u Omarchy’ning yozish tugmalaridan alohida qoladi. Superwhisper’ga o‘zining kamida bitta yozish tezkor tugmasi kerak va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` ichida hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktovkani `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib-gaplashish uchun `F9` yoki diktovkani almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` tugmalaridan foydalanadi. Ushbu tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ bo‘limidagi eski diktovka bog‘lanishlarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` buyruqlaridan foydalaning. Tanlangan bekend yozib olish va transkripsiyani bajaradi.

### Yana bir bekend qo‘shish

Qo‘shimcha bekendlar Omarchy’ni o‘zgartirmasdan integratsiya qilinishi mumkin:

- `PATH` ichida `start`, `stop` va `toggle` argumentlarini qabul qiladigan, tezda qaytadigan va muvaffaqiyatsizlikda noldan farqli holat qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli tugashi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` faylini taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi bekendni to‘xtatadi va tanlovni saqlaydi.
- Bekend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- Ushbu tanlagichni chaqirish uchun Omarchy menyu kengaytmasi orqali `setup.dictation.engine` ostiga menyu bandini qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` ichida joylashishi mumkin.
