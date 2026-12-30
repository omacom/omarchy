# O‘z mavzuingizni yaratish

Mavzu — `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar joylashgan bitta fayl, `colors.toml`, Omarchy uni o‘zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzuingiz shu papka ichida ekan, u mavzu tanlash menyusiga kiradi.

Uni yaratishning uchta yo‘li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko‘rinishni, kayfiyatni yoki joyni tasvirlab bering. Agentingiz u ustida ishlayotgan paytda Theme Studio mavzuni ish stoli sifatida chizib beradi. Menyuni va panellarni ko‘rish uchun ish stolini bosing, faqat fon rasmini ko‘rish uchun yana bosing, istalgan rangni yoki fon rasmini o‘zingiz o‘zgartiring va yoqqan paytda _Apply theme_ ni bosing. Mavzu sig‘dira oladigan hamma narsaga ega mavzu olish uchun _A full theme_ ni belgilang: yorug‘ va qorong‘i, oyna burchaklari, bo‘shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _In this theme_ mavzuda nimalar borligini ko‘rsatadi va yetishmayotganlarini qo‘shadi, shuning uchun oddiy mavzu keyinroq o‘sishi mumkin.
- **Qo‘lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko‘nglingiz tusaguncha sozlang.
- **Aether bilan.** Kiritilgan Aether ilovasi ranglar bilan o‘ynash va fonlarni qidirish uchun ajoyib GUI yordamida yangi mavzu yaratishingizga imkon beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimani mavzulashtiradi

Sozlashingiz kerak bo‘lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to‘plamini belgilaydi:

- Butun Omarchy qobig‘i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashish tanlagichi
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug‘ rejim

Agar yorug‘ rejimli mavzu yaratayotgan bo‘lsangiz, `colors.toml` faylingizning tepasiga `mode = "light"` ni qo‘ying. Shunda u barcha ilovalar uchun avtomatik ravishda yorug‘ rejim bilan juftlanadi. (Mavzuingiz ildiziga `light.mode` nomli bo‘sh fayl tashlash ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanish paytida disk parolini so‘raydigan ekran va kirish ekrani Omarchy logotipini mavzuingizning `background` fonida uning `accent` rangida chizadi, parol maydoni uning `foreground` rangida va noto‘g‘ri parol uchun `red` ishlatiladi. Ular uchun qo‘shimcha hech narsa jo‘natish shart emas, lekin mavzu jo‘nata oladi: `splash/unlock.png` logotip o‘rnini oladi, `splash/shutdown.png` esa o‘chirish ekranining piktogrammasi o‘rnini oladi. 320 ga 200 pikselgacha bo‘lgan kichik rasmlar piksel-art sifatida qaraladi va butun qadamlar bilan kattalashtiriladi; kattaroq rasmlar to‘liq aniqlikda silliq render qilinadi (qulfni ochish uchun 1920 ga 1200 gacha va o‘chirish uchun 960 ga 540 gacha). Uni harakatlantirish uchun keyingi kadrlarini yoniga `unlock-2.png`, `unlock-3.png` va hokazo (yoki `shutdown-2.png`) sifatida qo‘shing, bir xil o‘lchamdagi 16 tagacha: disk qulfi ochilayotgan paytda qulfni ochish rasmi o‘ynaydi, o‘chirish rasmi esa mashina o‘chgunga qadar o‘ynaydi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzu qanday bo‘lishidan qat’i nazar Omarchy ning standart ko‘rinishini saqlaydi.

### Ishga tushish ovozi

Mavzu kirganingizda sizni ovoz bilan kutib olishi mumkin. Mavzuingiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo‘shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish ovozlari _Appearance > Sounds > Startup_ ostida yoqmaguningizcha o‘chiq bo‘ladi, u yerda joriy mavzuning ovozi ham ijro etiladi, shunda uni eshitib ko‘rishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Piktogrammalar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqishi va ularning har biridan o‘zinikini olib kelishi mumkin. Ular mavzuingiz yoqiq paytda ko‘rinadi, odamlar o‘zlari tanlagan narsalar esa keyingi mavzu bilan qaytadi:

- `icons/` da ilova piktogrammalari saqlanadi, [piktogrammalar to‘plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` da sichqoncha kursorlari saqlanadi, kursorlar to‘plami kabi joylashtirilgan.
- `screensaver/` da takrorlanadigan `screensaver.mp4` yoki grafik karta chizishi uchun `screensaver.frag` sheyderi saqlanadi.
- `fonts/` da panel, menyular va bildirishnomalar uchun shriftlar saqlanadi. `family`, shriftning nomi, va `file`, uning papkadagi fayli, bittasini tanlaydi: `colors.toml` li mavzu uchun `shell.toml` dagi `[font]` ostida, yoki butun mavzuni saqlaydigan va `colors.toml` o‘rnini oladigan `theme.toml` li mavzu uchun `[shell.font]` ostida. Agar `theme.toml` da `[terminal]` ostida `font` bo‘lmasa, terminal odamlar tanlagan shriftni saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro‘yxatda yo‘q ilovadan foydalansangiz, shablon yordamida Omarchy ga uni mavzulashtirishni o‘zingiz o‘rgatishingiz mumkin. `~/.config/omarchy/themed/` ga u yaratadigan konfiguratsiya nomiga `.tpl` kengaytmasini qo‘shib nomlangan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o‘rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda fayl o‘sha mavzu ranglari bilan qayta yaratiladi.

O‘sha papkada nusxa olish uchun to‘liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo‘lgan har bir o‘zgaruvchi, shuningdek ranglarini `#` siz yoki o‘nlik RGB sifatida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari sanab o‘tilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o‘rnatilgan ilovaning qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Keyin odamlar uni Omarchy menyusida (`Super + Space`) _Appearance > Theme > Install_ orqali o‘sha URL bilan o‘rnatishlari mumkin.

Repozitoriyni `omarchy-[themename]-theme` deb nomlang, shunda mavzu o‘rnatilgandan keyin mavzu tanlash menyusida to‘g‘ri, shunchaki `[themename]` sifatida ko‘rinadi. O‘sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo‘lishi mumkin.
- Katta harflar siz uchun kichik harflarga aylantiriladi.
- Boshqa har qanday narsa, masalan bo‘sh joy, qo‘shtirnoq yoki inglizcha bo‘lmagan belgi, o‘rnatish paytida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` ning barchasi muammosiz o‘rnatiladi.

Mavzuingizni [qo‘shimcha mavzular sahifasi](https://omarchy.org/themes/) ga [omarchy-site repozitoriysi](https://github.com/omacom-io/omarchy-site) ga pull request yuborish orqali qo‘shdirishingiz mumkin.

### O‘rnatilgan mavzu nimalarni o‘z ichiga olishi mumkin

Birovning mavzusini o‘rnatish ish stolingiz qanday ko‘rinishini o‘zgartirishi kerak, hech qachon nimani ishga tushirishini emas. Shuning uchun Omarchy ikki xil mavzuga boshqacha munosabatda bo‘ladi:

- `~/.config/omarchy/themes` da **o‘zingiz yozgan mavzu** xohlagan narsangizni o‘z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy esa hammasini qo‘llaydi.
- `omarchy theme install` bilan **birovning repozitoriysidan o‘rnatilgan mavzu** rang bo‘lgan hamma narsani saqlaydi va mashinangizda kod ishga tushiradigan bir nechta faylni yo‘qotadi.

O‘rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` fayli — kompozitoringiz kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o‘rnatiladigan VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo‘lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko‘rishlar va har qanday piktogrammalar, kursorlar, ekran saqlagichi va shriftlar — barchasi saqlanadi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun mavzu tarqatayotgan bo‘lsangiz, uni o‘sha fayllar atrofida qurmang. O‘rniga o‘sha ko‘rinishlarni `theme.toml` ga joylang, shunda ular uni o‘rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki xilni mavzuning ichida o‘z git repozitoriysi bor-yo‘qligiga qarab ajratadi, bu — `omarchy theme install` klonlaganda orqada qoldiradigan narsa.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani saqlay oladi: ranglarni, terminallar qanchalik shaffofligini, oynalar joylashuvini, bo‘shliqlar, burchaklar, soyalar, animatsiyalar, sarlavha panellari va rasm ramkalarini, panel, menyu va panellarni, sichqoncha kursorlarini va About dagi logotipni. U yana panelni, dokni va ish stolidagi piktogrammalarni tartibga sola oladi, boshqa mavzuga o‘tganingizda siznikilar qaytadi. Keyin uning yonida faqat rasmlar o‘tiradi, eski fayllar esa e’tiborga olinmaydi. U mavzuning yorug‘ va qorong‘i versiyasini ham saqlay oladi:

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
