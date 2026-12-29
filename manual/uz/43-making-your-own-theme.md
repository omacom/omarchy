# O'zingizning mavzungizni yaratish

Siz o'zingizning mavzularingizni `~/.config/omarchy/themes` ga qo'shishingiz mumkin. Mavjudlaridan birini asos sifatida ko'chirib oling (`/usr/share/omarchy/themes` ga qarang), so'ng ko'nglingizdagidek moslang. Mavzungiz shu papka ichida bo'lsa, u mavzu tanlash menyusiga kiritiladi.

Moslashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U ranglar to'plamini belgilaydi, so'ng undan terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome va boshqa Chromium brauzerlari, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt ilovalari, klaviatura yoritgichi, kiritish usuli, ekranni ulashish tanlovchisi, ilova belgichalari, bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr) va butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) uchun konfiguratsiyalar yaratiladi.

Yangi mavzu yaratish uchun kiritilgan Aether ilovasidan ham foydalanishingiz mumkin — unda ranglar bilan o'ynash va fonlar qidirish uchun yoqimli GUI interfeysi bor. Uni shunchaki `Super + Alt + Space` orqali ilovalar panjarasidan ishga tushiring.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

`~/.config/omarchy/themes` da o'zingiz yozgan mavzu xohlagan narsangizni o'z ichiga olishi mumkin — bu sizning kompyuteringiz va sizning faylingiz, Omarchy esa uning hammasini qo'llaydi.

`omarchy theme install` bilan birovning repozitoriyidan o'rnatgan mavzungiz rangga oid hamma narsani saqlab qoladi va kompyuteringizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi: har qanday `.lua` fayli, terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) va `vscode.json`. Mavzuning `hyprland.lua` si — kompozitoringiz tizimga kirishda ishga tushiradigan Lua, terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi, `vscode.json` esa o'rnatiladigan VSCode kengaytmasini nomlaydi. Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, nima ishga tushishini hech qachon emas.

Qolgan hamma narsa mavzu muallifi yozganidek aniq ishlayveradi — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar va ko'rinishlar hammasi saqlanadi. Faqat tashlab yuborilganlari kompyuteringizda `colors.toml` dan qayta yaratiladi.

Omarchy ikkisini mavzu ichida o'zining git repozitoriysi bor-yo'qligiga qarab ajratadi, `omarchy theme install` klonlaganda ana shuni ortda qoldiradi. Shunday qilib, o'zingiz yozgan mavzu sizniki bo'lib qoladi, internetdan tortib olganingiz esa ranglar bo'lib qoladi.

### Yorug' rejim

Agar yorug' rejimdagi mavzu yaratayotgan bo'lsangiz, `colors.toml` ingizning tepasiga `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzungiz ildiziga `light.mode` deb nomlangan bo'sh fayl tashlashning eski usuli ham hanuz ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini mavzungizning `background` i ustiga uning `accent` rangida chizadi, parol maydoni uning `foreground` ida, noto'g'ri parol uchun esa `red` bilan. Ular uchun qo'shimcha hech narsa yetkazish shart emas: Omarchy endi mavzuning `unlock.png` yoki `preview-unlock.png` idan foydalanmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlaydi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar o'sha ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni o'zingiz mavzulashtirishni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomi va `.tpl` kengaytmasi bilan nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini to'ldiruvchilar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzuning ranglari bilan qayta yaratiladi.

O'sha papkada ko'chirish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor — unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari ro'yxati berilgan. Sizning shablonlaringiz Omarchy nikidan ustun turadi, shu bois bundan o'rnatilgan ilovaning qanday mavzulanishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni boshqalar ham foydalanishi uchun tarqatmoqchi bo'lsangiz, uni GitHub kabi ochiq git serveriga joylashingiz kerak. Shunda odamlar uni o'sha URL yordamida Omarchy menyusida _O'rnatish > Uslub > Mavzu_ orqali o'rnatishi mumkin. `omarchy-[themename]-theme` nomlash tartibiga amal qilish tavsiya etiladi, chunki o'rnatilgandan so'ng mavzu mavzu tanlash menyusida to'g'ri ravishda shunchaki `[themename]` sifatida ko'rinadi.

O'sha qolgan `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun u Omarchy xavfsiz tarzda qo'ldan qo'lga uzata oladigan nom bo'lishi kerak: u harf, raqam yoki tagchiziq bilan boshlanishi kerak, qolgan qismida esa harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin. Bosh harflar siz uchun kichik harflarga aylantiriladi, lekin boshqa har qanday narsa — bo'sh joy, qo'shtirnoq, inglizcha bo'lmagan belgi — katalog nomiga aylantirilmasdan o'rnatish vaqtida rad etiladi. Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` hammasi muammosiz o'rnatiladi.

Esda tuting, u repozitoriydan o'rnatilgach, u bilan keladigan har qanday `.lua`, terminal konfiguratsiyasi yoki `vscode.json` tashlab yuboriladi, shuning uchun mavzuni shular atrofida qurmang.

Mavzungizni [omarchy-site repozitoriysiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shishingiz mumkin.
