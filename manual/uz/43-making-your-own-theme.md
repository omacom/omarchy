# O'z mavzungizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — bitta ranglar fayli, `colors.toml` bo'lib, Omarchy uni o'zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzungiz shu papka ichida bo'lsa bas, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta usuli bor:

- **Agent yordamida.** Agentlar panelida _Ajoyib narsa yarat > Mavzu_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` buyrug'ini ishga tushiring, va ko'rinishni, kayfiyatni yoki biror joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli ko'rinishida chizadi. Devor qog'ozini oynalarsiz ko'rish uchun ish stolini bosing, istalgan rangni yoki devor qog'ozini o'zingiz o'zgartiring, va yoqqan paytda _Mavzuni qo'llash_ ni bosing.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (ularni `/usr/share/omarchy/themes` da ko'ring), keyin ko'nglingiz tusaguncha o'zgartiring.
- **Aether yordamida.** Ilova qilingan Aether ilovasi ranglar bilan o'ynab va fonlarni qidirib, yoqimli GUI orqali yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` bilan ilovalar to'ridan ishga tushiring.

### colors.toml nimalarni mavzulashtiradi

Asosiy tahrirlaydigan faylingiz — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulf ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashish tanlovchisi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning tepasiga `mode = "light"` deb qo'ying. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzungiz ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini mavzungizning `background` fonida uning `accent` rangida chizadi, parol maydoni uning `foreground` rangida, noto'g'ri parol esa `red` rangida bo'ladi. Ular uchun qo'shimcha hech narsa jo'natish shart emas, va mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, Omarchy ga uni mavzulashtirishni shablon yordamida o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomi va `.tpl` kengaytmasi bilan nomlangan fayl tashlang, va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda, fayl o'sha mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda siz ishlatishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari sanab o'tilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o'rnatilgan ilovaning qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Keyin odamlar uni Omarchy menyusidagi (`Super + Space`) _O'rnatish > Uslub > Mavzu_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida shunchaki `[themename]` sifatida to'g'ri ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki pastki chiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish paytida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` hammasi muammosiz o'rnatiladi.

Mavzungizni [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali qo'shtirishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, hech qachon u nimani ishga tushirishini emas. Shuning uchun Omarchy ikki xil mavzuga turlicha yondashadi:

- `~/.config/omarchy/themes` da **o'zingiz yozgan mavzu** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, va Omarchy hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi, va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nimalar olib tashlanadi va nega:

| Fayl | Nega olib tashlanadi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` fayli — kompozitoringiz tizimga kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar va oldindan ko'rishlar hammasi saqlanib qoladi. Faqat olib tashlangan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun, agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang.

Omarchy ikki xilni mavzuning ichida o'zining git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu — `omarchy theme install` klonlaganda ortda qoldiradigan narsadir.
