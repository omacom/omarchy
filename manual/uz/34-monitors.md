# Monitorlar

Ekranlaringiz haqidagi deyarli hamma narsa bitta joyda sozlanadi: yuqori paneldagi displey paneli, uni displey belgisini bosish yoki `Super + Ctrl + D` tugmalarini bosish orqali ochasiz. U har bir monitorning masshtabi, yorqinligi, o'lchami, yangilanish tezligi, aylanishi va joylashuvini, shuningdek butun ish stoli uchun matn o'lchamini belgilaydi. Bu bob panelni, unga mos keladigan tezkor tugmalarni va panel qamrab olmaydigan bir nechta narsa uchun konfiguratsiya faylini ko'rib chiqadi.

![Matn o'lchami slayderi, 1x dan 4x gacha masshtab tugmalari va ikkita monitor joylashuvi ko'rsatilgan displey paneli](images/monitors-display-panel.webp)

### Masshtablash

Masshtab — hamma narsa qanchalik katta chizilishidir. Omarchy har bir monitor uchun masshtabni Hyprland tanlashiga qo'yib beradi, shuning uchun pastroq zichlikdagi displey 2x ga majburlanmaydi. Agar tanlov sizga ma'qul kelmasa, aytaylik, 27" yoki 32" 4K da, uni o'zgartiring:

- Displey panelida masshtabni tanlang (`Super + Ctrl + D`), yoki
- Asosiy masshtablar (1x, 1.25x, 1.6x, 2x, 3x, 4x) bo'ylab yuqoriga `Super + /` bilan va pastga `Super + Alt + /` bilan qadam-baqadam o'ting.

Qanday bo'lmasin, o'zgarish faqat siz fokus qilgan monitorga qo'llaniladi, shuning uchun noutbuk ekrani va tashqi displey har biri o'z masshtabiga ega bo'lishi mumkin.

Paneldagi tanlovlaringiz har bir jismoniy monitor uchun `~/.local/state/omarchy/monitors/settings` da saqlanadi, shuning uchun ular qayta yuklashdan keyin ham saqlanib qoladi va monitor keyingi safar qaysi port yoki dokka ulanganidan qat'i nazar, uni kuzatib boradi.

#### Ba'zi ilovalar juda katta bo'lib chiqqanda

GTK va X11 ilovalari har bir monitor masshtabi qoidasidan istisno hisoblanadi. Ular barcha ekranlar uchun bitta masshtabni baham ko'radi, u `GDK_SCALE` deb ataladigan muhit o'zgaruvchisi bilan belgilanadi va siz displey panelida masshtab tanlamaguningizcha ular 2x displey uchun chizilgan holda ishga tushadi. Shuning uchun 1080p yoki 1440p displeyda ular juda katta bo'lib chiqishi mumkin.

Tuzatish — panelda o'sha monitor uchun 1x ni tanlash, keyin juda katta ilovalarni yopib qayta ochish, chunki o'zgarish faqat undan keyin ishga tushirilgan ilovalarga yetib boradi. (Barcha oynalarni birato'la `Ctrl + Alt + Del` bilan yopishingiz mumkin!)

Siz masshtab tanlaganingizdan so'ng, `GDK_SCALE` eng past masshtabli monitorni kuzatadi, shuning uchun ikkita har xil ekran bilan bu ilovalar boshqasida juda katta bo'lgandan ko'ra, zichroq ekranda biroz kichkina bo'lib chiqadi.

### Matnni kattalashtirish yoki kichraytirish

Monitor masshtabi hamma narsaning o'lchamini o'zgartiradi. Agar siz faqat kattaroq yoki kichikroq _matn_ ni istasangiz, displey panelidagi matn o'lchami slayderidan yoki uning ortidagi buyruqdan foydalaning:

```
omarchy display text size 14
```

Bu 9 dan 20 gacha bo'lgan piksel o'lchamini qabul qiladi va Omarchy qobig'i, GTK ilovalari va terminalingizni birgalikda harakatlantiradi, shuning uchun butun ish stoli mutanosib bo'lib qoladi. Qayerda ekanligingizni ko'rish uchun uni argumentsiz ishga tushiring va standart holatga qaytish uchun `omarchy display text size reset` dan foydalaning. Foot — yagona orqada qoluvchi: uning konfiguratsiyasini qayta yuklashning imkoni yo'q, shuning uchun ishlayotgan terminallar siz yangisini ochmaguningizcha eski o'lchamini saqlab qoladi.

### Yorqinlikni boshqarish

Monitor yorqinligi yorqinlikni oshirish/pasaytirish uchun maxsus funksiya tugmalari bilan boshqariladi. Maksimal yoki minimal yorqinlikka o'tish uchun ularni bosayotganda `Shift` ni ushlab turing. Tugmalar siz fokus qilgan displeyni boshqaradi, shuning uchun tashqi monitorlar noutbuk ekrani bilan bir xil tarzda sozlanadi, yoki monitor taqdim etadigan yadro orqa yoritgichi orqali, yoki DDC/CI (kabel orqali monitorni boshqarish standarti) orqali.

### Noutbuk displeylarini kengaytirish va aks ettirish

Tashqi ekranni noutbukingizga ulaganingizda, displey avtomatik ravishda kengaytiriladi. Buni displey panelidagi _Extend_ | _Mirror_, Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Alt + Delete` bilan aks ettirishga o'zgartirishingiz mumkin. Bu, ayniqsa, o'sha tashqi ekran proyektor bo'lsa va siz ishlayotganingizda biror narsa ko'rsatmoqchi bo'lsangiz, juda foydali.

Kengaytirayotganingizda noutbuk qopqog'ini yopish ichki ekranni avtomatik o'chiradi, qopqoqni ochish esa uni qayta yoqadi. Buni Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Delete` yordamida qo'lda ham boshqarishingiz mumkin.

Qopqoqni yopish nima qilishi quvvat va ekranlarga bog'liq:

| Vaziyat | Qopqoq yopilganda |
| --- | --- |
| Elektr tarmog'iga ulangan, tashqi ekran ulangan | Noutbuk uyg'oq qoladi, hatto tashqi ekran qisqa muddatga uzilib qolsa ham |
| Elektr tarmog'iga ulangan, tashqi ekran yo'q | Noutbuk qulflanadi, lekin uxlamaydi |
| Bateriyada | Noutbuk odatdagidek uyquga ketadi |

### Bir nechta ekranni joylashtirish

Displey paneli ekranlaringizni ular turgan joyda chizadi: birini boshqasining yoniga sudrab olib boring, shunda u o'sha yerga ko'chadi va joylashuv har bir monitorning boshqa sozlamalari bilan birga saqlanadi.

Panel qamrab olmaydigan har qanday narsa uchun `~/.config/hypr/monitors.lua` ga `hl.monitor` yozuvlarini qo'shing. Fayl monitorni o'chiq holda saqlash, panel taklif qilmaydigan rejimlar, 10-bit rang va o'zgaruvchan yangilanish tezligi uchun izohlangan misollar bilan birga keladi va [Hyprland monitor hujjatlarida](https://wiki.hypr.land/Configuring/Basics/Monitors/) qolganlari bor. Bir nechta ekranni joylashtirishda sizga yordam beradigan TUI ni istasangiz, [Hyprmon](https://github.com/erans/hyprmon/) ni ham ko'rib chiqishingiz mumkin.

Omarchy hech qachon `monitors.lua` ni tahrirlamaydi va panelda qilingan tanlovlar undagi o'sha monitor uchun har qanday qoidadan ustun keladi. Agar monitorlaringizni butunlay o'sha faylda sozlashni afzal ko'rsangiz, unga `omarchy_monitor_panel_settings = false` ni qo'shing va paneldagi o'zgarishlar faqat Hyprland qayta yuklanguncha davom etadi.

### Ekranlar orasida harakatlanish

O'q tugmalari joylashuvingizda chekkani baham ko'radigan monitorlar bo'ylab ishlaydi. Faqat burchakda tegib turadigan yoki orasida bo'shliq bo'lgan ekranlar qo'shni emas, shuning uchun ular orasida harakatlanish uchun `Ctrl + Alt + Tab` dan foydalaning.

| Tezkor tugma | Monitorlar bo'ylab |
| --- | --- |
| `Super + Arrow` | O'sha yo'nalishda oyna qolmagandan so'ng fokusni o'sha tomondagi monitorga ko'chiradi |
| `Super + Shift + Arrow` | O'sha tomondagi monitordagi oyna bilan almashadi |
| `Super + Alt + Arrow` | Oynani o'sha tomondagi monitordagi guruhga ko'chiradi |
| `Super + Shift + Ctrl + Arrow` | Oynani o'sha tomondagi monitorga, u ko'rsatayotgan ish maydoniga ko'chiradi |
| `Super + Shift + Alt + Arrow` | Ish maydonini o'sha tomondagi monitorga ko'chiradi, agar bo'sh bo'lsa uning raqamini saqlab qoladi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Joylashuv qanday bo'lishidan qat'i nazar, fokusni keyingi yoki oldingi monitorga ko'chiradi |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Siz turgan monitorda qoladi |

### Har bir monitordagi ish maydonlari

Har bir monitorda o'zining 1 dan 10 gacha bo'lgan ish maydonlari bor, shuning uchun `Super + 1` har doim siz turgan monitorning birinchi ish maydonini anglatadi.

Qolganlari sizga faqat ma'lum bir monitor uchun Hyprland [ish maydoni qoidalarini](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) yoki oyna qoidalarini yozsangiz kerak bo'ladi. Sahna ortida Hyprland hanuz ish maydonlarini barcha monitorlar bo'ylab raqamlaydi: noutbuk ekraningiz (yoki birinchi monitoringiz) 1–10 ni oladi, keyingi monitor 11–20 ni oladi va hokazo, har bir monitor har safar uni ulaganingizda o'z blokini saqlab qoladi. Qoidalaringizda o'sha raqamlardan foydalaning, shuning uchun 12-ish maydoni ikkinchi monitoringizning ikkinchi ish maydonidir. `~/.local/state/omarchy/monitors/workspaces` har bir monitorda qaysi blok borligini ro'yxatlaydi.

### Apple displeylari

Agar siz Apple displeyidan foydalanayotgan bo'lsangiz, oddiy klaviatura yorqinlik tugmalari ham siz unga fokus qilganingizda avtomatik ishlaydi. Bu displey yadro orqa yoritgichini taqdim etganda o'sha orqali, aks holda `asdcontrol` buyrug'i orqali amalga oshiriladi.

Intel mashinalarida Apple displeylariga oddiy Thunderbolt kabeli bilan ulaning. Thunderbolt bo'lmagan boshqa mashinalarda uni ishlashi uchun odatda [DP + USB-A -> USB-C kabeli](https://www.amazon.com/dp/B0BNX7MS6N) dan foydalanishingizga to'g'ri keladi. O'sha kabel Studio Display karnaylari va veb-kamerasining ishonchli ishlashini ta'minlaydigan narsadir ham.

Agar siz Apple 6K XDR displeyidan foydalanayotgan bo'lsangiz, `hyprctl monitors` ro'yxatingizda xayoliy ekranni ko'rishingiz mumkin. Buni `~/.config/hypr/monitors.lua` dagi `hl.monitor({ output = "DP-2", disabled = true })` kabi narsa bilan o'chirishingiz mumkin.

### Qaysi monitorni sotib olish kerak

Omarchy 2x imkoniyatiga ega retina darajasidagi displeyda eng yaxshi ishlaydi. Yoqimli, tiniq dasturchi shriftlarini olish uchun sizga shu kerak va yuqori o'lchamli ekranli deyarli barcha yangi premium noutbuklar shunga moslashtirilgan. Ish stolida bu 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) yoki 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) deganidir.
