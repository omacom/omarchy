# Mavzular

Mavzu butun tizimning ranglari va fonini bir vaqtning o‘zida belgilab beradi. Omarchy yigirma uchta chiroyli mavzu bilan birga keladi. Siz ular orasidan Omarchy menyusidagi _Tashqi ko‘rinish > Mavzu_ orqali tanlashingiz (`Super + Space`) yoki `Super + Ctrl + T` yordamida to‘g‘ridan-to‘g‘ri mavzu tanlagichga o‘tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim, Activity Monitor (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig‘ini: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda bloklash ekranini bezaydi. Obsidian uchun Omarchy mavzusini ilova ichidagi _Tashqi ko‘rinish > Mavzular_ orqali qo‘lda tanlashingiz kerak.

Mavzularda fon rasmlari to‘plami bo‘lib, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O‘zingiznikini qo‘shish uchun [fon rasmlari](40-backgrounds.md) sahifasiga qarang.

Yana ko‘proq mavzularni [qo‘shimcha mavzular sahifasi](https://omarchy.org/themes/)da topishingiz yoki hatto [o‘zingizning mavzungizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Ilova ikonkalar

Ilovalarni ishga tushirgich va dockdagi ikonkalar mavzungiz ranglarida chiziladi, shuning uchun ular ham u bilan birga o‘zgaradi. Ular ikonkalar to‘plamidan olinadi; bu to‘plamni mavzudan alohida, _Tashqi ko‘rinish > Ikonkalar_ ostida, har bir to‘plamning oldindan ko‘rinishlaridan xuddi mavzu tanlagandek tanlaysiz:

- _Papercraft_ standart tanlovdir: o‘rnatilgan hamma narsa bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan tanilgan ilovalar o‘z shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ o‘sha ilovalarni 8-bitli piksel san’ati sifatida, eski o‘yin konsoli chizgandek chizadi.
- _Original_ har bir ilovani uni yaratuvchisi bergan ikonka bilan ko‘rsatadi.

#### Ikonkalar to‘plamlarini o‘rnatish va yaratish

Boshqa birov yaratgan ikonkalar to‘plamini _O‘rnatish > Uslub > Ikonkalar_ orqali (yoki `omarchy icons install <git url>`) o‘rnatishingiz va uni _Olib tashlash > Ikonkalar_ ostida yana olib tashlashingiz mumkin. _Yangilash > Qo‘shimcha ikonkalar_ siz o‘rnatgan to‘plamlarning eng so‘nggi versiyasini olib keladi.

O‘zingiznikini yaratish uchun ikonkalarni `~/.config/omarchy/icons/<name>/` ichiga joylashtiring, har bir ilova uchun bitta fayldan, ilovaning `.desktop` faylidagi (uning ishga tushirish yozuvidagi) `Icon=` qatori nomi bilan atalgan holda:

- `.svg` bilan tugaydigan fayl qanday bo‘lsa shunday ko‘rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang keladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To‘plamingizni tanlagichda ko‘rsatish uchun `preview.png` qo‘shing. Usiz Omarchy ikonkangizdan oldindan ko‘rinishni chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to‘plam boshlash uchun yaxshi joydir. Standart to‘plamning bitta ikonkasi­ni o‘zgartirish uchun o‘z versiyangizni `~/.config/omarchy/icons/papercraft/` ichiga joylashtiring.

### Yuklanish va tizimga kirish

Kompyuter ishga tushganda disk parolingizni so‘raydigan ekran va tizimga kirish ekrani ham mavzuga ergashadi. Har safar mavzuni almashtirganingizda, ular uning fonini, matnini, urg‘u va qizil ranglarini oladi, shuning uchun tanlash uchun alohida blokdan chiqarish dizayni yo‘q. Apple Silicon Mac’larda disk paroli ekrani mavzu qanday bo‘lishidan qat’i nazar Omarchy’ning standart ko‘rinishini saqlab qoladi.

![Uchta mavzudagi disk paroli ekrani, har birida o‘sha mavzu ranglaridagi Omarchy logotipi va parol maydoni](images/themes-login.webp)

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
