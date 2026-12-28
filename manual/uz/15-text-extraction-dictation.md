# Matn chiqarish va diktant

Matnni termasdan olishning ikki usuli: uni ekrandagi istalgan narsadan sug‘urib olish yoki gapirib yozdirish.

### Matn chiqarish

Matn chiqarish uchun ekrandagi hududni tanlashda `Super + Ctrl + Print Screen` tugmalarini bosing. Ochiq manbali OCR (matnni aniqlash) tizimi bo‘lgan Tesseract keyin o‘sha tanlovni tezda matnga aylantiradi va uni clipboardga joylaydi. Keyin siz shunchaki joylashtirish uchun `Super + V` tugmalarini bosasiz. Bu, shuningdek, Omarchy menyusida _Trigger > Capture_ ostida, qolgan [yozib olish vositalari](14-screenshots-recording.md) bilan birga joylashgan.

Bu rasmlar tagidagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olishda juda foydali.

![Tanlangan qismdagi matn clipboardga nusxalanganini tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktant

`Right Alt` tugmasini bosib turing va gapiring, qo‘yib yuborganingizda aytilgan matn fokusdagi kiritish maydonida paydo bo‘ladi. Yoki diktantni boshlash uchun `Alt + Space` tugmalarini bosing va to‘xtatish uchun yana bosing.

To‘rtta diktant backendi (transkripsiyani bajaradigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning barchasi bilan ishlaydi. Omarchy menyusida _Setup > Defaults > Dictation_ orqali bittasini tanlang. Backendni tanlash, kerak bo‘lsa, uni o‘rnatadi va uni diktant uchun standart qiladi.

| Backend | U qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yangi o‘rnatishlarda standart, oflayn modellarni yuklab olmasdan bulutda qayta ishlaydi | Bulutda yoki lokal qayta ishlashni tanlaydigan o‘zining sozlamalar oynasi. U `omarchy update` orqali yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | To‘liq sizning mashinangizda ishlaydi, hisob yoki fon xizmati talab qilinmaydi. 420MB yuklab olinadi. Shuningdek, faqat ingliz tilida «um»larni va noto‘g‘ri boshlangan joylarni olib tashlaydi | Hech narsani sozlash shart emas. U tinglayotganida yuqori panelda mikrofon belgisi ko‘rinadi |
| [Voxtype](https://voxtype.io/) | Sizning mashinangizda ishlaydi. 150MB joy egallaydigan asosiy inglizcha modelni yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da |
| [Hex](https://anoma.ly/hex/) | Sizning mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktantni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, jumladan siz o‘tadigan tartib shunday bo‘lsa, diktant qilish uchun uni yolg‘iz o‘zini bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr baribir o‘z belgisini yozadi.
- Superwhisper tanlanganda uning o‘zining bosib turish tezkor tugmasi o‘chiriladi va uning o‘zining almashtirish tugmasi `Ctrl + Alt + Space` qilib belgilanadi, bu uni Omarchy yozib olish tugmalaridan alohida saqlaydi. Superwhisper o‘zining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktantni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib-gapirish uchun `F9` yoki diktantni almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Bu tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi har qanday eski diktant bog‘lamalarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Boshqa backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qila oladi:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan, zudlik bilan qaytadigan va muvaffaqiyatsizlikda noldan farqli status qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli yakunlanishi shart.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislar ishlatiladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali Defaults menyusiga yozuv qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
