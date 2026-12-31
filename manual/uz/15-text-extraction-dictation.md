# Matn ajratib olish va dikta qilish

Matnni termasdan olishning ikki usuli bor: uni ekrandagi istalgan narsadan sug‘urib olish yoki uni ovoz bilan aytish.

### Matn ajratib olish

Matn ajratib olish uchun ekran hududini tanlash uchun `Super + Ctrl + Print Screen` ni bosing. Ochig‘i, Tesseract — ochiq manbali OCR (matnni tanib olish) dvigatel — keyin o‘sha tanlovni tezda matnga aylantiradi va uni almashish buferiga joylashtiradi. Keyin joylashtirish uchun shunchaki `Super + V` ni bosasiz. U Omarchy menyusidagi _Trigger > Capture_ ostida ham bor, qolgan [ekranni qamrash vositalari](14-screenshots-recording.md) bilan birga.

Bu rasmlar ostidagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini tortib olish uchun juda foydali.

![Tanlovdagi matn almashish buferiga nusxalanganini tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Dikta qilish

`Right Alt` ni bosib turing va gapiring, shunda aytilgan matn fokusdagi kiritish maydonida paydo bo‘ladi. Yoki dikta qilishni boshlash uchun `Alt + Space` ni bosing, to‘xtatish uchun esa yana bosing.

Uchta dikta qilish backendi (transkripsiya qiladigan dasturlar) qo‘llab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Ulardan birini Omarchy menyusidagi _Setup > Dictation > Engine_ orqali tanlang. Backendni tanlash, agar kerak bo‘lsa, uni o‘rnatadi va uni dikta qilish uchun standart qiladi.

| Backend | U qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Boshqa barcha tillardagi yangi o‘rnatishlarda standart hisoblanadi, bunda `Alt + Space` ni birinchi marta bosish uni o‘rnatadi (65MB yuklab olish). Oflayn model yuklab olishlarsiz bulutli ishlov berishdan foydalanadi | Uning o‘z sozlamalar oynasi, u yerda bulutli yoki lokal ishlov berishni tanlaysiz. Uni `omarchy update` yangilab turadi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, xitoy, niderland, ingliz, fransuz, nemis, yunon, italyan, yapon, koreys, polyak, portugal, ispan va vetnam tillaridagi yangi o‘rnatishlarda standart hisoblanadi va siz ulardan qaysi birida gapirayotganingizni o‘zi eshitib biladi. Butunlay mashinangizda ishlaydi, hech qanday hisob yoki fon xizmati yo‘q. 430MB yuklab olish, shuningdek Intel Panther Lake da taxminan yana 440MB, u yerda u NPU da ishlaydi. Shuningdek, "um"larni va yolg‘on startlarni olib tashlaydi | Sozlaydigan hech narsa yo‘q. U siz to‘xtaganingizda hammasini birdaniga yozadi yoki _Setup > Dictation > Live_ bilan siz gapirayotganingizda yozadi. Siz dikta qilayotgan oynadagi nomlar to‘g‘ri chiqadi, chunki u siz gapirayotganingizda oynani o‘qiydi, hech narsani saqlamaydi yoki yubormaydi. U xato chiqaradigan boshqa nomlar va atamalarni _Setup > Dictation > Words_ ostida, har birini bitta qatorda yozib qo‘ying. U tinglayotganda musiqa va videolar to‘xtab turadi, yuqori panelda mikrofon belgisi ko‘rinadi va ovozingizga ergashuvchi yog‘du oynaning pastki qismi bo‘ylab yuradi |
| [Hex](https://anoma.ly/hex/) | Mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni o‘zgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini ko‘rish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak bo‘lgan bir nechta narsa:

- `Right Alt` boshqa modifikator bilan birga ishlatilganda ham dikta qilishni boshlaydi, shuning uchun Alt kerak bo‘lgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr bo‘lgan klaviatura tartiblarida, jumladan, shunday tartib siz o‘tadigan tartib bo‘lganida ham, dikta qilish uchun uni bir lahza o‘zini bosib turing. Boshqa tugma bilan birga bosilgan AltGr hali ham o‘z belgisini yozadi.
- Superwhisper ni tanlash uning o‘z bosib-turish tezkor tugmasini o‘chiradi va uning o‘z almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, shu tariqa uni Omarchy ning yozib olish tugmalaridan alohida saqlaydi. Superwhisper kamida bitta o‘z yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud bo‘lib qoladi. `~/.config/hypr/` da hech qanday Superwhisper konfiguratsiyasi kerak emas.
- Agar siz dikta qilishni `Alt + Space` standart bo‘lishidan oldin sozlagan bo‘lsangiz, sizda hali ham bosib-gapirish uchun `F9` yoki dikta qilishni almashtirish uchun `Super + Ctrl + X` bo‘lishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. O‘sha tugmalarni ilovalar va panel uchun bo‘shatish uchun _Setup > Keyboard > Keybindings_ ostidagi barcha eski dikta qilish bog‘lanishlarini olib tashlang.

O‘z tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Yana bir backend qo‘shish

Qo‘shimcha backendlar Omarchy ni o‘zgartirmasdan integratsiya qilinishi mumkin:

- `PATH` da joylashgan, `start`, `stop` va `toggle` ni qabul qiladigan va tezda qaytadigan, muvaffaqiyatsizlikda noldan farqli status beradigan `omarchy-dictation-<backend>` nomli bajariluvchi faylni taqdim eting. Provayder bekor turganda yoki mavjud bo‘lmaganda `stop` muvaffaqiyatli bo‘lishi shart.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan keyin `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni to‘xtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- O‘sha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali `setup.dictation.engine` ostida menyu bandini qo‘shing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
