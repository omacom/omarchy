# O'z mavzuyingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — bitta ranglar fayli `colors.toml` bo'lib, Omarchy uni o'zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzuyingiz shu papka ichida ekan, u mavzu tanlash menyusiga kiritiladi.

Uni yaratishning ikki yo'li bor:

- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (ularni `/usr/share/omarchy/themes` ichida qarang), keyin ko'nglingiz tusaguncha o'zgartiring.
- **Aether bilan.** Biriktirilgan Aether ilovasi ranglar bilan o'ynab, fonlarni qidirish uchun ajoyib GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` tugmalari bilan ilovalar panjarasidan ishga tushiring.

### colors.toml nimani mavzulashtiradi

O'zgartirishingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va bloklash ekrani) hamda Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova ikonkalar, kiritish usuli va ekranni ulashish tanlagichi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning eng tepasiga `mode = "light"` deb yozing. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuyingiz ildiziga `light.mode` nomli bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzuyingizning `background` ustida `accent` rangida chizadi, parol maydoni esa `foreground` rangida bo'ladi, noto'g'ri parol uchun `red` ishlatiladi. Ular uchun qo'shimcha hech narsa jo'natish shart emas, mavzuning `unlock.png` yoki `preview-unlock.png` fayli esa ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat'i nazar Omarchy'ning standart ko'rinishini saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, Omarchy'ni uni o'zingiz mavzulashtirishga shablon bilan o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasi qo'shib nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha hamda palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda, fayl o'sha mavzuning ranglari bilan qayta yaratiladi.

Nusxa olish uchun o'sha papkada to'liq izohlangan `alacritty.toml.tpl.sample` bor. U foydalanishingiz mumkin bo'lgan har bir o'zgaruvchini, shuningdek ranglarini `#` belgisisiz yoki o'nlik RGB ko'rinishida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini ham sanab o'tadi. Sizning shablonlaringiz Omarchy'ning o'zinikilaridan ustun turadi, shuning uchun bundan biriktirilgan ilova qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuyingizni tarqatish

Mavzuyingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni shu URL bilan Omarchy menyusidagi (`Super + Space`) _Install > Style > Theme_ orqali o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri, shunchaki `[themename]` sifatida ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun unga doir qoidalar bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Boshqa har qanday narsa, masalan bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi, o'rnatish paytida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` — hammasi muammosiz o'rnatiladi.

Mavzuyingizni [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, u nima ishga tushirishini hech qachon emas. Shuning uchun Omarchy ikki xil mavzuga turlicha munosabatda bo'ladi:

- **`~/.config/omarchy/themes` ichida o'zingiz yozgan mavzu** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy esa uning hammasini qo'llaydi.
- **`omarchy theme install` bilan birovning repozitoriyasidan o'rnatilgan mavzu** rangga tegishli hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nima tashlab yuboriladi va nega:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` fayli — kompozitoringiz kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Qolgan hamma narsa mavzu muallifi yozganidek aniq ishlashda davom etadi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar va ko'rinishlar — hammasi saqlanadi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shunday ekan, agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang.

Omarchy ikki xildagi mavzuni mavzu ichida o'zining git repozitoriyasi bor-yo'qligiga qarab ajratadi, `omarchy theme install` klonlaganda orqasida aynan shuni qoldiradi.
