# O'z mavzungizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglardan iborat bitta fayl, `colors.toml` bo'lib, Omarchy uni o'zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzungiz shu papka ichida ekan, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta usuli bor:

- **Agent yordamida.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli sifatida chizib beradi. Menyuni va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rangni yoki fon rasmini o'zingiz o'zgartiring va sizga yoqqanida _Apply theme_ ni bosing. Mavzu sig'dira oladigan hamma narsaga ega mavzu olish uchun _A full theme_ ni belgilang: yorug' va qorong'i, oyna burchaklari, bo'shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _In this theme_ mavzuda nima borligini ko'rsatadi va nima yetishmasa, shuni qo'shadi, shuning uchun oddiy mavzu keyin o'sishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha o'zgartiring.
- **Aether yordamida.** Tarkibga kiruvchi Aether ilovasi ranglar bilan o'ynash va fonlarni qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` da ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarni mavzulashtiradi

Asosiy tahrirlaydigan faylingiz `colors.toml` dir. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova belgilari, kiritish usuli va ekranni ulashishni tanlagich
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejim mavzusini yaratayotgan bo'lsangiz, `colors.toml` faylingizning yuqori qismiga `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan bog'lanadi. (Mavzungizning ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran hamda tizimga kirish ekrani Omarchy logotipini mavzungizning `accent` rangida uning `background` ida chizadi, parol maydoni uning `foreground` ida va noto'g'ri parol uchun `red` bilan. Ular uchun qo'shimcha hech narsa jo'natish shart emas, lekin mavzu quyidagilarni qila oladi: `splash/unlock.png` logotip o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranining belgisini. 320 ga 200 pikselgacha bo'lgan kichik rasmlar piksel art sifatida ko'rib chiqiladi va butun qadamlarda kattalashtiriladi; kattaroq rasmlar to'liq aniqlikda silliq aks ettiriladi (qulfni ochish uchun 1920 ga 1200 gacha va o'chirish uchun 960 ga 540 gacha). Uni harakatlantirish uchun keyingi kadrlarini uning yoniga `unlock-2.png`, `unlock-3.png` va hokazo (yoki `shutdown-2.png`) sifatida qo'shing, bir xil o'lchamdagi 16 tagacha: disk qulfi ochilayotganda qulfni ochish rasmi o'ynaydi, mashina o'chgunicha esa o'chirish rasmi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlaydi.

### Ishga tushish tovushi

Mavzu tizimga kirganingizda sizni tovush bilan kutib olishi mumkin. Mavzungiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish tovushlari _Appearance > Sounds > Startup_ ostida yoqmaguningizcha o'chiq bo'ladi, u yerda joriy mavzuning tovushi ham yangraydi, shunda uni eshitishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Belgilar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqib, ularning har biridan o'zinikini olib kelishi mumkin. Ular mavzungiz yoqilgan paytda ko'rinadi, odamlar o'zlari tanlagan narsalar esa keyingisi bilan qaytib keladi:

- `icons/` ilova belgilarini saqlaydi, [belgilar to'plami](39-themes.md) kabi joylashtirilgan. Omarchy da allaqachon bor to'plamdan foydalanish uchun uning o'rniga `theme.toml` da nomini yozing: `[icons]` ostida `name = "Cutout"`.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` aylanadigan `screensaver.mp4` ni yoki grafik karta chizishi uchun `screensaver.frag` shaderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family`, shriftning nomi va `file`, uning papkadagi fayli bittasini tanlaydi: `colors.toml` ga ega mavzu uchun `shell.toml` dagi `[font]` ostida, yoki butun mavzuni saqlaydigan va `colors.toml` o'rnini oladigan `theme.toml` ga ega mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlaydi, `theme.toml` da `[terminal]` ostida `font` mavjud bo'lgan holat bundan mustasno.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni o'zingiz mavzulashtirishni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomi bilan atalgan va `.tpl` kengaytmasiga ega fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl shu mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. U siz ishlatishingiz mumkin bo'lgan har bir o'zgaruvchini, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini sanab o'tadi. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o'rnatilgan ilova qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Install_ yordamida o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida shunchaki `[themename]` sifatida to'g'ri ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki pastki chiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish paytida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning barchasi muammosiz o'rnatiladi.

Mavzungizni [qo'shimcha mavzular sahifasi](https://omarchy.org/themes/) ga qo'shishingiz mumkin, buning uchun [omarchy-site repozitoriyasi](https://github.com/omacom-io/omarchy-site) ga pull request yuboring.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz ko'rinishini o'zgartirishi kerak, u nima ishga tushirishini hech qachon emas. Shuning uchun Omarchy ikki xil mavzuga boshqacha munosabatda bo'ladi:

- `~/.config/omarchy/themes` da **o'zingiz yozgan mavzu** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy esa uning hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlaydi va mashinangizda kod ishga tushiradigan bir nechta faylni yo'qotadi.

O'rnatilgan mavzudan nima tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` si — tizimga kirganingizda kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Agar mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlaydi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar hamda har qanday belgilar, kursorlar, ekran saqlagichi va shriftlar saqlanib qoladi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun, agar mavzu tarqatayotgan bo'lsangiz, uni shu fayllar atrofida qurmang. Xuddi shu ko'rinishlarni uning o'rniga `theme.toml` ga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki turni mavzuning ichida o'zining git repozitoriyasi bor-yo'qligi bilan ajratadi, bu `omarchy theme install` klonlaganda ortda qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani saqlashi mumkin: ranglarni, terminallar qanchalik shaffofligini, oynalar joylashuvini, bo'shliqlarni, burchaklarni, soyalarni, animatsiyalarni, sarlavha panellarini va rasm ramkalarini, panelni, menyuni va panellarni, sichqoncha kursorlarini hamda About dagi logotipni. U panelni, dokni va ish stolidagi belgilarni ham tartibga solishi mumkin, siznikilar esa boshqa mavzuga o'tganingizda qaytadi. Shunda faqat rasmlar uning yonida o'tiradi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham saqlashi mumkin:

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

Ular o'rtasida `omarchy theme mode light` va `omarchy theme mode dark` bilan almashing. [Har bir sozlama shu yerda sanab o'tilgan](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
