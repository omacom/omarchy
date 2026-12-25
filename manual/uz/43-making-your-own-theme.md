# O'zingizning mavzuyingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi bitta ranglar fayli, `colors.toml`, bo'lib, Omarchy uni u mavzu qiladigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzuyingiz shu papka ichida ekan, u mavzu tanlash menyusiga kiritiladi.

Uni yaratishning uchta yo'li bor:

- **Agent yordamida.** Agentlar panelida _Make something cool > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz u ustida ishlayotgan paytda Theme Studio mavzuni desktop sifatida chizadi. Fon rasmini oynalarsiz ko'rish uchun desktopni bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va yoqqanida _Apply theme_ ni bosing.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib ko'chiring (`/usr/share/omarchy/themes` ga qarang), so'ng ko'nglingiz tusaguncha sozlang.
- **Aether bilan.** Kiritilgan Aether ilovasi ranglar bilan o'ynash va fonlarni qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimani mavzu qiladi

Sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashish tanlagichi
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning tepasiga `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuyingizning ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzuyingizning `background` i ustiga uning `accent` rangida chizadi, parol maydoni uning `foreground` ida va noto'g'ri parol uchun `red` ishlatiladi. Ular uchun qo'shimcha hech narsa yetkazishingiz shart emas va mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlaydi.

### Omarchy qamrab olmaydigan ilovalarni mavzu qilish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, Omarchy ga uni mavzu qilishni shablon bilan o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomi va `.tpl` kengaytmasi bilan nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzuning ranglari bilan qayta yaratiladi.

Ko'chirib olish uchun o'sha papkada to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari ro'yxati berilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o'rnatilgan ilovaning qanday mavzu qilinishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuyingizni tarqatish

Mavzuyingiz ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Install_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri, shunchaki `[themename]` sifatida ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Katta harflar siz uchun kichik harflarga aylantiriladi.
- Boshqa har qanday narsa, masalan bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi, o'rnatish vaqtida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` ning barchasi muammosiz o'rnatiladi.

Mavzuyingizni [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish desktopingiz qanday ko'rinishini o'zgartirishi kerak, u nimani ishga tushirishini hech qachon emas. Shuning uchun Omarchy ikki turdagi mavzuga boshqacha munosabatda bo'ladi:

- **`~/.config/omarchy/themes` da o'zingiz yozgan mavzu** istagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz va Omarchy uning hammasini qo'llaydi.
- **`omarchy theme install` bilan birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlaydi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

Nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` si — kompozitoringiz kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar va oldindan ko'rishlar — barchasi saqlanadi. Faqat tashlab yuborilganlari mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun, agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang.

Omarchy ikki turni mavzuning ichida o'z git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu — `omarchy theme install` klonlaganda ortda qoldiradigan narsa.
