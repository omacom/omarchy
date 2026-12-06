# Tez-tez so‘raladigan savollar

Birinchi haftalarda odamlar beradigan savollarga qisqa javoblar, to‘liq hikoya yozilgan bo‘limga havola bilan. Agar biror narsa noma’lum emas, buzilgan bo‘lsa, [Nosozliklarni bartaraf etish](50-troubleshooting.md) bo‘limiga qarang.

## Birinchi kun

### Menyuni qanday ochaman yoki ilovani qanday ishga tushiraman?

`Super + Space` tugmalarini bosing. Bu Omarchy menyusini ochadi, u ayni paytda ilovalarni ishga tushirish vositasi hamdir: ilova nomini yozishni boshlang va `Enter` tugmasini bosing. `Super + Alt + Space` barcha ilovalarni panjara ko‘rinishida ko‘rsatadi. [Oynalar va ish maydonlari](08-navigation.md) bo‘limiga qarang.

### Oynani qanday yopaman?

`Super + W`. Ko‘chirish, o‘lchamini o‘zgartirish va qolganlari uchun [oynalar va ish maydonlari](08-navigation.md) bo‘limiga qarang.

### Barcha tezkor tugmalarni qanday ko‘raman?

`Super + K` asosiy tugmalarning barchasini ekranda ko‘rsatadi. To‘liq ma’lumotnoma uchun [tezkor tugmalar](10-hotkeys.md) bo‘limiga qarang.

### Ilovani qanday o‘rnataman?

Omarchy menyusida _O‘rnatish > Paket_ bandini tanlang va uning nomini yozing. Agar u yerda bo‘lmasa, _O‘rnatish > AUR_ bandini sinab ko‘ring. [Dasturiy ta’minotni o‘rnatish va olib tashlash](17-other-packages.md) bo‘limiga qarang.

### Barcha ortiqcha dasturiy ta’minotdan qanday qutulaman?

Agar Obsidian yoki LibreOffice kabi dasturlarni yoki boshqa oldindan o‘rnatilgan narsalarni xohlamasangiz, ularni juda oson olib tashlashingiz mumkin:

- **Bir vaqtda bitta paket:** o‘rnatilgan har bir paketni ko‘rish uchun _Olib tashlash > Paket_ bandini ishga tushiring. Olib tashlamoqchi bo‘lganlaringizni `Tab` bilan tanlang, so‘ng tanlaganlaringizning barchasini `Return` bilan olib tashlang.
- **Veb-ilovalar:** xohlamagan oldindan o‘rnatilgan veb-ilovalaringizni olib tashlash uchun _Olib tashlash > Veb-ilova_ bandidan foydalaning.
- **Hammasini bir vaqtda:** barcha oldindan o‘rnatilgan qo‘shimchalarni (veb-ilovalar, TUIs va ixtiyoriy ilovalar) bir yo‘la tozalash uchun _Olib tashlash > Oldindan o‘rnatilganlar_ bandini ishga tushiring. Ularni ishga tushirgan tezkor tugmalar ham ular bilan birga yo‘qoladi, shuning uchun sizda _Sozlash > Klaviatura > Tugma birikmalari_ ostida o‘zingiznikilar bilan to‘ldirish uchun toza tugma birikmalari qoldig‘i qoladi.

### Xato ketgan yangilanishni qanday bekor qilaman?

Omarchy yangilanishdan oldin olgan suratga qaytib yuklang. [Tizim suratlari](48-system-snapshots.md) bo‘limiga qarang.

### Parolimni qanday o‘zgartiraman?

Omarchy menyusidagi _Yangilash > Parol_ bandi tizimga kirish parolingizni va disk parolini birgalikda o‘zgartiradi. [Xavfsizlik](49-security.md#changing-your-passwords) bo‘limiga qarang.

### Omarchy ni Windows yonida qanday ishga tushiraman?

[Windows bilan ikki tizimni yuklash](04-dual-boot-install.md) bo‘limiga qarang. Buning o‘rniga Windows ni Omarchy ichida ishga tushirish uchun [Windows VM](24-windows-vm.md) bo‘limiga qarang.

## Klaviatura, soat va mintaqa

### Klaviatura tartiblari o‘rtasida qanday almashaman?

Omarchy menyusida _Sozlash > Klaviatura > Klaviatura kiritishlari_ ostida xohlagan tartiblaringizni tanlang, so‘ng ular o‘rtasida aylanish uchun `Super + I` tugmalarini, orqaga qaytish uchun `Super + Shift + I` tugmalarini bosing. Agar bir nechta tartibingiz bo‘lsa, yuqori panelda joriy tartibingiz ko‘rsatiladi va almashish uchun uni bosishingiz ham mumkin. [Klaviatura, Sichqoncha, Trekpad](35-keyboard-mouse-trackpad.md) bo‘limiga qarang.

### Soat formatini 12 soatlik formatga qanday o‘zgartiraman?

Umumiy formatlar, jumladan 12 soatlik formatlar o‘rtasida aylanish uchun yuqori paneldagi soatni sichqonchaning o‘ng tugmasi bilan bosing. Formatni to‘g‘ridan to‘g‘ri ham o‘rnatishingiz mumkin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu Yakshanba 10:55 AM ko‘rinishida aks etadi.

### Vaqt mintaqamni qanday o‘zgartiraman?

Omarchy menyusida _Sozlash > Mintaqa > Vaqt mintaqasi_ bandini ishga tushiring va ro‘yxatdan tanlang. Agar vaqt mintaqasi to‘g‘ri bo‘lsa-yu, lekin soatning o‘zi siljib ketgan bo‘lsa, _Yangilash > Vaqt_ bandi vaqtni sinxronlashni siz uchun qayta ishga tushiradi.

## Tarmoq va disklar

### DNS imni qanday o‘zgartiraman, Wi-Fi imni qanday ulashaman yoki ulanish tezligimni qanday tekshiraman?

DNS _Sozlash > Tarmoq > DNS_ ostida joylashgan, _Sozlash > Tarmoq > QR Code_ telefon Wi-Fi ingizga qo‘shilishi uchun skanerlay oladigan kodni ko‘rsatadi va _Ishga tushirish > Tezlik testi > Tarmoq tezligi testi_ ulanishingizni o‘lchaydi. [Tarmoq](36-networking.md) bo‘limiga qarang.

### Diskim qanchalik tezligini qanday tekshiraman?

_Ishga tushirish > Tezlik testi > Disk tezligi testi_ diskingizdagi joriy o‘qish va yozish tezligini o‘lchaydi yoki terminalda `omarchy disk speedtest` buyrug‘ini bering.

## Printerlar va displeylar

### Printerni qanday qo‘shaman?

Chop etish tayyor holda sozlangan va ishlaydi, lekin tarmoqdagi printerlar o‘z-o‘zidan paydo bo‘lmaydi, shuning uchun har birini o‘zingiz qo‘shasiz:

1. Ilovalar panjarasidan (`Super + Alt + Space`) _Chop etish sozlamalari_ ni oching.
2. _Qo‘shish_ ni tanlang va qidirishi uchun unga biroz vaqt bering. USB orqali ulangan printer va aksariyat tarmoq printerlari siz uchun topiladi.
3. Agar sizniki ro‘yxatda bo‘lmasa, _Tarmoq printeri > Internet Printing Protocol (ipp)_ bandini tanlang va uning manzilini kiriting. Printerning o‘z displeyi yoki uning veb-sahifasi bu nima ekanini aytib beradi, odatda `ipp/print` navbati bilan `192.168.1.50` kabi biror narsa bo‘ladi.
4. _Oldinga_ ni tanlang va drayverni tanlang. Zamonaviy printer drayversiz _IPP Everywhere_ profilida eng yaxshi ishlaydi, eskisi esa modelning o‘z drayverini xohlaydi.

Ilovalaringiz birinchi bo‘lib qaysi biriga murojaat qilishini tanlash uchun printerni sichqonchaning o‘ng tugmasi bilan bosing va _Standart sifatida o‘rnatish_ ni, qog‘oz o‘lchami, ikki tomonlama chop etish va sifatni o‘rnatish uchun _Xususiyatlar_ ni tanlang.

PDF faylga chop etish umuman printersiz ham ishlaydi.

### Apple Studio Display da dinamiklar + veb-kamerani qanday ishlataman?

USB-C ni ulash bilan hammasi ishlaydi deb o‘ylashingiz mumkin, lekin afsuski unday emas. Uni ishonchli ishlatish uchun men topgan yechim — [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) dan foydalanish. Shunda dinamiklar va veb-kamera ajoyib ishlaydi.

Apple displeylari (Studio ham, XDR ham) uchun yorqinlikni boshqarish o‘rnatilgan bo‘lib, oddiy klaviatura yorqinlik tugmalarida ishlaydi. [Monitorlar](34-monitors.md#apple-displays) bo‘limiga qarang.

## Fayllar

### Skrinshotlar yoki ekran yozuvlari saqlanadigan joyni qanday o‘zgartiraman?

Saqlangan skrinshotlar standart bo‘yicha `~/Pictures/Screenshots` ga o‘tadi. Boshqa katalogdan foydalanish uchun buni `~/.config/uwsm/env.d/` ostidagi faylga (masalan, `~/.config/uwsm/env.d/capture`) qo‘shing:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Xuddi shuni ekran yozuvlari uchun `OMARCHY_SCREENRECORD_DIR` yordamida ham qilishingiz mumkin.

Skrinshot vositasi Omasnap o‘zining skrinshot katalogini avtomatik yaratadi. Ekran yozuvi katalogini o‘zingiz yarating, so‘ng har qanday o‘zgarish kuchga kirishi uchun Omarchy ni qayta ishga tushiring.
