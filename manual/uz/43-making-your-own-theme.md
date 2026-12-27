# O'z mavzuyingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — bitta ranglar fayli, `colors.toml` bo'lib, Omarchy uni o'zi mavzulashtiradigan har bir ilovaga mos konfiguratsiyalarga aylantiradi. Mavzuyingiz shu papka ichida ekan, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilova ishga tushirgichidan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinish, kayfiyat yoki biror joyni tasvirlab bering. Agentingiz ustida ishlayotgan paytda Theme Studio mavzuni ish stoli ko'rinishida chizadi. Fon rasmini oynalarsiz ko'rish uchun ish stolini bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va yoqqanida _Apply theme_ ni bosing.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha o'zgartiring.
- **Aether bilan.** Tarkibga kiritilgan Aether ilovasi yoqimli GUI yordamida ranglar bilan o'ynab va fon rasmlarini qidirib, yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarni mavzulashtiradi

Sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va bloklash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova ikonkalari, kiritish usuli va ekranni ulashish tanlovchisi
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning tepasiga `mode = "light"` ni qo'ying. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuyingiz ildiziga `light.mode` nomli bo'sh fayl tashlash ham ish beradi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini mavzuyingizning `background` ustiga uning `accent` rangida chizadi, parol maydoni esa uning `foreground` rangida bo'ladi va noto'g'ri parol uchun `red` ishlatiladi. Ular uchun qo'shimcha hech narsa jo'natishingiz shart emas va mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni mavzulashtirishni o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasi qo'shib nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Mavzuni har safar almashtirganingizda, fayl o'sha mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq sharhlangan `alacritty.toml.tpl.sample` bor. Unda ishlatishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB ko'rinishida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari keltirilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shu bois bundan o'rnatilgan ilovaning mavzulashtirilish usulini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuyingizni tarqatish

Mavzuyingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Keyin odamlar uni Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Install_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri, shunchaki `[themename]` ko'rinishida chiqadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shu bois unga qoidalar bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish paytida rad etiladi.

Shu bois `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

[omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborib, mavzuyingizni [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shdirishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, hech qachon u nimani ishga tushirishini emas. Shu bois Omarchy ikki xil mavzuga turlicha munosabatda bo'ladi:

- **`~/.config/omarchy/themes` ichida o'zingiz yozgan mavzu** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy uning hammasini qo'llaydi.
- **`omarchy theme install` bilan birovning repozitoriyasidan o'rnatilgan mavzu** rangga tegishli hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch faylni yo'qotadi.

O'rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` fayli — kompozitoringiz tizimga kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz qaysi dasturni ishga tushirishini nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fon rasmlari va oldindan ko'rishlar — hammasi saqlanadi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shu bois mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. O'sha ko'rinishlarni o'rniga `theme.toml` ga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki xilni mavzuning ichida o'z git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu — `omarchy theme install` klonlaganida ortda qoldiradigan narsa.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani o'z ichiga olishi mumkin: ranglar, terminallar qanchalik shaffofligi, oynalar joylashuvi, bo'shliqlar, burchaklar, soyalar va animatsiyalar, panel, menyu va panellar, sichqoncha kursorlari va About dagi logotip. Keyin uning yonida faqat rasmlar turadi va eski fayllar e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham o'z ichiga olishi mumkin:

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

Ular orasida `omarchy theme mode light` va `omarchy theme mode dark` bilan almashing. [Har bir sozlama shu yerda keltirilgan](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
