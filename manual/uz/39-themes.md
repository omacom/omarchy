# Mavzular

Mavzu butun tizimning ranglari va fonini birdaniga belgilaydi. Omarchy yigirma uchta chiroyli mavzu bilan birga keladi. Omarchy menyusidagi (`Super + Space`) _Tashqi ko‘rinish > Mavzu > Tanlash_ orqali ular orasidan tanlashingiz mumkin yoki `Super + Ctrl + T` yordamida to‘g‘ridan-to‘g‘ri mavzu tanlagichga o‘tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim’ni, Activity Monitor’ni (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig‘ini: yuqori panelni, menyuni, bildirishnomalarni, ovoz balandligi va yorqinlik qalqib chiquvchi oynalarini hamda qulflash ekranini bezaydi. Obsidian uchun Omarchy mavzusini ilova ichidagi _Tashqi ko‘rinish > Mavzular_ orqali qo‘lda tanlashingiz kerak.

Mavzularda fon rasmlari to‘plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O‘zingiznikini qo‘shish uchun [fon rasmlari](40-backgrounds.md) sahifasiga qarang.

Yana ko‘proq mavzularni [qo‘shimcha mavzular sahifasida](https://omarchy.org/themes/) topishingiz yoki hatto [o‘z mavzungizni yaratishingiz](43-making-your-own-theme.md) ham mumkin.

### Sichqoncha kursorlari

Joriy ranglaringizda to‘plamlarni oldindan ko‘rish uchun _Tashqi ko‘rinish > Kursorlar > Tanlash_ ni oching. Standart bo‘lgan **Kite**, buklangan ko‘rsatkich va aylanadigan halqaga ega. **Arcade** pog‘onali qirralar va pikselli qum soatni Arcade piktogrammalari bilan birlashtiradi. Ikkalasi ham mavzularni o‘zgartirganingizda ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

O‘zingiz o‘rnatgan kursor mavzulari, paketdan yoki `~/.local/share/icons` ga o‘rnatilgan bo‘lsin, xuddi shu tanlagichda o‘z oldindan ko‘rinishi bilan paydo bo‘ladi. Ular o‘z ranglarini saqlab qoladi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` buyruqlarini ishga tushirishingiz mumkin. To‘plamni Git repozitoriyasidan _Tashqi ko‘rinish > Kursorlar > O‘rnatish_ ostida yoki `omarchy cursors install <git-url>` bilan o‘rnating. Birini olib tashlash uchun _Tashqi ko‘rinish > Kursorlar > Olib tashlash_ yoki `omarchy cursors remove <name>` dan foydalaning. Faol to‘plamni olib tashlash Kite’ni qaytaradi.

Ish stoli ko‘rsatkichi darhol o‘zgaradi. Agar oyna hali ham oldingi ko‘rsatkichni ko‘rsatsa, ilovadan chiqing va uni ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushganda yuklagan kursorini saqlab qolishi mumkin. Allaqachon ochib qo‘ygan terminalingiz oldingi tanlovni o‘zining bola jarayonlariga uzatishi mumkin.

### Ilova piktogrammalari

Ilovalarni ishga tushirgich va dock’dagi piktogrammalar mavzungiz ranglarida chiziladi, shuning uchun ular u bilan birga o‘zgaradi. Ular piktogrammalar to‘plamidan keladi, uni mavzudan alohida, _Tashqi ko‘rinish > Piktogrammalar > Tanlash_ ostida, har bir to‘plamning oldindan ko‘rinishlaridan, xuddi mavzu tanlagandek tanlaysiz:

- _Papercraft_ standart hisoblanadi: o‘rnatilgan hamma narsa bitta uslubda chizilgan. Logotipi bilan tanilgan Chrome, HEY yoki YouTube kabi ilovalar shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ xuddi shu ilovalarni eski o‘yin konsoli chizgandek 8-bitli piksel art sifatida chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan ko‘rsatadi.

#### Piktogramma to‘plamlarini o‘rnatish va yaratish

Boshqa birov yaratgan piktogrammalar to‘plamini _Tashqi ko‘rinish > Piktogrammalar > O‘rnatish_ bilan (yoki `omarchy icons install <git url>`) o‘rnatishingiz va _Tashqi ko‘rinish > Piktogrammalar > Olib tashlash_ ostida yana olib tashlashingiz mumkin. _Tashqi ko‘rinish > Piktogrammalar > Yangilash_ o‘rnatgan to‘plamlaringizning eng so‘nggi versiyasini olib keladi.

O‘zingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ga qo‘ying, har bir ilova uchun bitta fayl, ilovaning `.desktop` faylidagi (uning ishga tushirgich yozuvi) `Icon=` qatori nomi bilan atalgan:

- `.svg` bilan tugaydigan fayl qanday bo‘lsa, shunday ko‘rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang qo‘yiladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To‘plamingizni tanlagichda ko‘rsatish uchun `preview.png` qo‘shing. Busiz Omarchy piktogrammalaringizdan oldindan ko‘rinish chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to‘plam boshlash uchun yaxshi joy. Standart to‘plamning bitta piktogrammasini o‘zgartirish uchun o‘z versiyangizni `~/.config/omarchy/icons/papercraft/` ga qo‘ying.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolingizni so‘raydigan ekran va kirish ekrani ham mavzuga ergashadi. Har safar mavzularni almashtirganingizda, ular uning fonini, matnini, urg‘u rangini va qizil ranglarini oladi, shuning uchun tanlash uchun alohida qulfdan chiqarish dizayni yo‘q. Apple Silicon Mac’larda disk paroli ekrani mavzu qanday bo‘lishidan qat’i nazar Omarchy’ning standart ko‘rinishini saqlab qoladi.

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
