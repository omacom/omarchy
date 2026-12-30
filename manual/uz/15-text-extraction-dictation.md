# Matnni ajratib olish va diktant

Matnni termasdan olishning ikki usuli: uni ekrandagi istalgan narsadan sug‘urib olish yoki gapirib yozdirish.

### Matnni ajratib olish

Matnni ajratib olish uchun ekrandagi hududni tanlash uchun `Super + Ctrl + Print Screen` tugmalarini bosing. Ochiq manbali OCR (matnni tanib olish) mexanizmi bo‘lgan Tesseract keyin o‘sha tanlangan qismni tezda matnga aylantiradi va uni almashuv buferiga joylaydi. Keyin joylashtirish uchun shunchaki `Super + V` tugmalarini bosasiz. U Omarchy menyusida _Ishga tushirish > Tushirish_ ostida, qolgan [tushirish vositalari](14-screenshots-recording.md) bilan birga ham bor.

Bu rasm pastki qismlaridagi manzillarni yoki veb-sayt sarlavhalariga joylangan telefon raqamlarini tortib olishda juda qo‘l keladi.

![Tanlangan qismdagi matn almashuv buferiga nusxalanganini tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktant

`Right Alt` tugmasini bosib turing va gapiring, shunda aytib yozdirgan matningiz fokusdagi kiritish maydonida paydo bo‘ladi. Yoki diktantni boshlash uchun `Alt + Space` tugmalarini bosing, to‘xtatish uchun yana bosing.

Diktantning to‘rtta bekendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusidagi _Sozlash > Diktant > Mexanizm_ orqali bittasini tanlang. Bekend tanlansa, kerak bo‘lsa u o‘rnatiladi va diktant uchun standart qilib belgilanadi.

| Backend | U qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillardagi yangi o‘rnatishlarda standart hisoblanadi, bunda `Alt + Space` tugmalarini birinchi marta bosish uni o‘rnatadi (65MB yuklab olish). Oflayn model yuklab olishlarisiz bulutli ishlov berishdan foydalanadi | Bulutli yoki mahalliy ishlov berishni tanlaydigan o‘z sozlamalar oynasi. U `omarchy update` orqali yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, golland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vyetnam tillaridagi yangi o‘rnatishlarda standart hisoblanadi va siz ulardan qaysi birida gapirayotganingizni o‘zi eshitib biladi. To‘liq mashinangizda ishlaydi, hech qanday hisob yoki fon xizmati kerak emas. 430MB yuklab olish, qo‘shimcha ravishda Intel Panther Lake da taxminan 440MB, bu yerda u NPU da ishlaydi. "um"lar va noto‘g‘ri boshlangan gaplarni ham olib tashlaydi | Sozlaydigan hech narsa yo‘q. U siz to‘xtaganingizda hammasini birdaniga yozadi, yoki _Sozlash > Diktant > Jonli_ bilan siz gapirayotganingizda yozadi. Siz diktant qilayotgan oynadagi ismlar to‘g‘ri chiqadi, chunki u siz gapirayotganingizda oynani o‘qiydi, hech narsani saqlamaydi yoki yubormaydi. U xato qiladigan boshqa ismlar va atamalarni _Sozlash > Diktant > So‘zlar_ ostida, har birini bitta qatorga yozib ro‘yxat qiling. U tinglayotganida musiqa va videolar to‘xtab turadi, yuqori panelda mikrofon belgisi ko‘rinadi va yog‘du ovozingizga ergashib, oyna pastki qismi bo‘ylab harakatlanadi |
| [Voxtype](https://voxtype.io/) | Mashinangizda ishlaydi. 150MB joy egallaydigan bazaviy ingliz modelini yuklaydi | Modelni `voxtype setup model` bilan, boshqa sozlamalarni esa `~/.config/voxtype/config.toml` da o‘zgartiring |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tizim lagandasi belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktantni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, shu jumladan siz almashib o‘tadigan tartib shunday bo‘lsa ham, diktant qilish uchun uni bir lahza yolg‘iz o‘zini bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper tanlansa, uning o‘zining bosib turish tezkor tugmasi o‘chiriladi va uning o‘z almashtirish tugmasi `Ctrl + Alt + Space` qilib belgilanadi, bu uni Omarchy yozib olish tugmalaridan alohida saqlaydi. Superwhisper o‘zining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktantni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib-gapirish uchun `F9` yoki diktantni almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. O‘sha tugmalarni ilovalar va panel uchun bo‘shatish uchun _Sozlash > Klaviatura > Tugmalar bog‘lanishi_ ostidagi har qanday eski diktant bog‘lanishlarini olib tashlang.

O‘z tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan bekend yozib olish va transkripsiyani bajaradi.

### Yana boshqa bekend qo‘shish

Qo‘shimcha bekendlar Omarchy ni o‘zgartirmasdan integratsiya qila oladi:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan va tezda qaytadigan, muvaffaqiyatsizlikda nol bo‘lmagan holat qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli tugashi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi bekendni to‘xtatadi va tanlovni saqlaydi.
- Bekend nomlarida kichik harflar, raqamlar va defislar ishlatiladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali `setup.dictation.engine` ostiga menyu bandini qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da bo‘lishi mumkin.
