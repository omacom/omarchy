# O'zingizning mavzungizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar yozilgan bitta fayl, `colors.toml` bo'lib, Omarchy uni u mavzu beradigan har bir ilovaga mos konfiguratsiyalarga aylantiradi. Mavzungiz shu papka ichida bo'lar ekan, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta usuli bor:

- **Agent yordamida.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz mavzu ustida ishlayotganida Theme Studio uni ish stoli sifatida chizib beradi. Fon rasmini oynalarsiz ko'rish uchun ish stolini bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va sizga yoqqach _Apply theme_ ni bosing.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalab oling (`/usr/share/omarchy/themes` ga qarang), so'ng ko'nglingiz tusagicha moslang.
- **Aether yordamida.** Qo'shilgan Aether ilovasi ranglar bilan o'ynash va fonlar qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` da ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarga mavzu beradi

Tahrirlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashishni tanlagich
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning eng yuqori qismiga `mode = "light"` ni o'rnating. Shunda u avtomatik tarzda barcha ilovalar uchun yorug' rejim bilan juftlanadi. (Mavzungiz ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanganda disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzungizning `background` fonida uning `accent` rangida chizadi, parol maydoni esa uning `foreground` rangida, noto'g'ri parol uchun `red` bilan ko'rsatiladi. Ular uchun qo'shimcha hech narsa yetkazish shart emas, mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarga mavzu berish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga unga o'zingiz mavzu berishni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasi qo'shib nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzuning ranglari bilan qayta yaratiladi.

Shu papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari keltirilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shu bois bundan o'rnatilgan ilovaga qanday mavzu berilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Tashqi ko'rinish > Mavzu > O'rnatish_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri, shunchaki `[themename]` sifatida ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shu bois uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo'shliq, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish vaqtida rad etiladi.

Shu bois `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` ning hammasi muammosiz o'rnatiladi.

Mavzungiz [omarchy-site repozitoriyasi](https://github.com/omacom-io/omarchy-site) ga pull request yuborish orqali [qo'shimcha mavzular sahifasi](https://omarchy.org/themes/) ga qo'shilishi mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, u nima ishga tushirishini hech qachon emas. Shu bois Omarchy ikki xil mavzuga boshqacha munosabatda bo'ladi:

- `~/.config/omarchy/themes` dagi **o'zingiz yozgan mavzu** ko'nglingiz tusagan har qanday narsani o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy uning hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o'rnatilgan mavzu** rangga oid hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nimalar olib tashlanadi va nima uchun:

| Fayl | Nega olib tashlanadi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` fayli — kirganingizda kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar va oldindan ko'rishlar — hammasi saqlanadi. Faqat olib tashlangan narsagina mashinangizda `colors.toml` dan qayta yaratiladi. Shu bois agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang.

Omarchy ikki xilni mavzuning ichida o'zining git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu — `omarchy theme install` klonlaganda ortda qoldiradigan narsa.
