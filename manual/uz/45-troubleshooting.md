# Muammolarni bartaraf etish

### Yangilash bilan tizimimni buzib qo‘ydim!

Avval [tizimingizni](47-system-snapshots.md) so‘nggi yangilashdan oldingi versiyaga qaytarib ko‘ring. Agar bu ish bermasa, muammoingizni Discord dagi #omarchy-help kanalida baham ko‘rish uchun `omarchy-debug` dan foydalaning. Agar bularning barchasi ham ish bermasa, `omarchy-reinstall` yordamida standart konfiguratsiyalar va paketlarni qayta o‘rnatishingiz mumkin.

### Nega ba’zi ilovalar displeyimda juda katta ko‘rinadi?

Omarchy GTK va X11 ilovalari uchun 2x yuqori aniqlikdagi displeyni nazarda tutadi, shuning uchun displey panelida (`Super + Ctrl + D`) masshtab tanlamaguningizcha `GDK_SCALE` ni 2 ga o‘rnatadi. Agar siz 1x displeyda bo‘lsangiz va GTK yoki X11 ilovalari haddan tashqari katta chiqsa, displey panelida u uchun 1x ni tanlang yoki `~/.config/hypr/monitors.lua` ga `hl.env("GDK_SCALE", "1")` ni qo‘shing (keyin haddan tashqari katta bo‘lgan har qanday ilovani qayta ishga tushiring). Qarang: [monitorlar bo‘yicha qo‘llanma](33-monitors.md).

Spotify uchun interfeysni kichraytirish uchun `Ctrl + Minus` dan foydalanishingiz mumkin (kattalashtirish uchun esa `Ctrl + Plus` dan).

### Nega barcha Super tugma birikmalarim ishlamay qoldi?

Ba’zi ASUS ROG va TUF noutbuklarida `Fn + Super` — osonlikcha sezilmay qoladigan birikma bo‘lib, u proshivkadagi Windows tugmasi qulfini yoqib-o‘chiradi (o‘yin paytida tasodifan o‘yindan chiqib ketmasligingiz uchun mo‘ljallangan). Ekranda hech narsa bu sodir bo‘lganini bildirmaydi. Qulf yoqilgan paytda Super umuman hech narsa chiqarmaydi — shuning uchun Super dan foydalanadigan har bir Omarchy birikmasi shunchaki to‘xtaydi va bu Hyprland buzilgandek ko‘rinadi.

`~/.config/hypr/` ichini kovlashdan oldin `Fn + Super` ni bir marta bosing, agar bu Super ni qaytarmasa, qulfni yoqilgan holda qoldirmaslik uchun uni yana bosing. Bu Fn-lock emas, u faqat F-tugmalar qatori nima qilishini o‘zgartiradi.

### Wi-Fi, Bluetooth, audio yoki trekpadim birdan ishlamay qoldi

Qayta yuklashdan oldin, muammoli quyi tizimni o‘zini alohida qayta ishga tushirib ko‘ring. Omarchy menyusidagi _Yangilash > Uskuna_ bo‘limida Wi-Fi, Bluetooth, Audio va Trackpad bor, ulardan birini qayta yuklash “besh daqiqa oldin ishlayotgan edi” holatlarining aksariyatini hal qiladi — qayta ulanmayotgan Bluetooth garniturasi, uyqudan keyin ishlamay qolgan trekpad, monitorni uzganingizda yo‘qolib qolgan ovoz.

### Nega tashqi karnaylarim ovoz chiqarmayapti?

Ehtimol, ular asosiy chiqish qurilmasi sifatida o‘rnatilmagan. Panelning o‘ng tomonidagi karnay belgisini bosing, shunda ovoz balandligi qalqib chiquvchi oynasi ochiladi, u yerda chiqish qurilmasini tanlashingiz mumkin (har bir ilova uchun ovoz balandligini alohida sozlash ham mumkin).

### Noutbuk karnaylarim ovozi g‘alati chiqyapti

Ba’zi noutbuklarda Omarchy o‘rnatilgan karnaylarning chastota javobini to‘g‘rilaydigan karnay sozlamasini avtomatik qo‘llaydi. `omarchy audio tuning status` mashinangizda shunday sozlamalardan biri faol yoki yo‘qligini aytadi, `omarchy audio tuning off` esa karnaylarni xom holatda eshitishni afzal ko‘rsangiz, uni o‘chiradi.

### Nega parolim bilan kira olmayman yoki sudo ishlata olmayman?

Ehtimol, uni o‘n marta noto‘g‘ri kiritgansiz va bloklanib qolgansiz. Bloklash ikki daqiqadan keyin o‘z-o‘zidan tugaydi. Agar kuta olmasangiz va bu qulflash ekranida sodir bo‘layotgan bo‘lsa, yangi TTY ni boshlash uchun `CTRL + ALT + F2` ni bosishingiz mumkin, u yerda root sifatida kirishingiz, keyin `faillock --reset --user [your-username]` ni ishga tushirishingiz mumkin. Bu bloklashni tiklaydi va davom etishingiz mumkin.

### Parolim qabul qilinadi, lekin login ekraniga qaytaman

Buzilgan seans muhiti fayli parolingiz to‘g‘ri bo‘lsa ham ish stoli boshlanishiga to‘sqinlik qilishi mumkin. Bu ayniqsa `~/.config/uwsm/env.d/` ni tahrirlagandan keyin tekshirishga arziydi.

`Ctrl + Alt + F2` ni bosing, odatdagi foydalanuvchi nomingiz va parolingiz bilan kiring va joriy yuklanishning foydalanuvchi jurnalini tekshiring:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Muhit chiqishi belgisi topilmadi degan xabardan biroz oldin muhit fayllaringizdan birini ko‘rsatadigan xatoni, masalan, `bad substitution` ni qidiring. Qayta kirishga urinib ko‘rishdan oldin o‘sha faylni `env.d` dan tashqariga ko‘chiring. Masalan, agar xato `99-custom` ni ko‘rsatsa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM sintaksis xatosi bor faylni o‘tkazib yuboradi, lekin faqat fayl ishlayotganda paydo bo‘ladigan halokatli xato, masalan, `bad substitution`, hali ham ish stoli boshlanishiga to‘sqinlik qilishi mumkin. Tizim suratini orqaga qaytarish bu fayllarni tuzatmaydi, chunki `/home` orqaga qaytarilmaydi.

Kira olganingizdan keyin, saqlangan nusxani qaytarishdan oldin uni tuzating. `sh -n` faylni ishga tushirmasdan sintaksis xatolarini ushlaydi, lekin u manba sifatida yuklanganda sodir bo‘ladigan har bir xatoni ushlay olmaydi. O‘zgarishlarni sinab ko‘rayotganda ishlaydigan terminalni ochiq qoldiring.

### Nega 1Password SSH Agent / CLI uchun 1Password avtorizatsiya so‘rovlari paydo bo‘lmayapti?

Bu 2 sababga ko‘ra sodir bo‘lishi mumkin:

To‘liq tasdiqlash so‘rovi paydo bo‘lishi uchun Settings > Advanced > Use Hardware Acceleration yoqilgan bo‘lishi kerak. _Eslatma: Bu ishlay boshlashi uchun qayta yuklash talab qilinadi._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Yoki agar yuklanishdan beri 1Password ni ishga tushirmagan bo‘lsangiz, so‘rov paydo bo‘lmaydi.
