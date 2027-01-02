# Matnni ajratib olish va diktant

Matnni yozmasdan olishning ikki usuli bor: ekrandagi istalgan narsadan uni tortib olish yoki gapirish.

### Matnni ajratib olish

Matnni ajratib olish uchun ekranda hudud tanlash maqsadida `Super + Ctrl + Print Screen` ni bosing. Ochiq kodli OCR (matnni aniqlash) mexanizmi Tesseract keyin o'sha tanlovni tezda matnga aylantirib, almashuv buferiga joylashtiradi. Keyin qo'yish uchun shunchaki `Super + V` ni bosing. U shuningdek Omarchy menyusidagi _Ishga tushirish > Suratga olish_ ostida, qolgan [suratga olish vositalari](14-screenshots-recording.md) bilan birga joylashgan.

Bu rasm izohlaridagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda qo'l keladi.

![Tanlovdagi matn almashuv buferiga nusxalangani haqidagi bildirishnoma](images/text-extraction.webp)

### Diktant

`Right Alt` ni bosib turing va gapiring, aytgan matningiz fokuslangan kiritish maydonida paydo bo'ladi. Yoki diktantni boshlash uchun `Alt + Space` ni bosing va to'xtatish uchun yana bosing.

Ikki diktant backendi (transkripsiya qiladigan dasturlar) qo'llab-quvvatlanadi va ikkalasida ham bir xil tezkor tugmalar ishlaydi. Omarchy menyusidagi _Sozlash > Diktant > Mexanizm_ orqali ulardan birini tanlang. Backend tanlanganda, kerak bo'lsa, u o'rnatiladi va diktant uchun standart qilib belgilanadi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillardagi yangi o'rnatishlarda standart variant bo'lib, `Alt + Space` birinchi marta bosilganda o'rnatiladi (65MB yuklab olish). Oflayn model yuklab olishlarisiz bulutli qayta ishlashdan foydalanadi | Bulutli yoki mahalliy qayta ishlashni tanlaydigan o'z sozlamalar oynasi. U `omarchy update` orqali yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vyetnam tillaridagi yangi o'rnatishlarda standart variant bo'lib, ulardan qaysi birida gapirayotganingizni o'zi aniqlaydi. To'liq sizning mashinangizda ishlaydi, hech qanday akkaunt yoki fon xizmati yo'q. 430MB yuklab olish, Intel Panther Lake da esa NPU da ishlagani uchun yana taxminan 440MB. Shuningdek, "um"larni va noto'g'ri boshlangan gaplarni olib tashlaydi | Sozlaydigan hech narsa yo'q. To'xtaganingizda hammasini birdaniga yozadi yoki _Sozlash > Diktant > Jonli_ bilan gapirayotganingizdayoq yozadi. Siz diktant qilayotgan oynadagi nomlar to'g'ri chiqadi, chunki u gapirayotganingizda oynani o'qiydi, hech narsani saqlamaydi va yubormaydi. U xato yozadigan boshqa nomlar va atamalarni _Sozlash > Diktant > So'zlar_ ostida, har birini bitta qatorga yozib, ro'yxat qiling. U tinglayotganida musiqa va videolar to'xtab turadi, yuqori panelda mikrofon belgisi ko'rinadi va oyna pastki qismi bo'ylab tovushingizga ergashib nur taraladi |

Qaysi biri tanlanganini ko'rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo'lgan bir necha narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham diktantni boshlaydi, shuning uchun Alt kerak bo'lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo'lgan klaviatura tartiblarida, shu jumladan siz o'tadigan tartib shunday bo'lganda ham, diktant qilish uchun uni bir lahza o'zi ushlab turing. AltGr boshqa tugma bilan birga bosilsa, u o'z belgisini yozadi.
- Superwhisper tanlanganda uning o'zining ushlab turish tezkor tugmasi o'chiriladi va o'z almashtirish tugmasi `Ctrl + Alt + Space` qilib belgilanadi, shunday qilib u Omarchy yozuv tugmalaridan alohida saqlanadi. Superwhisper o'zining kamida bitta yozuv tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo'lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper sozlamasi kerak emas.
- Agar siz diktantni `Alt + Space` standart bo'lishidan oldin sozlagan bo'lsangiz, sizda hali ham bosib gapirish uchun `F9` yoki diktantni yoqish va o'chirish uchun `Super + Ctrl + X` bo'lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Bu tugmalarni ilovalar va panel uchun bo'shatish uchun _Sozlash > Klaviatura > Tugmalar birikmalari_ ostidagi eski diktant biriktirmalarini olib tashlang.

O'z tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Yana bir backend qo'shish

Qo'shimcha backendlar Omarchy ni o'zgartirmasdan integratsiya qilinishi mumkin:

- `PATH` da joylashgan, `start`, `stop` va `toggle` ni qabul qiladigan, tezgina javob qaytaradigan va xatolik yuz berganda nolga teng bo'lmagan holat qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim qiling. Provayder bo'sh turgan yoki mavjud bo'lmaganda `stop` muvaffaqiyatli bajarilishi shart.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim qiling; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan so'ng `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to'xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- O'sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali `setup.dictation.engine` ostiga menyu bandini qo'shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
