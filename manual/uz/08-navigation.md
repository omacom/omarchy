# Oynalar va ish maydonlari

Omarchy — plitkali ish stoli: oynalar bir-birining ustiga chiqib ketmasdan, ekranni to‘ldiradigan qilib joylashadi, siz esa ular orasida hamda ish maydonlari (virtual ish stollari) orasida klaviaturadan harakatlanasiz. Omarchy’da hamma narsa klaviatura orqali bajariladi. _HAMMA NARSA!_

Tizim birinchi marta ishga tushganda, siz yuqori panel va dok bilan bo‘sh ish maydonini olasiz, dokdagi ilovani yoki yuqori paneldagi Omarchy logotipini bosishingiz mumkin. Lekin tezkor usul — Omarchy menyusini ochish uchun `Super + Space` tugmalarini bosish, shu yerdan deyarli hamma narsani qila olasiz.

![Yuqorida yuqori panel va pastda mahkamlangan ilovalar doki bilan bo‘sh ish maydoni](images/navigation-dock.webp)

Lekin Omarchy menyusi hatto ko‘p vaqt davomida tizimni boshqarishning asosiy usuli bo‘lishi ham mo‘ljallanmagan. Bundan ham tezroq qilish mumkin! Eng muhim ilovalarning barchasi bevosita alohida tezkor tugmalarga biriktirilgan. Terminalni `Super + Return` bilan, brauzerni `Super + Shift + Return` bilan ishga tushirasiz. Birin-ketin qilib ko‘ring, Hyprland plitkalashining sehrini ko‘rasiz:

![Brauzer va terminal yonma-yon plitkalangan](images/navigation-browser-terminal.webp)

Keyin ularni yonma-yon emas, ustma-ust joylashtirish uchun `Super + J` tugmalarini bosishingiz mumkin:

![Brauzer terminalning ustiga joylashtirilgan](images/navigation-stacked.webp)

Ularni yonma-yon holatiga qaytarish uchun yana `Super + J` tugmalarini bosing. Keyin brauzerda turgan holda oynalarni almashtirish uchun `Super + Shift + Arrow Right` tugmalarini bosib ko‘ring.

Endi Activity Monitor’ni ishga tushirish uchun `Super + Shift + T` tugmalarini bosing. U suzuvchi oyna sifatida paydo bo‘ladi, sudrab yurish uchun sarlavha paneli hamda kichraytirish, kattalashtirish, plitkalash va yopish tugmalari bo‘ladi. Har bir suzuvchi oyna, qayerda bo‘lishidan qat’i nazar, shunday panel oladi. Uni plitkalash tugmasi yoki `Super + T` yordamida plitkalashingiz mumkin (yana bir marta bossangiz, yana suzuvchi bo‘ladi, chunki plitkalangan oynada sarlavha paneli bo‘lmaydi). Endi fayl menejerini ochish uchun `Super + Shift + F` tugmalarini bosing. Sizda chiroyli to‘rt tomonlama tartib hosil bo‘ladi:

![To‘rtta plitkalangan oyna: brauzer, terminal, activity monitor va fayl menejeri](images/navigation-fourway-tiling.webp)

### Atrofda harakatlanish

Bular siz kun bo‘yi ishlatadigan tezkor tugmalardir. To‘liq ro‘yxat [tezkor tugmalar](10-hotkeys.md) sahifasida, `Super + K` uni ekranda ko‘rsatadi.

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Arrow` | Fokusni shu yo‘nalishdagi oynaga o‘tkazish. Kursor uning markaziga o‘tadi, ekran chetida esa fokus shu tomondagi monitorga davom etadi |
| `Super + Shift + Arrow` | Oynani shu yo‘nalishdagi oyna bilan almashtirish |
| `Super + 2` | Ikkinchi ish maydoniga o‘tish |
| `Super + Shift + 2` | Fokusdagi oynani ikkinchi ish maydoniga ko‘chirish (`Super + Shift + 1` uni orqaga ko‘chiradi) |
| `Super + Shift + Alt + 2` | Fokusdagi oynani ikkinchi ish maydoniga o‘sha yerga o‘tmasdan ko‘chirish |
| `Super + W` yoki `Super + Q` | Oynani yopish |
| `Ctrl + Alt + Delete` | Barcha oynalarni yopish |
| `Super + F` | To‘liq ekran |
| `Super + Alt + F` | Yuqori panelni saqlagan holda to‘liq kenglik |
| `Super + Ctrl + F` | Oyna ichida to‘liq ekran (YouTube uchun yaxshi!) |

Agar `Super` tugmasini bosib turib, sichqoncha bilan oynani bossangiz, uning qayerda turishini qayta tartiblashingiz mumkin bo‘ladi. Agar `Super` tugmasini bosib turib, sichqonchaning o‘ng tugmasidan foydalansangiz, oynaning o‘lchamini erkin o‘zgartirishingiz mumkin.

### Bir nechta monitor

Bir nechta monitor bo‘lganda, har bir monitorda o‘zining 1 dan 10 gacha ish maydonlari bo‘ladi va har bir monitorning yuqori paneli o‘z ish maydonlarini hamda hozir ko‘rsatayotganini ko‘rsatadi.

- `Super + 2` siz turgan monitorning ikkinchi ish maydoniga o‘tadi.
- `Super + Tab` siz turgan monitordagi ish maydonlarini aylantirib o‘tadi.
- `Super + Shift + Ctrl + Arrows` siz turgan oynani shu yo‘nalishdagi monitorga, u ko‘rsatayotgan ish maydoniga ko‘chiradi.
- `Super + Shift + Alt + Arrows` siz turgan ish maydonini shu yo‘nalishdagi monitorga ko‘chiradi, u yerda bo‘sh bo‘lsa, xuddi shu raqamni oladi.

Monitor uzilganda o‘z ish maydonlarini saqlab qoladi: ular boshqa ekrannikiga qo‘shiladi, u yerda allaqachon borlarining ketidan raqamlanadi va monitor qaytganda eski raqamlari ostiga qaytadi.

### Dwindle va scrolling tartibi

Omarchy’ning standart tartibi dwindle deb ataladi. U bitta ish maydonida ochgan barcha oynalaringizni doim ko‘rinadigan qilib saqlaydi, buning uchun ularni kichraytirishga to‘g‘ri kelsa ham.

![Bitta ish maydonini uchta oyna bo‘lishgan dwindle tartibi](images/navigation-dwindle-layout.webp)

Lekin ish maydonini oynalar yonma-yon, ekranning ko‘rinadigan chetidan tashqarida tiziladigan scrolling tartibiga aylantirishni ham tanlashingiz mumkin. Yoki uni oynalar erkin ustma-ust tushadigan va ularni o‘zingiz joylashtiradigan floating tartibiga aylantirishingiz mumkin.

![Ikkita to‘liq balandlikdagi oyna va ish maydoni tartibi scrolling qilib belgilanganligi haqidagi xabar bilan scrolling tartibi](images/navigation-scrolling-layout.webp)

`Super + L` tugmalarini bosish bitta ish maydonini floating qiladi, yana bosish uni scrolling qiladi, uchinchi marta bosish esa dwindle holatiga qaytaradi. `Super + Alt + L` ularni teskari yo‘nalishda aylanib o‘tadi.

Yuqori panel siz turgan ish maydonini uning tartibi bilan belgilaydi: dwindle uchun kvadrat, floating uchun uchburchak va scrolling uchun doira. Shu belgini bosish ham tartibni aylantiradi, noutbuklarda mavjud bo‘lsa, display tugmasi ham shunday qiladi.

Tanlov har bir ish maydoni uchun alohida va saqlanib qoladi. Shunday qilib, 1-ish maydonini ko‘rish uchun dwindle’da, 2-ish maydonini kod uchun scrolling’da saqlashingiz mumkin va ular qayta ishga tushirilgandan keyin ham shunday qaytadi.

Baribir suzadigan oyna (`Super + T` bilan chiqarib olganingiz yoki har doim suzuvchi bo‘lib ochiladigan ilova) ish maydoni plitkalashga qaytganda ham suzishda davom etadi.

### Standart tartib

Yangi ish maydonlari hamda `Super + L` bilan o‘z tartibini bermaganlaringiz standart tartibdan foydalanadi. Uni _Tashqi ko‘rinish > Ish maydoni tartibi_ ostida tanlang: Tiling, Floating yoki Scrolling. `omarchy hyprland workspace layout default scrolling` uni terminaldan belgilaydi.

Standartni o‘zgartirish oynasiz har bir ish maydonini unga qaytaradi, oynasi bor ish maydoni esa o‘zidagi tartibni saqlab qoladi. Dokga kichraytirilgan oyna hali ham u tark etgan ish maydonidagi oyna hisoblanadi.

### Suzuvchi ish maydonlari

Suzuvchi ish maydoni an’anaviy ish stoli kabi ishlaydi: oynalar ustma-ust tushadi, ularni o‘zingiz ko‘chirasiz va o‘lchamini o‘zgartirasiz. Har bir oyna mavzuingiz ranglaridagi sarlavha panelini oladi, kichraytirish, kattalashtirish, plitkalash va yopish tugmalari bo‘ladi.

![Har birida sarlavha paneli hamda kichraytirish, kattalashtirish, plitkalash va yopish tugmalari bo‘lgan, ustma-ust tushgan oynalar bilan suzuvchi ish maydoni](images/navigation-floating-workspace.webp)

- Oynani oldinga chiqarish uchun uni bosing.
- Uning o‘lchamini istalgan chet yoki burchakdan o‘zgartiring.
- Yuqori panelni ko‘rinishda qoldirgan holda oynani kattalashtirish uchun sarlavha panelini ikki marta bosing, eski o‘lchamini qaytarish uchun yana ikki marta bosing.
- `Super + M` ham fokusdagi oynani kichraytiradi. Kichraytirilgan oyna dokda kutadi; uni qaytarish uchun ilovasini bosing.

Chrome va Chromium asosidagi boshqa brauzerlar xuddi shu sarlavha panelini oladi, chunki Omarchy ularni tizim sarlavha panelidan foydalanishga sozlaydi. O‘z ramkasiga qaytargan brauzeringiz sarlavha panelini o‘tkazib yuboradi va uning o‘rniga o‘z sarlavhasidan foydalanadi; `Super + Alt + F` uni kattalashtiradi, `Super + M` uni kichraytiradi.

### Dok

Har bir ish maydonida dok bo‘ladi, mahkamlangan ilovalaringiz, ishlayotganlarning barchasi va har bir ilovaning panjarasini ochadigan apps tugmasi bilan. `Super + Alt + Space` va Omarchy menyusidagi _Apps_ ham shu panjarani ochadi. Dok ish maydoni bo‘sh bo‘lganda tashqarida turadi, ish maydonida oyna bo‘lgach, ko‘rsatkich uning chetiga yetmaguncha yashirinadi. To‘liq ekranli oyna uni butunlay yashiradi.

![Ikkita plitkalangan oyna, fayl menejeri va Neovim ustida ko‘rsatilgan dok](images/navigation-dock-windows.webp)

![Qidiruv maydoni va o‘rnatilgan har bir ilova uchun piktogramma bilan apps panjarasi](images/navigation-apps-grid.webp)

| Buni qiling | Maqsad |
| --- | --- |
| Ilovani bosing | Uni ochish yoki oynasini oldinga chiqarish. Uning oynalari bo‘ylab aylanish uchun yana bosing |
| Ilovani o‘rta tugma bilan bosing | Yangi oyna ochish |
| Ilovani o‘ng tugma bilan bosing | Uni dokda saqlash, undan chiqarish yoki undan chiqish |
| Piktogrammani dok bo‘ylab sudrab boring | Uni ko‘chirish. Ishlayotgan ilovani boshqalar orasiga sudrab kirish uni o‘sha yerda saqlaydi |
| Apps tugmasini ekranning boshqa cheti tomon sudrab boring | Dokni o‘sha yerga ko‘chirish |
| Apps tugmasini o‘ng tugma bilan bosing | _Position_, _Layout_, _Visibility_ va _Background_ ni belgilash |
| Panjaradagi ilovani o‘ng tugma bilan bosing yoki `Delete` tugmasini bosing | Uni o‘chirib tashlash |

Ayrim ilovalar bosishga boshqacha javob beradi. Files faqat siz turgan ish maydonidan oynani qaytaradi, aks holda yangisini ochadi. Terminal va Agent har doim boshqa oyna ochadi, ammo kichraytirilgan oyna avval qaytadi. Dokda saqlagan ilovalaringiz ishlamayotgan paytda xira ko‘rinadi.

Apps tugmasining menyusi, Omarchy menyusidagi _Appearance_ va terminaldagi buyruqlar barchasi bir xil sozlamalarni o‘zgartiradi:

| Sozlama | Nima qiladi | Omarchy menyusida | Terminaldan |
| --- | --- | --- | --- |
| _Position_ | Dok turadigan ekran chetini tanlaydi | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | [Standart tartib](#the-default-layout)ni belgilaydi | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dokni har doim ochiq saqlaydi, birinchi ilova uni yashiradi yoki har doim yashirin saqlaydi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Piktogrammalarni har doim _Glassy_ yoki _Clear_ saqlaydi | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Agar fon belgilamasangiz, piktogrammalar bo‘sh ish maydonida yalang‘och turadi, ish maydonida oyna bo‘lgach esa ularning orqasidagi narsani xiralashtiradigan shishasimon javonda turadi.

Dokni o‘chirish uchun _Appearance > Dock > Visibility > Disable_ yoki `omarchy dock visibility off` dan foydalaning.

### Ish stoli piktogrammalari

Ish stoli kelishicha yalang‘och. _Appearance > Desktop Icons_ uning chap yoki o‘ng tomoniga kompyuteringiz, uy papkangiz, hujjatlar, disk, tarmoq, brauzer, terminal, sozlamalar va chiqindi uchun piktogrammalarni qo‘yadi. Uni ochish uchun ikki marta bosing.

Faqat ayrimlariga ega bo‘lish uchun, istaganlaringizni tartib bilan nomlang:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Oynalarni guruhlash

Guruh — yorliqlar kabi bitta plitkani bo‘lishadigan bir nechta oyna. Oynalarni `Super + G` yordamida guruhlaysiz. Guruhga kirganingizdan so‘ng, u faol bo‘lgan paytda ishga tushirgan har bir oynangiz guruhga tegishli bo‘ladi. Bu guruhlangan oynalar orasida `Super + Ctrl + Arrow Left/Right` yordamida yoki tartib bilan guruhlangan oynalarga bevosita o‘tish uchun `Super + Alt + 1/2/3/4` yordamida harakatlanishingiz mumkin.

Oynani `Super + Alt + G` bilan guruhdan chiqarishingiz yoki yana `Super + G` tugmalarini bosib, butun guruhni tarqatib yuborishingiz mumkin. Nihoyat, guruhdan tashqaridagi oynalarni `Super + Alt + Arrows` bilan uning ichiga ko‘chirishingiz mumkin.

### Oynalarni chiqarib olish

Oynani `Super + O` bilan ish maydonida ajratilgan joyidan chiqarib olishingiz mumkin. Bu uni qaysi ish maydoniga borsangiz ham siz bilan yuradigan suzuvchi oyna sifatida mahkamlaydi. Video pleyerlar va shunga o‘xshashlar uchun ajoyib.

![Ikkita plitkalangan oyna ustida chiqarib olingan va suzayotgan activity monitor](images/navigation-popped-window.webp)

### Scratchpad ish maydoni

Hozir turgan ish maydoningiz ustiga qoplanadigan maxsus to‘liq o‘lchamli scratchpad ish maydoni bor. Undagi narsalarga `Super + S` bilan kirasiz, oynalarni u yerga `Super + Alt + S` bilan joylashtirasiz.

U joriy ish maydonini tark etmasdan tez muloqot qilmoqchi bo‘lgan boshqaruv elementlari yoki terminal uchun yaxshi ishlaydi.

### Quake konsoli

Nihoyat, hozir turgan ish maydoningiz ustidan tushadigan yarim balandlikdagi Quake konsoli bor. Uni `Super + the key above Tab` bilan almashtiring (AQSH tartiblarida grave) va u yerga oynani `Super + Shift + the key above Tab` yordamida joylashtiring.

U birinchi marta ochilganda, standart [agent](32-ai.md)ingizni ishga tushiradi yoki hali tanlamagan bo‘lsangiz, bittasini tanlashingizni so‘raydi. Konsolda bitta oyna bo‘lsa, u ekranni qoplamasdan, markazlashgan panel sifatida tushadi. Unga ikkinchi ilovani qo‘ying, u to‘liq kenglikka qaytadi, shunda ikkalasiga yonma-yon o‘tirishga joy bo‘ladi.

Oynani scratchpad’dan ham, konsoldan ham ko‘chirish uchun uni `Super + Shift + 1` kabi tugmalar bilan bevosita boshqa ish maydoniga yuboring.

### Ko‘nikishga biroz vaqt ketadi!

Ish stolingizda shunday harakatlanishga ko‘nikish biroz vaqt oladi, lekin ko‘nikkaningizdan so‘ng, an’anaviy sichqoncha bilan boshqariladigan ish stoli tajribasiga qaytish qiyin bo‘ladi!
