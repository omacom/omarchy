# Ko'p beriladigan savollar

Birinchi haftalarda odamlar beradigan savollarga qisqa javoblar, to'liq hikoya berilgan bobga havola bilan birga. Agar biror narsa noma'lum emas, balki buzilgan bo'lsa, [Muammolarni bartaraf etish](50-troubleshooting.md) bo'limiga qarang.

## Birinchi kun

### Menyuni qanday ochaman yoki ilovani qanday ishga tushiraman?

`Super + Space` tugmalarini bosing. Bu Omarchy menyusini ochadi, u ayni paytda ilovalarni ishga tushirish vositasi hamdir: ilova nomini yozishni boshlang va `Enter` tugmasini bosing. `Super + Alt + Space` barcha ilovalarni panjara ko'rinishida ko'rsatadi. Qarang: [oynalar va ish maydonlari](08-navigation.md).

### Oynani qanday yopaman?

`Super + W`. Ko'chirish, o'lchamini o'zgartirish va qolgan ishlar uchun [oynalar va ish maydonlari](08-navigation.md) bo'limiga qarang.

### Barcha tezkor tugmalarni qanday ko'raman?

`Super + K` asosiy tezkor tugmalarning hammasini ekranda ko'rsatadi. To'liq ma'lumotnoma uchun [tezkor tugmalar](10-hotkeys.md) bo'limiga qarang.

### Ilovani qanday o'rnataman?

Omarchy menyusida _Install > Package_ bandini tanlang va uning nomini yozing. Agar u yerda bo'lmasa, _Install > AUR_ bandini sinab ko'ring. Qarang: [dasturiy ta'minotni o'rnatish va olib tashlash](17-other-packages.md).

### Barcha ortiqcha dasturiy ta'minotdan qanday qutilaman?

Agar sizga Obsidian yoki LibreOffice kabi dasturlar yoki boshqa oldindan o'rnatilgan narsalar kerak bo'lmasa, ularni juda oson olib tashlashingiz mumkin:

- **Bir vaqtda bitta paket:** o'rnatilgan har bir paketni ko'rish uchun _Remove > Package_ bandini ishga tushiring. Olib tashlamoqchi bo'lganlaringizni `Tab` bilan tanlang, so'ng tanlaganlaringizning hammasini `Return` bilan olib tashlang.
- **Veb-ilovalar:** kerak bo'lmagan oldindan o'rnatilgan veb-ilovalardan istalganini olib tashlash uchun _Remove > Web App_ bandidan foydalaning.
- **Hammasini bir vaqtda:** barcha oldindan o'rnatilgan qo'shimchalarni (veb-ilovalar, TUI lar va ixtiyoriy ilovalar) bir martada tozalab tashlash uchun _Remove > Preinstalls_ bandini ishga tushiring. Ularni ishga tushirgan tezkor tugmalar ham ular bilan birga yo'qoladi, shuning uchun sizda _Setup > Keyboard > Keybindings_ ostida o'zingiznikilar bilan to'ldirish uchun toza tugmalar birikmalari qoladi.

### Xato ketgan yangilanishni qanday bekor qilaman?

Yangilanishdan oldin Omarchy olgan tizim suratiga qayta yuklaning. Qarang: [tizim suratlari](48-system-snapshots.md).

### Parolimni qanday o'zgartiraman?

Omarchy menyusidagi _Update > Password_ bandi kirish parolingizni va disk parolini birgalikda o'zgartiradi. Qarang: [xavfsizlik](49-security.md#changing-your-passwords).

### Omarchy ni Windows yonida qanday ishga tushiraman?

[Windows bilan ikki tizimni yuklash](04-dual-boot-install.md) bo'limiga qarang. Buning o'rniga Windows ni Omarchy ichida ishga tushirish uchun [Windows VM](24-windows-vm.md) bo'limiga qarang.

## Klaviatura, soat va mintaqa

### Klaviatura tartiblari o'rtasida qanday almashaman?

Omarchy menyusida _Setup > Keyboard > Layouts_ ostida kerakli tartiblarni tanlang, so'ng ular o'rtasida aylanib o'tish uchun `Super + I` tugmalarini, orqaga qaytish uchun esa `Super + Shift + I` tugmalarini bosing. Bir nechtadan ortiq tartibga ega bo'lganingizdan keyin yuqori panel joriy tartibingizni ko'rsatadi va siz uni bosish orqali ham almashishingiz mumkin. Qarang: [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Soat formatini 12 soatlik formatga qanday o'zgartiraman?

Umumiy formatlar, jumladan 12 soatlik formatlar orasida aylanib o'tish uchun yuqori paneldagi soatni o'ng tugma bilan bosing. Formatni to'g'ridan-to'g'ri ham o'rnatishingiz mumkin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu Yakshanba 10:55 AM ko'rinishini beradi.

### Vaqt mintaqamni qanday o'zgartiraman?

Omarchy menyusida _Setup > Region > Timezone_ bandini ishga tushiring va ro'yxatdan tanlang. Sayohat qilganingizda, Omarchy mahalliy vaqt boshqacha ekanini sezadi va almashtirishni taklif qiladi. Agar vaqt mintaqasi to'g'ri bo'lsa-yu, lekin soatning o'zi adashgan bo'lsa, _Update > Time_ vaqt sinxronizatsiyasini siz uchun qayta ishga tushiradi.

## Tarmoq va disklar

### DNS imni qanday o'zgartiraman, Wi-Fi imni qanday ulashaman yoki ulanish tezligimni qanday tekshiraman?

DNS _Setup > Network > DNS_ ostida joylashgan, _Setup > Network > QR Code_ telefon Wi-Fi ingizga qo'shilishi uchun skanerlay oladigan kodni ko'rsatadi va _Trigger > Speed Test > Network_ ulanishingizni o'lchaydi. Qarang: [tarmoq](36-networking.md).

### Diskim qanchalik tez ekanini qanday tekshiraman?

_Trigger > Speed Test > Disk_ diskingizdagi jonli o'qish va yozish tezligini o'lchaydi, yoki terminaldan `omarchy disk speedtest` buyrug'ini bering.

## Printerlar va displeylar

### Printer qanday qo'shaman?

Chop etish qutidan chiqqan holida sozlangan va ishlaydi, lekin tarmoqdagi printerlar o'z-o'zidan paydo bo'lmaydi, shuning uchun har birini o'zingiz qo'shasiz:

1. Ilovalar panjarasidan (`Super + Alt + Space`) _Print Settings_ ni oching.
2. _Add_ bandini tanlang va qidirishi uchun unga bir oz vaqt bering. USB orqali ulangan printer va ko'pgina tarmoq printerlari siz uchun topiladi.
3. Agar sizniki ro'yxatda bo'lmasa, _Network Printer > Internet Printing Protocol (ipp)_ bandini tanlang va uning manzilini kiriting. Printerning o'z displeyi yoki uning veb-sahifasi bu nima ekanini aytadi, odatda `ipp/print` navbati bilan `192.168.1.50` kabi biror narsa bo'ladi.
4. _Forward_ bandini tanlang va drayverni tanlang. Zamonaviy printer drayversiz _IPP Everywhere_ profilida eng yaxshi ishlaydi, eskisi esa modelning o'z drayverini xohlaydi.

Ilovalaringiz birinchi bo'lib qaysi biriga murojaat qilishini tanlash uchun printerni o'ng tugma bilan bosib _Set as Default_ bandini, qog'oz o'lchami, ikki tomonlama chop etish va sifatni o'rnatish uchun esa _Properties_ bandini tanlang.

Hech qanday printersiz ham PDF faylga chop etish ishlaydi.

### Apple Studio Display da dinamiklar + veb-kamerani qanday ishlataman?

USB-C ni ulashning o'zi bilan hammasining ishlashini o'ylardingiz, lekin afsuski unday emas. Uni ishonchli ishlatish uchun men topgan yechim — [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) dan foydalanish. Keyin dinamiklar va veb-kamera juda soz ishlaydi.

Apple displeylari (Studio ham, XDR ham) uchun yorqinlikni boshqarish o'rnatilgan bo'lib, oddiy klaviatura yorqinlik tugmalarida ishlaydi. Qarang: [monitorlar](34-monitors.md#apple-displays).

## Fayllar

### Skrinshotlar yoki ekran yozuvlari saqlanadigan joyni qanday o'zgartiraman?

Saqlangan skrinshotlar sukut bo'yicha `~/Pictures/Screenshots` ga o'tadi. Boshqa katalogdan foydalanish uchun buni `~/.config/uwsm/env.d/` ostidagi faylga (masalan, `~/.config/uwsm/env.d/capture`) qo'shing:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ekran yozuvlari uchun ham `OMARCHY_SCREENRECORD_DIR` dan foydalanib xuddi shunday qilishingiz mumkin.

Omasnap, skrinshot vositasi, skrinshot katalogini avtomatik yaratadi. Ekran yozuvi katalogini o'zingiz yarating, so'ng har ikkala o'zgarish ham kuchga kirishi uchun Omarchy ni qayta ishga tushiring.
