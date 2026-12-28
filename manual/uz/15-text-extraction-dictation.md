# Matnni ajratib olish va diktovka

Yozmasdan matn olishning ikki usuli: ekrandagi istalgan narsadan uni tortib olish yoki uni gapirish.

### Matnni ajratib olish

Matnni ajratib olish uchun ekranda hudud tanlash uchun `Super + Ctrl + Print Screen` ni bosing. Ochiiq manbali OCR (matnni tanib olish) mexanizmi bo‘lgan Tesseract keyin o‘sha tanlovni tezda matnga aylantiradi va uni vaqtinchalik xotiraga joylaydi. Keyin joylashtirish uchun shunchaki `Super + V` ni bosasiz. U Omarchy menyusidagi _Trigger > Capture_ ostida ham bor, qolgan [tasvirga olish vositalari](14-screenshots-recording.md) bilan birga.

Bu rasmlarning pastki qismlaridan manzillarni yoki veb-sayt sarlavhalariga joylangan telefon raqamlarini olish uchun juda foydali.

![Tanlovdan olingan matn vaqtinchalik xotiraga nusxalangani haqidagi bildirishnoma](images/text-extraction.webp)

### Diktovka

`Right Alt` ni bosib turing va gapiring, qo‘yib yuborganingizda aytilgan matn fokusdagi kiritish maydonida paydo bo‘ladi. Yoki diktovkani boshlash uchun `Alt + Space` ni bosing va to‘xtatish uchun yana bosing.

To‘rtta diktovka bekendi (transkripsiyani bajaradigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusidagi _Setup > Defaults > Dictation_ orqali bittasini tanlang. Backendni tanlash, agar kerak bo‘lsa, uni o‘rnatadi va uni diktovka uchun standart qiladi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yangi o‘rnatishlarda standart, oflayn model yuklab olishlarsiz bulutli ishlov berishdan foydalanadi | Bulutli yoki lokal ishlov berishni tanlaydigan o‘zining sozlamalar oynasi. U `omarchy update` yordamida yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | To‘liq mashinangizda ishlaydi, hech qanday hisob yoki fon xizmati yo‘q. 430MB yuklab olish, shuningdek Intel Panther Lake da qo‘shimcha taxminan 440MB, u yerda u NPU da ishlaydi. Yana "um"larni va noto‘g‘ri boshlangan gaplarni olib tashlaydi | Sozlaydigan hech narsa yo‘q. U tinglayotganida musiqa va videolar to‘xtab turadi, yuqori panelda mikrofon belgisi ko‘rinadi va oyna pastki qismi bo‘ylab yarqirash ovozingizga ergashadi |
| [Voxtype](https://voxtype.io/) | Mashinangizda ishlaydi. 150MB joy egallaydigan asosiy inglizcha modelni yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash davomida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktovkani boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, jumladan shunday tartib siz o‘tadigan tartiblardan biri bo‘lganda, diktovka qilish uchun uni o‘zini bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr haliyam o‘z belgisini yozadi.
- Superwhisper ni tanlash uning o‘zining bosib turish tezkor tugmasini o‘chiradi va o‘zining almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, shu tariqa uni Omarchy yozib olish tugmalaridan alohida tutadi. Superwhisper o‘zining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktovkani `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda haliyam push-to-talk uchun `F9` yoki diktovkani almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. O‘sha tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi har qanday eski diktovka bog‘lamalarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qilishi mumkin:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan va tezda qaytadigan, xatolikda noldan farqli status qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli yakunlanishi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlari kichik harflar, raqamlar va defislardan foydalanadi.
- O‘sha selektorni chaqirish uchun Omarchy menyu kengaytmasi orqali Defaults menyusiga yozuv qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
