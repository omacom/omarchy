# O‘z mavzuingizni yarating

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar yozilgan bitta fayl, `colors.toml` bo‘lib, Omarchy uni o‘zi mavzu beradigan har bir ilovaga mos konfiguratsiyalarga aylantiradi. Mavzuingiz shu papka ichida bo‘lsa, u mavzu tanlash menyusiga qo‘shiladi.

Uni yaratishning uchta yo‘li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` buyrug‘ini ishga tushiring va ko‘rinishni, kayfiyatni yoki biror joyni tasvirlab bering. Agentingiz mavzu ustida ishlayotganida Theme Studio uni ish stoli sifatida chizib beradi. Uni oynalar, menyu va panellar hamda faqat fon rasmi o‘rtasida almashtiring, istalgan rang yoki fon rasmini o‘zingiz o‘zgartiring va sizga yoqqanida _Apply theme_ ni bosing. Mavzu sig‘dira oladigan hamma narsaga ega mavzu olish uchun _Full theme_ ni tanlang: och va to‘q rejimlar, oyna burchaklari, bo‘shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _Add to this theme_ mavzuda yetishmayotgan narsalarni qo‘shadi, shuning uchun oddiy mavzu keyinroq o‘sib borishi mumkin.
- **Qo‘lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko‘nglingiz tusaguncha sozlang.
- **Aether bilan.** Tarkibga kiritilgan Aether ilovasi ranglar bilan o‘ynash va fonlarni qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` bilan ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarga mavzu beradi

Sozlashingiz kerak bo‘lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to‘plamini belgilaydi:

- Butun Omarchy qobig‘i (yuqori panel, menyu, bildirishnomalar, OSD va qulf ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashish tanlovchisi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Och rejim

Agar och rejimli mavzu yaratayotgan bo‘lsangiz, `colors.toml` faylingizning yuqori qismiga `mode = "light"` ni o‘rnating. Shunda u barcha ilovalar uchun avtomatik ravishda och rejim bilan juftlanadi. (Mavzuingiz ildiziga `light.mode` deb nomlangan bo‘sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanish paytida disk parolini so‘raydigan ekran va kirish ekrani Omarchy logotipini mavzuingizning `accent` rangida uning `background` fonida chizadi, parol maydoni esa uning `foreground` rangida, noto‘g‘ri parol uchun `red` rangida bo‘ladi. Ular uchun qo‘shimcha hech narsa jo‘natish shart emas, lekin mavzu quyidagilarni qila oladi: `splash/unlock.png` logotip o‘rnini egallaydi, `splash/shutdown.png` esa o‘chirish ekranining piktogrammasi o‘rnini egallaydi. 320 ga 200 pikselgacha bo‘lgan kichik tasvirlar piksel san’ati sifatida qaraladi va butun qadamlar bilan kattalashtiriladi; kattaroq tasvirlar to‘liq o‘lchamda silliq aks ettiriladi (unlock uchun 1920 ga 1200 gacha va shutdown uchun 960 ga 540 gacha). Uni harakatlantirish uchun yoniga keyingi kadrlarini `unlock-2.png`, `unlock-3.png` va hokazo (yoki `shutdown-2.png`) sifatida qo‘shing, bir xil o‘lchamdagi 16 tagacha: unlock tasviri disk qulfdan ochilayotganda o‘ynaydi, shutdown tasviri esa mashina o‘chguncha o‘ynaydi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat’i nazar Omarchy ning standart ko‘rinishini saqlab qoladi.

### Ishga tushish tovushi

Mavzu sizni tizimga kirganingizda tovush bilan qarshi olishi mumkin. Mavzuingiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo‘shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish tovushlari ularni _Appearance > Sounds > Startup_ ostida yoqmaguningizcha o‘chiq bo‘ladi, shu yerda joriy mavzuning tovushi ham yangraydi, shunda uni eshitib ko‘rishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` buyrug‘ini ishga tushiring.

### Piktogrammalar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqib, ularning har biridan o‘zinikini olib kelishi mumkin. Ular mavzuingiz yoqilgan vaqtda ko‘rinadi, odamlar o‘zlari tanlagan narsalar esa keyingi mavzu bilan qaytib keladi:

- `icons/` ilova piktogrammalarini saqlaydi, [piktogrammalar to‘plami](39-themes.md) kabi joylashtirilgan. Omarchy da allaqachon bor to‘plamdan foydalanish uchun uning o‘rniga `theme.toml` da nomini yozing: `[icons]` ostida `name = "Cutout"`. Ikkalasi ham bo‘lsa, sizning piktogrammalaringiz o‘sha to‘plam ustidan qo‘yiladi.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to‘plami kabi joylashtirilgan.
- `screensaver/` takrorlanib turadigan `screensaver.mp4` ni yoki grafik karta chizishi uchun `screensaver.frag` shaderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family`, shrift nomi va `file`, uning papkadagi fayli bittasini tanlaydi: `colors.toml` ga ega mavzu uchun `shell.toml` da `[font]` ostida, yoki butun mavzuni o‘zida saqlaydigan va `colors.toml` o‘rnini egallaydigan `theme.toml` ga ega mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi, `theme.toml` da `[terminal]` ostida `font` bo‘lgan hollar bundan mustasno.

### Omarchy qamrab olmaydigan ilovalarga mavzu berish

Agar yuqoridagi ro‘yxatda bo‘lmagan ilovadan foydalansangiz, Omarchy ga unga o‘zingiz mavzu berishni shablon bilan o‘rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomi va `.tpl` kengaytmasi bilan nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o‘rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o‘sha mavzu ranglari bilan qayta yaratiladi.

O‘sha papkada nusxa olish uchun to‘liq izohlangan `alacritty.toml.tpl.sample` bor. U foydalanishingiz mumkin bo‘lgan har bir o‘zgaruvchini, shuningdek ranglarini `#` siz yoki o‘nlik RGB sifatida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini sanab o‘tadi. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o‘rnatilgan ilovaga qanday mavzu berilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga qo‘ying. Shunda odamlar uni Omarchy menyusida (`Super + Space`) _Appearance > Theme > Install_ yordamida o‘sha URL bilan o‘rnatishi mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o‘rnatilgandan keyin mavzu tanlash menyusida to‘g‘ri, shunchaki `[themename]` sifatida ko‘rinadi. O‘sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo‘lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo‘sh joy, qo‘shtirnoq yoki inglizcha bo‘lmagan belgi kabi boshqa har qanday narsa o‘rnatish vaqtida rad etiladi.

Shuning uchun `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi yaxshi o‘rnatiladi.

Mavzuingizni [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali [qo‘shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo‘shdirishingiz mumkin.

### O‘rnatilgan mavzu nimalarni o‘z ichiga olishi mumkin

Birovning mavzusini o‘rnatish ish stolingiz qanday ko‘rinishini o‘zgartirishi kerak, u nima ishga tushirishini hech qachon emas. Shuning uchun Omarchy ikki xil mavzuga boshqacha munosabatda bo‘ladi:

- `~/.config/omarchy/themes` da **o‘zingiz yozgan mavzu** xohlagan narsangizni o‘z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy uning hammasini qo‘llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o‘rnatilgan mavzu** rang bo‘lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir nechta faylni yo‘qotadi.

O‘rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` fayli — kirganingizda kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o‘rnatish uchun VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo‘lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko‘rishlar va har qanday piktogrammalar, kursorlar, ekran saqlagichi va shriftlar saqlanib qoladi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun, agar mavzu tarqatayotgan bo‘lsangiz, uni o‘sha fayllar atrofida qurmang. Xuddi shu ko‘rinishlarni buning o‘rniga `theme.toml` ga qo‘ying, shunda ular uni o‘rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki xil mavzuni mavzuning ichida o‘zining git repozitoriyasi bor-yo‘qligiga qarab ajratadi, bu `omarchy theme install` klonlaganida ortda qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hammasini o‘zida saqlashi mumkin: ranglarni, terminallar qanchalik shaffofligini, oynalar joylashuvini, bo‘shliqlarni, burchaklarni, soyalarni, animatsiyalarni, sarlavha panellari va rasm ramkalarini, panel, menyu va panellarni, sichqoncha kursorlarini va About dagi logotipni. U panelni, dock ni va ish stolidagi piktogrammalarni ham tartibga solishi mumkin, boshqa mavzuga o‘tganingizda siznikilar qaytib keladi. Shunda uning yonida faqat rasmlar o‘tiradi, eski fayllar esa e’tiborga olinmaydi. U mavzuning och va to‘q versiyasini ham o‘zida saqlashi mumkin:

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

Ular o‘rtasida `omarchy theme mode light` va `omarchy theme mode dark` bilan almashing. [Har bir sozlama shu yerda sanab o‘tilgan](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
