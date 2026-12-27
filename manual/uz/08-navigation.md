# Derazalar va ish maydonlari

Omarchy — plitka tarzidagi ish stoli: derazalar bir-birini to‘sib turish o‘rniga ekranni to‘ldirib joylashadi, siz esa ular orasida hamda ish maydonlari (virtual ish stollari) orasida klaviaturadan harakatlanasiz. Omarchy’da hamma narsa klaviatura orqali bo‘ladi. _HAMMA NARSA!_

Tizim birinchi marta ishga tushganda, yuqori panel va dock bor bo‘sh ish maydoniga ega bo‘lasiz va dock’dagi ilovani yoki yuqori paneldagi Omarchy logotipini bosishingiz mumkin. Lekin tez yo‘li — Omarchy menyusini ochish uchun `Super + Space` ni bosish, bu yerdan deyarli hamma ishni qila olasiz.

![Yuqorida yuqori panel va pastda mahkamlangan ilovalar dock’i bor bo‘sh ish maydoni](images/navigation-dock.webp)

Lekin Omarchy menyusi hatto ko‘p vaqt davomida tizimni boshqarishning asosiy usuli bo‘lishga mo‘ljallanmagan. Bundan ham tezroq bo‘lishingiz mumkin! Eng muhim ilovalarning barchasi to‘g‘ridan-to‘g‘ri alohida tezkor tugmalarga biriktirilgan. Terminalni `Super + Return` bilan, brauzerni esa `Super + Shift + Return` bilan ishga tushirasiz. Birin-ketin bajarib ko‘ring, Hyprland plitka joylashuvining sehrini ko‘rasiz:

![Brauzer va terminal yonma-yon plitka qilib joylashtirilgan](images/navigation-browser-terminal.webp)

Keyin ularni yonma-yon o‘rniga bir-birining ustiga taxlash uchun `Super + J` ni bosishingiz mumkin:

![Brauzer terminalning ustiga taxlangan](images/navigation-stacked.webp)

Ularni yonma-yon holatiga qaytarish uchun `Super + J` ni yana bosing. Keyin brauzerda turgan holda derazalarni almashtirish uchun `Super + Shift + Arrow Right` ni sinab ko‘ring.

Endi Activity Monitor’ni ishga tushirish uchun `Super + Shift + T` ni sinab ko‘ring. U suzuvchi deraza bo‘lib paydo bo‘ladi, sudrash uchun sarlavha paneli va kichraytirish, kattalashtirish, plitka qilish hamda yopish tugmalari bo‘ladi. Har bir suzuvchi deraza, qayerda bo‘lishidan qat’i nazar, shunday panelga ega bo‘ladi. Uni plitka tugmasi yoki `Super + T` yordamida plitka qilishingiz mumkin (plitalangan derazada sarlavha paneli bo‘lmagani uchun uni yana suzuvchi qilish uchun shu tugmani yana bosing). Endi fayl menejerini ochish uchun `Super + Shift + F` ni bosing. Sizda chiroyli to‘rt tomonlama sozlama bo‘ladi:

![To‘rtta plitalangan deraza: brauzer, terminal, activity monitor va fayl menejeri](images/navigation-fourway-tiling.webp)

### Harakatlanish

Bular kun bo‘yi ishlatadigan tezkor tugmalaringiz. To‘liq ro‘yxat [tezkor tugmalar](10-hotkeys.md) da, `Super + K` uni ekranda ko‘rsatadi.

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Arrow` | Fokusni shu yo‘nalishdagi derazaga o‘tkazadi. Kursor uning markaziga o‘tadi, ekran chetida esa fokus shu tomondagi monitorga o‘tib ketadi |
| `Super + Shift + Arrow` | Derazani shu yo‘nalishdagi deraza bilan almashtiradi |
| `Super + 2` | Ikkinchi ish maydoniga o‘tadi |
| `Super + Shift + 2` | Fokusdagi derazani ikkinchi ish maydoniga ko‘chiradi (`Super + Shift + 1` uni orqaga ko‘chiradi) |
| `Super + Shift + Alt + 2` | Fokusdagi derazani unga o‘tmasdan ikkinchi ish maydoniga ko‘chiradi |
| `Super + W` yoki `Super + Q` | Derazani yopadi |
| `Ctrl + Alt + Delete` | Barcha derazalarni yopadi |
| `Super + F` | To‘liq ekran |
| `Super + Alt + F` | Yuqori panelni saqlab, to‘liq kenglik |
| `Super + Ctrl + F` | Deraza ichida to‘liq ekran (YouTube uchun yaxshi!) |

Agar `Super` ni bosib turib sichqoncha bilan derazani bossangiz, uning qayerda o‘tirishini qayta tartiblay olasiz. Agar `Super` ni bosib turib sichqonchaning o‘ng tugmasidan foydalansangiz, derazaning o‘lchamini erkin o‘zgartira olasiz.

### Bittadan ortiq monitor

Bittadan ortiq monitor bo‘lsa, har bir monitorda o‘zining 1 dan 10 gacha ish maydonlari bo‘ladi va har bir monitorning yuqori paneli o‘z ish maydonlarini hamda o‘zi ko‘rsatayotganini ko‘rsatadi.

- `Super + 2` siz turgan monitorning ikkinchi ish maydoniga o‘tadi.
- `Super + Tab` siz turgan monitordagi ish maydonlari orasida aylanadi.
- `Super + Shift + Ctrl + Arrows` siz turgan derazani shu yo‘nalishdagi monitorga, u ko‘rsatayotgan ish maydoniga ko‘chiradi.
- `Super + Shift + Alt + Arrows` siz turgan ish maydonini shu yo‘nalishdagi monitorga ko‘chiradi, u yerda bo‘sh bo‘lsa, xuddi shu raqamni oladi.

Monitorni uzib qo‘ysangiz, u o‘z ish maydonlarini saqlab qoladi: ular boshqa ekrannikiga qo‘shiladi, unda allaqachon borlarining ketidan raqamlanadi va monitor qaytganda eski raqamlari ostiga qaytadi.

### Dwindle va scrolling joylashuvi

Omarchy’ning standart joylashuvi dwindle deb ataladi. U bitta ish maydonida ochgan barcha derazalaringizni doim ko‘rinadigan holda saqlaydi, buning uchun ularni kichraytirishiga to‘g‘ri kelsa ham.

![Bitta ish maydonini bo‘lishayotgan uchta derazali dwindle joylashuvi](images/navigation-dwindle-layout.webp)

Lekin ish maydonini scrolling joylashuviga ham aylantirishingiz mumkin, bunda derazalar yonma-yon, displeyning ko‘rinadigan chetidan tashqariga tiziladi. Yoki uni floating qilishingiz mumkin, bunda derazalar erkin bir-birini to‘sadi va ularni o‘zingiz joylashtirasiz.

![Ikkita to‘liq balandlikdagi derazali va ish maydoni joylashuvi scrolling qilib o‘rnatilgani haqidagi bildirishnomali scrolling joylashuvi](images/navigation-scrolling-layout.webp)

`Super + L` ni bosish bitta ish maydonini floating qiladi, yana bosish uni scrolling qiladi, uchinchi marta bosish esa uni dwindle ga qaytaradi. `Super + Alt + L` ularni teskari tartibda aylanib o‘tadi.

Yuqori panel siz turgan ish maydonini uning joylashuvi bilan belgilaydi: dwindle uchun kvadrat, floating uchun uchburchak va scrolling uchun doira. Shu belgini bosish ham joylashuvni aylantiradi, shunday tugmasi bor noutbuklarda displey tugmasi ham shuni qiladi.

Tanlov har bir ish maydoni uchun alohida va u saqlanib qoladi. Shunday qilib, 1-ish maydonini brauzer uchun dwindle da, 2-ish maydonini kod uchun scrolling da saqlashingiz mumkin va ular qayta ishga tushirgandan keyin ham shunday qaytadi.

Baribir suzadigan deraza (`Super + T` bilan ajratib olganingiz yoki doim floating bo‘lib ochiladigan ilova) ish maydoni plitka rejimiga qaytganda ham floating bo‘lib qoladi.

### Standart joylashuv

Yangi ish maydonlari va `Super + L` bilan o‘z joylashuvini bermagan har qanday ish maydoni standart joylashuvdan foydalanadi. Uni _Appearance > Workspace Layout_ ostida tanlang: Tiling, Floating yoki Scrolling. `omarchy hyprland workspace layout default scrolling` uni terminaldan o‘rnatadi.

Standartni o‘zgartirish derazalari yo‘q har bir ish maydonini unga qayta o‘rnatadi, derazalari bor ish maydoni esa o‘zidagi joylashuvni saqlab qoladi. Dock’ga kichraytirilgan deraza hamon u tark etgan ish maydonidagi deraza hisoblanadi.

### Floating ish maydonlari

Floating ish maydoni an’anaviy ish stoli kabi ishlaydi: derazalar bir-birini to‘sadi, ularni o‘zingiz ko‘chirasiz va o‘lchamini o‘zgartirasiz. Har bir deraza mavzuingiz ranglaridagi sarlavha paneliga ega bo‘ladi, unda kichraytirish, kattalashtirish, plitka qilish va yopish tugmalari bor.

![Har biri sarlavha paneli hamda kichraytirish, kattalashtirish, plitka qilish va yopish tugmalariga ega, bir-birini to‘sib turgan derazali floating ish maydoni](images/navigation-floating-workspace.webp)

- Derazani oldinga chiqarish uchun uni bosing.
- Uni istalgan cheti yoki burchagidan o‘lchamini o‘zgartiring.
- Derazani yuqori panel ko‘rinadigan holda kattalashtirish uchun sarlavha panelini ikki marta bosing, eski o‘lchamini qaytarish uchun yana ikki marta bosing.
- `Super + M` ham fokusdagi derazani kichraytiradi. Kichraytirilgan deraza dock’da kutadi; uni qaytarish uchun ilovasini bosing.

Chrome va boshqa Chromium asosidagi brauzerlar ham shu sarlavha panelini oladi, chunki Omarchy ularni tizim sarlavha panelidan foydalanishga sozlaydi. O‘z ramkasiga qaytarib qo‘ygan brauzeringiz sarlavha panelini o‘tkazib yuborib, o‘rniga o‘z sarlavhasidan foydalanadi; `Super + Alt + F` uni kattalashtiradi, `Super + M` esa uni kichraytiradi.

### Dock

Har bir ish maydonida dock bor, unda mahkamlangan ilovalaringiz, ishlayotgan hamma narsa va har bir ilovaning panjarasini ochadigan ilovalar tugmasi bo‘ladi. `Super + Alt + Space` va Omarchy menyusidagi _Apps_ ham shu panjarani ochadi. Dock ish maydoni bo‘sh bo‘lganda ko‘rinib turadi, ish maydonida deraza paydo bo‘lgach esa ko‘rsatkich uning chetiga yetguncha yashirinadi. To‘liq ekranli deraza uni butunlay yashiradi.

![Ikkita plitalangan deraza, fayl menejeri va Neovim ustida ko‘rsatilgan dock](images/navigation-dock-windows.webp)

![Qidiruv maydoni va o‘rnatilgan har bir ilova uchun belgisi bor ilovalar panjarasi](images/navigation-apps-grid.webp)

| Buni qiling | Buning uchun |
| --- | --- |
| Ilovani bosing | Uni oching yoki derazasini oldinga chiqaring. Derazalari orasida aylanish uchun yana bosing |
| Ilovani o‘rta tugma bilan bosing | Yangi deraza oching |
| Ilovani o‘ng tugma bilan bosing | Uni dock’da saqlang, undan olib tashlang yoki undan chiqing |
| Belgini dock bo‘ylab sudrab boring | Uni ko‘chiring. Ishlayotgan ilovani boshqalar orasiga sudrab kirish uni u yerda saqlaydi |
| Ilovalar tugmasini ekranning boshqa cheti tomon sudrab boring | Dock’ni u yerga ko‘chiring |
| Ilovalar tugmasini o‘ng tugma bilan bosing | _Position_, _Layout_, _Visibility_ va _Background_ ni o‘rnating |
| Panjaradagi ilovani o‘ng tugma bilan bosing yoki `Delete` ni bosing | Uni o‘chirib tashlang |

Bir nechta ilova bosishga boshqacha javob beradi. Files faqat siz turgan ish maydonidan derazani qaytaradi, aks holda yangisini ochadi. Terminal va Agent doim boshqa deraza ishga tushiradi, lekin kichraytirilgan deraza avval qaytadi. Dock’da saqlagan ilovalaringiz ishlamayotgan paytda xira ko‘rinadi.

Ilovalar tugmasi menyusi, Omarchy menyusidagi _Appearance_ va terminaldagi buyruqlar hammasi bir xil sozlamalarni o‘zgartiradi:

| Sozlama | U nima qiladi | Omarchy menyusida | Terminaldan |
| --- | --- | --- | --- |
| _Position_ | Dock joylashadigan ekran chetini tanlaydi | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | [Standart joylashuvni](#the-default-layout) o‘rnatadi | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dock’ni doim yoqiq saqlaydi, birinchi ilova uni yashiradi yoki doim yashirin saqlaydi | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Belgilarni doim _Glassy_ yoki _Clear_ saqlaydi | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Fon o‘rnatmasangiz, belgilar bo‘sh ish maydonida yalang‘och turadi, ish maydonida deraza paydo bo‘lgach esa orqalaridagi narsani xiralashtiradigan shishasimon tokchada turadi.

Dock’ni o‘chirish uchun _Appearance > Dock > Visibility > Disable_ dan yoki `omarchy dock visibility off` dan foydalaning. Keyin u faqat deraza kichraytirilgan paytda, shu derazani qaytarib olishingiz uchun chiqadi, panelda [derazalar ro‘yxati yoki menyu paneli](09-the-top-bar.md#a-taskbar-or-a-menu-bar) bo‘lmasa.

### Ish stoli belgilari

Ish stoli kelgan holicha bo‘sh. _Appearance > Desktop Icons_ uning chap yoki o‘ng tomoniga kompyuteringiz, uy papkasi, hujjatlar, disk, tarmoq, brauzer, terminal, sozlamalar va chiqindi uchun belgilar qo‘yadi. Ochish uchun bittasini ikki marta bosing.

Faqat ba’zilariga ega bo‘lish uchun xohlaganlaringizni tartib bilan nomlang:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Derazalarni guruhlash

Guruh — yorliqlar kabi bitta plitkani bo‘lishadigan bir nechta deraza. Derazalarni `Super + G` yordamida guruhlaysiz. Guruhga kirganingizdan keyin, u faol bo‘lgan paytda ishga tushirgan har bir derazangiz guruhga tegishli bo‘ladi. Bu guruhlangan derazalar orasida `Super + Ctrl + Arrow Left/Right` yordamida harakatlanishingiz yoki tartib bo‘yicha guruhlangan derazalarga to‘g‘ridan-to‘g‘ri o‘tish uchun `Super + Alt + 1/2/3/4` dan foydalanishingiz mumkin.

Derazani `Super + Alt + G` bilan guruhdan chiqarishingiz yoki `Super + G` ni yana bosib butun guruhni tarqatishingiz mumkin. Va nihoyat, guruhdan tashqaridagi derazalarni `Super + Alt + Arrows` bilan uning ichiga ko‘chirishingiz mumkin.

### Derazalarni ajratib chiqarish

Derazani `Super + O` bilan ish maydonidagi joyidan ajratib chiqarishingiz mumkin. Bu uni qaysi ish maydoniga borsangiz ham ortingizdan ergashadigan suzuvchi deraza sifatida mahkamlaydi. Video pleyerlar va shunga o‘xshashlar uchun ajoyib.

![Ikkita plitalangan deraza ustida ajratib chiqarilgan va suzib turgan activity monitor](images/navigation-popped-window.webp)

### Scratchpad ish maydoni

Hozir turgan ish maydoningiz ustiga qoplanadigan maxsus to‘liq o‘lchamli scratchpad ish maydoni bor. Undagi narsaga `Super + S` yordamida kirasiz, derazalarni u yerga `Super + Alt + S` yordamida joylashtirasiz.

U joriy ish maydonini tark etmasdan tezda ishlatmoqchi bo‘lgan boshqaruv elementlari yoki terminal uchun yaxshi ishlaydi.

### Quake konsoli

Va nihoyat, hozir turgan ish maydoningiz ustiga tushadigan yarim balandlikdagi Quake konsoli bor. Uni `Super + the key above Tab` bilan almashtiring (US joylashuvlarida grave) va u yerga `Super + Shift + the key above Tab` yordamida deraza joylashtiring.

U birinchi marta ochilganda terminalni ishga tushiradi. U yerda standart [agent](32-ai.md) ingiz bo‘lishini afzal ko‘rsangiz, uni _Setup > Keyboard > Qconsole_ ostida tanlang. Bu sozlama mavjud bo‘lishidan oldin o‘rnatilgan mashinalar siz uni o‘zgartirmaguningizcha agentda qoladi.

Konsolda bitta deraza bo‘lganda, u ekranni qoplamasdan markazlashtirilgan panel bo‘lib tushadi. Unga ikkinchi ilovani qo‘ying, u to‘liq kenglikka qaytadi, shunda ikkalasiga yonma-yon o‘tirishga joy bo‘ladi.

Derazani scratchpad’dan ham, konsoldan ham ko‘chirish uchun uni `Super + Shift + 1` kabi narsa bilan to‘g‘ridan-to‘g‘ri boshqa ish maydoniga yuboring.

### Biroz ko‘nikish kerak bo‘ladi!

Ish stolingizda shunday harakatlanishga ko‘nikish biroz vaqt oladi, lekin ko‘nikkaningizdan keyin sichqoncha bilan boshqariladigan an’anaviy ish stoli tajribasiga qaytish qiyin bo‘ladi!
