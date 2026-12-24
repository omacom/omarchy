# Mavzular

Mavzu butun tizimning ranglari va fonini bir yoʻla belgilaydi. Omarchy yigirma uchta goʻzal mavzu bilan birga keladi. Ular orasidan Omarchy menyusida (`Super + Space`) _Tashqi koʻrinish > Mavzu_ orqali tanlashingiz mumkin yoki `Super + Ctrl + T` yordamida toʻgʻridan-toʻgʻri mavzu tanlagichga oʻtishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim, Activity Monitor (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobigʻini uslub bilan bezaydi: yuqori panel, menyu, bildirishnomalar, ovoz balandligi va yorqinlik qalqib chiquvchi oynalari hamda bloklash ekrani. Obsidian uchun Omarchy mavzusini ilova ichida _Tashqi koʻrinish > Mavzular_ orqali qoʻlda tanlashingiz kerak.

Mavzularda fon rasmlari toʻplami bor va siz ularning orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. Oʻzingiznikini qoʻshish uchun [fonlar](40-backgrounds.md) boʻlimiga qarang.

Yanada koʻproq mavzularni [qoʻshimcha mavzular sahifasi](https://omarchy.org/themes/) da topishingiz yoki hatto [oʻzingizning mavzuingizni yaratishingiz](43-making-your-own-theme.md) mumkin.

### Sichqoncha kursorlari

Toʻplamlarni joriy ranglaringizda oldindan koʻrish uchun _Tashqi koʻrinish > Kursorlar_ boʻlimini oching. **Kite** da buklangan koʻrsatkich va aylanadigan halqa bor. **Arcade** qadamli qirralar va pikselli qum soatni Arcade piktogrammalari bilan birlashtiradi. Ikkalasi ham mavzularni almashtirganingizda ranglaringizga ergashadi. Standart kursorga qaytish uchun **Adwaita** ni tanlang.

Oʻzingiz oʻrnatgan kursor mavzulari, paketdan yoki `~/.local/share/icons` ichiga, xuddi shu tanlagichda oʻz oldindan koʻrinishi bilan paydo boʻladi. Ular oʻz ranglarini saqlab qoladi.

Shuningdek, `omarchy cursors list`, `omarchy cursors current` va `omarchy cursors set Kite` buyruqlarini ishga tushirishingiz mumkin. Toʻplamni Git repozitoriyidan _Oʻrnatish > Uslub > Kursorlar_ orqali yoki `omarchy cursors install <git-url>` bilan oʻrnating. Uni olib tashlash uchun _Olib tashlash > Kursorlar_ yoki `omarchy cursors remove <name>` buyrugʻidan foydalaning. Faol toʻplamni olib tashlash Adwaita ni qaytaradi.

Ish stoli koʻrsatkichi darhol oʻzgaradi. Agar oyna hali ham avvalgi koʻrsatkichni koʻrsatsa, ilovani yoping va uni ishga tushirgichdan qayta oching. Qt, Electron, XWayland va Flatpak ilovalari ishga tushganda yuklagan kursorini saqlab qolishi mumkin. Siz allaqachon ochib qoʻygan terminal avvalgi tanlovni oʻzining farzand jarayonlariga uzatishi mumkin.

### Ilova piktogrammalari

Ilovani ishga tushirgich va dokdagi piktogrammalar mavzuingiz ranglarida chiziladi, shuning uchun ular mavzu bilan birga oʻzgaradi. Ular piktogrammalar toʻplamidan keladi va siz uni mavzudan alohida, _Tashqi koʻrinish > Piktogrammalar_ orqali, har bir toʻplamning oldindan koʻrinishlari asosida, mavzuni tanlaganingizdek tanlaysiz:

- _Papercraft_ standart hisoblanadi: oʻrnatilgan hamma narsa bitta uslubda chiziladi. Chrome, HEY yoki YouTube kabi logotipi bilan tanilgan ilovalar shaklini saqlab qoladi va mavzu ranglarini oladi.
- _Arcade_ xuddi shu ilovalarni 8-bitli pikselli sanʼat sifatida chizadi, xuddi eski oʻyin konsoli chizgandek.
- _Original_ har bir ilovani uning yaratuvchisi bergan piktogramma bilan koʻrsatadi.

#### Piktogrammalar toʻplamlarini oʻrnatish va yaratish

Boshqa birov yaratgan piktogrammalar toʻplamini _Oʻrnatish > Uslub > Piktogrammalar_ bilan (yoki `omarchy icons install <git url>` orqali) oʻrnatishingiz va _Olib tashlash > Piktogrammalar_ orqali yana olib tashlashingiz mumkin. _Yangilash > Qoʻshimcha piktogrammalar_ siz oʻrnatgan toʻplamlarning eng soʻnggi versiyasini olib keladi.

Oʻzingiznikini yaratish uchun piktogrammalaringizni `~/.config/omarchy/icons/<name>/` ichiga joylashtiring, har bir ilovaga bitta fayl, ilovaning `.desktop` faylidagi (uning ishga tushirgich yozuvidagi) `Icon=` qatoriga koʻra nomlangan:

- `.svg` bilan tugaydigan fayl qanday boʻlsa, shunday koʻrsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang qoʻyiladigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- Toʻplamingizni tanlagichda koʻrsatish uchun `preview.png` qoʻshing. Usiz Omarchy piktogrammalaringizdan oldindan koʻrinish chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart toʻplam boshlash uchun yaxshi joy. Standart toʻplamning bitta piktogrammasini oʻzgartirish uchun oʻz versiyangizni `~/.config/omarchy/icons/papercraft/` ichiga joylashtiring.

### Yuklanish va kirish

Kompyuter ishga tushganda disk parolingizni soʻraydigan ekran va kirish ekrani ham mavzuga ergashadi. Har safar mavzularni almashtirganingizda ular uning fon, matn, aksent va qizil ranglarini oladi, shuning uchun alohida tanlanadigan qulfni ochish dizayni yoʻq. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzu qanday boʻlishidan qatʼi nazar Omarchy ning standart koʻrinishini saqlab qoladi.

![Uchta mavzudagi disk paroli ekrani, har birida Omarchy logotipi va parol maydoni oʻsha mavzu ranglarida](images/themes-login.webp)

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
