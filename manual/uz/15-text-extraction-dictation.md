# Matn ajratib olish va dikta

Matnni yozmasdan olishning ikki usuli bor: uni ekrandagi istalgan narsadan ajratib oling yoki gapirib bering.

### Matn ajratib olish

Matn ajratib olish uchun ekranda hududni tanlash uchun `Super + Ctrl + Print Screen` tugmalarini bosing. Ochiq manbali OCR (matnni tanib olish) mexanizmi bo'lgan Tesseract tanlangan qismni tezda matnga aylantiradi va uni vaqtinchalik xotiraga joylashtiradi. Keyin joylashtirish uchun shunchaki `Super + V` tugmalarini bosing. U Omarchy menyusida _Trigger > Capture_ ostida, qolgan [tasvirga olish vositalari](14-screenshots-recording.md) bilan birga joylashgan.

Bu rasmlarning pastki qismidagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda qulay.

![Tanlangan qismdagi matn vaqtinchalik xotiraga nusxalanganini tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Dikta

`Right Alt` tugmasini bosib turing va gapiring, aytilgan matn fokuslangan kiritish maydonida paydo bo'ladi. Yoki dikta qilishni boshlash uchun `Alt + Space` tugmalarini bosing, to'xtatish uchun yana bosing.

Dikta qilishning to'rtta backendi (transkripsiya qiladigan dasturlar) qo'llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusida _Setup > Defaults > Dictation_ orqali birini tanlang. Backendni tanlash, agar kerak bo'lsa, uni o'rnatadi va dikta uchun standart qilib belgilaydi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillarda yangi o'rnatishlarda standart, oflayn model yuklab olishlarsiz bulutli ishlov berishdan foydalanadi | Bulutli yoki mahalliy ishlov berishni tanlaydigan o'zining sozlamalar oynasi. U `omarchy update` orqali dolzarb holatda saqlanadi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vetnam tillarida yangi o'rnatishlarda standart bo'lib, siz ulardan qaysi birida gapirayotganingizni o'zi eshitib biladi. To'liq mashinangizda ishlaydi, hech qanday hisob yoki fon xizmati kerak emas. 430MB yuklab olish, Intel Panther Lake da esa, u NPU da ishlaydigan joyda, qo'shimcha taxminan 440MB. Shuningdek, "um"larni va soxta boshlanishlarni olib tashlaydi | Hech narsa sozlash kerak emas. U siz to'xtaganingizda hammasini bir yo'la yozadi, yoki `omarchy dictation live on` bilan siz gapirganingizda yozadi. U tinglayotganida, musiqa va videolar to'xtab turadi, yuqori panelda mikrofon belgisi ko'rinadi va oynaning pastki qismi bo'ylab shu'la ovozingizga ergashadi |
| [Voxtype](https://voxtype.io/) | Mashinangizda ishlaydi. 150MB joy egallaydigan asosiy ingliz modelini yuklaydi | Modelni `voxtype setup model` bilan o'zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash vaqtida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o'zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko'rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo'lgan bir nechta narsa:

- `Right Alt` boshqa o'zgartiruvchi tugma bilan birga ishlatilganda ham diktani boshlaydi, shuning uchun Alt kerak bo'lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo'lgan klaviatura tartiblarida, jumladan, siz o'tadigan tartib shunday bo'lganda ham, dikta qilish uchun uni o'zini bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o'z belgisini yozadi.
- Superwhisper ni tanlash uning o'zining bosib turish tezkor tugmasini o'chiradi va o'zining almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, shu bilan uni Omarchy ning yozib olish tugmalaridan alohida saqlaydi. Superwhisper o'zining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo'lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktani `Alt + Space` standart bo'lishidan oldin sozlagan bo'lsangiz, sizda hali ham bosib gapirish uchun `F9` yoki diktani yoqib-o'chirish uchun `Super + Ctrl + X` bo'lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Bu tugmalarni ilovalar va panel uchun bo'shatish uchun _Setup > Keyboard > Keybindings_ ostidagi eski dikta birikmalarini olib tashlang.

O'zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Boshqa backend qo'shish

Qo'shimcha backendlar Omarchy ni o'zgartirmasdan integratsiya qilinishi mumkin:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan, tez qaytadigan va muvaffaqiyatsizlikda noldan farqli status qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo'sh yoki mavjud bo'lmaganda `stop` muvaffaqiyatli yakunlanishi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to'xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislar ishlatiladi.
- O'sha tanlovchini chaqirish uchun Omarchy menyusi kengaytmasi orqali Defaults menyusiga yozuv qo'shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
