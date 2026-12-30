# Matn chiqarib olish va diktant

Yozmasdan matn olishning ikki usuli: uni ekrandagi istalgan narsadan chiqarib olish yoki gapirish.

### Matn chiqarib olish

Matn chiqarib olish uchun ekranda hudud tanlash maqsadida `Super + Ctrl + Print Screen` tugmalarini bosing. Tesseract, ochiq manbali OCR (matnni tanib olish) mexanizmi, keyin tanlangan qismni tezda matnga aylantiradi va buferga joylashtiradi. Keyin joylashtirish uchun shunchaki `Super + V` tugmalarini bosing. Bu shuningdek Omarchy menyusidagi _Trigger > Capture_ ostida, qolgan [suratga olish vositalari](14-screenshots-recording.md) bilan birga joylashgan.

Bu rasmlarning pastki qismidagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda foydali.

![Tanlangan qismdagi matn buferga nusxalangani tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktant

`Right Alt` tugmasini bosib turing va gapiring, shunda aytilgan matn fokusdagi kiritish maydonida paydo bo‘ladi. Yoki diktantni boshlash uchun `Alt + Space` tugmalarini bosing, to‘xtatish uchun yana bosing.

Diktantning to‘rtta backendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning barchasi bilan ishlaydi. Omarchy menyusidagi _Setup > Dictation > Engine_ orqali bittasini tanlang. Backend tanlansa, kerak bo‘lsa u o‘rnatiladi va diktant uchun standart qilib belgilanadi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillarda yangi o‘rnatishlarda standart, oflayn model yuklab olishlarsiz bulutli ishlov berishdan foydalanadi | Bulutli yoki mahalliy ishlov berishni tanlaydigan o‘zining sozlamalar oynasi. Uni `omarchy update` yangilab turadi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vyetnam tillarida yangi o‘rnatishlarda standart bo‘lib, qaysi birida gapirayotganingizni o‘zi eshitib aniqlaydi. To‘liq mashinangizda ishlaydi, hisob ham, fon xizmati ham kerak emas. 430MB yuklab olish, Intel Panther Lake da esa qo‘shimcha taxminan 440MB, bu yerda u NPU da ishlaydi. Shuningdek "um"larni va noto‘g‘ri boshlangan gaplarni olib tashlaydi | Sozlaydigan hech narsa yo‘q. U to‘xtaganingizda hammasini birdaniga yozadi yoki _Setup > Dictation > Live_ bilan gapirayotganingizda yozib boradi. U xato taniydigan ism va atamalarni _Setup > Dictation > Words_ ostida, har birini alohida qatorda sanab o‘ting. U tinglayotganda musiqa va videolar pauza qilinadi, yuqori panelda mikrofon belgisi ko‘rinadi va oyna pastki qismi bo‘ylab ovozingizga ergashuvchi shu’la harakatlanadi |
| [Voxtype](https://voxtype.io/) | Mashinangizda ishlaydi. 150MB joy egallaydigan bazaviy ingliz modelini yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash vaqtida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birgalikda ishlatilganda ham diktantni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, jumladan bunday tartib siz o‘tadigan tartiblardan biri bo‘lganda, diktant qilish uchun uni o‘zini bir lahza bosib turing. Boshqa tugma bilan birgalikda bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper tanlansa, uning o‘zining bosib turish tezkor tugmasi o‘chiriladi va uning o‘zining almashtirish tugmasi `Ctrl + Alt + Space` qilib belgilanadi, bu uni Omarchy yozish tugmalaridan alohida saqlaydi. Superwhisper o‘zining kamida bitta yozish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar diktantni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib turib gapirish uchun `F9` yoki diktantni almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Ushbu tugmalarni ilovalar va panel uchun bo‘shatish maqsadida _Setup > Keyboard > Keybindings_ ostidagi har qanday eski diktant bog‘lanishlarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozish va transkripsiyani bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qilishi mumkin:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan, tezkor qaytadigan va muvaffaqiyatsizlikda nol bo‘lmagan status qaytaradigan `omarchy-dictation-<backend>` nomli bajariluvchi faylni taqdim eting. Provayder bo‘sh yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli tugashi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va chiziqchalar ishlatiladi.
- Ushbu tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali `setup.dictation.engine` ostida menyu bandini qo‘shing.
- Ixtiyoriy desktop integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
