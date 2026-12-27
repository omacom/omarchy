# O'z mavzuingizni yaratish

Mavzu — `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar yozilgan bitta fayl, `colors.toml`, Omarchy uni o'zi mavzulashtiradigan har bir ilovaga mos konfiguratsiyalarga aylantiradi. Mavzuingiz shu papka ichida bo'lsa bas, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinishni, kayfiyatni yoki joyni tasvirlab bering. Agentingiz ustida ishlayotgan paytda Theme Studio mavzuni ish stoli ko'rinishida chizib beradi. Fon rasmini derazalarsiz ko'rish uchun ish stolini bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va yoqqan paytda _Apply theme_ ni bosing.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha sozlang.
- **Aether bilan.** Birga keladigan Aether ilovasi ranglar bilan o'ynash va fonlar qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` bilan ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarni mavzulashtiradi

Sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulf ekrani) hamda Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashish tanlovchisi
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning tepasiga `mode = "light"` ni yozing. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuingiz ildiziga `light.mode` nomli bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzuingizning `accent` rangida, uning `background` i ustida chizadi, parol maydoni uning `foreground` ida, noto'g'ri parol uchun esa `red` ishlatiladi. Ular uchun qo'shimcha hech narsa jo'natish shart emas, mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish ovozi

Mavzu kirganingizda ovoz bilan sizni kutib olishi mumkin. Mavzuingiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish ovozlari _Appearance > Sounds > Startup_ ostida yoqmaguningizcha o'chiq bo'ladi, u yerda joriy mavzuning ovozi ham yangraydi, shunda uni eshitib ko'rishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Yuqoridagi ro'yxatda yo'q ilovadan foydalansangiz, Omarchy ga uni mavzulashtirishni shablon bilan o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomi va `.tpl` kengaytmasi bilan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarni `#` siz yoki o'nlik RGB ko'rinishida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari sanab o'tilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shu bois bundan o'rnatilgan ilovaning mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusida (`Super + Space`) _Appearance > Theme > Install_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyni `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida shunchaki `[themename]` ko'rinishida to'g'ri chiqadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun unga qoidalar bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Boshqa har qanday narsa, masalan bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi, o'rnatish paytida rad etiladi.

Shunday qilib `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

[omarchy-site repozitoriysi](https://github.com/omacom-io/omarchy-site) ga pull request yuborib, mavzuingizni [qo'shimcha mavzular sahifasi](https://omarchy.org/themes/) ga qo'shishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, hech qachon u nima ishga tushirishini emas. Shuning uchun Omarchy ikki xil mavzuga turlicha munosabatda bo'ladi:

- `~/.config/omarchy/themes` da **o'zingiz yozgan mavzu** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriysidan o'rnatilgan mavzu** rangga tegishli hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nima uchun tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` si — kompozitoringiz kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozgandek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar va ko'rinishlar — hammasi saqlanadi. Faqat tashlab yuborilganlari mashinangizda `colors.toml` dan qayta yaratiladi. Shunday ekan, mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. O'sha ko'rinishlarni o'rniga `theme.toml` ga joylang, shunda ular uni o'rnatgan hammaning mashinasida ishlaydi.

Omarchy ikki xilni mavzu ichida o'zining git repozitoriysi bor-yo'qligiga qarab ajratadi, `omarchy theme install` klonlaganda aynan shuni qoldiradi.

## Butun mavzu uchun bitta fayl

`theme.toml` hammasini o'z ichiga olishi mumkin: ranglar, terminallar qanchalik shaffofligi, derazalar joylashuvi, bo'shliqlar, burchaklar, soyalar va animatsiyalar, panel, menyu va panellar, sichqoncha kursorlari va About dagi logotip. Shunda uning yonida faqat rasmlar qoladi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham o'z ichiga olishi mumkin:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Ular o'rtasida `omarchy theme mode light` va `omarchy theme mode dark` bilan almashing. [Har bir sozlama bu yerda sanab o'tilgan](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
