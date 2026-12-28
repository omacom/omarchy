# Matnni ajratib olish va diktovka

Matnni yozmasdan olishning ikki usuli: uni ekrandagi istalgan narsadan ajratib oling yoki gapirib bering.

### Matnni ajratib olish

Matn ajratib olish uchun ekranda hudud tanlash maqsadida `Super + Ctrl + Print Screen` tugmalarini bosing. Tesseract, ochiq kodli OCR (matnni tanish) mexanizmi, keyin o‘sha tanlovni tezda matnga aylantiradi va buferga joylaydi. Keyin joylashtirish uchun shunchaki `Super + V` tugmalarini bosing. U shuningdek Omarchy menyusidagi _Trigger > Capture_ bo‘limida, qolgan [suratga olish vositalari](14-screenshots-recording.md) bilan birga joylashgan.

Bu rasm pastki qismlaridagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda qo‘l keladi.

![Tanlovdagi matn buferga nusxalangani tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktovka

`Right Alt` tugmasini bosib turing va gapiring, qo‘yib yuborganingizda aytilgan matn fokusdagi kiritish maydonida paydo bo‘ladi. Yoki diktovkani boshlash uchun `Alt + Space` tugmalarini bosing va to‘xtatish uchun yana bosing.

To‘rtta diktovka backendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning barchasi bilan ishlaydi. Omarchy menyusidagi _Setup > Defaults > Dictation_ orqali bittasini tanlang. Backendni tanlash, kerak bo‘lsa, uni o‘rnatadi va diktovka uchun standart qilib belgilaydi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yangi o‘rnatishlarda standart, oflayn model yuklab olishlarsiz bulutli qayta ishlashdan foydalanadi | O‘zining sozlamalar oynasi, u yerda bulutli yoki lokal qayta ishlashni tanlaysiz. U `omarchy update` orqali yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | To‘liq mashinangizda ishlaydi, hisob ham, fon xizmati ham kerak emas. 430MB yuklab olish, Intel Panther Lake da esa qo‘shimcha taxminan 440MB, u yerda u NPU da ishlaydi. Shuningdek “um”lar va noto‘g‘ri boshlangan gaplarni olib tashlaydi | Sozlaydigan hech narsa yo‘q. U tinglayotganda yuqori panelda mikrofon belgisi ko‘rinadi va ovozga ergashgan yog‘du oyna pastki qismi bo‘ylab harakatlanadi |
| [Voxtype](https://voxtype.io/) | Mashinangizda ishlaydi. 150MB joy egallaydigan bazaviy ingliz modelini yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash vaqtida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktovkani boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, jumladan siz o‘tadigan tartib shunday bo‘lganda ham, diktovka qilish uchun uni o‘zini bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr hanuz o‘z belgisini yozadi.
- Superwhisper ni tanlash uning o‘zining bosib turish tezkor tugmasini o‘chiradi va o‘zining almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, shu tariqa u Omarchy yozib olish tugmalaridan alohida qoladi. Superwhisper o‘zining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper konfiguratsiyasi kerak emas.
- Agar siz diktovkani `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hanuz push-to-talk uchun `F9` yoki diktovkani almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. O‘sha tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi eski diktovka bog‘lamlarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Boshqa backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qilishi mumkin:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan, tezgina qaytadigan va xatolikda noldan farqli status qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli tugashi shart.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislar ishlatiladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali Defaults menyusiga yozuv qo‘shing.
- Ixtiyoriy desktop integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
