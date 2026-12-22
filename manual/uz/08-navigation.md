# Oynalar va ish maydonlari

Omarchy — plitka tartibli ish stoli: oynalar bir-birini bosib qolish o'rniga ekranni to'ldirish uchun o'zlari tartibga tushadi, va siz ular o'rtasida, hamda ish maydonlari (virtual ish stollari) o'rtasida klaviaturadan harakatlanasiz. Omarchy'da hamma narsa klaviatura orqali sodir bo'ladi. _HAMMA NARSA!_

Tizim birinchi marta ishga tushganda, siz yuqori panel va dok bilan bo'sh ish maydonini olasiz, va dokdagi ilovani yoki yuqori paneldagi Omarchy logotipini bosishingiz mumkin. Lekin tez yo'li — Omarchy menyusini ochish uchun `Super + Space` ni bosish, va bu yerdan deyarli hamma narsani qilishingiz mumkin.

![Yuqorida yuqori panel va pastda mahkamlangan ilovalar doki bilan bo'sh ish maydoni](images/navigation-dock.webp)

Lekin Omarchy menyusi hatto ko'pincha tizimni boshqarishning asosiy usuli bo'lishi ham mo'ljallanmagan. Bundan ham tezroq bo'lishingiz mumkin! Barcha eng muhim ilovalar to'g'ridan-to'g'ri alohida tezkor tugmalarga bog'langan. Terminalni `Super + Return` bilan, brauzerni esa `Super + Shift + Return` bilan ishga tushirasiz. Birin-ketin qilib ko'ring, va Hyprland plitka tartibining sehrini ko'rasiz:

![Brauzer va terminal yonma-yon plitka shaklida joylashgan](images/navigation-browser-terminal.webp)

Keyin ularni yonma-yon o'rniga bir-birining ustiga taxlash uchun `Super + J` ni bosishingiz mumkin:

![Brauzer terminalning ustiga taxlangan](images/navigation-stacked.webp)

Ularni yonma-yon holatga qaytarish uchun yana `Super + J` ni bosing. Keyin brauzerda turganingizda oynalarni almashtirish uchun `Super + Shift + Arrow Right` ni bosib ko'ring.

Endi Activity Monitor ni ishga tushirish uchun `Super + Shift + T` ni bosib ko'ring. U suzuvchi oyna sifatida paydo bo'ladi, sudrab yurish uchun sarlavha paneli va uni kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari bilan. Har bir suzuvchi oyna, qayerda bo'lishidan qat'i nazar, shunday panel oladi. Uni plitka tugmasi yoki `Super + T` yordamida plitka qilishingiz mumkin (va yana shu tugmani bossangiz yana suzuvchi bo'ladi, chunki plitka qilingan oynada sarlavha paneli bo'lmaydi). Endi fayl menejerini ochish uchun `Super + Shift + F` ni bosing. Sizda chiroyli to'rt tomonlama tartib bo'ladi:

![To'rtta plitka qilingan oyna: brauzer, terminal, activity monitor va fayl menejeri](images/navigation-fourway-tiling.webp)

### Atrofda harakatlanish

Bular siz kun bo'yi ishlatadigan tezkor tugmalar. To'liq ro'yxat [tezkor tugmalar](10-hotkeys.md) da, va `Super + K` uni ekranda ko'rsatadi.

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Arrow` | Fokusni o'sha yo'nalishdagi oynaga o'tkazish. Kursor uning markaziga o'tadi, va ekran chetida fokus o'sha tomondagi monitorga o'tib ketadi |
| `Super + Shift + Arrow` | Oynani o'sha yo'nalishdagi oyna bilan almashtirish |
| `Super + 2` | Ikkinchi ish maydoniga o'tish |
| `Super + Shift + 2` | Fokusdagi oynani ikkinchi ish maydoniga ko'chirish (`Super + Shift + 1` uni qaytaradi) |
| `Super + Shift + Alt + 2` | Fokusdagi oynani ikkinchi ish maydoniga, unga o'tmasdan ko'chirish |
| `Super + W` yoki `Super + Q` | Oynani yopish |
| `Ctrl + Alt + Delete` | Barcha oynalarni yopish |
| `Super + F` | To'liq ekran |
| `Super + Alt + F` | To'liq kenglik, yuqori panelni saqlab qolgan holda |
| `Super + Ctrl + F` | Oyna ichida to'liq ekran (YouTube uchun yaxshi!) |

Agar `Super` ni bosib turib sichqoncha bilan oynani bossangiz, uning qayerda turishini qayta tartibga solishingiz mumkin bo'ladi. Agar `Super` ni bosib turib sichqonchaning o'ng tugmasini ishlatsangiz, oynaning o'lchamini erkin o'zgartirishingiz mumkin.

### Bir nechta monitor

Bir nechta monitor bilan, har bir monitorning o'z 1 dan 10 gacha ish maydonlari bor, va har bir monitorning yuqori paneli uning o'z ish maydonlarini va hozir ko'rsatayotganini ko'rsatadi.

- `Super + 2` turgan monitoringizning ikkinchi ish maydoniga o'tadi.
- `Super + Tab` turgan monitoringizdagi ish maydonlari bo'ylab aylanib o'tadi.
- `Super + Shift + Ctrl + Arrows` turgan oynangizni o'sha yo'nalishdagi monitorga, u ko'rsatayotgan ish maydoniga ko'chiradi.
- `Super + Shift + Alt + Arrows` turgan ish maydoningizni o'sha yo'nalishdagi monitorga ko'chiradi, u yerda agar bo'sh bo'lsa xuddi shu raqamni oladi.

Monitor uzilganda ish maydonlarini saqlab qoladi: ular boshqa ekrannikiga qo'shiladi, unda allaqachon borlarining ketidan raqamlanadi, va monitor qaytganda eski raqamlari ostiga qaytadi.

### Dwindle vs scrolling joylashuvi

Omarchy'ning standart joylashuvi dwindle deb ataladi. U bitta ish maydonida ochgan barcha oynalaringizni har doim ko'rinadigan qilib saqlaydi, hatto ularni kichraytirishga to'g'ri kelsa ham.

![Bitta ish maydonini bo'lishadigan uchta oyna bilan dwindle joylashuvi](images/navigation-dwindle-layout.webp)

Lekin ish maydonini scrolling joylashuviga aylantirishni ham tanlashingiz mumkin, bunda oynalar displeyning ko'rinadigan chetidan tashqarida yonma-yon tiziladi. Yoki uni floating qilishingiz mumkin, bunda oynalar erkin bir-birini bosib qoladi va ularni o'zingiz joylashtirasiz.

![Ikkita to'liq balandlikdagi oyna va ish maydoni joylashuvi scrolling ga o'rnatilgani haqida xabar bilan scrolling joylashuvi](images/navigation-scrolling-layout.webp)

`Super + L` ni bosish bitta ish maydonini floating qiladi, yana bosish uni scrolling qiladi, va uchinchi bosish uni dwindle ga qaytaradi. `Super + Alt + L` ularni boshqa yo'nalishda aylanib o'tadi.

Yuqori panel turgan ish maydoningizni uning joylashuvi bilan belgilaydi: dwindle uchun kvadrat, floating uchun uchburchak, va scrolling uchun doira. O'sha belgini bosish ham joylashuvni aylantiradi, va shunday tugmasi bor noutbuklardagi display tugmasi ham shunday qiladi.

Tanlov har bir ish maydoni uchun alohida, va u saqlanib qoladi. Shunday qilib, 1-ish maydonini brauzer uchun dwindle da, 2-ish maydonini kod uchun scrolling da saqlashingiz mumkin, va ular qayta ishga tushirilgandan keyin ham shunday qaytadi.

Baribir suzadigan oyna (`Super + T` bilan chiqarib olganingiz, yoki har doim floating bo'lib ochiladigan ilova) ish maydoni plitka tartibiga qaytganda ham suzishda davom etadi.

### Standart joylashuv

Yangi ish maydonlari, va `Super + L` bilan o'z joylashuvini bermaganlaringiz, standart joylashuvdan foydalanadi. Uni _Tashqi ko'rinish > Ish maydoni joylashuvi_ ostida tanlang: Tiling, Floating, yoki Scrolling. `omarchy hyprland workspace layout default scrolling` uni terminaldan o'rnatadi.

Standartni o'zgartirish oynasiz har bir ish maydonini unga qayta o'rnatadi, oynasi bor ish maydoni esa bor joylashuvini saqlaydi. Dokka kichraytirilgan oyna hali ham u tark etgan ish maydonidagi oyna hisoblanadi.

### Suzuvchi ish maydonlari

Suzuvchi ish maydoni an'anaviy ish stoli kabi ishlaydi: oynalar bir-birini bosib qoladi, va ularni o'zingiz ko'chirib o'lchamini o'zgartirasiz. Har bir oyna mavzuingiz ranglaridagi sarlavha panelini oladi, kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari bilan.

![Har biri sarlavha paneli va kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari bilan bir-birini bosib qolgan oynalar bilan suzuvchi ish maydoni](images/navigation-floating-workspace.webp)

- Oldinga chiqarish uchun oynani bosing.
- Uning o'lchamini istalgan chet yoki burchakdan o'zgartiring.
- Yuqori panelni ko'rinadigan qilib saqlagan holda oynani kattalashtirish uchun sarlavha panelini ikki marta bosing, va eski o'lchamini qaytarish uchun yana ikki marta bosing.
- `Super + M` fokusdagi oynani ham kichraytiradi. Kichraytirilgan oyna dokda kutadi; uni qaytarish uchun ilovasini bosing.

Chrome va boshqa Chromium asosidagi brauzerlar xuddi shu sarlavha panelini oladi, chunki Omarchy ularni tizim sarlavha panelidan foydalanishga o'rnatadi. O'z ramkasiga qaytarilgan brauzer sarlavha panelini o'tkazib yuboradi va o'rniga o'z sarlavhasidan foydalanadi; `Super + Alt + F` uni kattalashtiradi, va `Super + M` uni kichraytiradi.

### Dok

Har bir ish maydonida dok bor, mahkamlangan ilovalaringiz, ishlayotgan hamma narsa, va har bir ilovaning panjarasini ochadigan ilovalar tugmasi bilan. `Super + Alt + Space` va Omarchy menyusidagi _Ilovalar_ ham o'sha panjarani ochadi. Dok ish maydoni bo'sh bo'lganda tashqarida qoladi, va ish maydonida oyna bo'lishi bilan ko'rsatkich uning chetiga yetguncha yashirinadi. To'liq ekranli oyna uni butunlay yashiradi.

![Ikkita plitka qilingan oyna, fayl menejeri va Neovim ustida ko'rsatilgan dok](images/navigation-dock-windows.webp)

![Qidiruv maydoni va har bir o'rnatilgan ilova uchun belgi bilan ilovalar panjarasi](images/navigation-apps-grid.webp)

| Buni qiling | Buning uchun |
| --- | --- |
| Ilovani bosing | Uni ochish, yoki oynasini oldinga chiqarish uchun. Uning oynalari bo'ylab aylanish uchun yana bosing |
| Ilovani o'rta tugma bilan bosing | Yangi oyna ochish uchun |
| Ilovani o'ng tugma bilan bosing | Uni dokda saqlash, undan chiqarish, yoki undan chiqish uchun |
| Belgini dok bo'ylab sudrab boring | Uni ko'chirish uchun. Ishlayotgan ilovani boshqalar orasiga sudrab kirish uni o'sha yerda saqlaydi |
| Ilovalar tugmasini ekranning boshqa cheti tomon sudrab boring | Dokni o'sha yerga ko'chirish uchun |
| Ilovalar tugmasini o'ng tugma bilan bosing | _Joylashuv_, _Tartib_, _Ko'rinish_ va _Fon_ ni o'rnatish uchun |
| Panjaradagi ilovani o'ng tugma bilan bosing, yoki `Delete` ni bosing | Uni o'chirib tashlash uchun |

Bir nechta ilovalar bosishga boshqacha javob beradi. Files faqat turgan ish maydoningizdan oynani qaytaradi va aks holda yangisini ochadi. Terminal va Agent har doim boshqa oyna ishga tushiradi, garchi kichraytirilgan oyna birinchi bo'lib qaytsa ham. Dokda saqlagan ilovalaringiz ular ishlamayotgan vaqtda xira bo'ladi.

Ilovalar tugmasining menyusi, Omarchy menyusidagi _Tashqi ko'rinish_, va terminaldagi buyruqlar hammasi xuddi shu sozlamalarni o'zgartiradi:

| Sozlama | U nima qiladi | Omarchy menyusida | Terminaldan |
| --- | --- | --- | --- |
| _Joylashuv_ | Dok o'tiradigan ekran chetini tanlaydi | _Tashqi ko'rinish > Dok > Dok joylashuvi_ | `omarchy dock position left` |
| _Tartib_ | [standart joylashuv](#the-default-layout) ni o'rnatadi | _Tashqi ko'rinish > Ish maydoni joylashuvi_ | `omarchy hyprland workspace layout default scrolling` |
| _Ko'rinish_ | Dokni har doim yoqiq saqlaydi, birinchi ilova uni yashirishiga sabab bo'ladi, yoki uni har doim yashirin saqlaydi | _Tashqi ko'rinish > Dok > Dok ko'rinishi_ | `omarchy dock visibility always` |
| _Fon_ | Belgilarni har doim _Glassy_ yoki _Clear_ qilib saqlaydi | _Tashqi ko'rinish > Dok > Dok foni_ | `omarchy dock background glassy` |

Agar fon o'rnatmasangiz, belgilar bo'sh ish maydonida yalang'och turadi, va ish maydonida oyna bo'lishi bilan orqasidagi hamma narsani xiralashtiradigan shishasimon tokchada turadi.

Dokni o'chirish uchun _Tashqi ko'rinish > Dok > Dok ko'rinishi > Dokni o'chirish_ yoki `omarchy dock visibility off` dan foydalaning.

### Oynalarni guruhlash

Guruh — bitta plitkani bo'lishadigan bir nechta oyna, yorliqlar kabi. Oynalarni `Super + G` yordamida guruhlaysiz. Guruhga kirganingizdan keyin, u faol bo'lganda ishga tushirgan har bir oynangiz guruhga tegishli bo'ladi. Bu guruhlangan oynalar o'rtasida `Super + Ctrl + Arrow Left/Right` yordamida harakatlanishingiz mumkin, yoki tartib bilan guruhlangan oynalarga to'g'ridan-to'g'ri o'tish uchun `Super + Alt + 1/2/3/4` dan foydalanishingiz mumkin.

Oynani `Super + Alt + G` bilan guruhdan chiqarishingiz mumkin, yoki yana `Super + G` ni bosib butun guruhni tarqatib yuborishingiz mumkin. Nihoyat, guruh tashqarisidagi oynalarni `Super + Alt + Arrows` bilan uning ichiga ko'chirishingiz mumkin.

### Oynalarni chiqarib olish

Oynani `Super + O` bilan uning ish maydoni taqsimotidan chiqarib olishingiz mumkin. Bu uni qaysi ish maydoniga borsangiz ham sizni kuzatib boradigan suzuvchi oyna sifatida mahkamlaydi. Video pleyerlar va shunga o'xshashlar uchun ajoyib.

![Ikkita plitka qilingan oyna ustida chiqarib olingan va suzayotgan activity monitor](images/navigation-popped-window.webp)

### Scratchpad ish maydoni

Hozir turgan ish maydoningizning ustiga qoplanadigan maxsus to'liq o'lchamli scratchpad ish maydoni bor. Undagi narsalarga `Super + S` yordamida kirasiz, va u yerga oynalarni `Super + Alt + S` yordamida joylashtirasiz.

U hozirgi ish maydonini tark etmasdan tezda ishlatmoqchi bo'lgan boshqaruv elementlari yoki terminal uchun yaxshi ishlaydi.

### Quake konsoli

Nihoyat, hozir turgan ish maydoningiz ustiga tushadigan yarim balandlikdagi Quake konsoli bor. Uni `Super + the key above Tab` bilan yoqib-o'chiring (US tartiblarida grave), va u yerga oynani `Super + Shift + the key above Tab` yordamida joylashtiring.

U birinchi marta ochilganda, standart [agent](32-ai.md) ingizni ishga tushiradi, yoki hali tanlamagan bo'lsangiz birini tanlashingizni so'raydi. Konsol bitta oynani ushlab turganda, u ekranni qoplamasdan markazlashtirilgan panel sifatida tushadi. Unga ikkinchi ilovani qo'ying va u to'liq kenglikka qaytadi, shunda ikkalasiga yonma-yon o'tirish uchun joy bo'ladi.

Oynani scratchpad yoki konsoldan chiqarish uchun uni `Super + Shift + 1` kabi narsa bilan to'g'ridan-to'g'ri boshqa ish maydoniga yuboring.

### Bunga ko'nikish kerak bo'ladi!

Ish stolingizda shunday harakatlanishga ko'nikish biroz vaqt oladi, lekin ko'nikkaningizdan keyin an'anaviy sichqoncha bilan boshqariladigan ish stoli tajribasiga qaytish qiyin bo'ladi!
