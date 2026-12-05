# Mavzular

Omarchy yigirma uchta go'zal mavzu bilan birga keladi. Siz ular orasidan Omarchy Menu dagi _Tashqi ko'rinish > Mavzu_ orqali tanlashingiz (`Super + Space`) yoki `Super + Ctrl + T` yordamida to'g'ridan-to'g'ri mavzu tanlagichga o'tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, neovim, faollik ekranini (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig'ini: yuqori panelni, menyuni, bildirishnomalarni, OSD ni va qulflash ekranini bezaydi. (Obsidian uchun Omarchy mavzusini ilova ichidagi _Tashqi ko'rinish > Mavzular_ orqali qo'lda tanlashingiz kerak).

Mavzularda `Super + Ctrl + W` yordamida orasidan tanlashingiz mumkin bo'lgan fon rasmlari to'plami bor.

Yana ko'proq mavzularni [qo'shimcha mavzular sahifasida](https://omarchy.org/themes/) topishingiz yoki hatto [o'z mavzuingizni yaratishingiz](43-making-your-own-theme.md) mumkin.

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### Ilova piktogrammalari

Ilovalarni ishga tushirgich va dock dagi piktogrammalar mavzuingiz ranglarida chiziladi, shuning uchun ular u bilan birga o'zgaradi. Ular piktogrammalar to'plamidan olinadi, uni siz mavzudan alohida _Tashqi ko'rinish > Piktogrammalar_ bo'limida, har bir to'plamning oldindan ko'rinishlari orqali, xuddi mavzuni tanlaganingizdek tanlaysiz:

- _Papercraft_ standart hisoblanadi: o'rnatilgan holda keladigan hamma narsa bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan tanilgan ilovalar uning shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ o'sha ilovalarni eski o'yin konsoli chizganidek 8-bitli piksel art sifatida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan ko'rsatadi.

Boshqa birov yaratgan piktogrammalar to'plamini _O'rnatish > Uslub > Piktogrammalar_ bilan (yoki `omarchy icons install <git url>`) o'rnatishingiz va uni _O'chirish > Piktogrammalar_ bo'limida yana o'chirib tashlashingiz mumkin. _Yangilash > Qo'shimcha piktogrammalar_ siz o'rnatgan to'plamlarning eng so'nggi versiyasini olib keladi.

O'z to'plamingizni yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo'ying, har bir ilova uchun bitta fayldan, ilovaning `.desktop` faylidagi `Icon=` qatori nomi bilan atalgan holda. `.svg` bilan tugaydigan fayl qanday bo'lsa, shunday ko'rsatiladi. `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang bo'lishi kerak bo'lgan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing. `/usr/share/omarchy/icons/papercraft/` dagi standart to'plam boshlash uchun yaxshi joy. To'plamingizni tanlagichda ko'rsatish uchun `preview.png` qo'shing; usiz Omarchy piktogrammalaringizdan oldindan ko'rinish chizadi. Standart to'plamning bitta piktogrammasini o'zgartirish uchun o'z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo'ying.

### Yuklanish va tizimga kirish

Kompyuter ishga tushganda disk parolingizni so'raydigan ekran va tizimga kirish ekrani ham mavzuga ergashadi. Har safar mavzularni almashtirganingizda, ular uning fon, matn, urg'u va qizil ranglarini oladi, shuning uchun tanlash uchun alohida qulfni ochish dizayni yo'q. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlaydi.
