# Derazalar va ish maydonlari

Omarchy — bu plitkali ish stoli: derazalar bir-birining ustiga chiqib ketish o‘rniga ekranni to‘ldirib joylashadi, siz esa klaviatura yordamida ular orasida ham, ish maydonlari (virtual ish stollari) orasida ham harakatlanasiz. Omarchy’da hamma narsa klaviatura orqali bajariladi. _HAMMA NARSA!_

Tizim ilk marta ishga tushganda sizga yuqori panel va dok bilan birga bo‘sh ish maydoni chiqadi, siz dokdagi ilovani yoki yuqori paneldagi Omarchy logotipini bosishingiz mumkin. Lekin eng tezkor yo‘l — `Super + Space` tugmalarini bosib Omarchy menyusini ochish, shu yerdan deyarli hamma ishni qila olasiz.

![Yuqorida yuqori panel va pastda mahkamlangan ilovalar doki bilan bo‘sh ish maydoni](images/navigation-dock.webp)

Lekin Omarchy menyusi hatto tizimni boshqarishning asosiy usuli bo‘lish uchun ham mo‘ljallanmagan. Bundan ham tezroq ishlashingiz mumkin! Eng muhim ilovalarning barchasi to‘g‘ridan-to‘g‘ri alohida tezkor tugmalarga bog‘langan. Terminalni `Super + Return` bilan, brauzerni esa `Super + Shift + Return` bilan ishga tushirasiz. Birining ketidan ikkinchisini bajarib ko‘ring, shunda Hyprland plitkalashining sehrini ko‘rasiz:

![Brauzer va terminal yonma-yon plitkalangan](images/navigation-browser-terminal.webp)

Keyin `Super + J` tugmalarini bosib ularni yonma-yon emas, bir-birining ustiga taxlashingiz mumkin:

![Brauzer terminalning ustiga taxlangan](images/navigation-stacked.webp)

Ularni yonma-yon holatga qaytarish uchun yana `Super + J` tugmalarini bosing. Keyin brauzerda turgan holda `Super + Shift + Arrow Right` tugmalarini bosib derazalarni almashtirib ko‘ring.

Endi Activity Monitor’ni ishga tushirish uchun `Super + Shift + T` tugmalarini bosing. U suzuvchi deraza sifatida paydo bo‘ladi, sudrash uchun sarlavha paneli va uni kichraytirish, kattalashtirish, plitkalash hamda yopish tugmalari bo‘ladi. Har bir suzuvchi deraza, qayerda bo‘lishidan qat’i nazar, shunday panelga ega bo‘ladi. Uni plitkalash tugmasi yoki `Super + T` yordamida plitkalashingiz mumkin (plitkalangan derazada sarlavha paneli bo‘lmagani uchun, uni yana suzuvchi qilish uchun shu tugmani yana bosing). Endi fayl menejerini ochish uchun `Super + Shift + F` tugmalarini bosing. Sizda chiroyli to‘rt tomonlama tartib hosil bo‘ladi:

![To‘rtta plitkalangan deraza: brauzer, terminal, activity monitor va fayl menejeri](images/navigation-fourway-tiling.webp)

### Harakatlanish

Bular kun bo‘yi ishlatadigan tezkor tugmalaringiz. To‘liq ro‘yxat [tezkor tugmalar](10-hotkeys.md) sahifasida bor, `Super + K` esa uni ekranda ko‘rsatadi.

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Arrow` | Fokusni shu yo‘nalishdagi derazaga o‘tkazish. Kursor uning markaziga o‘tadi, ekran chetida esa fokus shu tomondagi monitorga o‘tib ketadi |
| `Super + Shift + Arrow` | Derazani shu yo‘nalishdagi deraza bilan almashtirish |
| `Super + 2` | Ikkinchi ish maydoniga o‘tish |
| `Super + Shift + 2` | Fokusdagi derazani ikkinchi ish maydoniga ko‘chirish (`Super + Shift + 1` uni orqaga ko‘chiradi) |
| `Super + Shift + Alt + 2` | Fokusdagi derazani ikkinchi ish maydoniga unga o‘tmasdan ko‘chirish |
| `Super + W` yoki `Super + Q` | Derazani yopish |
| `Ctrl + Alt + Delete` | Barcha derazalarni yopish |
| `Super + F` | To‘liq ekran |
| `Super + Alt + F` | Yuqori panelni saqlab qolgan holda to‘liq kenglik |
| `Super + Ctrl + F` | Deraza ichida to‘liq ekran (YouTube uchun yaxshi!) |

Agar `Super` tugmasini bosib turib sichqoncha bilan derazani bossangiz, uning qayerda turishini qayta tartiblashingiz mumkin bo‘ladi. Agar `Super` tugmasini bosib turib sichqonchaning o‘ng tugmasini ishlatsangiz, deraza o‘lchamini erkin o‘zgartira olasiz.

### Bir nechta monitor

Bir nechta monitor bo‘lganda, har bir monitorda o‘zining 1 dan 10 gacha ish maydonlari bo‘ladi, har bir monitorning yuqori paneli uning o‘z ish maydonlarini va hozir ko‘rsatayotganini ko‘rsatadi.

- `Super + 2` siz turgan monitorning ikkinchi ish maydoniga o‘tadi.
- `Super + Tab` siz turgan monitordagi ish maydonlarini birma-bir aylantiradi.
- `Super + Shift + Ctrl + Arrows` siz turgan derazani shu yo‘nalishdagi monitorga, u ko‘rsatayotgan ish maydoniga ko‘chiradi.
- `Super + Shift + Alt + Arrows` siz turgan ish maydonini shu yo‘nalishdagi monitorga ko‘chiradi, u yerda bo‘sh bo‘lsa xuddi shu raqamni oladi.

Monitor uzilganda o‘z ish maydonlarini saqlab qoladi: ular boshqa ekrannikilariga qo‘shiladi, unda allaqachon bor bo‘lganlaridan keyingi raqamlarni oladi va monitor qaytganda eski raqamlari ostiga qaytadi.

### Dwindle va scrolling tartibi

Omarchy’ning standart tartibi dwindle deb ataladi. U bitta ish maydonida ochgan barcha derazalaringizni doim ko‘rinib turadigan qiladi, hatto ularni kichraytirishga to‘g‘ri kelsa ham.

![Bitta ish maydonini uchta deraza bo‘lishib turgan dwindle tartibi](images/navigation-dwindle-layout.webp)

Lekin ish maydonini derazalar yonma-yon tizilib, displeyning ko‘rinadigan chetidan tashqariga chiqib ketadigan scrolling tartibiga ham aylantirishni tanlashingiz mumkin. Yoki uni derazalar erkin ustma-ust tushadigan va ularni o‘zingiz joylashtiradigan floating tartibiga aylantirishingiz mumkin.

![Ikki to‘liq balandlikdagi deraza va ish maydoni tartibi scrolling qilib belgilanganligi haqidagi xabarnoma bilan scrolling tartibi](images/navigation-scrolling-layout.webp)

`Super + L` tugmalarini bosish bitta ish maydonini floating qiladi, yana bosish uni scrolling qiladi, uchinchi marta bosish esa uni dwindle holatiga qaytaradi. `Super + Alt + L` ularni teskari yo‘nalishda aylantiradi.

Yuqori panel siz turgan ish maydonini uning tartibi bilan belgilaydi: dwindle uchun kvadrat, floating uchun uchburchak va scrolling uchun doira. Shu belgini bosish ham tartibni aylantiradi, bunday tugmasi bor noutbuklarda displey tugmasi ham shunday qiladi.

Tanlov har bir ish maydoni uchun alohida va saqlanib qoladi. Shunday qilib, 1-ish maydonini ko‘rish uchun dwindle’da, 2-ish maydonini kod uchun scrolling’da saqlashingiz mumkin, ular qayta ishga tushirilgandan keyin ham shunday qaytadi.

Baribir suzib yuradigan deraza (`Super + T` bilan chiqarib olganingiz yoki doim suzuvchi bo‘lib ochiladigan ilova) ish maydoni plitkalashga qaytganda ham suzuvchi bo‘lib qoladi.

### Standart tartib

Yangi ish maydonlari va `Super + L` bilan o‘z tartibini bermaganlaringiz standart tartibdan foydalanadi. Uni _Tashqi ko‘rinish > Ish maydoni tartibi_ ostidan tanlang: Tiling, Floating yoki Scrolling. `omarchy hyprland workspace layout default scrolling` uni terminaldan belgilaydi.

Standartni o‘zgartirish derazalari yo‘q har bir ish maydonini unga qaytaradi, derazalari bor ish maydoni esa o‘zidagi tartibni saqlab qoladi. Dokga kichraytirilgan deraza ham u tark etgan ish maydonidagi deraza sifatida hisoblanadi.

### Suzuvchi ish maydonlari

Suzuvchi ish maydoni an’anaviy ish stoli kabi ishlaydi: derazalar ustma-ust tushadi, ularni o‘zingiz ko‘chirasiz va o‘lchamini o‘zgartirasiz. Har bir deraza mavzuingiz ranglaridagi sarlavha paneliga, kichraytirish, kattalashtirish, plitkalash va yopish tugmalariga ega bo‘ladi.

![Har biri sarlavha paneli hamda kichraytirish, kattalashtirish, plitkalash va yopish tugmalariga ega ustma-ust derazalar bilan suzuvchi ish maydoni](images/navigation-floating-workspace.webp)

- Derazani oldinga chiqarish uchun uni bosing.
- Uning o‘lchamini istalgan chet yoki burchakdan o‘zgartiring.
- Yuqori panelni ko‘rinishda saqlab derazani kattalashtirish uchun sarlavha panelini ikki marta bosing, eski o‘lchamini qaytarish uchun yana shunday qiling.
- `Super + M` ham fokusdagi derazani kichraytiradi. Kichraytirilgan deraza dokda kutadi; uni qaytarish uchun ilovasini bosing.

Chrome va boshqa Chromium asosidagi brauzerlar ham xuddi shu sarlavha panelini oladi, chunki Omarchy ularni tizim sarlavha panelidan foydalanishga sozlaydi. O‘z ramkasiga qaytarib qo‘ygan brauzeringiz sarlavha panelini o‘tkazib yuboradi va o‘rniga o‘z sarlavhasidan foydalanadi; `Super + Alt + F` uni kattalashtiradi, `Super + M` esa kichraytiradi.

### Dok

Har bir ish maydonida dok bo‘ladi, unda mahkamlangan ilovalaringiz, ishlayotgan hamma narsa va har bir ilovaning panjarasini ochadigan ilovalar tugmasi joylashgan. `Super + Alt + Space` va Omarchy menyusidagi _Ilovalar_ ham shu panjarani ochadi. Ish maydoni bo‘sh bo‘lganda dok tashqarida turadi, ish maydonida deraza paydo bo‘lgach esa ko‘rsatkich uning chetiga yetguncha yashirinadi. To‘liq ekranli deraza uni butunlay yashiradi.

![Ikkita plitkalangan deraza, fayl menejeri va Neovim ustida ko‘rsatilgan dok](images/navigation-dock-windows.webp)

![Qidiruv maydoni va o‘rnatilgan har bir ilova uchun piktogramma bilan ilovalar panjarasi](images/navigation-apps-grid.webp)

| Buni bajaring | Maqsad |
| --- | --- |
| Ilovani bosish | Uni ochish yoki derazasini oldinga chiqarish. Uning derazalarini aylantirish uchun yana bosing |
| Ilovani o‘rta tugma bilan bosish | Yangi deraza ochish |
| Ilovani o‘ng tugma bilan bosish | Uni dokda saqlash, undan chiqarib tashlash yoki undan chiqish |
| Piktogrammani dok bo‘ylab sudrash | Uni ko‘chirish. Ishlayotgan ilovani boshqalar orasiga sudrab kirish uni o‘sha yerda saqlaydi |
| Ilovalar tugmasini ekranning boshqa cheti tomon sudrash | Dokni o‘sha yerga ko‘chirish |
| Ilovalar tugmasini o‘ng tugma bilan bosish | _Joylashuv_, _Tartib_, _Ko‘rinish_ va _Orqa fon_ ni belgilash |
| Panjaradagi ilovani o‘ng tugma bilan bosish yoki `Delete` tugmasini bosish | Uni o‘chirib tashlash |

Bir nechta ilova bosishga boshqacha javob beradi. Files faqat siz turgan ish maydonidan derazani qaytaradi, aks holda yangisini ochadi. Terminal va Agent doim boshqa deraza ochadi, lekin kichraytirilgan deraza avval qaytadi. Dokda saqlaydigan ilovalaringiz ishlamayotgan paytda xira ko‘rinadi.

Ilovalar tugmasining menyusi, Omarchy menyusidagi _Tashqi ko‘rinish_ va terminaldagi buyruqlar hammasi bir xil sozlamalarni o‘zgartiradi:

| Sozlama | Nima qiladi | Omarchy menyusida | Terminaldan |
| --- | --- | --- | --- |
| _Joylashuv_ | Dok joylashadigan ekran chetini tanlaydi | _Tashqi ko‘rinish > Dok > Joylashuv_ | `omarchy dock position left` |
| _Tartib_ | [Standart tartibni](#the-default-layout) belgilaydi | _Tashqi ko‘rinish > Ish maydoni tartibi_ | `omarchy hyprland workspace layout default scrolling` |
| _Ko‘rinish_ | Dokni doim yoqilgan holda saqlaydi, birinchi ilova uni yashiradi yoki doim yashirin holda saqlaydi | _Tashqi ko‘rinish > Dok > Ko‘rinish_ | `omarchy dock visibility always` |
| _Orqa fon_ | Piktogrammalarni doim _Glassy_ yoki _Clear_ holda saqlaydi | _Tashqi ko‘rinish > Dok > Orqa fon_ | `omarchy dock background glassy` |

Orqa fon belgilamasangiz, piktogrammalar bo‘sh ish maydonida yalang‘och turadi, ish maydonida deraza bo‘lgach esa orqasidagi narsalarni xiralashtiradigan shishasimon tokchada turadi.

Dokni o‘chirish uchun _Tashqi ko‘rinish > Dok > Ko‘rinish > O‘chirish_ yoki `omarchy dock visibility off` dan foydalaning.

### Ish stoli piktogrammalari

Ish stoli kelgan holida bo‘sh bo‘ladi. _Tashqi ko‘rinish > Ish stoli piktogrammalari_ uning chap yoki o‘ng tomoniga kompyuteringiz, uy papkangiz, hujjatlar, disk, tarmoq, brauzer, terminal, sozlamalar va chiqindi uchun piktogrammalarni joylashtiradi. Ochish uchun bittasini ikki marta bosing.

Faqat ulardan ba’zilariga ega bo‘lish uchun xohlaganlaringizni tartib bilan nomlang:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Derazalarni guruhlash

Guruh — bu bitta plitkani bo‘lishadigan bir nechta deraza, yorliqlar kabi. Derazalarni `Super + G` yordamida guruhlaysiz. Guruhga kirganingizdan keyin, u faol bo‘lgan paytda ishga tushirgan har bir derazangiz guruhga tegishli bo‘ladi. Bu guruhlangan derazalar orasida `Super + Ctrl + Arrow Left/Right` yordamida yoki tartib bo‘yicha guruhlangan derazalarga to‘g‘ridan-to‘g‘ri o‘tish uchun `Super + Alt + 1/2/3/4` yordamida harakatlanishingiz mumkin.

Derazani `Super + Alt + G` bilan guruhlashdan chiqarishingiz yoki `Super + G` tugmalarini yana bosib butun guruhni tarqatib yuborishingiz mumkin. Nihoyat, guruhdan tashqaridagi derazalarni `Super + Alt + Arrows` bilan uning ichiga ko‘chirishingiz mumkin.

### Derazalarni chiqarib olish

Derazani `Super + O` bilan uning ish maydonidagi joyidan chiqarib olishingiz mumkin. Bu uni qaysi ish maydoniga borsangiz ham siz bilan birga keladigan suzuvchi deraza sifatida mahkamlaydi. Video pleyerlar va shunga o‘xshashlar uchun ajoyib.

![Ikkita plitkalangan deraza ustida chiqarib olingan va suzib turgan activity monitor](images/navigation-popped-window.webp)

### Scratchpad ish maydoni

Hozir turgan ish maydoningiz ustiga qoplanadigan maxsus to‘liq o‘lchamli scratchpad ish maydoni bor. Undagi narsalarga `Super + S` yordamida kirasiz, derazalarni u yerga `Super + Alt + S` yordamida joylashtirasiz.

U joriy ish maydonini tark etmasdan tezda o‘zaro ishlashni xohlaydigan boshqaruv elementlari yoki terminal uchun yaxshi ishlaydi.

### Quake konsoli

Nihoyat, hozir turgan ish maydoningiz ustidan tushadigan yarim balandlikdagi Quake konsoli bor. Uni `Super + Tab ustidagi tugma` bilan yoqib-o‘chirasiz (AQSH tartiblarida grave), derazani u yerga `Super + Shift + Tab ustidagi tugma` yordamida joylashtirasiz.

U birinchi marta ochilganda terminalni ishga tushiradi. Agar u yerda standart [agent](32-ai.md) ingiz bo‘lishini afzal ko‘rsangiz, uni _Sozlash > Klaviatura > Qconsole_ ostidan tanlang. Bu sozlama mavjud bo‘lishidan oldin o‘rnatilgan mashinalar siz o‘zgartirmaguningizcha agentda qoladi.

Konsolda bitta deraza bo‘lganda, u ekranni qamrab olish o‘rniga markazlashgan panel sifatida tushadi. Unga ikkinchi ilovani qo‘ying, u to‘liq kenglikka qaytadi, shunda ikkalasiga yonma-yon o‘tirish uchun joy bo‘ladi.

Derazani scratchpad’dan ham, konsoldan ham ko‘chirish uchun uni `Super + Shift + 1` kabi tugmalar bilan to‘g‘ridan-to‘g‘ri boshqa ish maydoniga yuboring.

### Ko‘nikishga biroz vaqt ketadi!

Ish stolingizda bunday harakatlanishga ko‘nikish uchun biroz vaqt ketadi, lekin ko‘nikkaningizdan keyin an’anaviy sichqoncha bilan boshqariladigan ish stoli tajribasiga qaytish qiyin bo‘ladi!
