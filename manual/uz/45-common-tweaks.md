# Keng tarqalgan sozlashlar

Bular Omarchy'ga odamlar eng ko'p kiritadigan kichik o'zgartirishlar. Konfiguratsiya fayllari qayerda joylashgani va ular qanday ishlashi haqida [konfiguratsiya fayllari](44-dotfiles.md) bo'limiga qarang.

Vaqti-vaqti bilan tizim yangilanishi konfiguratsiyani asl holatiga qaytarishi kerak bo'ladi. Agar shunday bo'lsa, o'zgartirishlaringiz yo'qolmaydi, balki asl fayl yonidagi `.bak.<timestamp>` fayliga joylashtiriladi.

Agar biror narsani buzib qo'ysangiz, Omarchy menyusidagi _Yangilash > Konfiguratsiya_ orqali alohida konfiguratsiyani tiklashingiz mumkin (`Super + Space`). Agar hamma narsani chindan ham buzib qo'ysangiz, [standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults) bo'limiga qarang.

### Barcha tray piktogrammalarini har doim ko'rsatish

Standart holatda Dropbox, 1Password yoki Steam kabi tray piktogrammalari yuqori paneldagi tray kengaytirgichi o'qi orqasida yashiringan bo'ladi va sichqonchani uning ustiga olib borganingizda ko'rinadi. Agar ular har doim ochiq turishini istasangiz, kengaytirgich o'qini o'ng tugma bilan bosib tray piktogrammalari boshqaruvchisini oching, so'ng ko'rinadigan qilib qoldirmoqchi bo'lgan piktogrammalarni mahkamlang. Hech qachon ko'rishni istamaydiganlaringizni ham yashirishingiz mumkin.

### Yumaloq oyna burchaklari

Omarchy'ning standart dizayni kvadrat burchaklardan iborat, lekin agar buni biroz yumshatishni istasangiz, Omarchy menyusida _Tashqi ko'rinish > Oynalar > Burchaklar > Yumaloq_ bandini tanlang yoki `omarchy hyprland corners rounded` buyrug'ini ishga tushiring. _Mavzu_ mavzu ishlatadigan variantga qaytaradi.

O'zingiz istagan radiusni tanlash uchun _Mavzu_ rejimida qoling (`omarchy hyprland corners theme`), chunki Yumaloq va O'tkir rejimlari konfiguratsiyangizdan keyin yuklanadi va uni bekor qiladi. Keyin `~/.config/hypr/looknfeel.lua` faylida rounding qatorini izohdan chiqaring:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Oyna oraliqlarini olib tashlash

Noutbuk ekranlarida ba'zi odamlar oyna oraliqlari uchun birorta ham pikselni behuda sarflamaslikni afzal ko'radi (hatto yuqori panel uchun ham, uni `Super + Shift + Space` bilan o'chirib-yoqish mumkin). Omarchy menyusidagi _Tashqi ko'rinish > Oynalar > Oraliqlarni o'chirish_ orqali yoki `Super + Shift + Backspace` bilan barcha oraliqlar va chegaralarni o'chiring. Ularni qayta yoqmaguningizcha o'chiq qoladi.

### Narsalarni ko'rishni osonlashtirish

Ekran o'qilishi qiyin yoki juda gavjum bo'lganda Omarchy'da bir nechta sozlama mavjud:

- **Butun ekranni kattalashtirish.** `Super + Ctrl + Z` ko'rsatkich turgan joyni yaqinlashtiradi va harakatlanganingizda ko'rinish ko'rsatkich ortidan ergashadi. Ko'proq yaqinlashtirish uchun uni yana bosing, butunlay orqaga qaytish uchun esa `Super + Ctrl + Alt + Z` ni bosing.
- **Hamma joyda kattaroq matn.** Yuqori paneldagi ekran panelida matn o'lchami sozlamasi bor bo'lib, u boshqa narsalarni kattalashtirmasdan Omarchy'ning o'z menyu va panellaridagi, ilovalardagi va terminallardagi matnni masshtablaydi. Terminaldan `omarchy display text size 16` xuddi shuni bajaradi, `omarchy display text size reset` esa orqaga qaytaradi.
- **Hamma narsa kattaroq.** `Super + /` ekran masshtabini bir pog'ona oshiradi va `Super + Alt + /` uni bir pog'ona pasaytiradi. [monitorlar](34-monitors.md) bo'limiga qarang.
- **Harakat yo'q.** Omarchy menyusidagi _Tashqi ko'rinish > Animatsiyalarni o'chirish_ animatsiyalar, xiralashtirish va soyalarni o'chiradi.
- **Shaffof bo'lmagan oynalar.** _Tashqi ko'rinish > Oynalar > Shaffoflik > Shaffof emas_ o'qiyotgan narsangiz orqasida biror narsa ko'rinib turishini to'xtatadi.
- **Yozish o'rniga diktovka.** `Right Alt` ni bosib turing va gapiring. [diktovka](15-text-extraction-dictation.md) bo'limiga qarang.

Omarchy ekran o'qigichi, ekran klaviaturasi yoki yopishqoq tugmalar bilan birga kelmaydi.

### Til va mintaqa

Omarchy 50 tilda gapiradi, bu omarchy.org dagi bilan bir xil to'plam va ingliz tili standart til hisoblanadi. Almashtirish uchun Omarchy menyusini oching va _Sozlash > Mintaqa > Til_ bo'limiga o'ting yoki terminalda `omarchy language <code>` buyrug'ini ishga tushiring (`omarchy language list` kodlarni ko'rsatadi). Menyu, ish stoli va Omarchy'ning o'z bildirishnomalari darhol tilni o'zgartiradi va keyin ochadigan har bir ilovangiz ham shunga ergashadi. Allaqachon ochiq bo'lgan ilovalar ularni qayta ishga tushirganingizdan keyin almashadi.

![Omarchy menyusi ingliz, katalan, yunon, polyak va singal tillari o'rtasida almashmoqda](images/language-menu.webp)

Tilni saqlab qolib, lekin sanalar, vaqtlar, raqamlar, pul, birliklar va qog'oz o'lchamlarini boshqa mintaqa uslubida yozish uchun (masalan, ingliz tili, lekin Yevropa sanalari va 24 soatlik soat bilan) _Sozlash > Mintaqa > Formatlar_ bo'limidan mintaqani tanlang, bu yerda har bir tanlov namuna bilan ko'rsatiladi, yoki `omarchy region formats <code>` buyrug'ini ishga tushiring (`omarchy region formats list` kodlarni ko'rsatadi). _Til bilan bir xil_ tilning o'z formatlariga qaytaradi. Tilni almashtirish kabi, bu ham keyin ochadigan ilovalaringizga yetib boradi.

Omarchy ikki nashrda chiqadi. Xitoy nashrida Omarchy'ning Xitoy mirrorlari (yangilanishlar yuklab olinadigan serverlar) va bloklangan ilovalar o'rniga materik Xitoyda ishlaydigan ilovalar, ularning tezkor tugmalari bilan birga bor. Global nashr esa qolgan barcha narsadir. O'rnatuvchi materik Xitoy vaqt zonasiga qarab Xitoy nashrini tanlaydi.

Almashtirish uchun _Sozlash > Mintaqa > Nashr_ bo'limida _Xitoy_ yoki _Global_ ni tanlang, yoki `omarchy region set cn` yoxud `omarchy region set global` buyrug'ini ishga tushiring. Bu nashrning ilovalari va tezkor tugmalarini qo'shadi va tizimni darhol uning mirrorlaridan yangilaydi; npm, pip va Go kabi ishlab chiquvchi vositalari keyingi qayta ishga tushirishingizdan keyin ergashadi.
