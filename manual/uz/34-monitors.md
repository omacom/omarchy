# Monitorlar

Ekranlaringiz haqidagi deyarli hamma narsa bitta joyda sozlanadi: yuqori paneldagi display paneli, uni display belgisini bosish yoki `Super + Ctrl + D` tugmalarini bosish orqali ochasiz. U har bir monitorning masshtabi, yorqinligi, aniqligi, yangilanish chastotasi, aylanishi va joylashuvini, shuningdek butun ish stoli uchun matn o'lchamini belgilaydi. Bu bobda panel, unga bog'liq tezkor tugmalar va panel imkoniyatlari yetmaydigan ozgina narsalar uchun konfiguratsiya fayli yoritiladi.

![Matn o'lchami slayderi, 1x dan 4x gacha masshtab tugmalari va ikkita monitor tartibi ko'rsatilgan display paneli](images/monitors-display-panel.webp)

### Masshtablash

Masshtab hamma narsa qanchalik katta chizilishini belgilaydi. Omarchy Hyprland ga har bir monitor uchun masshtab tanlash imkonini beradi, shuning uchun past zichlikdagi display 2x ga majburlanmaydi. Agar tanlov didingizga to'g'ri kelmasa, masalan 27" yoki 32" 4K da, uni o'zgartiring:

- Display panelida masshtab tanlang (`Super + Ctrl + D`), yoki
- Asosiylari (1x, 1.25x, 1.6x, 2x, 3x, 4x) orasida kattaroqqa o'tish uchun `Super + /` va kichikroqqa o'tish uchun `Super + Alt + /` bilan qadam-baqadam harakatlaning.

Har qanday holatda ham o'zgarish faqat fokus turgan monitorga qo'llaniladi, shuning uchun noutbuk ekrani va tashqi display har biri o'z masshtabiga ega bo'lishi mumkin.

Paneldagi tanlovlaringiz har bir fizik monitor uchun `~/.local/state/omarchy/monitors/settings` da saqlanadi, shuning uchun ular qayta yuklashdan keyin ham saqlanib qoladi va monitor keyingi safar qaysi port yoki dock ga ulansa, o'sha yerda ham u bilan birga boradi.

#### Ba'zi ilovalar haddan tashqari katta chiqsa

GTK va X11 ilovalari monitor bo'yicha masshtablashdan istisnodir. Ular barcha ekranlar uchun bitta masshtabni baham ko'radi, u `GDK_SCALE` nomli muhit o'zgaruvchisi bilan belgilanadi, va siz display panelida masshtab tanlamaguningizcha ular 2x display uchun chizilgandek boshlanadi. Shuning uchun 1080p yoki 1440p displayda ular haddan tashqari katta chiqishi mumkin.

Buning davosi o'sha monitor uchun panelda 1x ni tanlash, keyin haddan tashqari katta ilovalarni yopib qayta ochish, chunki o'zgarish faqat undan keyin ishga tushirilgan ilovalarga yetib boradi. (Barcha oynalarni bir yo'la `Ctrl + Alt + Del` bilan yopishingiz mumkin!)

Masshtab tanlaganingizdan keyin `GDK_SCALE` eng past masshtabli monitorga ergashadi, shuning uchun ikkita har xil ekranda bu ilovalar ikkinchisida haddan tashqari katta bo'lgandan ko'ra, zichroq ekranda biroz kichikroq chiqadi.

### Matnni kattalashtirish yoki kichraytirish

Monitor masshtabi hamma narsaning o'lchamini o'zgartiradi. Agar siz faqat kattaroq yoki kichikroq _matn_ ni istasangiz, display panelidagi matn o'lchami slayderidan yoki uning ortida turgan buyruqdan foydalaning:

```
omarchy display text size 14
```

Bu 9 dan 20 gacha piksel o'lchamini oladi va Omarchy shell, GTK ilovalari va terminalingizni birgalikda harakatlantiradi, shuning uchun butun ish stoli mutanosib bo'lib qoladi. Qayerda turganingizni ko'rish uchun uni argumentsiz ishga tushiring, standart holatga qaytish uchun esa `omarchy display text size reset` ni ishga tushiring. Foot yolg'iz qolgan qoloqdir: uning konfiguratsiyasini qayta yuklash yo'li yo'q, shuning uchun ishlayotgan terminallar yangisini ochmaguningizcha eski o'lchamini saqlab qoladi.

### Yorqinlikni boshqarish

Monitor yorqinligi yorqinlikni oshirish/pasaytirish uchun ajratilgan funksiya tugmalari bilan boshqariladi. Maksimal yoki minimal yorqinlikka o'tish uchun ularni bosayotganda `Shift` ni ushlab turing. Tugmalar fokus turgan displayni boshqaradi, shuning uchun DDC/CI orqali gaplashadigan tashqi monitorlar (monitorni uning kabeli orqali boshqarish standarti) noutbuk ekrani bilan bir xil tarzda sozlanadi.

### Noutbuk ekranlarini kengaytirish va aks ettirish

Tashqi ekranni noutbukingizga ulaganingizda display avtomatik ravishda kengaytiriladi. Buni display panelidagi _Extend_ | _Mirror_, Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Alt + Delete` bilan o'rniga aks ettirishga o'zgartirishingiz mumkin. Bu, ayniqsa, o'sha tashqi ekran proyektor bo'lsa va siz ishlash bilan birga nimanidir ko'rsatmoqchi bo'lsangiz foydali.

Kengaytirayotganingizda noutbuk qopqog'ini yopsangiz ichki ekran avtomatik ravishda o'chadi, qopqoqni ochsangiz u yana yonadi. Buni Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Delete` yordamida qo'lda ham boshqarishingiz mumkin.

Qopqoqni yopish nima qilishi quvvat va ekranlarga bog'liq:

| Vaziyat | Qopqoqni yopish |
| --- | --- |
| Tokka ulangan, tashqi ekran ulangan | Tashqi ekran qisqa vaqtga uzilib qolsa ham noutbuk uyg'oq qoladi |
| Tokka ulangan, tashqi ekran yo'q | Noutbuk qulflanadi, lekin uyquga ketmaydi |
| Batareyada | Noutbuk odatdagidek to'xtatib qo'yiladi |

### Bir nechta ekranni tartibga solish

Display paneli ekranlaringizni ular turgan joyda chizadi: birini boshqasining yon tomoniga tortib olib boring, shu yerga ko'chiring, tartib esa har bir monitorning boshqa sozlamalari bilan birga saqlanadi.

Panel qamrab olmaydigan har qanday narsa uchun `~/.config/hypr/monitors.lua` ga `hl.monitor` yozuvlarini qo'shing. Fayl monitorni o'chiq holda saqlash, panel taklif qilmaydigan rejimlar, 10-bit rang va o'zgaruvchan yangilanish chastotasi uchun izoh berilgan misollar bilan birga keladi, qolgani esa [Hyprland monitor hujjatlarida](https://wiki.hypr.land/Configuring/Basics/Monitors/) bor. Agar bir nechta ekranni joylashtirishda yordam beradigan TUI ni istasangiz, [Hyprmon](https://github.com/erans/hyprmon/) ga ham qarab chiqishingiz mumkin.

Omarchy hech qachon `monitors.lua` ni tahrirlamaydi va panelda qilingan tanlovlar undagi xuddi shu monitor uchun har qanday qoidadan ustun turadi. Agar monitorlaringizni butunlay o'sha faylda sozlashni afzal ko'rsangiz, unga `omarchy_monitor_panel_settings = false` ni qo'shing, shunda paneldagi o'zgarishlar faqat Hyprland qayta yuklanguncha amal qiladi.

### Ekranlar orasida harakatlanish

O'q tugmalari tartibingizda umumiy qirraga ega monitorlar bo'ylab ishlaydi. Faqat burchakda tegib turadigan yoki orasida bo'shliq bor ekranlar qo'shni emas, shuning uchun ular orasiga o'tish uchun `Ctrl + Alt + Tab` dan foydalaning.

| Tezkor tugma | Monitorlar orasida |
| --- | --- |
| `Super + Arrow` | Shu tomonda boshqa oyna qolmagach, fokusni shu tomondagi monitorga o'tkazadi |
| `Super + Shift + Arrow` | Shu tomondagi monitordagi oyna bilan almashadi |
| `Super + Alt + Arrow` | Oynani shu tomondagi monitordagi guruhga o'tkazadi |
| `Super + Shift + Ctrl + Arrow` | Oynani shu tomondagi monitorga, u ko'rsatayotgan ish maydoniga o'tkazadi |
| `Super + Shift + Alt + Arrow` | Ish maydonini shu tomondagi monitorga o'tkazadi, raqami bo'sh bo'lsa uni saqlab qoladi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Tartib qanday bo'lishidan qat'i nazar, fokusni keyingi yoki oldingi monitorga o'tkazadi |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | O'zingiz turgan monitorda qoladi |

### Har bir monitordagi ish maydonlari

Har bir monitorning o'zining 1 dan 10 gacha ish maydonlari bor, shuning uchun `Super + 1` har doim siz turgan monitorning birinchi ish maydonini anglatadi.

Qolganlari sizga faqat muayyan monitor uchun Hyprland [ish maydoni qoidalarini](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) yoki oyna qoidalarini yozsangiz kerak. Sahna ortida Hyprland hali ham ish maydonlarini barcha monitorlar bo'ylab raqamlaydi: noutbuk ekraningiz (yoki birinchi monitoringiz) 1–10 ni, keyingi monitor 11–20 ni oladi va hokazo, har bir monitor har safar uni ulaganingizda o'z blokini saqlab qoladi. Qoidalaringizda o'sha raqamlardan foydalaning, shunda ish maydoni 12 ikkinchi monitoringizning ikkinchi ish maydoni bo'ladi. `~/.local/state/omarchy/monitors/workspaces` har bir monitorda qaysi blok borligini ko'rsatadi.

### Apple ekranlari

Agar Apple ekranidan foydalanayotgan bo'lsangiz, unga fokus turganda odatdagi klaviatura yorqinlik tugmalari ham avtomatik ishlaydi. Bu `asdcontrol` buyrug'i orqali amalga oshiriladi.

Intel mashinalarida Apple ekranlariga oddiy Thunderbolt kabeli bilan ulaning. Thunderbolt siz boshqa mashinalarda uni ishlashi uchun odatda [DP + USB-A -> USB-C kabelidan](https://www.amazon.com/dp/B0BNX7MS6N) foydalanishingizga to'g'ri keladi. Studio Display ning dinamiklari va veb-kamerasini ishonchli ishlatadigan narsa ham o'sha kabeldir.

Agar Apple 6K XDR ekranidan foydalanayotgan bo'lsangiz, `hyprctl monitors` ro'yxatingizda sharpasimon ekranni ko'rishingiz mumkin. Buni `~/.config/hypr/monitors.lua` da `hl.monitor({ output = "DP-2", disabled = true })` ga o'xshash narsa bilan o'chirishingiz mumkin.

### Qaysi monitorni sotib olish kerak

Omarchy 2x quvvatiga ega retina darajasidagi displayda eng yaxshi ishlaydi. Yoqimli, tiniq dasturchi shriftlarini olish uchun sizga shu kerak, deyarli barcha yangi yuqori aniqlikdagi ekranli premium noutbuklar ham shunga moslashtirilgan. Ish stolida bu 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) yoki 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) deganidir.
