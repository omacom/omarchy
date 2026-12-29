# Matn ajratib olish va diktatsiya

Matnni yozmasdan olishning ikki usuli: uni ekrandagi istalgan narsadan ajratib oling yoki gapirib bering.

### Matn ajratib olish

Ekranda matn ajratib olish uchun hududni tanlash uchun `Super + Ctrl + Print Screen` tugmalarini bosing. Ochiq kodli OCR (matnni tanish) mexanizmi bo‘lgan Tesseract keyin o‘sha tanlovni tezda matnga aylantiradi va uni almashuv buferiga joylashtiradi. Keyin qo‘yish uchun shunchaki `Super + V` tugmalarini bosasiz. U shuningdek Omarchy menyusida _Ishga tushirish > Tasvirga olish_ ostida, qolgan [tasvirga olish vositalari](14-screenshots-recording.md) bilan birga ham bor.

Bu rasm pastki qismlaridagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda foydali.

![Tanlovdagi matn almashuv buferiga nusxalandi, deb tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktatsiya

`Right Alt` tugmasini bosib turing va gapiring, shunda aytilgan matn fokusdagi kiritish maydonida paydo bo‘ladi. Yoki diktatsiyani boshlash uchun `Alt + Space` tugmalarini bosing va to‘xtatish uchun yana bosing.

To‘rtta diktatsiya backendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusidagi _Sozlash > Standartlar > Diktatsiya_ orqali bittasini tanlang. Backendni tanlash, agar kerak bo‘lsa, uni o‘rnatadi va diktatsiya uchun standart holga keltiradi.

| Backend | U qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillarda yangi o‘rnatishlarda standart, oflayn model yuklab olishlarsiz bulutli ishlov berishdan foydalanadi | O‘zining sozlamalar oynasi, unda bulutli yoki mahalliy ishlov berishni tanlaysiz. U `omarchy update` tomonidan yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Yangi o‘rnatishlarda arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vetnam tillarida standart bo‘lib, ulardan qaysi birida gapirayotganingizni o‘zi eshitib aniqlaydi. To‘liq sizning mashinangizda ishlaydi, hech qanday hisob yoki fon xizmati yo‘q. 430MB yuklab olish, Intel Panther Lake’da esa yana taxminan 440MB, u yerda u NPU’da ishlaydi. Shuningdek, "hm"lar va noto‘g‘ri boshlangan gaplarni olib tashlaydi | Hech narsa sozlash kerak emas. Siz gapirayotganingizda u har bir pauzada yozadi. U tinglayotganda musiqa va videolar pauzaga tushadi, yuqori panelda mikrofon belgisi ko‘rinadi va oynaning pastki qismi bo‘ylab nurlanish ovozingizga ergashadi |
| [Voxtype](https://voxtype.io/) | Sizning mashinangizda ishlaydi. 150MB joy egallaydigan asosiy ingliz modelini yuklaydi | Modelni `voxtype setup model` bilan, boshqa sozlamalarni esa `~/.config/voxtype/config.toml` da o‘zgartiring |
| [Hex](https://anoma.ly/hex/) | Sizning mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan yoki `hex` ni ishga tushirib oching |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktatsiyani boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, shu jumladan shunday tartib siz almashib o‘tadigan tartiblardan biri bo‘lganda, diktatsiya qilish uchun uni o‘zini bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisperni tanlash uning o‘zining bosib turish tezkor tugmasini o‘chiradi va uning o‘zining almashish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, uni Omarchy yozuv tugmalaridan alohida saqlaydi. Superwhisper o‘zining kamida bitta yozuv tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktatsiyani `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib gapirish uchun `F9` yoki diktatsiyani almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. O‘sha tugmalarni ilovalar va panel uchun bo‘shatish uchun _Sozlash > Klaviatura > Tugmalar birikmalari_ ostidagi har qanday eski diktatsiya biriktirishlarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Yozuv va transkripsiyani tanlangan backend bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy’ni o‘zgartirmasdan integratsiya qilishi mumkin:

- `PATH` da `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting; u `start`, `stop` va `toggle` ni qabul qiladi va tezda qaytadi, muvaffaqiyatsizlikda noldan farqli holat bilan. Provayder bo‘sh turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli tugashi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyusi kengaytmasi orqali Standartlar menyusiga yozuv qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
