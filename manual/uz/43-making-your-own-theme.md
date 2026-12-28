# O'zingizning mavzungizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi ranglardan iborat bitta fayl, `colors.toml` bo'lib, Omarchy uni mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzungiz shu papka ichida bo'lsa, u mavzu tanlash menyusiga kiritiladi.

Uni yaratishning uchta usuli bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli ko'rinishida chizadi. Menyuni va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rangni yoki fon rasmini o'zingiz o'zgartiring va sizga yoqqach _Apply theme_ ni bosing. Mavzu ega bo'lishi mumkin bo'lgan hamma narsaga: yorug' va qorong'i rejimlarga, oyna burchaklariga, oraliqlar va chegaralarga, animatsiyalarga, shaffof terminallarga, menyularga, kursorlarga va logotiplarga ega bo'lish uchun _A full theme_ ni belgilang. _In this theme_ mavzuda nima borligini ko'rsatadi va yetishmayotganini qo'shadi, shu sababli oddiy mavzu keyinroq o'sishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (ularni `/usr/share/omarchy/themes` da ko'ring), keyin ko'nglingiz tusagunicha o'zgartiring.
- **Aether bilan.** Tarkibdagi Aether ilovasi ranglar bilan o'ynash va fonlarni qidirish uchun yoqimli GUI yordamida yangi mavzu yaratishingizga imkon beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimani mavzulashtiradi

O'zgartirishingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova belgilari, kiritish usuli va ekranni ulashishni tanlagich
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning yuqori qismiga `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan bog'lanadi. (Mavzungizning ildiziga `light.mode` deb nomlangan bo'sh faylni tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzungizning `background` ida uning `accent` rangida chizadi, parol maydoni uning `foreground` ida va noto'g'ri parol uchun `red` bilan. Ular uchun jo'natadigan qo'shimcha narsa yo'q, lekin mavzu quyidagilarni qila oladi: `splash/unlock.png` logotipning o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranining belgisining o'rnini oladi. Ularni 320 ga 200 pikselgacha va 16 rangli piksel-art ko'rinishida chizing. Kattaroqlari shu o'lchamga kichraytiriladi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish tovushi

Mavzu sizni tizimga kirganingizda tovush bilan qarshi olishi mumkin. Mavzungizning ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` ni qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish tovushlari _Appearance > Sounds > Startup_ ostida ularni yoqmaguningizcha o'chirilgan bo'ladi, u shuningdek joriy mavzuning tovushini eshitishingiz uchun uni ijro etadi. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Belgilar, kursorlar, ekran saqlagich va shriftlar

Mavzu ranglardan tashqariga chiqishi va ularning har biridan o'zinikini olib kelishi mumkin. Ular mavzungiz yoqilgan paytda ko'rinadi, odamlarning o'zlari tanlagan narsalari esa keyingisi bilan qaytib keladi:

- `icons/` ilova belgilarini saqlaydi, [belgilar to'plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` takrorlanadigan `screensaver.mp4` ni yoki grafik karta chizishi uchun `screensaver.frag` sheyderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family`, shriftning nomi va `file`, uning papkadagi fayli bittasini tanlaydi: `colors.toml` ga ega mavzu uchun `shell.toml` dagi `[font]` ostida, yoki butun mavzuni saqlaydigan va `colors.toml` ning o'rnini oladigan `theme.toml` ga ega mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon bilan Omarchy ga uni mavzulashtirishni o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomi bilan atalgan va unga `.tpl` kengaytmasi qo'shilgan faylni tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini to'ldiruvchilar sifatida yozing. Har safar mavzularni almashtirganingizda fayl o'sha mavzuning ranglari bilan qayta yaratiladi.

Nusxa olish uchun o'sha papkada to'liq izohlangan `alacritty.toml.tpl.sample` bor. U foydalanishingiz mumkin bo'lgan har bir o'zgaruvchini, shuningdek ranglarini `#` siz yoki o'nlik RGB ko'rinishida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini sanab o'tadi. Shablonlaringiz Omarchy nikidan ustun turadi, shu sababli bundan o'rnatilgan ilovaning qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni ulashish uchun uni GitHub kabi ommaviy git serveriga joylashtiring. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Install_ yordamida o'sha URL bilan o'rnatishlari mumkin.

Reponi `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri tarzda shunchaki `[themename]` ko'rinishida namoyon bo'ladi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shu sababli uning uchun qoidalar bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Boshqa har qanday narsa, masalan bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi o'rnatish paytida rad etiladi.

Shu sababli `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` ning hammasi muammosiz o'rnatiladi.

[omarchy-site repo](https://github.com/omacom-io/omarchy-site) ga pull request yuborish orqali mavzungizni [qo'shimcha mavzular sahifasi](https://omarchy.org/themes/) ga qo'shtirishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, u nimani ishga tushirishini hech qachon o'zgartirmasligi kerak. Shu sababli Omarchy ikki turdagi mavzuga boshqacha munosabatda bo'ladi:

- `~/.config/omarchy/themes` da **o'zingiz yozadigan mavzu** siz istagan narsani o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy esa uning hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning reposidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir nechta faylni yo'qotadi.

O'rnatilgan mavzudan nima olib tashlanadi va nega:

| Fayl | Nega olib tashlanadi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` fayli — bu kompozitoringiz kirish paytida ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Agar mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar hamda har qanday belgilar, kursorlar, ekran saqlagich va shriftlarning hammasi saqlanib qoladi. Faqat olib tashlangan narsagina mashinangizda `colors.toml` dan qayta yaratiladi. Shu sababli, agar mavzuni tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. Xuddi o'sha ko'rinishlarni buning o'rniga `theme.toml` ga joylashtiring, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki turni mavzuning ichida o'zining git reposi bor-yo'qligiga qarab ajratadi, bu `omarchy theme install` klonlaganida ortda qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani saqlashi mumkin: ranglarni, terminallar qanchalik shaffofligini, oynalarning joylashuvini, oraliqlarni, burchaklarni, soyalarni, animatsiyalarni, sarlavha panellarini va rasm ramkalarini, panelni, menyuni va panellarni, sichqoncha kursorlarini va About dagi logotipni. Shunda uning yonida faqat rasmlar o'tiradi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham saqlashi mumkin:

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
