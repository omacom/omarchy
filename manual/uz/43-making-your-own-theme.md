# O'z mavzuingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi bitta ranglar fayli, `colors.toml` bo'lib, Omarchy undan o'zi mavzulaydigan har bir ilova uchun mos konfiguratsiyalar yaratadi. Mavzuingiz shu papka ichida bo'lsa bas, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Mavzu_ ni tanlang, ilovalar ishga tushirgichidan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring hamda ko'rinish, kayfiyat yoki joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli sifatida chizib beradi. Menyuni va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rangni yoki fon rasmini o'zingiz o'zgartiring va yoqqan paytda _Mavzuni qo'llash_ ni bosing. Mavzu ega bo'lishi mumkin bo'lgan hamma narsaga ega mavzu olish uchun _To'liq mavzu_ ni belgilang: yorug' va qorong'u rejim, oyna burchaklari, bo'shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _Ushbu mavzuda_ mavzuda nima borligini ko'rsatadi va yetishmaganini qo'shadi, shu sababli oddiy mavzu keyinchalik kengayishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha sozlang.
- **Aether bilan.** Kiritilgan Aether ilovasi ranglar bilan o'ynash va fonlar qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` bilan ilovalar panjarasidan ishga tushiring.

### `colors.toml` nimani mavzulaydi

Sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova belgilari, kiritish usuli va ekranni ulashishni tanlash vositasi
- Klaviatura orqa yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejim mavzusini yaratayotgan bo'lsangiz, `colors.toml` faylingizning yuqori qismiga `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuingiz ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini mavzuingizning `background` fonida uning `accent` rangida chizadi, parol maydoni uning `foreground` rangida bo'ladi va noto'g'ri parol uchun `red` ishlatiladi. Ular uchun qo'shimcha hech narsa jo'natish kerak emas, lekin mavzu quyidagilarni qila oladi: `splash/unlock.png` logotip o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranidagi belgi o'rnini oladi. 320 ga 200 pikselgacha bo'lgan kichik rasmlar piksel-art sifatida qaraladi va butun sonli qadamlar bilan kattalashtiriladi; kattaroq rasmlar to'liq o'lchamda silliq chiziladi (qulfni ochish uchun 1920 ga 1200 gacha va o'chirish uchun 960 ga 540 gacha). `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish ovozi

Mavzu tizimga kirganingizda ovoz bilan sizni kutib olishi mumkin. Mavzuingiz ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan har qanday qismi kesib tashlanadi. Ishga tushish ovozlari _Tashqi ko'rinish > Ovozlar > Ishga tushish_ ostida yoqmaguningizcha o'chirilgan bo'ladi, o'sha bo'lim joriy mavzuning ovozini ham chaladi, shunda uni eshitishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Belgilar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqib, ularning har biridan o'zinikini olib kelishi mumkin. Ular mavzuingiz faol bo'lganida ko'rinadi, odamlar o'zlari tanlaganlari esa keyingi mavzu bilan qaytadi:

- `icons/` ilova belgilarini saqlaydi, [belgilar to'plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` aylanib turadigan `screensaver.mp4` ni yoki grafik karta chizishi uchun `screensaver.frag` shaderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family`, shrift nomi va `file`, uning papkadagi fayli bittasini tanlaydi: `colors.toml` ga ega mavzu uchun `shell.toml` dagi `[font]` ostida yoki butun mavzuni o'z ichiga oladigan va `colors.toml` o'rnini bosadigan `theme.toml` ga ega mavzu uchun `[shell.font]` ostida. Agar `theme.toml` da `[terminal]` ostida `font` bo'lmasa, terminal odamlar tanlagan shriftni saqlab qoladi.

### Omarchy qamrab olmaydigan ilovalarni mavzulash

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni o'zingiz mavzulashni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomi bilan atalgan va `.tpl` kengaytmasiga ega fayl tashlang hamda konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda, fayl o'sha mavzu ranglari bilan qayta yaratiladi.

Nusxa olish uchun o'sha papkada to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` belgisisiz yoki o'nlik RGB sifatida istaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari keltirilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shu sababli bundan ichki ilovaning qanday mavzulanishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Keyin odamlar uni Omarchy menyusidagi (`Super + Space`) _Tashqi ko'rinish > Mavzu > O'rnatish_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida shunchaki `[themename]` sifatida to'g'ri ko'rinadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shu sababli uning qoidalari bor:

- U harf, raqam yoki pastki chiziq bilan boshlanishi kerak.
- Qolgan qismi harflar, raqamlar, `.`, `_`, `+` va `-` ni o'z ichiga olishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish vaqtida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` barchasi muammosiz o'rnatiladi.

Mavzuingizni [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shtirish uchun [omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborishingiz mumkin.

### O'rnatilgan mavzu nimalarni o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, hech qachon nimani ishga tushirishini emas. Shu sababli Omarchy mavzuning ikki turiga boshqacha munosabatda bo'ladi:

- **`~/.config/omarchy/themes` da o'zingiz yozgan mavzu** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy hammasini qo'llaydi.
- **`omarchy theme install` bilan birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir nechta faylni yo'qotadi.

O'rnatilgan mavzudan nima tashlab yuboriladi va nima uchun:

| Fayl | Nima uchun tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` fayli — tizimga kirganingizda kompozitoringiz ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Agar mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar hamda har qanday belgilar, kursorlar, ekran saqlagichi va shriftlar saqlanadi. Faqat tashlab yuborilganlari mashinangizda `colors.toml` dan qayta yaratiladi. Shunday ekan, mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. Buning o'rniga xuddi shu ko'rinishlarni `theme.toml` ga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki turni mavzuning ichida o'z git repozitoriyasi bor-yo'qligiga qarab ajratadi, bu `omarchy theme install` klonlaganda orqada qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani o'z ichiga olishi mumkin: ranglar, terminallarning qanchalik shaffofligi, oynalarning joylashuvi, bo'shliqlar, burchaklar, soyalar, animatsiyalar, sarlavha panellari va rasm ramkalari, panel, menyu va panellar, sichqoncha kursorlari hamda About dagi logotip. U panelni, dokni va ish stolidagi belgilarni ham tartibga solishi mumkin, boshqa mavzuga o'tganingizda siznikilar qaytadi. Shunda uning yonida faqat rasmlar turadi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'u versiyasini ham o'z ichiga olishi mumkin:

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

Ular o'rtasida `omarchy theme mode light` va `omarchy theme mode dark` bilan almashing. [Har bir sozlama shu yerda keltirilgan](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
