# Monitorlar

Ekranlaringizga oid deyarli hamma narsa bitta joyda sozlanadi: yuqori paneldagi displey paneli, uni displey belgisini bosish yoki `Super + Ctrl + D` tugmalarini bosish orqali ochasiz. U har bir monitorning masshtabini, yorqinligini, aniqligini, yangilanish tezligini, burilishini va joylashuvini, shuningdek butun ish stoli uchun matn o'lchamini sozlaydi. Ushbu bobda panel, unga bog'liq tezkor tugmalar va panel qamrab olmaydigan bir nechta narsa uchun konfiguratsiya fayli yoritiladi.

![Matn o'lchami slayderi, 1x dan 4x gacha masshtab tugmalari va ikkita monitor joylashuvi ko'rsatilgan displey paneli](images/monitors-display-panel.webp)

### Masshtablash

Masshtab — hamma narsa qanchalik katta chizilishidir. Omarchy har bir monitor uchun masshtabni Hyprland'ning o'ziga tanlash imkonini beradi, shuning uchun pastroq zichlikdagi displey 2x ga majburlanmaydi. Agar tanlov sizga yoqmasa, masalan, 27" yoki 32" 4K monitorda, uni o'zgartiring:

- Displey panelida (`Super + Ctrl + D`) masshtabni tanlang, yoki
- Asosiylari (1x, 1.25x, 1.5x, 2x, 3x, 4x) orasida yuqoriga o'tish uchun `Super + /` va pastga o'tish uchun `Super + Alt + /` bilan qadam-baqadam o'ting.

Har qanday holatda ham o'zgarish faqat siz fokusda turgan monitorga qo'llaniladi, shuning uchun noutbuk ekrani va tashqi displey har biri o'z masshtabiga ega bo'lishi mumkin.

Panelda qilgan tanlovlaringiz har bir fizik monitor uchun `~/.local/state/omarchy/monitors/settings` faylida saqlanadi, shuning uchun ular qayta yuklashdan keyin ham saqlanib qoladi va monitor keyingi safar qaysi port yoki dokka ulanganidan qat'i nazar, uni kuzatib boradi.

#### Ba'zi ilovalar haddan tashqari katta chiqqanda

GTK va X11 ilovalari monitor bo'yicha masshtablashdan istisnodir. Ular barcha ekranlar uchun bitta masshtabni baham ko'radi, u `GDK_SCALE` deb nomlangan muhit o'zgaruvchisi orqali belgilanadi va siz displey panelida masshtab tanlamaguningizcha ular 2x displey uchun chizilgan holda ishga tushadi. Shuning uchun 1080p yoki 1440p displeyda ular haddan tashqari katta chiqishi mumkin.

Tuzatish — panelda o'sha monitor uchun 1x ni tanlash, so'ngra haddan tashqari katta ilovalarni yopib, qayta ochish, chunki o'zgarish faqat undan keyin ishga tushirilgan ilovalarga yetib boradi. (Barcha oynalarni birato'la `Ctrl + Alt + Del` bilan yopishingiz mumkin!)

Masshtabni tanlaganingizdan so'ng, `GDK_SCALE` eng past masshtabli monitorni kuzatadi, shuning uchun ikkita turli ekranda bu ilovalar ikkinchisida haddan tashqari katta bo'lish o'rniga zichrog'ida biroz kichik chiqadi.

### Matnni kattalashtirish yoki kichiklashtirish

Monitor masshtabi hamma narsaning o'lchamini o'zgartiradi. Agar sizga faqat kattaroq yoki kichikroq _matn_ kerak bo'lsa, displey panelidagi matn o'lchami slayderidan yoki uning ortidagi buyruqdan foydalaning:

```
omarchy display text size 14
```

Bu 9 dan 20 gacha piksel o'lchamini qabul qiladi va Omarchy qobig'ini, GTK ilovalarini va terminalingizni birgalikda harakatlantiradi, shuning uchun butun ish stoli mutanosib bo'lib qoladi. Qayerda ekanligingizni ko'rish uchun uni argumentsiz ishga tushiring va standart holatga qaytish uchun `omarchy display text size reset` buyrug'ini bering. Foot yagona orqada qoluvchi: uning konfiguratsiyasini qayta yuklashning imkoni yo'q, shuning uchun ishlayotgan terminallar yangisini ochmaguningizcha eski o'lchamni saqlab qoladi.

### Yorqinlikni boshqarish

Monitor yorqinligi yorqinlikni oshirish/pasaytirish uchun mo'ljallangan maxsus funksiya tugmalari bilan boshqariladi. Maksimal yoki minimal yorqinlikka o'tish uchun ularni bosayotganda `Shift` ni ushlab turing. Tugmalar siz fokusda turgan displeyni boshqaradi, shuning uchun tashqi monitorlar noutbuk ekrani kabi sozlanadi, monitor ochib beradigan yadro orqa yoritgichi orqali yoki DDC/CI (monitorni uning kabeli orqali boshqarish standarti) orqali.

### Noutbuk displeylarini kengaytirish va aks ettirish

Tashqi ekranni noutbukingizga ulaganingizda displey avtomatik ravishda kengaytiriladi. Buning o'rniga uni aks ettirishga displey panelidagi _Extend_ | _Mirror_ bilan, Omarchy menyusidagi _Trigger > Hardware_ bilan yoki `Super + Ctrl + Alt + Delete` bilan o'zgartirishingiz mumkin. Bu ayniqsa tashqi ekran proyektor bo'lsa va siz ishlayotganingizda biror narsani ko'rsatmoqchi bo'lsangiz foydali.

Kengaytirayotganingizda noutbuk qopqog'ini yopish ichki ekranni avtomatik ravishda o'chiradi, qopqoqni ochish esa uni qayta yoqadi. Buni Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Delete` yordamida qo'lda ham boshqarishingiz mumkin.

Qopqoqni yopish nima qilishi quvvat va ekranlarga bog'liq:

| Vaziyat | Qopqoqni yopish |
| --- | --- |
| Elektrga ulangan, tashqi ekran ulangan | Tashqi ekran qisqa vaqtga uzilib qolsa ham noutbuk uyg'oq qoladi |
| Elektrga ulangan, tashqi ekran yo'q | Noutbuk qulflanadi, lekin uxlamaydi |
| Batareyada | Noutbuk odatdagidek uyquga ketadi |

### Bir nechta ekranni joylashtirish

Displey paneli ekranlaringizni ular turgan joyda chizadi: birini boshqasining yon tomoniga tortib, o'sha yerga ko'chiring va joylashuv har bir monitorning boshqa sozlamalari bilan birga saqlanadi.

Panel qamrab olmaydigan har qanday narsa uchun `~/.config/hypr/monitors.lua` fayliga `hl.monitor` yozuvlarini qo'shing. Fayl monitorni o'chiq holda saqlash, panel taklif qilmaydigan rejimlar, 10-bit rang va o'zgaruvchan yangilanish tezligi uchun izoh berilgan misollar bilan yetkaziladi va qolganlari [Hyprland monitorlari hujjatlarida](https://wiki.hypr.land/Configuring/Basics/Monitors/) bor. Agar bir nechta ekranni joylashtirishda sizga yordam beradigan TUI kerak bo'lsa, [Hyprmon](https://github.com/erans/hyprmon/) ni ham ko'rib chiqishingiz mumkin.

Omarchy `monitors.lua` ni hech qachon tahrirlamaydi va panelda qilingan tanlovlar undagi xuddi shu monitor uchun har qanday qoidadan ustun turadi. Agar monitorlaringizni butunlay o'sha faylda sozlashni afzal ko'rsangiz, unga `omarchy_monitor_panel_settings = false` ni qo'shing va paneldagi o'zgarishlar faqat Hyprland qayta yuklangunicha amal qiladi.

### Ekranlar o'rtasida harakatlanish

Strelka tugmalari joylashuvingizda umumiy qirrani baham ko'radigan monitorlar bo'ylab ishlaydi. Faqat burchakda tegib turadigan yoki orasida bo'shliq bo'lgan ekranlar qo'shni emas, shuning uchun ular o'rtasida o'tish uchun `Ctrl + Alt + Tab` dan foydalaning.

| Tezkor tugma | Monitorlar o'rtasida |
| --- | --- |
| `Super + Arrow` | O'sha yo'nalishda oyna qolmagandan so'ng fokusni o'sha tomondagi monitorga ko'chiradi |
| `Super + Shift + Arrow` | O'sha tomondagi monitordagi oyna bilan almashadi |
| `Super + Alt + Arrow` | Oynani o'sha tomondagi monitordagi guruhga ko'chiradi |
| `Super + Shift + Ctrl + Arrow` | Oynani o'sha tomondagi monitorga, u ko'rsatayotgan ish maydoniga ko'chiradi |
| `Super + Shift + Alt + Arrow` | Ish maydonini o'sha tomondagi monitorga ko'chiradi, agar bo'sh bo'lsa uning raqamini saqlab qoladi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Joylashuv qanday bo'lishidan qat'i nazar fokusni keyingi yoki oldingi monitorga ko'chiradi |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Siz turgan monitorda qoladi |

### Har bir monitordagi ish maydonlari

Har bir monitorda o'zining 1 dan 10 gacha ish maydonlari bor, shuning uchun `Super + 1` har doim siz turgan monitorning birinchi ish maydonini anglatadi.

Qolganlari sizga faqat ma'lum bir monitor uchun Hyprland [ish maydoni qoidalari](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) yoki oyna qoidalarini yozsangiz kerak bo'ladi. Parda ortida Hyprland baribir ish maydonlarini barcha monitorlar bo'ylab raqamlaydi: noutbuk ekraningiz (yoki birinchi monitoringiz) 1–10 ni, keyingi monitor 11–20 ni oladi va hokazo, har bir monitor har safar uni ulaganingizda o'z blokini saqlab qoladi. Qoidalaringizda o'sha raqamlardan foydalaning, shuning uchun 12-ish maydoni ikkinchi monitoringizning ikkinchi ish maydonidir. `~/.local/state/omarchy/monitors/workspaces` har bir monitor qaysi blokka ega ekanligini ro'yxatga oladi.

### Apple displeylari

Agar Apple displeyidan foydalanayotgan bo'lsangiz, oddiy klaviatura yorqinlik tugmalari ham unga fokusda turganingizda avtomatik ishlaydi. Bu displey yadro orqa yoritgichini ochib berganda o'sha orqali, aks holda `asdcontrol` buyrug'i orqali amalga oshiriladi.

Intel mashinalarida Apple displeylariga oddiy Thunderbolt kabeli yordamida ulaning. Thunderbolt bo'lmagan boshqa mashinalarda buni ishlashi uchun odatda [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) dan foydalanishingiz kerak bo'ladi. O'sha kabel Studio Display karnaylari va veb-kamerasining ishonchli ishlashini ta'minlaydigan narsa hamdir.

Agar Apple 6K XDR displeyidan foydalanayotgan bo'lsangiz, `hyprctl monitors` ro'yxatingizda sharpa ekranni ko'rishingiz mumkin. Buni `~/.config/hypr/monitors.lua` faylidagi `hl.monitor({ output = "DP-2", disabled = true })` kabi narsa bilan o'chirib qo'yishingiz mumkin.

### Qaysi monitorni sotib olish kerak

Omarchy 2x qobiliyatiga ega retina toifasidagi displeyda eng yaxshi ishlaydi. Sizga yoqimli, tiniq dasturchi shriftlarini olish uchun shu kerak va deyarli barcha yuqori aniqlikdagi ekranli yangi premium noutbuklar aynan shunga moslashtirilgan. Ish stolida bu 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) yoki 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) deganidir.
