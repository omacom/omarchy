# Matnni chiqarib olish va ovoz bilan yozish

Matnni yozmasdan olishning ikki usuli: uni ekrandagi istalgan narsadan sug‘urib olish yoki gapirish.

### Matnni chiqarib olish

Matnni chiqarib olish uchun ekrandagi sohani tanlash uchun `Super + Ctrl + Print Screen` ni bosing. Ochig‘i, ochiq kodli OCR (matnni tanish) mexanizmi bo‘lgan Tesseract keyin o‘sha tanlangan qismni tezda matnga aylantiradi va uni almashuv buferiga joylashtiradi. Keyin joylashtirish uchun shunchaki `Super + V` ni bosasiz. U, shuningdek, Omarchy menyusida qolgan [tasvirga olish vositalari](14-screenshots-recording.md) bilan birga _Trigger > Capture_ ostida joylashgan.

Bu rasmlarning pastki qismlaridagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda foydali.

![Tanlangan qismdan olingan matn almashuv buferiga nusxalanganini tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Ovoz bilan yozish

`Right Alt` ni bosib turing va gapiring, qo‘yib yuborganingizda aytilgan matn fokuslangan kiritish maydonida paydo bo‘ladi. Yoki ovoz bilan yozishni boshlash uchun `Alt + Space` ni bosing va to‘xtatish uchun yana bosing.

Uchta ovoz bilan yozish backendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusidagi _Setup > Defaults > Dictation_ orqali bittasini tanlang. Backendni tanlash, agar kerak bo‘lsa, uni o‘rnatadi va uni ovoz bilan yozish uchun standart qilib belgilaydi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yangi o‘rnatishlarda standart bo‘lib, offlayn modellarni yuklab olmasdan bulutli ishlov berishdan foydalanadi | Bulutli yoki mahalliy ishlov berishni tanlaydigan o‘z sozlamalar oynasi. U `omarchy update` orqali yangilab turiladi |
| [Voxtype](https://voxtype.io/) | Qurilmangizda ishlaydi. 150MB joy egallaydigan asosiy inglizcha modelni yuklaydi | Modelni `voxtype setup model` bilan, boshqa sozlamalarni esa `~/.config/voxtype/config.toml` da o‘zgartiring |
| [Hex](https://anoma.ly/hex/) | Qurilmangizda ishlaydi. Sozlash vaqtida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan yoki `hex` ni ishga tushirib oching |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birgalikda ishlatilganda ham ovoz bilan yozishni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura joylashuvlarida, jumladan shunday joylashuv siz o‘tadigan joylashuvlardan biri bo‘lganda ham, ovoz bilan yozish uchun uni bir lahza yolg‘iz o‘zini bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper ni tanlash uning o‘zining bosib turish tezkor tugmasini o‘chiradi va uning o‘z almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, uni Omarchy ning yozib olish tugmalaridan alohida saqlaydi. Superwhisper o‘zining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper konfiguratsiyasi kerak emas.
- Agar siz ovoz bilan yozishni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib gapirish uchun `F9` yoki ovoz bilan yozishni almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Bu tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi har qanday eski ovoz bilan yozish bog‘lanishlarini olib tashlang.

O‘z tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qilishi mumkin:

- `PATH` da `start`, `stop` va `toggle` ni qabul qiladigan va tezda qaytadigan, xatolikda noldan farqli holat qaytaradigan `omarchy-dictation-<backend>` nomli bajariladigan faylni taqdim eting. Provayder bo‘sh yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli tugashi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali Defaults menyusiga yozuv qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
