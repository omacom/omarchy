# Mavzular

Mavzu butun tizimning ranglari va fonini birdaniga belgilaydi. Omarchy o'ttizta go'zal mavzu bilan birga keladi. Ularni Omarchy menyusida (`Super + Space`) _Tashqi ko'rinish > Mavzu > Tanlash_ orqali tanlashingiz yoki `Super + Ctrl + T` yordamida to'g'ridan-to'g'ri mavzu tanlagichga o'tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim, Activity Monitor (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig'ini bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda qulflash ekrani. Obsidian uchun Omarchy mavzusini ilova ichida _Tashqi ko'rinish > Mavzular_ orqali qo'lda tanlashingiz kerak.

Mavzularda fon rasmlari to'plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O'zingiznikini qo'shish uchun [fon rasmlari](40-backgrounds.md) ga qarang.

_Vintage Machines_ oxirlariga yaqin joylashgan alohida kartadir. Uni ochish uchun `Enter` ni bosing va butun ish stolini o'z piktogrammalari, ko'rsatkichlari, sarlavha panellari, paneli, ekran saqlagichi va qulflash ekrani bilan boshqa kompyuterga aylantiradigan _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ va _Omarchy XP_ orasidan tanlang. `Escape` orqaga qaytaradi.

Oxirgi karta, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) da hamjamiyat tomonidan yaratilgan mavzularni ochadi. Qidirish uchun yozishni boshlang va tanlaganingizni o'rnatish hamda unga o'tish uchun `Enter` ni bosing. _Tashqi ko'rinish > Mavzu > Yangilash_ ularning eng yangi versiyalarini oladi. Shuningdek [o'z mavzuingizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

Joriy ranglaringizda to'plamlarni oldindan ko'rish uchun _Tashqi ko'rinish > Kursorlar > Tanlash_ ni oching. **Kite**, standart bo'lgani, buklangan ko'rsatkichga va aylanadigan halqaga ega. **Arcade** pog'onali qirralar va pikselli qum soatini Arcade piktogrammalari bilan juftlaydi. **Monolith** vazminrog'i: dumisiz ponasimon shakl, hamma joyda to'g'ri qirralar va o'tkir burchaklar, kutish uchun esa bloklardan iborat halqa. Uchovlon ham mavzularni o'zgartirganingizda ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

Siz o'zingiz o'rnatadigan kursor mavzulari, paketdan yoki `~/.local/share/icons` ga o'rnatilgan bo'lsin, xuddi shu tanlagichda o'z oldindan ko'rinishi bilan paydo bo'ladi. Ular o'z ranglarini saqlab qoladi.

Shuningdek `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` buyruqlarini ham ishga tushirishingiz mumkin. To'plamni Git repozitoriyidan _Tashqi ko'rinish > Kursorlar > O'rnatish_ orqali yoki `omarchy cursors install <git-url>` bilan o'rnating. Birini olib tashlash uchun _Tashqi ko'rinish > Kursorlar > Olib tashlash_ dan yoki `omarchy cursors remove <name>` dan foydalaning. Faol to'plamni olib tashlash Kite ni qaytaradi.

Ish stoli ko'rsatkichi darhol o'zgaradi. Agar oyna hali ham avvalgi ko'rsatkichni ko'rsatayotgan bo'lsa, ilovani yoping va ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushishda yuklab olgan kursorini saqlab qolishi mumkin. Sizda allaqachon ochiq bo'lgan terminal avvalgi tanlovni o'zidan ochilgan dasturlarga uzatishi mumkin.

### Ilova piktogrammalari

Ilova ishga tushirgichi va dokdagi piktogrammalar mavzuingiz ranglarida chiziladi, shuning uchun ular u bilan birga o'zgaradi. Ular piktogrammalar to'plamidan keladi, uni siz mavzudan alohida, _Tashqi ko'rinish > Piktogrammalar > Tanlash_ ostida, har bir to'plamning oldindan ko'rinishlaridan, mavzuni tanlaganingizdek tanlaysiz:

- _Papercraft_ standartdir: o'rnatilgan hamma narsa bir uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan taniladigan ilovalar shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ xuddi shu ilovalarni eski o'yin konsoli chizgandek 8-bitli piksel art sifatida chizadi.
- _Cutout_ ularni qog'oz qirrali, qo'lda kesilgan dadil bosma naqshlar sifatida chizadi. Bu _Bound_ bilan birga keladigan to'plamdir.
- _Original_ har bir ilovani yaratuvchisi bergan piktogramma bilan ko'rsatadi.

#### Piktogrammalar to'plamlarini o'rnatish va yaratish

Birov yaratgan piktogrammalar to'plamini _Tashqi ko'rinish > Piktogrammalar > O'rnatish_ bilan (yoki `omarchy icons install <git url>`) o'rnatishingiz va uni yana _Tashqi ko'rinish > Piktogrammalar > Olib tashlash_ ostida olib tashlashingiz mumkin. _Tashqi ko'rinish > Piktogrammalar > Yangilash_ o'rnatgan to'plamlaringizning eng so'nggi versiyasini oladi.

O'zingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo'ying, har bir ilova uchun bitta fayl, ilovaning `.desktop` faylidagi (uning ishga tushirgich yozuvi) `Icon=` qatori nomi bilan nomlangan:

- `.svg` bilan tugaydigan fayl qanday bo'lsa, shunday ko'rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang qo'yiladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To'plamingizni tanlagichda ko'rsatish uchun `preview.png` qo'shing. Busiz Omarchy piktogrammalaringizdan oldindan ko'rinish chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to'plam boshlash uchun yaxshi joydir. Standart to'plamning bitta piktogrammasini o'zgartirish uchun o'z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo'ying.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolingizni so'raydigan ekran va kirish ekrani ham mavzuga ergashadi. Har safar mavzuni almashtirganingizda, ular uning fonini, matnini, aksent va qizil ranglarini, agar bo'lsa, Omarchy logotipi o'rniga uning o'z rasmini oladi, shuning uchun tanlash uchun alohida qulfni ochish dizayni yo'q. Mavzuda o'chirish ekrani uchun rasm ham bo'lishi mumkin. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

![Uchta mavzudagi disk paroli ekrani, har birida Omarchy logotipi va parol maydoni o'sha mavzu ranglarida](images/themes-login.webp)

### Mavzular

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
