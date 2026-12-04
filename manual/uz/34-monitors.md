# Monitorlar

Omarchy 2x imkoniyatiga ega retina sinfidagi displeyda eng yaxshi ko‘rinadi. Aynan shunday displeysiz sizga kerakli aniq va tiniq dasturchi shriftlarini ololmaysiz. Bu deyarli barcha yangi yuqori aniqlikdagi ekranli premium noutbuklar optimallashtirilgan sinfdir. 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) yoki 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) displeyini aynan shunday ishlatish maqbuldir.

Omarchy har bir monitor uchun masshtabni Hyprland tanlashiga imkon beradi, shuning uchun pastroq zichlikdagi displey 2x ga majburlanmaydi. Agar tanlangan variant sizga ma’qul kelmasa, masalan 27" yoki 32" 4K displeyda, yuqori paneldagi displey panelidan (`Super + Ctrl + D`) kasr masshtabni tanlang yoki har bir monitor uchun standart sozlamani o‘rnatish uchun `~/.config/hypr/monitors.lua` ni ochib, o‘sha kombinatsiya uchun tavsiya etilganiga almashtiring:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK va X11 ilovalari istisno hisoblanadi: siz displey panelida masshtab tanlamaguningizcha ular 2x displey uchun chizilgan holda ishga tushadi. Agar 1080p yoki 1440p displeydan foydalanayotgan bo‘lsangiz va ular juda katta chiqsa, panelda 1x ni tanlang yoki uni o‘zingiz belgilang:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` ga o‘zgartirishlar shu o‘zgartirishdan keyin ishga tushirilgan ilovalarga ta’sir qiladi (va GTK faqat butun sonlarni qabul qiladi, shuning uchun uni monitor masshtabingizga eng yaqin butun sonda saqlang). Shuning uchun o‘zgartirishdan keyin juda katta bo‘lib qolgan oynalaringizni yopganingizga ishonch hosil qiling (yoki `Ctrl + Alt + Del` bilan barcha oynalarni yoping!).

Shuningdek, siz asosiy monitor masshtab nisbatlarini (1x, 1.25x, 1.6x, 2x, 3x, 4x) tezda ketma-ket bosqichma-bosqich o‘zgartirishingiz mumkin — kattalashtirish uchun `Super + /` va kichraytirish uchun `Super + Alt + /` tugmalaridan foydalaning, yoki yuqori paneldagi displey panelidan bittasini tanlang. Bular faqat siz fokus qilgan monitorni o‘zgartiradi, shuning uchun noutbuk ekrani va tashqi displey har biri o‘z masshtabiga ega bo‘lishi mumkin. Panel shuningdek har bir monitorning yorqinligi, aniqligi, yangilanish tezligi va aylanishini ham belgilaydi, va quyida tasvirlangan matn o‘lchami slayderiga ham ega. Siz tanlagan variantlar o‘sha fizik monitor uchun `~/.local/state/omarchy/monitors/settings` da saqlanadi, shuning uchun ular qayta yuklashdan keyin ham saqlanib qoladi va monitor keyingi safar qaysi port yoki dokka ulanganidan qat’i nazar, uni kuzatib boradi. Ular `~/.config/hypr/monitors.lua` dagi ayni monitor uchun har qanday qoidadan ustun turadi, Omarchy esa bu faylni hech qachon tahrirlamaydi. Agar monitorlaringizni butunlay o‘sha faylda o‘rnatishni ma’qul ko‘rsangiz, unga `omarchy_monitor_panel_settings = false` ni qo‘shing va paneldagi o‘zgartirishlar faqat Hyprland qayta yuklangunicha amal qiladi. `GDK_SCALE` barcha ekranlar uchun bitta qiymat bo‘lgani uchun, tanlangan masshtab uni eng past masshtabli monitordan o‘rnatadi, shuning uchun X11 ilovalar ko‘proq zich ekranlarda biroz kichik chiqaradi, boshqasida juda katta emas.

### Matnni kattalashtirish yoki kichraytirish

Monitor masshtabi hamma narsaning o‘lchamini o‘zgartiradi. Agar sizga kerakli narsa faqat kattaroq yoki kichikroq _matn_ bo‘lsa, buning uchun bitta tugma bor:

```
omarchy display text size 14
```

Bu 9 dan 20 gacha piksel o‘lchamini qabul qiladi va Omarchy qobig‘ini, GTK ilovalarini va terminalingizni birgalikda harakatga keltiradi, shuning uchun butun ish stoli mutanosib bo‘lib qoladi. Qayerda ekaningizni ko‘rish uchun uni argumentsiz bajaring va standart holatga qaytish uchun `omarchy display text size reset` ni bajaring. Foot yagona istisno hisoblanadi: unda konfiguratsiyani qayta yuklashning hech qanday usuli yo‘q, shuning uchun ishlayotgan terminallar siz yangisini ochmaguningizcha eski o‘lchamni saqlab qoladi.

### Noutbuk displeylarini kengaytirish va aks ettirish

Tashqi ekranni noutbukingizga ulaganingizda, displey avtomatik ravishda kengaytiriladi. Lekin yuqori paneldagi displey panelida _Extend_ | _Mirror_, Omarchy menyusida _Trigger > Hardware_ yoki `Super + Ctrl + Alt + Delete` yordamida buni aks ettirishga o‘zgartirishingiz mumkin. Bu, ayniqsa, o‘sha tashqi ekran proyektor bo‘lib, ishlayotganingizda biror narsani ko‘rsatmoqchi bo‘lsangiz juda yordam beradi.

Kengaytirayotganingizda, noutbuk qopqoq‘ini yopish ichki ekranni avtomatik ravishda o‘chiradi. Qopqoqni ochish uni qayta yoqadi. Buni Omarchy menyusidagi _Trigger > Hardware_ yoki `Super + Ctrl + Delete` yordamida qo‘lda ham boshqarishingiz mumkin.

Noutbuk rozetkaga ulangan bo‘lsa, qopqoqni yopish uni hech qachon uyquga yubormaydi, shuning uchun docklangan noutbuk tashqi ekran qisqa muddat uzilib qolsa ham uyg‘oq holatda qoladi. Tashqi ekran ulanmagan holda, quvvatda qopqoqni yopish uni faqat qulflaydi. Batareya bilan ishlayotganda, qopqoqni yopish odatdagidek to‘xtatadi.

### Bir nechta ekranlarni joylashtirish

Hyprland bir nechta ekranlar bilan juda yaxshi ishlaydi. Yuqori paneldagi displey paneli ularni o‘tirgan joyida chizadi: birini boshqasining yoniga sudrab olib boring, shunda u o‘sha joyga ko‘chadi va joylashuv har bir monitorning boshqa sozlamalari bilan birga saqlanadi. Panel qamrab olmaydigan har qanday narsa uchun ularni qanday joylashtirish haqida ko‘proq ma’lumotni [Hyprland monitor hujjatlarida](https://wiki.hypr.land/Configuring/Basics/Monitors/) o‘qing. Omarchy da bular `~/.config/hypr/monitors.lua` ga `hl.monitor` yozuvlari sifatida kiritiladi — fayl monitorni o‘chiq saqlash, panel taklif qilmaydigan rejimlar, 10-bit rang va o‘zgaruvchan yangilanish tezligi uchun izohli misollar bilan birga keladi.

Har bir monitorning o‘z 1 dan 10 gacha ishchi maydonlari bor, shuning uchun `Super + 1` har doim siz turgan monitordagi birinchi ishchi maydonni anglatadi. Ichki tomondan, Hyprland hali ham ishchi maydonlarni barcha monitorlar bo‘ylab raqamlaydi: noutbuk ekraningiz (yoki birinchi monitoringiz) 1–10 ni oladi, keyingi monitor 11–20 ni oladi va hokazo, va har bir monitor uni ulaganingizda har safar o‘z blokini saqlab qoladi. Agar siz ma’lum bir monitor uchun [ishchi maydon qoidalarini](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) yoki oyna qoidalarini yozsangiz, o‘sha raqamlardan foydalaning, shuning uchun 12-ishchi maydon ikkinchi monitoringizning ikkinchi ishchi maydoni bo‘ladi. `~/.local/state/omarchy/monitors/workspaces` qaysi monitor qaysi blokka ega ekanligini ko‘rsatadi.

Yo‘naltiruvchi tugmalar joylashuvingizda bir chetni baham ko‘radigan monitorlar orasida ishlaydi. Faqat burchakda tegadigan yoki orasida bo‘shliq bo‘lgan ekranlar qo‘shni emas, shuning uchun ular orasida o‘tish uchun `Ctrl + Alt + Tab` dan foydalaning.

| Hotkey | Across monitors |
| --- | --- |
| `Super + Arrow` | O‘sha yo‘nalishda oyna qolmagandan keyin fokusni o‘sha tomondagi monitorga o‘tkazadi |
| `Super + Shift + Arrow` | O‘sha tomondagi monitordagi oyna bilan almashadi |
| `Super + Alt + Arrow` | Oynani o‘sha tomondagi monitordagi guruhga o‘tkazadi |
| `Super + Shift + Ctrl + Arrow` | Oynani o‘sha tomondagi monitorga, u ko‘rsatayotgan ishchi maydonga o‘tkazadi |
| `Super + Shift + Alt + Arrow` | Ishchi maydonni o‘sha tomondagi monitorga o‘tkazadi, agar bo‘sh bo‘lsa uning raqamini saqlab qoladi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Joylashuv qanday bo‘lishidan qat’i nazar, fokusni keyingi yoki oldingi monitorga o‘tkazadi |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Siz turgan monitorda qoladi |

Agar bir nechta ekranni joylashtirishda sizga yordam beradigan TUI ni istasangiz, [Hyprmon](https://github.com/erans/hyprmon/) ni ham ko‘rib chiqishingiz mumkin.

### Yorqinlikni boshqarish

Monitor yorqinligi yorqinlikni oshirish/pasaytirish uchun ajratilgan funksiya tugmalari bilan boshqariladi. Agar bu tugmalarni bosishda shift ni bosib tursangiz, maksimal yoki minimal yorqinlikka o‘tasiz. Tugmalar siz fokus qilgan displeyni boshqaradi, shuning uchun DDC/CI ni tushunadigan tashqi monitorlar noutbuk ekrani kabi bir xil tarzda sozlanadi.

### Apple displeylari

Agar Apple displeyidan foydalanayotgan bo‘lsangiz, oddiy klaviatura yorqinligi tugmalari ham, agar siz Apple displeyiga fokus qilgan bo‘lsangiz, avtomatik ravishda ishlaydi. Bu `asdcontrol` buyrug‘i orqali amalga oshiriladi.

Agar Apple 6K XDR displeyidan foydalanayotgan bo‘lsangiz, `hyprctl monitors` ro‘yxatida soxta ekranni ko‘rishingiz mumkinligini unutmang. Buni `~/.config/hypr/monitors.lua` da `hl.monitor({ output = "DP-2", disabled = true })` kabi narsa bilan o‘chirishingiz mumkin.

Intel mashinalarida Apple displeylariga oddiy Thunderbolt kabeli yordamida ulanishingiz kerak. Thunderbolt siz boshqa mashinalarda, odatda, uning ishlashi uchun [DP + USB-A -> USB-C kabelidan](https://www.amazon.com/dp/B0BNX7MS6N) foydalanishingizga to‘g‘ri keladi.
