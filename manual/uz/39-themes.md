# Mavzular

Mavzu butun tizimning ranglari va fonini birdaniga belgilaydi. Omarchy yigirma uchta go'zal mavzu bilan birga keladi. Siz ular orasidan Omarchy menyusidagi _Appearance > Theme > Choose_ orqali tanlashingiz (`Super + Space`) yoki `Super + Ctrl + T` yordamida to'g'ridan-to'g'ri mavzu tanlagichga o'tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim, Activity Monitor (btop), brauzeringiz (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig'ini bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda qulflash ekrani. Obsidian uchun Omarchy mavzusini ilova ichidagi _Appearance > Themes_ orqali qo'lda tanlashingiz kerak.

Mavzularda fon tasvirlari to'plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O'zingiznikini qo'shish uchun [fonlar](40-backgrounds.md) ga qarang.

Yanada ko'proq mavzularni [qo'shimcha mavzular sahifasi](https://omarchy.org/themes/) da topishingiz yoki hatto [o'z mavzuingizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

Joriy ranglaringizda to'plamlarni oldindan ko'rish uchun _Appearance > Cursors > Choose_ ni oching. **Kite**, standart variant, buklangan ko'rsatkichga va aylanadigan halqaga ega. **Arcade** pog'onali qirralar va pikselli qum soatni Arcade piktogrammalari bilan birlashtiradi. **Monolith** — vazminrog'i: dumsiz pona, hamma joyida to'g'ri qirralar va o'tkir burchaklar, kutish uchun esa bloklardan iborat halqa. Mavzuni almashtirganingizda, uchalasi ham ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

Paketdan yoki `~/.local/share/icons` ga o'zingiz o'rnatgan kursor mavzulari o'sha tanlagichning o'zida, o'z oldindan ko'rinishi bilan paydo bo'ladi. Ular o'z ranglarini saqlab qoladi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` ni ishga tushirishingiz mumkin. To'plamni Git repozitoriyidan _Appearance > Cursors > Install_ ostida yoki `omarchy cursors install <git-url>` bilan o'rnating. Uni olib tashlash uchun _Appearance > Cursors > Remove_ dan yoki `omarchy cursors remove <name>` dan foydalaning. Faol to'plamni olib tashlasangiz, Kite qaytadi.

Ish stoli ko'rsatkichi darhol o'zgaradi. Agar oyna hali ham oldingi ko'rsatkichni ko'rsatayotgan bo'lsa, ilovadan chiqing va uni ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushganda yuklab olgan kursorini saqlab qolishi mumkin. Oldindan ochib qo'ygan terminalingiz oldingi tanlovni o'zining quyi jarayonlariga uzatishi mumkin.

### Ilova piktogrammalari

Ilovalarni ishga tushirgich va dokdagi piktogrammalar mavzuingiz ranglarida chiziladi, shuning uchun ular ham u bilan birga o'zgaradi. Ular piktogrammalar to'plamidan keladi, uni siz mavzudan alohida, _Appearance > Icons > Choose_ ostida, har bir to'plamning oldindan ko'rinishlaridan, xuddi mavzu tanlagandek tanlaysiz:

- _Papercraft_ standart variantdir: o'rnatilgan hamma narsa bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan taniladigan ilovalar uning shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ o'sha ilovalarni eski o'yin konsoli chizgandek, 8-bitli piksel san'ati sifatida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan ko'rsatadi.

#### Piktogramma to'plamlarini o'rnatish va yaratish

Boshqa birov yaratgan piktogrammalar to'plamini _Appearance > Icons > Install_ bilan (yoki `omarchy icons install <git url>` bilan) o'rnatishingiz va uni _Appearance > Icons > Remove_ ostida yana olib tashlashingiz mumkin. _Appearance > Icons > Update_ siz o'rnatgan to'plamlarning eng so'nggi versiyasini olib keladi.

O'zingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo'ying, har bir ilova uchun bitta fayldan, ilovaning `.desktop` faylining (uning ishga tushirish yozuvining) `Icon=` qatori nomi bilan atalgan holda:

- `.svg` bilan tugaydigan fayl qanday bo'lsa, shunday ko'rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang keladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To'plamingizni tanlagichda ko'rsatish uchun `preview.png` qo'shing. Usiz Omarchy oldindan ko'rinishni piktogrammalaringizdan chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to'plam boshlash uchun yaxshi joy. Standart to'plamning bitta piktogrammasini o'zgartirish uchun o'z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo'ying.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolingizni so'raydigan ekran va kirish ekrani ham mavzuga ergashadi. Har safar mavzuni almashtirganingizda, ular uning fonini, matn, urg'u va qizil ranglarini, agar bo'lsa, Omarchy logotipi o'rnida uning o'z rasmini oladi, shuning uchun tanlash uchun alohida qulfni ochish dizayni yo'q. Mavzuda o'chirish ekrani uchun ham rasm bo'lishi mumkin. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar, Omarchy ning standart ko'rinishini saqlab qoladi.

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
