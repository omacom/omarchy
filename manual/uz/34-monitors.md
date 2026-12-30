# Monitorlar

Ekranlaringiz haqidagi deyarli hamma narsa bitta joyda sozlanadi: yuqori paneldagi displey paneli, uni displey belgisini bosish yoki `Super + Ctrl + D` tugmalarini bosish orqali ochasiz. U har bir monitorning masshtabini, yorqinligini, aniqligini, yangilanish tezligini, burilishini va joylashuvini, shuningdek, butun ish stoli uchun matn o‘lchamini sozlaydi. Ushbu bob panelni, u bilan birga ishlatiladigan tezkor tugmalarni va panel qamrab olmaydigan sanoqli narsalar uchun konfiguratsiya faylini yoritadi.

![Matn o‘lchami slayderi, 1x dan 4x gacha masshtab tugmalari va ikkita monitor joylashuvi ko‘rsatilgan displey paneli](images/monitors-display-panel.webp)

### Masshtablash

Masshtab — hamma narsa qanchalik katta chizilishidir. Omarchy har bir monitor uchun masshtabni Hyprland tanlashiga qo‘yib beradi, shunda zichligi pastroq displey 2x ga majburlanmaydi. Agar tanlov sizga ma’qul bo‘lmasa, masalan 27" yoki 32" 4K da, uni o‘zgartiring:

- Displey panelida masshtab tanlang (`Super + Ctrl + D`), yoki
- Asosiy variantlar (1x, 1.25x, 1.5x, 2x, 3x, 4x) orasida yuqoriga o‘tish uchun `Super + /` va pastga o‘tish uchun `Super + Alt + /` bilan qadam-baqadam harakatlaning.

Har ikki holatda ham o‘zgarish faqat fokus turgan monitorga qo‘llanadi, shunda noutbuk ekrani va tashqi displey har biri o‘z masshtabiga ega bo‘lishi mumkin.

Paneldagi tanlovlaringiz har bir fizik monitor uchun `~/.local/state/omarchy/monitors/settings` faylida saqlanadi, shu sababli ular qayta yuklashdan keyin ham saqlanib qoladi va monitor keyingi safar qaysi port yoki dokka ulanganidan qat’i nazar, uni kuzatib boradi.

#### Ba’zi ilovalar haddan tashqari katta chiqsa

GTK va X11 ilovalari barcha ekranlar uchun bitta masshtabdan foydalanadi. Omarchy `GDK_SCALE` ni ulangan monitorlarning eng past masshtabidan, butun songa yaxlitlab, siz displey panelini ochishingizdan oldin ham o‘rnatadi. Ikkita har xil ekranda bu ilovalar zichroq ekranda biroz kichik ko‘rinishi mumkin.

Agar avtomatik masshtab displeyingiz uchun noto‘g‘ri bo‘lsa, panelda masshtab tanlang va noto‘g‘ri ko‘ringan ilovalarni qayta ishga tushiring. Agar ishga tushirgichdan ochilgan ilovalar hali ham oldingi masshtabdan foydalanayotgan bo‘lsa, tizimdan chiqib, qayta kiring. Shuningdek, `~/.config/hypr/monitors.lua` faylida `hl.env("GDK_SCALE", "1")` kabi qator bilan `GDK_SCALE` ni o‘rnatishingiz mumkin. Ulangan monitor uchun panelda saqlangan masshtab ustunlik qiladi.

### Matnni kattalashtirish yoki kichraytirish

Monitor masshtabi hamma narsaning o‘lchamini o‘zgartiradi. Agar siz faqat kattaroq yoki kichikroq _matn_ ni istasangiz, displey panelidagi matn o‘lchami slayderidan yoki uning ortida turgan buyruqdan foydalaning:

```
omarchy display text size 14
```

U 9 dan 20 gacha piksel o‘lchamini qabul qiladi va Omarchy qobig‘ini, GTK ilovalarini va terminalingizni birgalikda harakatlantiradi, shunda butun ish stoli mutanosiblikni saqlab qoladi. Qayerda ekaningizni ko‘rish uchun uni argumentsiz ishga tushiring va standart holatga qaytish uchun `omarchy display text size reset` ni ishga tushiring. Foot yagona orqada qoluvchi: uning konfiguratsiyani qayta yuklash usuli yo‘q, shu sababli ishlayotgan terminallar yangisini ochmaguningizcha eski o‘lchamini saqlab qoladi.

### Yorqinlikni boshqarish

Monitor yorqinligi yorqinlikni oshirish/pasaytirish uchun mo‘ljallangan maxsus funksiya tugmalari bilan boshqariladi. Maksimal yoki minimal yorqinlikka o‘tish uchun ularni bosayotganda `Shift` ni ushlab turing. Tugmalar fokus turgan displeyni boshqaradi, shu sababli tashqi monitorlar noutbuk ekrani bilan bir xil tarzda sozlanadi — monitor taqdim etadigan yadro orqa yoritishi orqali yoki DDC/CI (monitorni uning kabeli orqali boshqarish standarti) orqali.

### Noutbuk displeylarini kengaytirish va aks ettirish

Tashqi ekranni noutbukingizga ulaganingizda, displey avtomatik ravishda kengaytiriladi. Buni displey panelidagi _Extend_ | _Mirror_, Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Alt + Delete` bilan aks ettirishga o‘zgartirishingiz mumkin. Bu, ayniqsa, o‘sha tashqi ekran proyektor bo‘lsa va siz ishlayotganingizda biror narsani ko‘rsatmoqchi bo‘lsangiz, juda qo‘l keladi.

Kengaytirish rejimida bo‘lganingizda, noutbuk qopqog‘ini yopish ichki ekranni avtomatik ravishda o‘chiradi va qopqoqni ochish uni qayta yoqadi. Buni Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Delete` yordamida qo‘lda ham boshqarishingiz mumkin.

Qopqoqni yopish nima qilishi quvvat va ekranlarga bog‘liq:

| Vaziyat | Qopqoqni yopish |
| --- | --- |
| Elektr tarmog‘iga ulangan, tashqi ekran ulangan | Tashqi ekran qisqa muddat uzilib qolsa ham, noutbuk uyg‘oq qoladi |
| Elektr tarmog‘iga ulangan, tashqi ekran yo‘q | Noutbuk qulflanadi, lekin uyquga ketmaydi |
| Batareyada | Noutbuk odatdagidek to‘xtatib turiladi |

### Bir nechta ekranni tartibga solish

Displey paneli ekranlaringizni ular joylashgan o‘rinda chizadi: birini boshqasining yoniga sudrab olib boring va joylashuv har bir monitorning boshqa sozlamalari bilan birga saqlanadi.

Panel qamrab olmaydigan har qanday narsa uchun `~/.config/hypr/monitors.lua` fayliga `hl.monitor` yozuvlarini qo‘shing. Fayl monitorni o‘chiq saqlash, panel taklif qilmaydigan rejimlar, 10-bit rang va o‘zgaruvchan yangilanish tezligi uchun izohlangan misollar bilan birga keladi va [Hyprland monitor hujjatlarida](https://wiki.hypr.land/Configuring/Basics/Monitors/) qolgani bor. Agar bir nechta ekranning joylashuvida sizga yordam beradigan TUI ni istasangiz, [Hyprmon](https://github.com/erans/hyprmon/) ni ham ko‘rib chiqishingiz mumkin.

Omarchy hech qachon `monitors.lua` ni tahrirlamaydi va panelda qilingan tanlovlar undagi xuddi shu monitor uchun har qanday qoidadan ustun turadi. Agar monitorlaringizni butunlay o‘sha faylda sozlashni afzal ko‘rsangiz, unga `omarchy_monitor_panel_settings = false` ni qo‘shing va panelning o‘zgarishlari faqat Hyprland qayta yuklangunicha amal qiladi.

### Ekranlar orasida harakatlanish

O‘q tugmalari joylashuvingizda umumiy qirrani bo‘lishadigan monitorlar orasida ishlaydi. Faqat burchakda tegib turadigan yoki orasida bo‘shliq bo‘lgan ekranlar qo‘shni emas, shu sababli ular orasiga o‘tish uchun `Ctrl + Alt + Tab` dan foydalaning.

| Tezkor tugma | Monitorlar aro |
| --- | --- |
| `Super + Arrow` | Shu yo‘nalishda boshqa oyna qolmagach, fokusni o‘sha tomondagi monitorga o‘tkazadi |
| `Super + Shift + Arrow` | O‘sha tomondagi monitordagi oyna bilan almashadi |
| `Super + Alt + Arrow` | Oynani o‘sha tomondagi monitordagi guruhga o‘tkazadi |
| `Super + Shift + Ctrl + Arrow` | Oynani o‘sha tomondagi monitorga, u ko‘rsatayotgan ish maydoniga o‘tkazadi |
| `Super + Shift + Alt + Arrow` | Ish maydonini o‘sha tomondagi monitorga o‘tkazadi, agar bo‘sh bo‘lsa, uning raqamini saqlab qoladi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Joylashuvdan qat’i nazar, fokusni keyingi yoki oldingi monitorga o‘tkazadi |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Turgan monitoringizda qoladi |

### Har bir monitordagi ish maydonlari

Har bir monitorda o‘zining 1 dan 10 gacha ish maydonlari bor, shu sababli `Super + 1` har doim siz turgan monitorning birinchi ish maydonini anglatadi.

Qolgan qism sizga faqat ma’lum bir monitor uchun Hyprland [ish maydoni qoidalari](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) yoki oyna qoidalarini yozsangiz kerak bo‘ladi. Sahna ortida Hyprland hali ham ish maydonlarini barcha monitorlar bo‘ylab raqamlaydi: noutbuk ekraningiz (yoki birinchi monitoringiz) 1–10 ni, keyingi monitor 11–20 ni va hokazoni oladi va har bir monitor uni har safar ulaganingizda o‘z blokini saqlab qoladi. Qoidalaringizda o‘sha raqamlardan foydalaning, shunda ish maydoni 12 — ikkinchi monitoringizning ikkinchi ish maydonidir. `~/.local/state/omarchy/monitors/workspaces` har bir monitor qaysi blokka ega ekanini ro‘yxatga oladi.

### Apple displeylari

Agar Apple displeyidan foydalanayotgan bo‘lsangiz, unga fokus turganda odatdagi klaviatura yorqinlik tugmalari ham avtomatik ishlaydi. Bu displey yadro orqa yoritishini taqdim etganda o‘sha orqali, aks holda `asdcontrol` buyrug‘i orqali amalga oshiriladi.

Intel mashinalarida Apple displeylariga oddiy Thunderbolt kabeli bilan ulaning. Thunderbolt bo‘lmagan boshqa mashinalarda buni ishlashi uchun odatda [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) dan foydalanishga to‘g‘ri keladi. O‘sha kabel Studio Display karnaylari va veb-kamerasini ham ishonchli ishlatadigan narsadir.

Agar Apple 6K XDR displeyidan foydalanayotgan bo‘lsangiz, `hyprctl monitors` ro‘yxatingizda xayoliy ekranni ko‘rishingiz mumkin. Buni `~/.config/hypr/monitors.lua` faylida `hl.monitor({ output = "DP-2", disabled = true })` kabi narsa bilan o‘chirishingiz mumkin.

### Qaysi monitorni sotib olish kerak

Omarchy 2x imkoniyatiga ega retina darajasidagi displeyda eng yaxshi ishlaydi. Bu sizga o‘sha yoqimli, tiniq dasturchi shriftlarini beradigan narsa va deyarli barcha yangi yuqori aniqlikdagi ekranli premium noutbuklar optimallashtirilgan narsadir. Ish stolida bu 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) yoki 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) deganidir.
