# Mavzular

Mavzu butun tizimning ranglari va fonini bir vaqtda belgilaydi. Omarchy yigirma sakkizta go'zal mavzu bilan birga keladi. Ular orasidan Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Choose_ orqali tanlashingiz yoki `Super + Ctrl + T` yordamida to'g'ridan-to'g'ri mavzu tanlagichga o'tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim, Activity Monitor (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig'ini bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda qulflash ekrani. Obsidian uchun Omarchy mavzusini ilova ichidagi _Appearance > Themes_ orqali qo'lda tanlashingiz kerak.

Mavzularda fon rasmlari to'plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O'zingiznikini qo'shish uchun [fon rasmlari](40-backgrounds.md) sahifasiga qarang.

_Vintage Machines_ — oxiriga yaqin joylashgan alohida karta. Uni ochish uchun `Enter` ni bosing va butun ish stolini boshqa kompyuterga aylantiradigan, o'z piktogrammalari, ko'rsatkichlari, sarlavha panellari, paneli, ekran saqlagichi va qulflash ekraniga ega _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ va _Omac OS X_ orasidan tanlang. `Escape` orqaga qaytaradi.

Oxirgi karta, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) saytidagi hamjamiyat tomonidan yaratilgan mavzularni ochadi. Qidirish uchun yozing va tanlaganingizni o'rnatish hamda unga o'tish uchun `Enter` ni bosing. _Appearance > Theme > Update_ ularning eng yangi versiyalarini oladi. Shuningdek, [o'z mavzuingizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

To'plamlarni joriy ranglaringizda oldindan ko'rish uchun _Appearance > Cursors > Choose_ ni oching. Standart bo'lgan **Kite** buklangan ko'rsatkichga va aylanuvchi halqaga ega. **Arcade** pog'onali qirralar va pikselli qum soatini Arcade piktogrammalari bilan birlashtiradi. **Monolith** — jiddiyrog'i: dumsiz pona, to'g'ri qirralar va hamma joyda o'tkir burchaklar, kutish uchun esa bloklardan iborat halqa. Mavzularni o'zgartirganingizda, uchalasi ham ranglaringizga moslashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

O'zingiz paketdan yoki `~/.local/share/icons` ga o'rnatgan kursor mavzulari ham xuddi shu tanlagichda o'z oldindan ko'rinishi bilan paydo bo'ladi. Ular o'z ranglarini saqlaydi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` buyruqlarini ishga tushirishingiz mumkin. To'plamni Git repozitoriyidan _Appearance > Cursors > Install_ ostida yoki `omarchy cursors install <git-url>` bilan o'rnating. Birini olib tashlash uchun _Appearance > Cursors > Remove_ yoki `omarchy cursors remove <name>` dan foydalaning. Faol to'plamni olib tashlash Kite ni qaytaradi.

Ish stoli ko'rsatkichi darhol o'zgaradi. Agar oyna hali ham avvalgi ko'rsatkichni ko'rsatayotgan bo'lsa, ilovani yoping va ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushganda yuklagan kursorini saqlab qolishi mumkin. Oldindan ochib qo'ygan terminalingiz avvalgi tanlovni o'zining hosila jarayonlariga o'tkazib yuborishi mumkin.

### Ilova piktogrammalari

Ilovalarni ishga tushirgich va dokdagi piktogrammalar mavzuingiz ranglarida chiziladi, shuning uchun ular u bilan birga o'zgaradi. Ular piktogramma to'plamidan keladi, uni mavzudan alohida, _Appearance > Icons > Choose_ ostida, har bir to'plamning oldindan ko'rinishidan, xuddi mavzu tanlagandek tanlaysiz:

- _Papercraft_ — standart to'plam: o'rnatilgan hamma narsa bitta uslubda chizilgan. Logotipi bilan tanilgan Chrome, HEY yoki YouTube kabi ilovalar shaklini saqlab qoladi va mavzu ranglarini qabul qiladi.
- _Arcade_ xuddi shu ilovalarni xuddi eski o'yin konsoli kabi 8-bitli piksel san'ati ko'rinishida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan ko'rsatadi.

#### Piktogramma to'plamlarini o'rnatish va yaratish

Boshqa birov yaratgan piktogramma to'plamini _Appearance > Icons > Install_ bilan (yoki `omarchy icons install <git url>`) o'rnatishingiz va uni _Appearance > Icons > Remove_ ostida yana olib tashlashingiz mumkin. _Appearance > Icons > Update_ o'rnatgan to'plamlaringizning eng so'nggi versiyasini olib keladi.

O'zingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo'ying, har bir ilovaga bitta fayldan, ilovaning `.desktop` faylidagi (uning ishga tushirgich yozuvidagi) `Icon=` qatoriga moslab nomlang:

- `.svg` bilan tugaydigan fayl qanday bo'lsa, shunday ko'rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang turadigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To'plamingizni tanlagichda ko'rsatish uchun `preview.png` qo'shing. U bo'lmasa, Omarchy piktogrammalaringizdan oldindan ko'rinish chizib beradi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to'plam boshlash uchun yaxshi joy. Standart to'plamning bitta piktogrammasini o'zgartirish uchun o'z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo'ying.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolingizni so'raydigan ekran va kirish ekrani ham mavzuga moslashadi. Har safar mavzuni almashtirganingizda, ular uning fonini, matn, aksent va qizil ranglarini, agar bo'lsa, Omarchy logotipi o'rniga uning o'z rasmini qabul qiladi, shuning uchun qulfni ochish uchun alohida dizayn tanlash shart emas. Mavzuda o'chirish ekrani uchun rasm ham bo'lishi mumkin. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat'i nazar Omarchy'ning standart ko'rinishini saqlaydi.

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
