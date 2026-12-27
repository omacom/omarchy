# Ko'p beriladigan savollar

Odamlar birinchi haftalarda beradigan savollarga qisqa javoblar, to'liq ma'lumot berilgan bobga havola bilan. Agar biror narsa noma'lum emas, balki buzilgan bo'lsa, [Muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Birinchi kun

### Menyuni qanday ochaman yoki ilovani qanday ishga tushiraman?

`Super + Space` ni bosing. Bu Omarchy menyusini ochadi, u ayni paytda ilovalarni ishga tushirish vositasi hamdir: ilova nomini yozishni boshlang va `Enter` ni bosing. `Super + Alt + Space` barcha ilovalarni panjara ko'rinishida ko'rsatadi. [oynalar va ish maydonlari](08-navigation.md) ga qarang.

### Oynani qanday yopaman?

`Super + W`. Ko'chirish, o'lchamini o'zgartirish va boshqalar uchun [oynalar va ish maydonlari](08-navigation.md) ga qarang.

### Barcha tezkor tugmalarni qanday ko'raman?

`Super + K` asosiylarining barchasini ekranda ko'rsatadi. To'liq ma'lumotnoma uchun [tezkor tugmalar](10-hotkeys.md) ga qarang.

### Ilovani qanday o'rnataman?

Omarchy menyusida _Install > Package_ ni tanlang va uning nomini kiriting. Agar u yerda bo'lmasa, _Install > AUR_ ni sinab ko'ring. [dasturiy ta'minotni o'rnatish va olib tashlash](17-other-packages.md) ga qarang.

### Barcha ortiqcha dasturiy ta'minotdan qanday qutilaman?

Agar Obsidian yoki LibreOffice kabi dasturlarni yoki boshqa oldindan o'rnatilgan narsalarni xohlamasangiz, ularni juda oson olib tashlashingiz mumkin:

- **Bir vaqtda bitta paket:** o'rnatilgan har bir paketni ko'rish uchun _Remove > Package_ ni ishga tushiring. Olib tashlamoqchi bo'lganlaringizni `Tab` bilan tanlang, so'ng tanlaganlaringizning barchasini `Return` bilan olib tashlang.
- **Veb-ilovalar:** xohlamagan oldindan o'rnatilgan veb-ilovalardan birortasini olib tashlash uchun _Remove > Web App_ dan foydalaning.
- **Hammasi bir vaqtda:** barcha oldindan o'rnatilgan qo'shimchalarni (veb-ilovalar, TUIlar va ixtiyoriy ilovalar) bir martada tozalab tashlash uchun _Remove > Preinstalls_ ni ishga tushiring. Ularni ishga tushirgan tezkor tugmalar ham ular bilan birga yo'qoladi, shuning uchun _Setup > Keyboard > Keybindings_ ostida o'zingiznikilar bilan to'ldirishingiz uchun bog'lanishlarning toza ro'yxati qoladi.

### Xato ketgan yangilanishni qanday bekor qilaman?

Omarchy yangilanishdan oldin olgan snapshotga qayta yuklaning. [tizim snapshotlari](48-system-snapshots.md) ga qarang.

### Parolimni qanday o'zgartiraman?

Omarchy menyusidagi _Update > Password_ tizimga kirish parolingiz va disk parolingizni birgalikda o'zgartiradi. [xavfsizlik](49-security.md#changing-your-passwords) ga qarang.

### Omarchy ni Windows yonida qanday ishga tushiraman?

[Windows bilan dual boot](04-dual-boot-install.md) ga qarang. Buning o'rniga Windows ni Omarchy ichida ishga tushirish uchun [Windows VM](24-windows-vm.md) ga qarang.

## Klaviatura, soat va mintaqa

### Klaviatura tartiblari o'rtasida qanday almashaman?

Omarchy menyusida _Setup > Keyboard > Layouts_ ostida xohlagan tartiblaringizni tanlang, so'ng ular o'rtasida aylanish uchun `Super + I` ni, orqaga qaytish uchun `Super + Shift + I` ni bosing. Birdan ortiq tartibingiz bo'lgach, yuqori panel joriy tartibingizni ko'rsatadi va almashish uchun uni bosishingiz ham mumkin. [Klaviatura, Sichqoncha, Trekpad](35-keyboard-mouse-trackpad.md) ga qarang.

### Soat formatini 12 soatlikka qanday o'zgartiraman?

Umumiy formatlar, jumladan 12 soatlik formatlar o'rtasida aylanish uchun yuqori paneldagi soatni o'ng tugma bilan bosing. Formatni to'g'ridan-to'g'ri ham o'rnatishingiz mumkin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu Yakshanba 10:55 AM ni ko'rsatadi.

### Vaqt mintaqamni qanday o'zgartiraman?

Omarchy menyusida _Setup > Region > Timezone_ ni ishga tushiring va ro'yxatdan tanlang. Agar vaqt mintaqasi to'g'ri bo'lsa, lekin soatning o'zi adashgan bo'lsa, _Update > Time_ vaqt sinxronizatsiyasini siz uchun qayta ishga tushiradi.

## Tarmoq va disklar

### DNS imni qanday o'zgartiraman, Wi-Fi imni qanday ulashaman yoki ulanish tezligimni qanday tekshiraman?

DNS _Setup > Network > DNS_ ostida, _Setup > Network > QR Code_ telefon Wi-Fi ingizga qo'shilish uchun skanerlashi mumkin bo'lgan kodni ko'rsatadi, _Trigger > Speed Test > Network_ esa ulanishingizni o'lchaydi. [tarmoq](36-networking.md) ga qarang.

### Diskim qanchalik tezligini qanday tekshiraman?

_Trigger > Speed Test > Disk_ diskingizdagi jonli o'qish va yozish tezligini o'lchaydi, yoki terminaldan `omarchy disk speedtest` buyrug'i ham shuni qiladi.

## Printerlar va displeylar

### Printerni qanday qo'shaman?

Chop etish qutidan chiqqan holda sozlangan va ishlaydi, lekin tarmoqdagi printerlar o'z-o'zidan paydo bo'lmaydi, shuning uchun ularning har birini o'zingiz qo'shasiz:

1. Ilovalar panjarasidan (`Super + Alt + Space`) _Print Settings_ ni oching.
2. _Add_ ni tanlang va unga izlash uchun bir lahza vaqt bering. USB orqali ulangan printer va aksariyat tarmoq printerlari siz uchun topiladi.
3. Agar sizniki ro'yxatda bo'lmasa, _Network Printer > Internet Printing Protocol (ipp)_ ni tanlang va uning manzilini kiriting. Printerning o'z displeyi yoki uning veb-sahifasi bu nima ekanini aytadi, odatda `ipp/print` navbati bilan `192.168.1.50` kabi narsa bo'ladi.
4. _Forward_ ni tanlang va drayverni tanlang. Zamonaviy printer drayversiz _IPP Everywhere_ profilida eng yaxshi ishlaydi, eskisi esa modelning o'z drayverini xohlaydi.

Ilovalar birinchi bo'lib qaysi biriga murojaat qilishini tanlash uchun printerni o'ng tugma bilan bosing va _Set as Default_ ni, qog'oz o'lchami, duplex va sifatni o'rnatish uchun _Properties_ ni tanlang.

PDF faylga chop etish hech qanday printersiz ham ishlaydi.

### Apple Studio Display imda karnaylar + veb-kamerani qanday ishlataman?

USB-C ni ulash bilan hammasi ishlashi kerak deb o'ylaysiz, lekin afsuski unday emas. Uni ishonchli ishlashi uchun men topgan yechim — [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) dan foydalanish. Shunda karnaylar va veb-kamera ajoyib ishlaydi.

Apple displeylari (Studio ham, XDR ham) uchun yorqinlikni boshqarish o'rnatilgan bo'lib, oddiy klaviatura yorqinlik tugmalarida ishlaydi. [monitorlar](34-monitors.md#apple-displays) ga qarang.

## Fayllar

### Skrinshotlar yoki ekran yozuvlari saqlanadigan joyni qanday o'zgartiraman?

Saqlangan skrinshotlar sukut bo'yicha `~/Pictures/Screenshots` ga boradi. Boshqa katalogdan foydalanish uchun buni `~/.config/uwsm/env.d/` ostidagi faylga (masalan, `~/.config/uwsm/env.d/capture`) qo'shing:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ekran yozuvlari uchun ham `OMARCHY_SCREENRECORD_DIR` yordamida xuddi shunday qilishingiz mumkin.

Skrinshot vositasi Omasnap o'z skrinshot katalogini avtomatik yaratadi. Ekran yozuvi katalogini o'zingiz yarating, so'ng har qanday o'zgarish kuchga kirishi uchun Omarchy ni qayta ishga tushiring.
