# O'z mavzuingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar yozilgan bitta fayl, `colors.toml`, va Omarchy uni o'zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzuingiz shu papka ichida bo'lsa bas, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinishni, kayfiyatni yoki biror joyni tasvirlab bering. Theme Studio agentingiz u ustida ishlayotgan paytda mavzuni ish stoli sifatida chizib beradi. Menyular va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rangni yoki fon rasmini o'zingiz o'zgartiring va yoqqan paytda _Apply theme_ ni bosing. _A full theme_ ni belgilasangiz, mavzu ega bo'lishi mumkin bo'lgan hamma narsaga ega to'liq mavzuni olasiz: yorug' va qorong'u rejimlar, oyna burchaklari, bo'shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _In this theme_ mavzuda nimalar borligini ko'rsatadi va yetishmayotganlarini qo'shadi, shuning uchun oddiy mavzu keyin o'sishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (ularni `/usr/share/omarchy/themes` ichidan qarang), keyin dilingizga yoqqancha o'zgartiring.
- **Aether bilan.** Tarkibga kiruvchi Aether ilovasi ranglar bilan o'ynab va fon rasmlarini qidirib, yoqimli GUI orqali yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` bilan ilovalar panjarasidan ishga tushiring.

### `colors.toml` nimalarni mavzulashtiradi

O'zgartirishingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va bloklash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova ikonkalar, kiritish usuli va ekranni ulashish tanlagichi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning tepasiga `mode = "light"` ni qo'ying. Shunda u barcha ilovalar uchun yorug' rejim bilan avtomatik juftlanadi. (Mavzuingiz ildiziga `light.mode` nomli bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzuingizning `background` fonida uning `accent` rangida chizadi, parol maydoni esa uning `foreground` rangida, noto'g'ri parol uchun `red` ishlatiladi. Ular uchun qo'shimcha hech narsa jo'natish shart emas, lekin mavzu jo'natishi mumkin: `splash/unlock.png` logotip o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranining ikonkasi o'rnini oladi. Ularni 320 ga 200 pikselgacha va 16 ta ranggacha bo'lgan piksel-art qilib chizing. Kattaroqlari shu o'lchamgacha kichraytiriladi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish ovozi

Mavzu tizimga kirganingizda ovoz bilan sizni kutib olishi mumkin. Mavzuingiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish ovozlari _Appearance > Sounds > Startup_ ostida ularni yoqmaguningizcha o'chiq bo'ladi, u yerda joriy mavzuning ovozi ham ijro etiladi, shunda uni eshitib ko'rishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Ikonkalar, kursorlar, ekran saqlovchisi va shriftlar

Mavzu ranglardan tashqariga chiqishi va o'zining har biridan keltirishi mumkin. Ular mavzuingiz yoqilgan paytda ko'rinadi, odamlar o'zlari tanlagan narsalar esa keyingi mavzu bilan qaytib keladi:

- `icons/` ilova ikonkalarini saqlaydi, [ikonkalar to'plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` takrorlanib turadigan `screensaver.mp4` ni yoki grafik karta chizishi uchun `screensaver.frag` shaderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family`, shrift nomi va `file`, uning papkadagi fayli bittasini tanlaydi: `colors.toml` li mavzu uchun `shell.toml` ichidagi `[font]` ostida, yoki butun mavzuni o'zida saqlaydigan va `colors.toml` o'rnini oladigan `theme.toml` li mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi, agar `theme.toml` da `[terminal]` ostida `font` bo'lmasa.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni mavzulashtirishni o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasini qo'shib nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o'sha mavzu ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. U foydalanishingiz mumkin bo'lgan har bir o'zgaruvchini, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlarini sanab o'tadi. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o'rnatilgan ilova qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Appearance > Theme > Install_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri, faqat `[themename]` sifatida ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki pastki chiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Katta harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish paytida rad etiladi.

Shunday qilib `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

Mavzuingiz [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shilishini ta'minlashingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, hech qachon u nimani ishga tushirishini emas. Shuning uchun Omarchy ikki xil mavzuga boshqacha munosabatda bo'ladi:

- `~/.config/omarchy/themes` ichida **o'zingiz yozgan mavzu** dilingizdagini o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy uning hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` si — kirish paytida kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Agar mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fon rasmlari, oldindan ko'rishlar va har qanday ikonkalar, kursorlar, ekran saqlovchisi va shriftlarning hammasi saqlanib qoladi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. Xuddi o'sha ko'rinishlarni buning o'rniga `theme.toml` ichiga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki xilni mavzu ichida o'zining git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu `omarchy theme install` klonlaganda ortda qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hammasini o'zida saqlashi mumkin: ranglarni, terminallar qanchalik shaffofligini, oynalar joylashuvini, bo'shliqlarni, burchaklarni, soyalarni, animatsiyalarni, sarlavha panellarini va rasm ramkalarini, panelni, menyuni va panellarni, sichqoncha kursorlarini va About dagi logotipni. U panelni, dokni va ish stolidagi ikonkalarni ham tartibga solishi mumkin, boshqa mavzuga o'tganingizda siznikilar qaytib keladi. Shunda uning yonida faqat rasmlar turadi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'u versiyasini ham o'zida saqlashi mumkin:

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
