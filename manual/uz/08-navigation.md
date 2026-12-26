# Derazalar va ish maydonlari

Omarchy — bu plitkali ish stoli: derazalar bir-birining ustiga chiqib yotmay, ekranni to‘ldirib joylashadi, siz esa ular orasida hamda ish maydonlari (virtual ish stollari) orasida klaviaturadan harakatlanasiz. Omarchy'da hamma narsa klaviatura orqali bajariladi. _HAMMA NARSA!_

Tizim birinchi marta ishga tushganda, siz yuqori panel va dock bilan bo‘sh ish maydonini olasiz, dock'dagi ilovani yoki yuqori paneldagi Omarchy logotipini bosishingiz mumkin. Lekin tezkor usul — `Super + Space` tugmalarini bosib Omarchy menyusini ochish, bu yerdan deyarli hamma ishni qila olasiz.

![Ustida yuqori panel va ostida mahkamlangan ilovalar dock'i bo‘lgan bo‘sh ish maydoni](images/navigation-dock.webp)

Lekin Omarchy menyusi hatto ko‘p vaqtda tizimni boshqarishning asosiy usuli bo‘lishi ham ko‘zda tutilmagan. Bundan ham tezroq qilish mumkin! Eng muhim ilovalarning barchasi alohida tezkor tugmalarga to‘g‘ridan-to‘g‘ri bog‘langan. Terminalni `Super + Return` bilan, brauzerni esa `Super + Shift + Return` bilan ishga tushirasiz. Birini ketidan ikkinchisini qilib ko‘ring, shunda Hyprland plitkalashining sehrini ko‘rasiz:

![Brauzer va terminal yonma-yon plitkalangan](images/navigation-browser-terminal.webp)

Keyin `Super + J` tugmalarini bosib, ularni yonma-yon emas, bir-birining ustiga taxlashingiz mumkin:

![Brauzer terminalning ustiga taxlangan](images/navigation-stacked.webp)

Ularni yonma-yon holatiga qaytarish uchun `Super + J` tugmalarini yana bosing. Keyin brauzerda turganingizda derazalarni almashtirish uchun `Super + Shift + Arrow Right` tugmalarini bosib ko‘ring.

Endi Activity Monitor'ni ishga tushirish uchun `Super + Shift + T` tugmalarini bosib ko‘ring. U suzuvchi deraza sifatida paydo bo‘ladi, sudrab yurish uchun sarlavha paneli va uni kichraytirish, kattalashtirish, plitkalash hamda yopish tugmalari bo‘ladi. Har bir suzuvchi deraza qayerda bo‘lishidan qat’i nazar shunday panelga ega bo‘ladi. Uni plitka tugmasi yoki `Super + T` yordamida plitkalashingiz mumkin (plitkalangan derazada sarlavha paneli bo‘lmagani uchun, uni yana suzuvchi qilish uchun yana shu tugmalarni bosing). Endi fayl menejerini ochish uchun `Super + Shift + F` tugmalarini bosing. Sizda chiroyli to‘rt tomonlama tuzilma hosil bo‘ladi:

![To‘rtta plitkalangan deraza: brauzer, terminal, activity monitor va fayl menejeri](images/navigation-fourway-tiling.webp)

### Harakatlanish

Bular kun bo‘yi ishlatadigan tezkor tugmalaringiz. To‘liq ro‘yxat [tezkor tugmalar](10-hotkeys.md) da bor, `Super + K` esa uni ekranda ko‘rsatadi.

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Arrow` | Fokusni shu yo‘nalishdagi derazaga o‘tkazadi. Kursor uning markaziga o‘tadi, ekranning chetida esa fokus shu tomondagi monitorga o‘tib ketadi |
| `Super + Shift + Arrow` | Derazani shu yo‘nalishdagi deraza bilan almashtiradi |
| `Super + 2` | Ikkinchi ish maydoniga o‘tadi |
| `Super + Shift + 2` | Fokuslangan derazani ikkinchi ish maydoniga ko‘chiradi (`Super + Shift + 1` uni orqaga ko‘chiradi) |
| `Super + Shift + Alt + 2` | Fokuslangan derazani unga o‘tmasdan ikkinchi ish maydoniga ko‘chiradi |
| `Super + W` yoki `Super + Q` | Derazani yopadi |
| `Ctrl + Alt + Delete` | Barcha derazalarni yopadi |
| `Super + F` | To‘liq ekran |
| `Super + Alt + F` | Yuqori panelni saqlab qolgan holda to‘liq kenglik |
| `Super + Ctrl + F` | Deraza ichida to‘liq ekran (YouTube uchun yaxshi!) |

Agar `Super` tugmasini bosib turib sichqoncha bilan derazani bossangiz, uning qayerda turishini qayta tartiblashingiz mumkin bo‘ladi. Agar `Super` tugmasini bosib turib sichqonchaning o‘ng tugmasidan foydalansangiz, derazaning o‘lchamini erkin o‘zgartirishingiz mumkin.

### Bittadan ortiq monitor

Bittadan ortiq monitor bo‘lganda, har bir monitorda o‘zining 1 dan 10 gacha ish maydonlari bo‘ladi va har bir monitorning yuqori paneli o‘z ish maydonlarini hamda u ko‘rsatayotganini ko‘rsatadi.

- `Super + 2` siz turgan monitorning ikkinchi ish maydoniga o‘tadi.
- `Super + Tab` siz turgan monitordagi ish maydonlari orasida aylanib chiqadi.
- `Super + Shift + Ctrl + Arrows` siz turgan derazani shu yo‘nalishdagi monitorga, u ko‘rsatayotgan ish maydoniga ko‘chiradi.
- `Super + Shift + Alt + Arrows` siz turgan ish maydonini shu yo‘nalishdagi monitor ustiga ko‘chiradi, u yerda u bo‘sh bo‘lsa xuddi shu raqamni oladi.

Monitorni uzib qo‘ysangiz, u o‘z ish maydonlarini saqlab qoladi: ular boshqa ekrannikiga qo‘shiladi, unda allaqachon mavjud bo‘lganlaridan keyingi raqamlar bilan raqamlanadi va monitor qaytganda eski raqamlari ostiga qaytadi.

### Dwindle va scrolling joylashuvi

Omarchy'ning standart joylashuvi dwindle deb ataladi. U bitta ish maydonida ochgan barcha derazalaringizni doim ko‘rinib turadigan qiladi, hatto ularni kichraytirishga to‘g‘ri kelsa ham.

![Bitta ish maydonini bo‘lishayotgan uchta derazali dwindle joylashuvi](images/navigation-dwindle-layout.webp)

Lekin ish maydonini scrolling joylashuviga ham aylantirishingiz mumkin, unda derazalar yonma-yon, displeyning ko‘rinadigan chetidan tashqariga tiziladi. Yoki uni floating qilishingiz mumkin, unda derazalar erkin ustma-ust tushadi va ularni o‘zingiz joylashtirasiz.

![Ikkita to‘liq balandlikdagi derazali scrolling joylashuvi va ish maydoni joylashuvi scrolling qilib o‘rnatilgani haqidagi bildirishnoma](images/navigation-scrolling-layout.webp)

`Super + L` tugmalarini bosish bitta ish maydonini floating qiladi, yana bosish uni scrolling qiladi, uchinchi marta bosish esa uni dwindle'ga qaytaradi. `Super + Alt + L` ularni teskari tartibda aylanib chiqadi.

Yuqori panel siz turgan ish maydonini uning joylashuvi bilan belgilaydi: dwindle uchun kvadrat, floating uchun uchburchak va scrolling uchun doira. Shu belgini bosish ham joylashuvni aylantiradi, bunday tugmasi bor noutbuklarda display tugmasi ham shunday qiladi.

Tanlov har bir ish maydoni uchun alohida va u saqlanib qoladi. Shunday qilib, 1-ish maydonini brauzerda ishlash uchun dwindle'da, 2-ish maydonini kod uchun scrolling'da ushlab turishingiz mumkin, ular qayta ishga tushirilgandan keyin ham shu holatda qaytadi.

Baribir suzib yuradigan deraza (`Super + T` bilan chiqarib olganingiz yoki doim floating bo‘lib ochiladigan ilova) ish maydoni plitkalashga qaytganda ham suzib yuraveradi.

### Standart joylashuv

Yangi ish maydonlari va `Super + L` bilan o‘z joylashuvini bermagan har qanday ish maydoni standart joylashuvdan foydalanadi. Uni _Appearance > Workspace Layout_ ostidan tanlang: Tiling, Floating yoki Scrolling. `omarchy hyprland workspace layout default scrolling` uni terminaldan o‘rnatadi.

Standartni o‘zgartirish derazalari bo‘lmagan har bir ish maydonini unga qaytaradi, derazalari bor ish maydoni esa o‘zidagi joylashuvni saqlab qoladi. Dock'ga kichraytirilgan deraza ham u tark etgan ish maydonidagi deraza sifatida hisoblanadi.

### Suzuvchi ish maydonlari

Suzuvchi ish maydoni an’anaviy ish stoli kabi ishlaydi: derazalar ustma-ust tushadi, ularni o‘zingiz harakatlantirasiz va o‘lchamini o‘zgartirasiz. Har bir deraza mavzuingiz ranglaridagi sarlavha paneliga ega bo‘ladi, unda kichraytirish, kattalashtirish, plitkalash va yopish tugmalari bo‘ladi.

![Har birida sarlavha paneli hamda kichraytirish, kattalashtirish, plitkalash va yopish tugmalari bo‘lgan, ustma-ust tushgan derazali suzuvchi ish maydoni](images/navigation-floating-workspace.webp)

- Derazani oldinga chiqarish uchun uni bosing.
- Uning o‘lchamini istalgan chet yoki burchakdan o‘zgartiring.
- Yuqori panelni ko‘rinib turadigan qilib derazani kattalashtirish uchun sarlavha panelini ikki marta bosing, eski o‘lchamini qaytarish uchun yana ikki marta bosing.
- `Super + M` ham fokuslangan derazani kichraytiradi. Kichraytirilgan deraza dock'da kutib turadi; uni qaytarish uchun ilovasini bosing.

Chrome va boshqa Chromium asosidagi brauzerlar ham xuddi shu sarlavha paneliga ega bo‘ladi, chunki Omarchy ularni tizim sarlavha panelidan foydalanishga sozlaydi. O‘z ramkasiga qaytarib qo‘ygan brauzeringiz sarlavha panelini o‘tkazib yuboradi va o‘rniga o‘z sarlavhasidan foydalanadi; `Super + Alt + F` uni kattalashtiradi, `Super + M` esa kichraytiradi.

### Dock

Har bir ish maydonida dock bor, unda mahkamlangan ilovalaringiz, ishlayotgan barcha narsalar va har bir ilovaning panjarasini ochadigan ilovalar tugmasi joylashgan. `Super + Alt + Space` va Omarchy menyusidagi _Apps_ ham shu panjarani ochadi. Dock ish maydoni bo‘sh bo‘lganda ko‘rinib turadi, ish maydonida deraza paydo bo‘lgach esa ko‘rsatkich uning chetiga yetmaguncha yashirinadi. To‘liq ekranli deraza uni butunlay yashiradi.

![Ikkita plitkalangan deraza, fayl menejeri va Neovim ustida ko‘rsatilgan dock](images/navigation-dock-windows.webp)

![Qidiruv maydoni va o‘rnatilgan har bir ilova uchun belgisi bo‘lgan ilovalar panjarasi](images/navigation-apps-grid.webp)

| Buni qiling | Maqsad |
| --- | --- |
| Ilovani bosing | Uni ochish yoki derazasini oldinga chiqarish uchun. Uning derazalari orasida aylanish uchun yana bosing |
| Ilovani o‘rta tugma bilan bosing | Yangi deraza ochish uchun |
| Ilovani o‘ng tugma bilan bosing | Uni dock'da saqlash, undan chiqarib tashlash yoki undan chiqish uchun |
| Belgini dock bo‘ylab sudrab boring | Uni ko‘chirish uchun. Ishlayotgan ilovani boshqalar orasiga sudrab kiritsangiz, u o‘sha yerda qoladi |
| Ilovalar tugmasini ekranning boshqa cheti tomon sudrab boring | Dock'ni o‘sha yerga ko‘chirish uchun |
| Ilovalar tugmasini o‘ng tugma bilan bosing | _Position_, _Layout_, _Visibility_ va _Background_ ni o‘rnatish uchun |
| Panjaradagi ilovani o‘ng tugma bilan bosing yoki `Delete` tugmasini bosing | Uni o‘chirib tashlash uchun |

Bir nechta ilova bosishga boshqacha javob beradi. Files faqat siz turgan ish maydonidan derazani qaytaradi, aks holda yangisini ochadi. Terminal va Agent doim boshqa deraza ishga tushiradi, garchi kichraytirilgan deraza avval qaytsa ham. Dock'da saqlaydigan ilovalaringiz ishlamayotgan vaqtda xira ko‘rinadi.

Ilovalar tugmasining menyusi, Omarchy menyusidagi _Appearance_ va terminaldagi buyruqlar hammasi bir xil sozlamalarni o‘zgartiradi:

| Sozlama | U nima qiladi | Omarchy menyusida | Terminaldan |
| --- | --- | --- | --- |
| _Position_ | Dock joylashadigan ekran chetini tanlaydi | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | [Standart joylashuv](#the-default-layout) ni o‘rnatadi | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dock'ni doim yoqiq saqlaydi, birinchi ilova uni yashiradi yoki uni doim yashirin saqlaydi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Belgilarni doim _Glassy_ yoki _Clear_ saqlaydi | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Agar fon o‘rnatmasangiz, belgilar bo‘sh ish maydonida yalang‘och turadi, ish maydonida deraza paydo bo‘lgach esa orqalaridagi narsani xiralashtiradigan shishasimon tokchada turadi.

Dock'ni o‘chirish uchun _Appearance > Dock > Visibility > Disable_ yoki `omarchy dock visibility off` dan foydalaning.

### Derazalarni guruhlash

Guruh — bu yorliqlar kabi bitta plitkani bo‘lishadigan bir nechta deraza. Derazalarni `Super + G` yordamida guruhlaysiz. Guruhga kirganingizdan keyin, u faol bo‘lib turganda ishga tushirgan har bir derazangiz guruhga tegishli bo‘ladi. Bu guruhlangan derazalar orasida `Super + Ctrl + Arrow Left/Right` yordamida harakatlanishingiz yoki tartib bo‘yicha guruhlangan derazalarga to‘g‘ridan-to‘g‘ri o‘tish uchun `Super + Alt + 1/2/3/4` dan foydalanishingiz mumkin.

Derazani `Super + Alt + G` bilan guruhdan chiqarishingiz yoki `Super + G` ni yana bosib butun guruhni tarqatib yuborishingiz mumkin. Nihoyat, guruhdan tashqaridagi derazalarni `Super + Alt + Arrows` bilan uning ichiga ko‘chirishingiz mumkin.

### Derazalarni chiqarib olish

Derazani `Super + O` bilan uning ish maydoni taqsimotidan chiqarib olishingiz mumkin. Bu uni qaysi ish maydoniga o‘tsangiz ham sizga ergashadigan suzuvchi deraza sifatida mahkamlaydi. Video pleyerlar va shunga o‘xshashlar uchun ajoyib.

![Ikkita plitkalangan deraza ustida chiqarib olingan va suzib yurgan activity monitor](images/navigation-popped-window.webp)

### Scratchpad ish maydoni

Hozir turgan ish maydoningiz ustiga qoplanadigan maxsus to‘liq o‘lchamli scratchpad ish maydoni bor. Undagi narsalarga `Super + S` yordamida kirasiz, derazalarni esa u yerga `Super + Alt + S` yordamida joylashtirasiz.

U joriy ish maydonini tark etmasdan tezda ishlatmoqchi bo‘lgan boshqaruv elementlari yoki terminal uchun yaxshi ishlaydi.

### Quake konsoli

Nihoyat, hozir turgan ish maydoningiz ustiga tushadigan yarim balandlikdagi Quake konsoli bor. Uni `Super + the key above Tab` bilan almashtiring (US joylashuvlarida grave) va `Super + Shift + the key above Tab` yordamida u yerga deraza joylashtiring.

U birinchi marta ochilganda, standart [agent](32-ai.md) ingizni ishga tushiradi yoki hali tanlamagan bo‘lsangiz, bittasini tanlashingizni so‘raydi. Konsolda bitta deraza bo‘lganda, u ekranni qoplamasdan, markazlashtirilgan panel sifatida tushadi. Unga ikkinchi ilovani qo‘ying, u to‘liq kenglikka qaytadi, shunda ikkalasiga yonma-yon joylashishga joy bo‘ladi.

Derazani scratchpad yoki konsoldan ko‘chirish uchun uni `Super + Shift + 1` kabi tugmalar bilan to‘g‘ridan-to‘g‘ri boshqa ish maydoniga yuboring.

### Bunga ko‘nikish uchun biroz vaqt kerak!

Ish stolingizda shu tarzda harakatlanishga ko‘nikish uchun biroz vaqt kerak, lekin ko‘nikkaningizdan keyin an’anaviy sichqoncha bilan boshqariladigan ish stoli tajribasiga qaytish qiyin bo‘ladi!
