# Matnni ajratib olish va diktant

Matnni yozmasdan olishning ikki usuli bor: uni ekrandagi istalgan narsadan tortib oling yoki gapirib yozdiring.

### Matnni ajratib olish

Matnni ajratib olish uchun ekranda hudud tanlash uchun `Super + Ctrl + Print Screen` tugmalarini bosing. Tesseract, ochiq kodli OCR (matnni tanib olish) mexanizmi, keyin o‘sha tanlovni tezda matnga aylantiradi va almashuv buferiga joylashtiradi. Keyin shunchaki `Super + V` tugmalarini bosib uni joylashtirasiz. U Omarchy menyusidagi _Trigger > Capture_ bo‘limida ham bor, qolgan [suratga olish vositalari](14-screenshots-recording.md) bilan birga.

Bu rasmlarning pastki izohlaridan manzillarni yoki veb-sayt sarlavhalariga kiritilgan telefon raqamlarini tortib olishda juda qo‘l keladi.

![Tanlovdagi matn almashuv buferiga nusxalangani haqidagi bildirishnoma](images/text-extraction.webp)

### Diktant

`Right Alt` tugmasini bosib turib gapiring, qo‘yib yuborganingizda aytilgan matn fokuslangan kiritish maydonida paydo bo‘ladi. Yoki diktantni boshlash uchun `Alt + Space` tugmalarini bosing, to‘xtatish uchun esa yana bosing.

To‘rtta diktant backendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning barchasida ishlaydi. Ulardan birini Omarchy menyusidagi _Setup > Defaults > Dictation_ orqali tanlang. Backend tanlansa, kerak bo‘lsa u o‘rnatiladi va diktant uchun standart qilib belgilanadi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillarda yangi o‘rnatishlarda standart bo‘lib, oflayn model yuklab olishlarsiz bulutli qayta ishlashdan foydalanadi | Bulutli yoki mahalliy qayta ishlashni tanlaydigan o‘z sozlamalar oynasi. Uni `omarchy update` dolzarb holatda ushlab turadi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Yangi o‘rnatishlarda arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vetnam tillarida standart bo‘lib, ulardan qaysi birida gapirayotganingizni o‘zi eshitib bilib oladi. To‘liq sizning mashinangizda ishlaydi, hisob ham, fon xizmati ham kerak emas. 430MB yuklab olinadi, Intel Panther Lake’da esa qo‘shimcha taxminan 440MB, u yerda u NPU’da ishlaydi. Shuningdek, “um”larni va boshlab qo‘yilgan yarim gaplarni olib tashlaydi | Hech narsa sozlash kerak emas. U tinglayotganda musiqa va videolar to‘xtab turadi, yuqori panelda mikrofon belgisi ko‘rinadi va oynaning pastki qismi bo‘ylab ovozingizga ergashadigan shu’la yuradi |
| [Voxtype](https://voxtype.io/) | Mashinangizda ishlaydi. 150MB joy oladigan bazaviy ingliz tilidagi modelni yuklaydi | Modelni `voxtype setup model` bilan o‘zgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` ichida |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa o‘zgartiruvchi tugma bilan birga ishlatilganda ham diktantni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, jumladan shunday tartib siz o‘tadigan tartiblardan biri bo‘lganda ham, diktant qilish uchun uni yakka holda bir lahza bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper tanlansa, uning o‘zining bosib turish tezkor tugmasi o‘chiriladi va uning o‘z almashtirgichi `Ctrl + Alt + Space` qilib belgilanadi, bu uni Omarchy’ning yozib olish tugmalaridan alohida tutadi. Superwhisper o‘zining kamida bitta yozib olish tezkor tugmasini talab qiladi, uning bekor qilish tezkor tugmasi esa mavjud bo‘lib qoladi. `~/.config/hypr/` ichida hech qanday Superwhisper konfiguratsiyasi kerak emas.
- Agar siz diktantni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib gapirish uchun `F9` yoki diktantni almashtirish uchun `Super + Ctrl + X` qolgan bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. O‘sha tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi har qanday eski diktant bog‘lanishlarini olib tashlang.

O‘zingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Yozib olish va transkripsiyani tanlangan backend bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy’ni o‘zgartirmasdan integratsiya qilinishi mumkin:

- `PATH` ichida `start`, `stop` va `toggle` ni qabul qiladigan, darhol qaytadigan va muvaffaqiyatsizlikda noldan farqli status beradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli yakunlanishi shart.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyusi kengaytmasi orqali Defaults menyusiga yozuv qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` ichida joylashishi mumkin.
