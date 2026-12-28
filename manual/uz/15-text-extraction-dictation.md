# Matnni ajratib olish va diktatsiya

Matnni yozmasdan olishning ikki yoʻli bor: uni ekrandagi istalgan narsadan chiqarib olish yoki aytib berish.

### Matnni ajratib olish

Ekranda matnni ajratib olinadigan hududni tanlash uchun `Super + Ctrl + Print Screen` tugmalarini bosing. Keyin ochiq kodli OCR (matnni tanib olish) mexanizmi Tesseract oʻsha tanlangan hududni tezda matnga aylantiradi va uni almashish buferiga joylashtiradi. Shundan soʻng siz shunchaki `Super + V` tugmalarini bosib joylashtirasiz. U [suratga olish vositalarining](14-screenshots-recording.md) qolgan qismi bilan birga Omarchy menyusida _Trigger > Capture_ ostida ham bor.

Bu rasmlarning pastki maʼlumotlaridagi manzillarni yoki veb-sayt sarlavhalariga joylashtirilgan telefon raqamlarini olish uchun juda foydali.

![Tanlangan hududdagi matn almashish buferiga nusxalangani tasdiqlovchi bildirishnoma](images/text-extraction.webp)

### Diktatsiya

`Right Alt` tugmasini bosib turib gapiring, qoʻyib yuborganingizda diktatsiya qilingan matn fokuslangan kiritish maydonida paydo boʻladi. Yoki diktatsiyani boshlash uchun `Alt + Space` tugmalarini bosing va toʻxtatish uchun yana bosing.

Toʻrtta diktatsiya backendi (transkripsiyani bajaradigan dasturlar) qoʻllab-quvvatlanadi va bir xil tezkor tugmalar ularning har biri bilan ishlaydi. Omarchy menyusida _Setup > Defaults > Dictation_ orqali bittasini tanlang. Backendni tanlash, agar kerak boʻlsa, uni oʻrnatadi va uni diktatsiya uchun standartga aylantiradi.

| Backend | Qanday ishlaydi | Sozlamalar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Yangi oʻrnatishlarda standart boʻlib, oflayn modellarni yuklab olmasdan bulutli qayta ishlashdan foydalanadi | Uning oʻz sozlamalar oynasi bor, unda bulutli yoki mahalliy qayta ishlashni tanlaysiz. U `omarchy update` orqali yangilab turiladi |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Butunlay sizning mashinangizda ishlaydi, hisob ham, fon xizmati ham kerak emas. 420MB yuklab olinadi. Shuningdek, faqat ingliz tilida \"um\"larni va notoʻgʻri boshlashlarni olib tashlaydi | Sozlaydigan hech narsa yoʻq. U tinglayotgan paytda yuqori panelda mikrofon belgisi koʻrinadi va oyna pastki qismi boʻylab ovozingizga ergashadigan nur koʻrinadi |
| [Voxtype](https://voxtype.io/) | Sizning mashinangizda ishlaydi. 150MB joy egallaydigan asosiy ingliz modelini yuklaydi | Modelni `voxtype setup model` bilan oʻzgartiring, boshqa sozlamalar esa `~/.config/voxtype/config.toml` da joylashgan |
| [Hex](https://anoma.ly/hex/) | Sizning mashinangizda ishlaydi. Sozlash paytida nutq modelini yuklab oladi va `hex.service` foydalanuvchi xizmati sifatida ishlaydi | Model va boshqa sozlamalarni oʻzgartirish uchun uning oynasini yuqori paneldagi tray belgisidan oching yoki `hex` ni ishga tushiring |

Qaysi biri tanlanganini koʻrish uchun `omarchy default dictation` ni ishga tushiring.

Tugmalar haqida bilish kerak boʻlgan bir nechta narsa:

- `Right Alt`, boshqa modifikator bilan birga ishlatilganda ham diktatsiyani boshlaydi, shuning uchun Alt kerak boʻlgan tezkor tugmalar uchun `Left Alt` dan foydalaning.
- `Right Alt` AltGr boʻlgan klaviatura tartiblarida, jumladan siz almashib oʻtadigan tartib shunday boʻlganda ham, diktatsiya qilish uchun uni bir muddat yolgʻiz holda bosib turing. AltGr boshqa tugma bilan birga bosilsa, u hali ham oʻz belgisini yozadi.
- Superwhisper ni tanlash uning bosib turiladigan tezkor tugmasini oʻchiradi va uning almashtirish tugmasini `Ctrl + Alt + Space` qilib belgilaydi, uni Omarchy ning yozib olish tugmalaridan alohida tutadi. Superwhisper oʻzining kamida bitta yozib olish tezkor tugmasini talab qiladi va uning bekor qilish tezkor tugmasi mavjud boʻlib qoladi. `~/.config/hypr/` da hech qanday Superwhisper konfiguratsiyasi kerak emas.
- Diktatsiyani `Alt + Space` standart boʻlishidan oldin sozlagan boʻlsangiz, sizda hali ham bosib gapirish uchun `F9` yoki diktatsiyani almashtirish uchun `Super + Ctrl + X` boʻlishi mumkin. Agentlar paneli ham `Super + Ctrl + X` dan foydalanadi. Shu tugmalarni ilovalar va panel uchun boʻshatish maqsadida, _Setup > Keyboard > Keybindings_ ostidagi barcha eski diktatsiya bogʻlanishlarini olib tashlang.

Oʻzingizning tezkor tugmalaringiz va skriptlaringiz uchun `omarchy dictation start`, `omarchy dictation stop` va `omarchy dictation toggle` dan foydalaning. Tanlangan backend yozib olish va transkripsiyani bajaradi.

### Yana bir backend qoʻshish

Qoʻshimcha backendlar Omarchy ni oʻzgartirmasdan integratsiya qilinishi mumkin:

- `PATH` da `omarchy-dictation-<backend>` nomli, `start`, `stop` va `toggle` ni qabul qiladigan, tezda qaytadigan va xatolik yuz berganda noldan farqli status qaytaradigan bajariladigan faylni taqdim eting. Provayder boʻsh turgan yoki mavjud boʻlmagan paytda `stop` muvaffaqiyatli tugashi kerak.
- Sozlash uchun `omarchy-install-dictation-<backend>` ni taqdim eting; `omarchy default dictation <backend>` uni ishga tushiradi. U provayderni sozlaydi va muvaffaqiyatli sozlashdan soʻng `omarchy-dictation-use <backend>` ni chaqiradi, bu avvalgi backendni toʻxtatadi va tanlovni saqlaydi.
- Backend nomlarida kichik harflar, raqamlar va defislardan foydalaniladi.
- Oʻsha tanlovchini chaqirish uchun Omarchy menyu kengaytmasi orqali Defaults menyusiga yozuv qoʻshing.
- Ixtiyoriy ish stoli integratsiyasi `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` da joylashishi mumkin.
