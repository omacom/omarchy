# Mavzular

Mavzu butun tizimning ranglari va fonini bir vaqtning o'zida belgilaydi. Omarchy yigirma to'qqizta chiroyli mavzu bilan birga keladi. Ular orasidan Omarchy menyusida (`Super + Space`) _Appearance > Theme > Choose_ orqali tanlashingiz yoki `Super + Ctrl + T` yordamida to'g'ridan-to'g'ri mavzu tanlagichga o'tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim'ni, Activity Monitor (btop)ni, brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig'ini bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda qulflash ekrani. Obsidian uchun Omarchy mavzusini ilova ichida _Appearance > Themes_ orqali qo'lda tanlashingiz kerak.

Mavzularda fon rasmlari to'plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O'zingiznikini qo'shish uchun [fonlar](40-backgrounds.md) ga qarang.

_Vintage Machines_ oxiriga yaqin joylashgan alohida kartochkadir. Uni ochish uchun `Enter` ni bosing va _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ hamda _Omac OS X_ orasidan tanlang; ular butun ish stolini o'z piktogrammalari, ko'rsatkichlari, sarlavha panellari, paneli, ekran saqlagichi va qulflash ekraniga ega boshqa kompyuterga aylantiradi. `Escape` orqaga qaytaradi.

Oxirgi kartochka, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) da hamjamiyat tomonidan yaratilgan mavzularni ochadi. Qidirish uchun yozing va tanlaganingizni o'rnatish hamda unga o'tish uchun `Enter` ni bosing. _Appearance > Theme > Update_ ularning eng yangi versiyalarini oladi. Shuningdek, [o'zingizning mavzungizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

Joriy ranglaringizda to'plamlarni oldindan ko'rish uchun _Appearance > Cursors > Choose_ ni oching. Standart bo'lgan **Kite** da buklangan ko'rsatkich va aylanadigan halqa bor. **Arcade** qadamli qirralar va pikselli qum soatni Arcade piktogrammalari bilan birlashtiradi. **Monolith** jiddiyrog'i: dumsiz pona, to'g'ri qirralar va hamma joyda qattiq burchaklar, kutish uchun esa bloklardan iborat halqa. Uchovlon ham mavzularni o'zgartirganingizda ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

O'zingiz o'rnatadigan kursor mavzulari, paketdan yoki `~/.local/share/icons` ga o'rnatilsa, o'sha tanlagichda o'z oldindan ko'rinishi bilan paydo bo'ladi. Ular o'z ranglarini saqlaydi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` ni ishga tushirishingiz mumkin. To'plamni Git repozitoriysidan _Appearance > Cursors > Install_ ostida yoki `omarchy cursors install <git-url>` bilan o'rnating. Birini olib tashlash uchun _Appearance > Cursors > Remove_ yoki `omarchy cursors remove <name>` dan foydalaning. Faol to'plamni olib tashlash Kite ni qaytaradi.

Ish stoli ko'rsatkichi darhol o'zgaradi. Agar oyna hali ham oldingi ko'rsatkichni ko'rsatsa, ilovani ishga tushirgichdan yoping va qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushishda yuklagan kursorini saqlab qolishi mumkin. Sizda allaqachon ochiq bo'lgan terminal oldingi tanlovni o'z farzandlariga o'tkazishi mumkin.

### Ilova piktogrammalari

Ilova ishga tushirgichi va dokdagi piktogrammalar mavzungiz ranglarida chiziladi, shuning uchun ular u bilan birga o'zgaradi. Ular piktogrammalar to'plamidan keladi, uni mavzudan alohida _Appearance > Icons > Choose_ ostida, har bir to'plamning oldindan ko'rinishlaridan, mavzuni tanlagandek tanlaysiz:

- _Papercraft_ standartdir: o'rnatilgan hamma narsa bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan tanilgan ilovalar shaklini saqlaydi va mavzu ranglarini oladi.
- _Arcade_ o'sha ilovalarni eski o'yin konsoli chizgandek 8-bitli piksel art sifatida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan ko'rsatadi.

#### Piktogrammalar to'plamlarini o'rnatish va yaratish

Boshqa birov yaratgan piktogrammalar to'plamini _Appearance > Icons > Install_ (yoki `omarchy icons install <git url>`) bilan o'rnatishingiz va _Appearance > Icons > Remove_ ostida yana olib tashlashingiz mumkin. _Appearance > Icons > Update_ o'rnatgan to'plamlaringizning eng so'nggi versiyasini oladi.

O'zingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo'ying, har bir ilova uchun bitta fayl, ilovaning `.desktop` faylining (uning ishga tushirish yozuvining) `Icon=` qatori nomi bilan atalgan:

- `.svg` bilan tugaydigan fayl qanday bo'lsa, shunday ko'rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang ketadigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To'plamingizni tanlagichda ko'rsatish uchun `preview.png` qo'shing. U bo'lmasa, Omarchy piktogrammalaringizdan oldindan ko'rinish chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to'plam boshlash uchun yaxshi joy. Standart to'plamning bitta piktogrammasini o'zgartirish uchun o'z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo'ying.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolingizni so'raydigan ekran va kirish ekrani ham mavzuga ergashadi. Har safar mavzuni almashtirganingizda, ular uning fonini, matnini, urg'u va qizil ranglarini, agar bo'lsa Omarchy logotipi o'rniga o'z rasmini oladi, shuning uchun tanlash uchun alohida qulfni ochish dizayni yo'q. Mavzuda o'chirish ekrani uchun rasm ham bo'lishi mumkin. Apple Silicon Mac'larda disk paroli ekrani mavzu qanday bo'lishidan qat'iy nazar Omarchy'ning standart ko'rinishini saqlaydi.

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
