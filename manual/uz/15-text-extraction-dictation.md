# Matn ajratib olish va diktant

Matnni termasdan olishning ikki usuli: uni ekrandagi istalgan narsadan sug‘urib oling yoki gapirib yozdiring.

### Matn ajratib olish

Matn ajratib olish uchun ekrandagi hududni tanlash maqsadida `Super + Ctrl + Print Screen` tugmalarini bosing. Tesseract, ochiq manbali OCR (matnni tanib olish) dvigateli, keyin o‘sha tanlovni tezda matnga aylantiradi va uni almashuv buferiga joylashtiradi. Keyin siz shunchaki `Super + V` tugmalarini bosib joylashtirasiz. U Omarchy menyusida, qolgan [rasmga olish vositalari](14-screenshots-recording.md) bilan birga, _Trigger > Capture_ ostida ham bor.

Bu tasvirlar pastki qismidagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olishda juda yordam beradi.

![Tanlovdagi matn almashuv buferiga nusxalandanini tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktant

`Right Alt` tugmasini bosib turing va gapiring, shunda aytilgan matn fokuslangan kiritish maydonida paydo bo‘ladi. Yoki diktantni boshlash uchun `Alt + Space` tugmalarini bosing va to‘xtatish uchun yana bosing.

To‘rtta diktant backendi (transkriptsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusidagi _Setup > Defaults > Dictation_ orqali bittasini tanlang. Backendni tanlash, agar kerak bo‘lsa, uni o‘rnatadi va uni diktant uchun standart qiladi.

| Backend | U qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillarda yangi o‘rnatishlarda standart, oflayn model yuklab olishlarsiz bulutda qayta ishlashdan foydalanadi | O‘zining sozlamalar oynasi, unda bulutda yoki lokal qayta ishlashni tanlaysiz. Uni `omarchy update` yangilab turadi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vetnam tillarida yangi o‘rnatishlarda standart va siz ulardan qaysi birida gapirayotganingizni o‘zi eshitib aniqlaydi. Hech qanday akkaunt yoki fon xizmatisiz to‘liq sizning mashinangizda ishlaydi. 430MB yuklab olinadi, Intel Panther Lake da esa u NPU da ishlagani uchun qo‘shimcha taxminan 440MB. Shuningdek “um”lar va noto‘g‘ri boshlangan gaplarni olib tashlaydi | Hech narsani sozlash shart emas. U siz gapirayotganingizda yozadi, yoki `omarchy dictation live off` bilan to‘xtatganingizda hammasini birdaniga yozadi. U tinglayotganda musiqa va videolar pauza qilinadi, yuqori panelda mikrofon belgisi ko‘rinadi va oynaning pastki qismi bo‘ylab ovozingizga ergashib yorug‘lik harakatlanadi |
| [Voxtype](https://voxtype.io/) | Sizning mashinangizda ishlaydi. 150MB joy oladigan asosiy ingliz tili modelini yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da |
| [Hex](https://anoma.ly/hex/) | Sizning mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktantni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, shu jumladan siz o‘tib turadigan tartiblardan biri shunday bo‘lsa, diktant qilish uchun uni o‘zini bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper ni tanlash uning o‘z bosib turish tezkor tugmasini o‘chiradi va uning o‘z almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, shu bilan uni Omarchy ning yozish tugmalaridan alohida saqlaydi. Superwhisper kamida bitta o‘z yozish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktantni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib gapirish uchun `F9` yoki diktantni almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Bu tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi barcha eskirgan diktant bog‘lanishlarini olib tashlang.

O‘z tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozish va transkriptsiyani bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qilishi mumkin:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan va tezda qaytadigan, muvaffaqiyatsizlikda nol bo‘lmagan status beradigan `omarchy-dictation-<backend>` nomli bajariluvchi faylni taqdim eting. Provayder bo‘sh turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli yakunlanishi shart.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislar ishlatiladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali Defaults menyusiga yozuv qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
