# O'z mavzungizni yaratish

Mavzu — `~/.config/omarchy/themes` ichidagi papka. Uning yuragi bitta ranglar fayli — `colors.toml` bo'lib, Omarchy uni o'zi mavzulashtiradigan har bir ilovaga mos konfiguratsiyalarga aylantiradi. Mavzungiz shu papka ichida bo'lsa, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent yordamida.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirish panelidan Theme Studio ni oching yoki `omarchy studio theme` buyrug'ini bajaring hamda ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli sifatida chizib beradi. Menyuni va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va yoqqan paytda _Mavzuni qo'llash_ ni bosing. Mavzu ega bo'lishi mumkin bo'lgan hamma narsali mavzuni olish uchun _To'liq mavzu_ ga belgi qo'ying: yorug' va qorong'i, oyna burchaklari, oraliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _Ushbu mavzuda_ mavzuda nimalar borligini ko'rsatadi va yetishmayotganini qo'shadi, shu sababli sodda mavzu keyin o'sishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (ularni `/usr/share/omarchy/themes` ichidan qarang), keyin ko'nglingiz tusaguncha sozlang.
- **Aether bilan.** Tarkibdagi Aether ilovasi ranglar bilan o'ynash va fonlarni qidirish uchun ajoyib GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` da ilovalar panjarasidan ishga tushiring.

### `colors.toml` nimani mavzulashtiradi

Siz sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulf ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova belgilari, kiritish usuli va ekranni ulashishni tanlash vositasi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` filingizning tepasiga `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan bog'lanadi. (Mavzungiz ildiziga `light.mode` nomli bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzungizning `background` ustida uning `accent` rangida chizadi, parol maydoni uning `foreground` rangida va noto'g'ri parol uchun `red` bilan beriladi. Ular uchun qo'shimcha hech narsa yetkazib berish shart emas, mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish tovushi

Mavzu sizni tizimga kirganingizda tovush bilan qarshi olishi mumkin. Mavzungiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish tovushlari _Tashqi ko'rinish > Tovushlar > Ishga tushish_ ostida yoqmaguningizcha o'chiq bo'ladi, u yerda joriy mavzuning tovushi ham ijro etiladi, shunda uni eshitishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` buyrug'ini bajaring.

### Belgilar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqib, ularning har biridan o'zinikini olib kelishi mumkin. Ular mavzungiz yoqilgan paytda ko'rinadi, odamlar o'zlari tanlagan narsalar esa keyingi mavzu bilan qaytib keladi:

- `icons/` da ilova belgilari saqlanadi, [belgilar to'plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` da sichqoncha kursorlari saqlanadi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` da takrorlanadigan `screensaver.mp4` yoki grafik karta chizishi uchun `screensaver.frag` shader saqlanadi.
- `fonts/` da panel, menyular va bildirishnomalar uchun shriftlar saqlanadi. `family` — shrift nomi va `file` — uning papkadagi fayli bittasini tanlaydi: `colors.toml` li mavzu uchun `shell.toml` ichidagi `[font]` ostida, yoki butun mavzuni o'z ichiga oladigan va `colors.toml` o'rnini bosadigan `theme.toml` li mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni mavzulashtirishni o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasini qo'shib nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. U foydalanishingiz mumkin bo'lgan har bir o'zgaruvchini, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini sanab o'tadi. Shablonlaringiz Omarchy nikidan ustun turadi, shu sababli bundan o'rnatilgan ilovaning mavzulashtirilish usulini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Tashqi ko'rinish > Mavzu > O'rnatish_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida shunchaki `[themename]` sifatida to'g'ri ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shu sababli uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Katta harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish vaqtida rad etiladi.

Shu sababli `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

[omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali mavzungizni [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz ko'rinishini o'zgartirishi kerak, u nimani ishga tushirishini hech qachon emas. Shu sababli Omarchy ikki turdagi mavzuga turlicha munosabatda bo'ladi:

- **`~/.config/omarchy/themes` ichida o'zingiz yozgan mavzu** istagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy hammasini qo'llaydi.
- **`omarchy theme install` bilan birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir nechta faylni yo'qotadi.

O'rnatilgan mavzudan nimalar olib tashlanadi va nega:

| Fayl | Nega olib tashlanadi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` si — kirishda kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar va har qanday belgilar, kursorlar, ekran saqlagichi hamda shriftlarning hammasi saqlanadi. Faqat olib tashlangan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shu sababli, agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. O'sha ko'rinishlarni buning o'rniga `theme.toml` ichiga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki turni mavzuning ichida o'zining git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu `omarchy theme install` klonlaganda orqasida qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hammasini o'z ichiga olishi mumkin: ranglar, terminallar qanchalik shaffofligi, oynalar joylashuvi, oraliqlar, burchaklar, soyalar va animatsiyalar, panel, menyu va panellar, sichqoncha kursorlari hamda Haqida bo'limidagi logotip. Shunda uning yonida faqat rasmlar o'tiradi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham o'z ichiga olishi mumkin:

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
