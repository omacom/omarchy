# Derazalar va ish maydonlari

Omarchy — bu plitka tartibidagi ish stoli: derazalar bir-birini bosib qolish o'rniga ekranni to'ldirib joylashadi, va siz ular o'rtasida hamda ish maydonlari (virtual ish stollari) o'rtasida klaviaturadan harakatlanasiz. Omarchy'da hamma narsa klaviatura orqali bo'ladi. _HAMMA NARSA!_

Buni o'rganishning eng tez yo'li — Omi sizga ko'rsatishiga qo'yib berish: Omarchy menyusida _O'rganish > Omi bilan sayohat_ ni tanlang, yoki yangi o'rnatishda keladigan bildirishnomani bosing. U bir nechta ilovani ochadi, ularni u yoq-bu yoqqa ko'chiradi, keyin tezkor tugmalarni o'zingiz sinab ko'rishingizga imkon beradi. Bu bir-ikki daqiqa oladi, ovozingiz o'chirilgan bo'lsa uni yoqadi, va `Super + D` bilan tugaydi.

Tizim birinchi marta ishga tushganda, sizga yuqori panel va dok bilan bo'sh ish maydoni chiqadi, va siz dokdagi ilovani yoki yuqori paneldagi Omarchy logotipini bosishingiz mumkin. Lekin tez yo'li — `Super + Space` ni bosib Omarchy menyusini ochish, va shu yerdan deyarli hamma narsani qila olasiz.

![Yuqorida yuqori panel va pastda mahkamlangan ilovalar doki bilan bo'sh ish maydoni](images/navigation-dock.webp)

Lekin Omarchy menyusi hatto ko'pincha tizimni boshqarishning asosiy usuli bo'lishi ham mo'ljallanmagan. Bundan ham tezroq qila olasiz! Eng muhim ilovalarning barchasi to'g'ridan-to'g'ri alohida tezkor tugmalarga bog'langan. Terminalni `Super + Return` bilan, brauzerni esa `Super + Shift + Return` bilan ishga tushirasiz. Birin-ketin qilib ko'ring, shunda Hyprland plitka tartibining sehrini ko'rasiz:

![Brauzer va terminal yonma-yon plitka qilib joylashtirilgan](images/navigation-browser-terminal.webp)

Keyin `Super + J` ni bosib ularni yonma-yon o'rniga birini ikkinchisining ustiga taxlashingiz mumkin:

![Brauzer terminalning ustiga taxlangan](images/navigation-stacked.webp)

`Super + J` ni yana bosing, ular yonma-yon holatiga qaytadi. Keyin brauzerda turgan holda `Super + Shift + Arrow Right` ni bosib derazalarni almashtirib ko'ring.

Endi `Super + Shift + T` ni bosib Activity Monitor ni ishga tushirib ko'ring. Bu suzuvchi deraza bo'lib chiqadi, sudrash uchun sarlavha paneli va kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari bilan. Har bir suzuvchi deraza, qayerda bo'lmasin, shunday panel oladi. Uni plitka tugmasi yoki `Super + T` bilan plitka qilishingiz mumkin (va yana shu tugmani bossangiz yana suzuvchi bo'ladi, chunki plitka qilingan derazada sarlavha paneli bo'lmaydi). Endi `Super + Shift + F` ni bosib fayl menejerini oching. Sizda chiroyli to'rt tomonlama tartib hosil bo'ladi:

![To'rtta plitka qilingan deraza: brauzer, terminal, faoliyat monitori va fayl menejeri](images/navigation-fourway-tiling.webp)

### Atrofda harakatlanish

Bular siz kun bo'yi ishlatadigan tezkor tugmalar. To'liq ro'yxat [tezkor tugmalar](10-hotkeys.md) da, va `Super + K` uni ekranda ko'rsatadi.

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Arrow` | Fokusni shu yo'nalishdagi derazaga ko'chirish. Kursor uning o'rtasiga o'tadi, va ekran chetida fokus shu tomondagi monitorga o'tib ketadi |
| `Super + Shift + Arrow` | Derazani shu yo'nalishdagi deraza bilan almashtirish |
| `Super + 2` | Ikkinchi ish maydoniga o'tish |
| `Super + Shift + 2` | Fokusdagi derazani ikkinchi ish maydoniga ko'chirish (`Super + Shift + 1` uni qaytaradi) |
| `Super + Shift + Alt + 2` | Fokusdagi derazani unga o'tmasdan ikkinchi ish maydoniga ko'chirish |
| `Super + W` yoki `Super + Q` | Derazani yopish |
| `Ctrl + Alt + Delete` | Barcha derazalarni yopish |
| `Super + F` | To'liq ekran |
| `Super + Alt + F` | Yuqori panelni saqlab, to'liq kenglik |
| `Super + Ctrl + F` | Deraza ichida to'liq ekran (YouTube uchun yaxshi!) |

Agar `Super` ni bosib turib sichqoncha bilan derazani bossangiz, uning qayerda turishini qayta tartiblashingiz mumkin bo'ladi. Agar `Super` ni bosib turib sichqonchaning o'ng tugmasini ishlatsangiz, derazani erkin o'lchamini o'zgartira olasiz.

### Bittadan ortiq monitor

Bittadan ortiq monitor bo'lsa, har bir monitorda o'zining 1 dan 10 gacha ish maydonlari bo'ladi, va har bir monitorning yuqori paneli uning ish maydonlarini va ko'rsatayotganini ko'rsatadi.

- `Super + 2` siz turgan monitorning ikkinchi ish maydoniga o'tadi.
- `Super + Tab` siz turgan monitordagi ish maydonlari bo'ylab aylanadi.
- `Super + Shift + Ctrl + Arrows` siz turgan derazani shu yo'nalishdagi monitorga, u ko'rsatayotgan ish maydoniga ko'chiradi.
- `Super + Shift + Alt + Arrows` siz turgan ish maydonini shu yo'nalishdagi monitorga ko'chiradi, u yerda bo'sh bo'lsa shu raqamni oladi.

Monitor uzilganda ham o'z ish maydonlarini saqlab qoladi: ular boshqa ekrannikiga qo'shiladi, unda borlaridan keyingi raqamlar bilan, va monitor qaytganda eski raqamlari ostiga qaytadi.

### Dwindle va scrolling tartibi

Omarchy'ning standart tartibi dwindle deb ataladi. U bitta ish maydonida ochgan derazalaringizning barchasini har doim ko'rinadigan qilib saqlaydi, hatto ularni kichraytirishga to'g'ri kelsa ham.

![Bitta ish maydonini bo'lishgan uchta deraza bilan dwindle tartibi](images/navigation-dwindle-layout.webp)

Lekin ish maydonini scrolling tartibiga ham aylantirishni tanlashingiz mumkin, bunda derazalar yonma-yon, displeyning ko'rinadigan chetidan tashqariga tiziladi. Yoki uni floating qilishingiz mumkin, bunda derazalar erkin bir-birini bosib qoladi va ularni o'zingiz joylashtirasiz.

![To'liq balandlikdagi ikkita deraza va ish maydoni tartibi scrolling deb o'rnatilgani haqidagi bildirishnoma bilan scrolling tartibi](images/navigation-scrolling-layout.webp)

`Super + L` ni bosish bitta ish maydonini floating qiladi, yana bosish uni scrolling qiladi, va uchinchi marta bosish uni dwindle ga qaytaradi. `Super + Alt + L` ularni boshqa tomondan o'tadi.

Yuqori panel siz turgan ish maydonini uning tartibi bilan belgilaydi: dwindle uchun kvadrat, floating uchun uchburchak, va scrolling uchun doira. Shu belgini bosish ham tartibni aylantiradi, noutbuklarda bor bo'lsa displey tugmasi ham shunday qiladi.

Tanlov har bir ish maydoni uchun, va u saqlanib qoladi. Shunday qilib, 1-ish maydonini ko'rish uchun dwindle da, 2-ish maydonini kod uchun scrolling da saqlashingiz mumkin, va ular qayta ishga tushgandan keyin ham shunday qaytadi.

Baribir suzadigan deraza (`Super + T` bilan chiqarib olganingiz, yoki har doim suzuvchi bo'lib ochiladigan ilova) ish maydoni plitka tartibiga qaytganda ham suzishda qoladi.

### Standart tartib

Yangi ish maydonlari, va `Super + L` bilan o'z tartibini bermaganlaringizning barchasi standart tartibdan foydalanadi. Uni _Tashqi ko'rinish > Ish maydoni tartibi_ ostida tanlang: Tiling, Floating, yoki Scrolling. `omarchy hyprland workspace layout default scrolling` uni terminaldan o'rnatadi.

Standartni o'zgartirish derazasi yo'q har bir ish maydonini unga qaytaradi, derazasi bor ish maydoni esa o'zidagi tartibni saqlaydi. Dokka kichraytirilgan deraza ham u tark etgan ish maydonidagi deraza deb hisoblanadi.

### Suzuvchi ish maydonlari

Suzuvchi ish maydoni an'anaviy ish stoli kabi ishlaydi: derazalar bir-birini bosib qoladi, va ularni o'zingiz ko'chirib o'lchamini o'zgartirasiz. Har bir deraza mavzuingiz ranglaridagi sarlavha panelini oladi, kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari bilan.

![Bir-birini bosib qolgan derazalar bilan suzuvchi ish maydoni, har birida sarlavha paneli va kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari](images/navigation-floating-workspace.webp)

- Derazani oldinga chiqarish uchun uni bosing.
- Uni har qanday chet yoki burchakdan o'lchamini o'zgartiring.
- Yuqori panelni ko'rinishda saqlab derazani kattalashtirish uchun sarlavha panelini ikki marta bosing, va eski o'lchamini qaytarish uchun yana bosing.
- `Super + M` ham fokusdagi derazani kichraytiradi. Kichraytirilgan deraza dokda kutadi; uni qaytarish uchun ilovasini bosing.

Chrome va boshqa Chromium asosidagi brauzerlar ham shu sarlavha panelini oladi, chunki Omarchy ularni tizim sarlavha panelidan foydalanishga o'rnatadi. O'z ramkasiga qaytarib qo'ygan brauzeringiz sarlavha panelini o'tkazib yuboradi va o'rniga o'z sarlavhasidan foydalanadi; `Super + Alt + F` uni kattalashtiradi, va `Super + M` uni kichraytiradi.

### Dok

Har bir ish maydonida dok bor, mahkamlangan ilovalaringiz, ishlayotgan hamma narsa, va har bir ilovaning panjarasini ochadigan ilovalar tugmasi bilan. `Super + Alt + Space` va Omarchy menyusidagi _Ilovalar_ ham shu panjarani ochadi. Ish maydoni bo'sh paytda dok tashqarida turadi, va ish maydonida deraza paydo bo'lgach, u ko'rsatgich chetiga yetguncha yashirinadi. To'liq ekranli deraza uni butunlay yashiradi.

![Ikkita plitka qilingan deraza ustida ko'rsatilgan dok, fayl menejeri va Neovim](images/navigation-dock-windows.webp)

![Qidiruv maydoni va o'rnatilgan har bir ilova uchun belgi bilan ilovalar panjarasi](images/navigation-apps-grid.webp)

| Buni qiling | Maqsad |
| --- | --- |
| Ilovani bosing | Uni ochish, yoki uning derazasini oldinga chiqarish. Uning derazalari bo'ylab aylanish uchun yana bosing |
| Ilovani o'rta tugma bilan bosing | Yangi deraza ochish |
| Ilovani o'ng tugma bilan bosing | Uni dokda saqlash, undan chiqarish, yoki undan chiqish |
| Belgini dok bo'ylab sudrab boring | Uni ko'chirish. Ishlayotgan ilovani boshqalar orasiga sudrab kirish uni u yerda saqlaydi |
| Ilovalar tugmasini ekranning boshqa chetiga tomon sudrab boring | Dokni u yerga ko'chirish |
| Ilovalar tugmasini o'ng tugma bilan bosing | _Joylashuv_, _Tartib_, _Ko'rinish_, va _Fon_ ni o'rnatish |
| Panjaradagi ilovani o'ng tugma bilan bosing, yoki `Delete` ni bosing | Uni o'chirib tashlash |

Bir nechta ilova bosishga boshqacha javob beradi. Files faqat siz turgan ish maydonidan derazani qaytaradi va aks holda yangisini ochadi. Terminal va Agent har doim boshqa deraza ochadi, lekin kichraytirilgan deraza avval qaytadi. Dokda saqlagan ilovalaringiz ishlamayotgan paytda xira ko'rinadi.

Ilovalar tugmasining menyusi, Omarchy menyusidagi _Tashqi ko'rinish_, va terminaldagi buyruqlar barchasi bir xil sozlamalarni o'zgartiradi:

| Sozlama | Nima qiladi | Omarchy menyusida | Terminaldan |
| --- | --- | --- | --- |
| _Joylashuv_ | Dok o'tiradigan ekran chetini tanlaydi | _Tashqi ko'rinish > Dok > Joylashuv_ | `omarchy dock position left` |
| _Tartib_ | [standart tartib](#the-default-layout) ni o'rnatadi | _Tashqi ko'rinish > Ish maydoni tartibi_ | `omarchy hyprland workspace layout default scrolling` |
| _Ko'rinish_ | Dokni har doim yoniq saqlaydi, birinchi ilova uni yashiradi, yoki uni har doim yashirin saqlaydi | _Tashqi ko'rinish > Dok > Ko'rinish_ | `omarchy dock visibility always` |
| _Fon_ | Belgilarni _Glassy_ yoki _Clear_ har doim saqlaydi | _Tashqi ko'rinish > Dok > Fon_ | `omarchy dock background glassy` |

Agar fon o'rnatmasangiz, belgilar bo'sh ish maydonida yalang'och turadi, va ish maydonida deraza paydo bo'lgach ularning orqasidagi narsani xiralashtiradigan shishasimon tokchada turadi.

Dokni o'chirish uchun _Tashqi ko'rinish > Dok > Ko'rinish > O'chirish_ yoki `omarchy dock visibility off` dan foydalaning. Keyin u faqat deraza kichraytirilganda chiqadi, shunda shu derazani qaytara olasiz, agar panelda [derazalar ro'yxati yoki menyu paneli](09-the-top-bar.md#a-taskbar-or-a-menu-bar) bo'lmasa.

### Ish stoli belgilari

Ish stoli kelganida yalang'och. _Tashqi ko'rinish > Ish stoli belgilari_ uning chap yoki o'ng tomoniga belgilar qo'yadi, kompyuteringiz, uy papkasi, hujjatlar, disk, tarmoq, brauzer, terminal, sozlamalar va chiqindi qutisi uchun. Ochish uchun birini ikki marta bosing.

Faqat ularning ba'zilarini olish uchun, xohlaganlaringizni tartibda nomlang:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Derazalarni guruhlash

Guruh — bu bitta plitkani bo'lishgan bir nechta deraza, yorliqlar kabi. Derazalarni `Super + G` yordamida guruhlaysiz. Guruhga kirganingizdan keyin, shu faol paytda ishga tushirgan har bir derazangiz guruhga tegishli bo'ladi. Bu guruhlangan derazalar o'rtasida `Super + Ctrl + Arrow Left/Right` yordamida yoki tartibda guruhlangan derazalarga to'g'ridan-to'g'ri o'tish uchun `Super + Alt + 1/2/3/4` yordamida harakatlanishingiz mumkin.

Derazani `Super + Alt + G` bilan guruhdan chiqarishingiz yoki `Super + G` ni yana bosib butun guruhni tarqatishingiz mumkin. Nihoyat, guruhdan tashqaridagi derazalarni `Super + Alt + Arrows` bilan uning ichiga ko'chirishingiz mumkin.

### Derazalarni chiqarib qo'yish

Derazani `Super + O` bilan uning ish maydoni ajratmasidan chiqarib olishingiz mumkin. Bu uni qaysi ish maydoniga borsangiz ham siz bilan yuradigan suzuvchi deraza qilib mahkamlaydi. Video pleyerlar va shunga o'xshashlar uchun ajoyib.

![Chiqarib olingan va ikkita plitka qilingan deraza ustida suzayotgan faoliyat monitori](images/navigation-popped-window.webp)

### Scratchpad ish maydoni

Siz hozir turgan ish maydonining ustini qoplaydigan maxsus to'liq o'lchamli scratchpad ish maydoni bor. Undagi narsaga `Super + S` yordamida kirasiz, va u yerga derazalarni `Super + Alt + S` yordamida joylashtirasiz.

U hozirgi ish maydonini tark etmasdan tezda o'zaro ishlashni xohlaydigan boshqaruv elementlari yoki terminal uchun yaxshi ishlaydi.

### Quake konsoli

Nihoyat, siz hozir turgan ish maydonining ustiga tushadigan yarim balandlikdagi Quake konsoli bor. Uni `Super + the key above Tab` (AQSh tartiblarida grave) bilan almashtiring, va u yerga derazani `Super + Shift + the key above Tab` yordamida joylashtiring.

U birinchi marta ochilganda, terminalni ishga tushiradi. Agar u yerda standart [agent](32-ai.md) ingiz bo'lishini xohlasangiz, uni _Sozlash > Klaviatura > Qconsole_ ostida tanlang. Bu sozlama mavjud bo'lishidan oldin o'rnatilgan mashinalar siz o'zgartirguningizcha agent da qoladi.

Konsol bitta derazani saqlaganda, u ekranni qamrash o'rniga markazdagi panel bo'lib tushadi. Unga ikkinchi ilovani qo'ying, u to'liq kenglikka qaytadi, shunda ikkalasiga yonma-yon o'tirishga joy bo'ladi.

Derazani scratchpad dan ham, konsoldan ham ko'chirish uchun uni `Super + Shift + 1` kabi narsa bilan to'g'ridan-to'g'ri boshqa ish maydoniga yuboring.

### Ko'nikishga biroz vaqt kerak!

Ish stolingizda shunday harakatlanishga ko'nikish biroz vaqt oladi, lekin ko'nikkaningizdan keyin an'anaviy sichqoncha bilan boshqariladigan ish stoli tajribasiga qaytish qiyin bo'ladi!
