# O'zingizning mavzuingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — bitta ranglar fayli, `colors.toml`, bo'lib, Omarchy uni mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzuingiz shu papka ichida bo'lsa, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent yordamida.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilova ishga tushirgichidan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz ustida ishlayotgan paytda Theme Studio mavzuni ish stoli sifatida chizadi. Menyuli va panelli ko'rinishni ko'rish uchun ish stolini bosing, faqat devor qog'ozini ko'rish uchun yana bosing, istalgan rang yoki devor qog'ozini o'zingiz o'zgartiring va yoqqan paytda _Apply theme_ ni bosing. Mavzu ega bo'lishi mumkin bo'lgan hamma narsaga ega mavzu olish uchun _A full theme_ ni belgilang: yorug' va qorong'i, deraza burchaklari, bo'shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _In this theme_ mavzuda nimalar borligini ko'rsatadi va yetishmayotganlarini qo'shadi, shu sababli oddiy mavzu keyinchalik o'sishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (ularni `/usr/share/omarchy/themes` dan qarang), keyin dilingizga yoqquncha moslashtiring.
- **Aether yordamida.** Tarkibdagi Aether ilovasi ranglar bilan o'ynash va fonlarni qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarni mavzulashtiradi

Moslashtirishingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulf ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekran ulashishni tanlash vositasi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning yuqori qismiga `mode = "light"` ni qo'ying. Keyin u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuingizning ildiziga `light.mode` degan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini mavzuingizning `background` ustida uning `accent` rangida chizadi, parol maydoni uning `foreground` rangida va noto'g'ri parol uchun `red` rangida bo'ladi. Ular uchun qo'shimcha hech narsa jo'natish shart emas, lekin mavzu jo'natishi mumkin: `splash/unlock.png` logotip o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranining piktogrammasi o'rnini oladi. Ularni 320 ga 200 pikselgacha va 16 ta rangdagi piksel-art sifatida chizing. Kattaroqlari shu o'lchamga kichraytiriladi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushirish ovozi

Mavzu tizimga kirganingizda sizni ovoz bilan kutib olishi mumkin. Mavzuingizning ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushirish ovozlari ularni _Appearance > Sounds > Startup_ ostida yoqmaguningizcha o'chirilgan bo'ladi, u yerda joriy mavzuning ovozi ham yangraydi, shu sababli uni eshitishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Piktogrammalar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqib, ularning har biridan o'zinikini olib kelishi mumkin. Ular mavzuingiz yoqilgan paytda ko'rinadi va odamlar o'zlari tanlagan narsalar keyingi mavzu bilan qaytib keladi:

- `icons/` ilova piktogrammalarini saqlaydi, [piktogrammalar to'plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` aylana bo'lib takrorlanadigan `screensaver.mp4` ni yoki grafik karta chizishi uchun `screensaver.frag` shayderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family`, shriftning nomi, va `file`, uning papkadagi fayli, bittasini tanlaydi: `colors.toml` ga ega mavzu uchun `shell.toml` dagi `[font]` ostida yoki butun mavzuni o'z ichiga oladigan va `colors.toml` o'rnini bosadigan `theme.toml` ga ega mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni o'zingiz mavzulashtirishni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasi qo'shilgan nom bilan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. U foydalanishingiz mumkin bo'lgan har bir o'zgaruvchini, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini sanab beradi. Shablonlaringiz Omarchy nikidan ustun turadi, shu sababli bundan o'rnatilgan ilovaning mavzulashtirilish usulini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Keyin odamlar uni Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Install_ yordamida o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri ravishda shunchaki `[themename]` sifatida ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shu sababli uning uchun qoidalar bor:

- U harf, raqam yoki pastki chiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Katta harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish vaqtida rad etiladi.

Shu sababli `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

Mavzuingizni [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz ko'rinishini o'zgartirishi kerak, u ishga tushiradigan narsalarni hech qachon emas. Shu sababli Omarchy ikki xil mavzuga boshqacha munosabatda bo'ladi:

- **`~/.config/omarchy/themes` da o'zingiz yozgan mavzu** dilingizdagini o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy uning hammasini qo'llaydi.
- **`omarchy theme install` bilan birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` fayli — tizimga kirganingizda kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlaydi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar va har qanday piktogrammalar, kursorlar, ekran saqlagichi va shriftlar — hammasi saqlanadi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shu sababli agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. O'sha ko'rinishlarni o'rniga `theme.toml` ga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki xilni mavzu ichida o'zining git repozitoriyasi bor-yo'qligi bilan ajratadi, bu `omarchy theme install` klonlaganda ortda qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani o'z ichiga olishi mumkin: ranglar, terminallar qanchalik shaffofligi, derazalar joylashuvi, bo'shliqlar, burchaklar, soyalar va animatsiyalar, panel, menyu va panellar, sichqoncha kursorlari va About dagi logotip. Keyin faqat rasmlar uning yonida turadi va eski fayllar e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham o'z ichiga olishi mumkin:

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
