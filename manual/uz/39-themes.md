# Mavzular

Mavzu butun tizimning ranglari va fonini bir vaqtning o‘zida belgilaydi. Omarchy o‘ttizta go‘zal mavzu bilan birga keladi. Ular orasidan Omarchy menyusida (`Super + Space`) _Tashqi ko‘rinish > Mavzu > Tanlash_ orqali tanlashingiz yoki `Super + Ctrl + T` yordamida to‘g‘ridan-to‘g‘ri mavzu tanlagichga o‘tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim ni, Activity Monitor (btop) ni, brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig‘ini bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda qulflash ekrani. Obsidian uchun Omarchy mavzusini ilova ichida _Tashqi ko‘rinish > Mavzular_ orqali qo‘lda tanlashingiz kerak.

Mavzularda fon rasmlari to‘plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O‘zingiznikini qo‘shish uchun [fon rasmlari](40-backgrounds.md) ga qarang.

_Vintage Machines_ oxiriga yaqin joyda o‘ziga xos kartadir. Uni ochish uchun `Enter` ni bosing va _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ hamda _Omac OS X_ orasidan tanlang; ular butun ish stolini o‘z piktogrammalari, ko‘rsatkichlari, sarlavha panellari, paneli, ekran saqlagichi va qulflash ekrani bilan boshqa kompyuterga aylantiradi. `Escape` orqaga qaytaradi.

Oxirgi karta, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) da hamjamiyat tomonidan yaratilgan mavzularni ochadi. Qidirish uchun yozing va tanlaganingizni o‘rnatish hamda unga o‘tish uchun `Enter` ni bosing. _Tashqi ko‘rinish > Mavzu > Yangilash_ ularning eng yangi versiyalarini oladi. Shuningdek, [o‘z mavzuingizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

To‘plamlarni joriy ranglaringizda ko‘rib chiqish uchun _Tashqi ko‘rinish > Kursorlar > Tanlash_ ni oching. **Kite**, standart to‘plam, buklangan ko‘rsatkich va aylanadigan halqaga ega. **Arcade** pog‘onali qirralar va pikselli qum soatni Arcade piktogrammalari bilan birlashtiradi. **Monolith** vazminrog‘i: dumsiz ponasimon shakl, hamma joyda to‘g‘ri qirralar va keskin burchaklar hamda kutish uchun bloklardan iborat halqa. Uchchalasi ham mavzularni almashtirganingizda ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

O‘zingiz o‘rnatgan kursor mavzulari, paketdan yoki `~/.local/share/icons` ga, xuddi shu tanlagichda o‘z ko‘rib chiqish tasviri bilan paydo bo‘ladi. Ular o‘z ranglarini saqlaydi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` ni ishga tushirishingiz mumkin. To‘plamni Git repozitoriyidan _Tashqi ko‘rinish > Kursorlar > O‘rnatish_ ostida yoki `omarchy cursors install <git-url>` bilan o‘rnating. Birini olib tashlash uchun _Tashqi ko‘rinish > Kursorlar > Olib tashlash_ yoki `omarchy cursors remove <name>` dan foydalaning. Faol to‘plamni olib tashlash Kite ni qaytaradi.

Ish stoli ko‘rsatkichi darhol o‘zgaradi. Agar oyna hali ham avvalgi ko‘rsatkichni ko‘rsatsa, ilovani yoping va ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushishda yuklab olgan kursorini saqlab qolishi mumkin. Allaqachon ochib qo‘ygan terminalingiz avvalgi tanlovni o‘zining farzand jarayonlariga uzatishi mumkin.

### Ilova piktogrammalari

Ilova ishga tushirgichi va dokdagi piktogrammalar mavzuingiz ranglarida chiziladi, shuning uchun ular u bilan birga o‘zgaradi. Ular piktogrammalar to‘plamidan keladi, uni siz _Tashqi ko‘rinish > Piktogrammalar > Tanlash_ ostida mavzudan alohida, har bir to‘plamning ko‘rib chiqish tasvirlaridan, xuddi mavzu tanlagandek tanlaysiz:

- _Papercraft_ standart to‘plamdir: o‘rnatilgan hamma narsa bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan tanilgan ilovalar uning shaklini saqlaydi va mavzu ranglarini oladi.
- _Arcade_ xuddi shu ilovalarni eski o‘yin konsoli chizgandek 8-bitli piksel san’ati sifatida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan ko‘rsatadi.

#### Piktogrammalar to‘plamlarini o‘rnatish va yaratish

Boshqa birov yaratgan piktogrammalar to‘plamini _Tashqi ko‘rinish > Piktogrammalar > O‘rnatish_ (yoki `omarchy icons install <git url>`) bilan o‘rnatishingiz va uni yana _Tashqi ko‘rinish > Piktogrammalar > Olib tashlash_ ostida olib tashlashingiz mumkin. _Tashqi ko‘rinish > Piktogrammalar > Yangilash_ o‘rnatgan to‘plamlaringizning eng so‘nggi versiyasini olib keladi.

O‘zingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo‘ying, har bir ilova uchun bitta fayl, ilovaning `.desktop` faylining (uning ishga tushirgich yozuvining) `Icon=` qatori bo‘yicha nomlangan:

- `.svg` bilan tugaydigan fayl qanday bo‘lsa, shunday ko‘rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang keladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To‘plamingizni tanlagichda ko‘rsatish uchun `preview.png` qo‘shing. Usiz Omarchy piktogrammalaringizdan ko‘rib chiqish tasvirini chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to‘plam boshlash uchun yaxshi joydir. Standart to‘plamning bitta piktogrammasini o‘zgartirish uchun o‘z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo‘ying.

### Yuklanish va tizimga kirish

Kompyuter ishga tushganda disk parolingizni so‘raydigan ekran va tizimga kirish ekrani ham mavzuga ergashadi. Har safar mavzularni almashtirganingizda, ular uning fonini, matnini, urg‘u va qizil ranglarini hamda, agar bo‘lsa, Omarchy logotipi o‘rnida o‘z rasmini oladi, shuning uchun tanlash uchun alohida qulfni ochish dizayni yo‘q. Mavzuda o‘chirish ekrani uchun rasm ham bo‘lishi mumkin. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo‘lishidan qat’i nazar Omarchy ning standart ko‘rinishini saqlaydi.

![Uchta mavzudagi disk paroli ekrani, har birida Omarchy logotipi va parol maydoni o‘sha mavzu ranglarida](images/themes-login.webp)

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
