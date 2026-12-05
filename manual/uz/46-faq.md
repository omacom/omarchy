# Ko‘p so‘raladigan savollar

### Klaviatura tartiblari o‘rtasida qanday almashaman?

Omarchy menyusida _Setup > Keyboard > Keyboard Inputs_ ostida kerakli tartiblarni tanlang, keyin ular o‘rtasida o‘tish uchun `Super + I` ni, orqaga qaytish uchun `Super + Shift + I` ni bosing. Bittadan ortiq tartib bo‘lsa, panelda joriy tartib ko‘rsatiladi va uni bosib ham almashishingiz mumkin. Qo‘shimcha ma’lumot uchun [Klaviatura, sichqoncha, trekpad](34-keyboard-mouse-trackpad.md) sahifasiga qarang.

### Soat formatini 12 soatlik formatga qanday o‘zgartiraman?

Umumiy formatlar, jumladan 12 soatlik formatlar o‘rtasida o‘tish uchun paneldagi soatni o‘ng tugma bilan bosing. Formatni bevosita ham o‘rnatishingiz mumkin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bu Yakshanba 10:55 AM ko‘rinishida aks etadi.

### Vaqt mintaqasini qanday o‘zgartiraman?

Omarchy menyusida _Setup > Region > Timezone_ ni ishga tushiring va ro‘yxatdan tanlang. Agar vaqt mintaqasi to‘g‘ri bo‘lsa-yu, soatning o‘zi siljib ketgan bo‘lsa, _Update > Time_ vaqt sinxronlashuvini siz uchun qayta ishga tushiradi.

### DNS ni qanday o‘zgartiraman, Wi-Fi ni qanday ulashaman yoki ulanish tezligini qanday tekshiraman?

Bularning barchasi [tarmoq](35-networking.md) sahifasida.

### Diskim qanchalik tez ekanini qanday tekshiraman?

_Trigger > Speed Test > Disk Speed Test_ diskdagi jonli o‘qish va yozish tezligini o‘lchaydi, yoki terminaldan `omarchy disk speedtest` buyrug‘ini ishga tushiring.

### Printerni qanday qo‘shaman?

Chop etish tayyor holatda sozlangan va ishlaydi, har bir printerni o‘zingiz ilovalarni ishga tushirgichdagi (`Super + Alt + Space`) _Print Settings_ dan qo‘shasiz.

_Add_ ni tanlang va qidiruv uchun unga biroz vaqt bering: USB orqali ulangan printer hamda aksariyat tarmoq printerlari siz uchun topiladi. Agar sizniki ro‘yxatda bo‘lmasa, _Network Printer > Internet Printing Protocol (ipp)_ ni tanlang va uning manzilini kiriting — printerning o‘z displeyi yoki veb-sahifasi bu nima ekanini aytadi, odatda `ipp/print` navbatiga ega `192.168.1.50` kabi biror manzil. Keyin _Forward_ drayver taklif qiladi; zamonaviy printer drayversiz _IPP Everywhere_ profilida eng yaxshi ishlaydi, eskisi esa modelning o‘z drayverini talab qiladi.

Ilovalaringiz birinchi bo‘lib qaysi printerga murojaat qilishini tanlash uchun printerni o‘ng tugma bilan bosib _Set as Default_ ni, qog‘oz o‘lchami, ikki tomonlama chop etish va sifatni o‘rnatish uchun _Properties_ ni tanlang.

Tarmoqdagi printerlar qo‘shilmasdan chiqib keladigan avtomatik aniqlash qayta ishlanayotgani sababli hozircha o‘chirilgan, shuning uchun yuqoridagi birinchi qadam avtomatik emas, siz bajarasiz. PDF faylga chop etish umuman printersiz ham ishlaydi.

### Skrinshotlar yoki ekran yozuvlari saqlanadigan joyni qanday o‘zgartiraman?

Saqlangan skrinshotlar odatiy holatda `~/Pictures/Screenshots` ga boradi. Boshqa katalog ishlatish uchun buni `~/.config/uwsm/env.d/` ichidagi faylga (`~/.config/uwsm/env.d/capture` kabi) qo‘shing:

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ekran yozuvlari uchun ham `OMARCHY_SCREENRECORD_DIR` yordamida xuddi shunday qilishingiz mumkin.

Omasnap o‘z skrinshot katalogini avtomatik yaratadi. Ekran yozuvi katalogini o‘zingiz yarating, so‘ng muhitdagi har ikkala o‘zgarish ham kuchga kirishi uchun Omarchy ni qayta ishga tushiring.

### Apple Studio Display da karnaylar + veb-kamerani qanday ishlataman?

USB C ni ulashning o‘zi bilan hammasi ishlashi kerak deb o‘ylagan bo‘lardigiz, ammo afsuski bunday emas. Ishonchli ishlashi uchun topgan yechimim — [WJESOG DisplayPort + USB-A => USB-C kabeli](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) dan foydalanish. Keyin karnaylar va veb-kamera ajoyib ishlaydi.

Yodda tuting, Omarchy da Apple Display lar (Studio ham, XDR ham) uchun oddiy klaviatura yorug‘lik tugmalari yordamida o‘rnatilgan yorug‘lik boshqaruvi mavjud.

### Barcha qo‘shimcha dasturlardan qanday qutulsam bo‘ladi?

Agar Obsidian, LibreOffice yoki boshqa oldindan o‘rnatilgan narsalar kabi dasturlarni istamasangiz, ularni juda oson olib tashlashingiz mumkin.

O‘rnatilgan har bir paketni ko‘rish uchun _Remove > Package_ ni ishga tushiring. Keyin tab tugmasi bilan olib tashlamoqchi bo‘lgan paketlarni tanlashingiz va return tugmasi bilan tanlagan barcha narsalaringizni olib tashlashni boshlashingiz mumkin.

Istalmagan oldindan o‘rnatilgan veb-ilovalardan istalganini olib tashlash uchun Omarchy menyusidagi _Remove > Web App_ dan ham foydalanishingiz mumkin.

Yoki oldindan o‘rnatilgan barcha qo‘shimchalar — veb-ilovalar, TUI lar va majburiy bo‘lmagan ilovalarni bir yo‘la supurib tashlash uchun _Remove > Preinstalls_ ni ishga tushiring. Ularni ishga tushiradigan tezkor tugmalar ham ular bilan birga yo‘qoladi, shunda sizda `~/.config/hypr/bindings.lua` da o‘zingiznikilar bilan to‘ldirish uchun toza bog‘lanishlar ro‘yxati qoladi.

---

Xatolar va buzilgan qismlar uchun [Muammolarni bartaraf etish bo‘limi](45-troubleshooting.md) ga qarang.
