# Mavzular

Mavzu butun tizimning ranglari va fonini bir yo‘la belgilaydi. Omarchy yigirma uchta chiroyli mavzu bilan birga keladi. Ular orasidan Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Choose_ orqali tanlashingiz yoki `Super + Ctrl + T` tugmalari bilan to‘g‘ridan-to‘g‘ri mavzu tanlagichga o‘tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim’ni, Activity Monitor’ni (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig‘ini bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz va yorqinlik qalqib chiquvchi oynalari hamda qulflash ekrani. Obsidian uchun Omarchy mavzusini ilova ichidagi _Appearance > Themes_ orqali qo‘lda tanlashingiz kerak.

Mavzularda fon tasvirlari to‘plami bor va ular orasidan `Super + Ctrl + W` tugmalari bilan tanlashingiz mumkin. O‘zingiznikini qo‘shish uchun [fon tasvirlari](40-backgrounds.md) bo‘limiga qarang.

Oxirgi karta — _More themes_ — hamjamiyat tomonidan [themes.omarchy.org](https://themes.omarchy.org) saytida yaratilgan mavzularni ochadi. Qidirish uchun yozishni boshlang va tanlaganingizni o‘rnatish hamda unga o‘tish uchun `Enter` tugmasini bosing. _Appearance > Theme > Update_ ularning eng yangi versiyalarini oladi. Shuningdek, [o‘z mavzuingizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

_Joriy ranglaringizdagi to‘plamlarni oldindan ko‘rish uchun _Appearance > Cursors > Choose_ ni oching. **Kite** — standart variant bo‘lib, buklangan ko‘rsatkich va aylanuvchi halqaga ega. **Arcade** pog‘onali qirralar va pikselli qum soatini Arcade belgilari bilan uyg‘unlashtiradi. **Monolith** — eng vazmin variant: dumsiz pona, hamma joyda to‘g‘ri qirralar va o‘tkir burchaklar, kutish uchun esa bloklardan tuzilgan halqa. Mavzuni almashtirganingizda uchalasi ham ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

O‘zingiz paketdan yoki `~/.local/share/icons` ichiga o‘rnatgan kursor mavzulari ham xuddi shu tanlagichda o‘z oldindan ko‘rinishi bilan paydo bo‘ladi. Ular o‘z ranglarini saqlab qoladi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` buyruqlarini ishga tushirishingiz mumkin. To‘plamni Git repozitoriyidan _Appearance > Cursors > Install_ orqali yoki `omarchy cursors install <git-url>` buyrug‘i bilan o‘rnating. Uni olib tashlash uchun _Appearance > Cursors > Remove_ yoki `omarchy cursors remove <name>` buyrug‘idan foydalaning. Faol to‘plamni olib tashlash Kite’ni qaytaradi.

Ish stoli ko‘rsatkichi darhol o‘zgaradi. Agar oyna hali ham oldingi ko‘rsatkichni ko‘rsatsa, ilovani yoping va ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushganda yuklagan kursorini saqlab qolishi mumkin. Oldindan ochib qo‘ygan terminalingiz oldingi tanlovni o‘z bola jarayonlariga o‘tkazib yuborishi mumkin.

### Ilova belgilari

Ilovalarni ishga tushirgich va dokdagi belgilar mavzuingiz ranglarida chiziladi, shuning uchun ular mavzu bilan birga o‘zgaradi. Ular belgilar to‘plamidan olinadi; bu to‘plamni mavzudan alohida, _Appearance > Icons > Choose_ ostida, har bir to‘plamning oldindan ko‘rinishlaridan xuddi mavzu tanlagandek tanlaysiz:

- _Papercraft_ — standart variant: o‘rnatilgan barcha narsalar bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan taniladigan ilovalar shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ xuddi shu ilovalarni eski o‘yin konsoli chizgandek 8-bitli piksel san’ati ko‘rinishida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan belgi bilan ko‘rsatadi.

#### Belgilar to‘plamlarini o‘rnatish va yaratish

Boshqa birov yaratgan belgilar to‘plamini _Appearance > Icons > Install_ orqali (yoki `omarchy icons install <git url>` buyrug‘i bilan) o‘rnatishingiz va _Appearance > Icons > Remove_ ostida uni yana olib tashlashingiz mumkin. _Appearance > Icons > Update_ o‘rnatgan to‘plamlaringizning eng so‘nggi versiyasini yuklab oladi.

O‘zingiznikini yaratish uchun belgilaringizni `~/.config/omarchy/icons/<name>/` ichiga qo‘ying: har bir ilova uchun bitta fayl, nomi ilovaning `.desktop` faylidagi (uning ishga tushirish yozuvidagi) `Icon=` qatoriga mos bo‘lsin:

- `.svg` bilan tugaydigan fayl qanday bo‘lsa, shunday ko‘rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang qo‘yiladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To‘plamingizni tanlagichda ko‘rsatish uchun `preview.png` qo‘shing. Busiz Omarchy oldindan ko‘rinishni belgilaringizdan chizadi.

`/usr/share/omarchy/icons/papercraft/` ichidagi standart to‘plam boshlash uchun yaxshi joy. Standart to‘plamning bitta belgisini o‘zgartirish uchun o‘z versiyangizni `~/.config/omarchy/icons/papercraft/` ichiga qo‘ying.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolini so‘raydigan ekran va kirish ekrani ham mavzuga ergashadi. Har safar mavzuni almashtirganingizda ular uning fonini, matn, urg‘u va qizil ranglarini, agar bo‘lsa Omarchy logotipi o‘rnida uning o‘z rasmini oladi, shuning uchun alohida qulfni ochish dizaynini tanlash kerak emas. Mavzuda o‘chirish ekrani uchun ham rasm bo‘lishi mumkin. Apple Silicon Mac’larda disk paroli ekrani mavzudan qat’i nazar Omarchy’ning standart ko‘rinishini saqlab qoladi.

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
