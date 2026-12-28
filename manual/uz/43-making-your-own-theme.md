# O'z mavzuingizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar yozilgan bitta fayl, `colors.toml`; Omarchy uni o'zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalarga aylantiradi. Mavzuingiz shu papka ichida bo'lsa bas, u mavzu tanlash menyusiga qo'shiladi.

Uni yaratishning uchta yo'li bor:

- **Agent bilan.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirish joyidan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinishni, kayfiyatni yoki bir joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli ko'rinishida chizadi. Menyu va panellarni ko'rish uchun ish stolini bosing, faqat foni rasmini ko'rish uchun yana bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va sizga yoqqanida _Mavzuni qo'llash_ ni bosing. Mavzu sig'dira oladigan hamma narsaga ega mavzu olish uchun _To'liq mavzu_ ni belgilang: yorug' va qorong'i ko'rinish, oyna burchaklari, bo'shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _Ushbu mavzuda_ mavzuda nimalar borligini ko'rsatadi va yetishmayotganlarini qo'shadi, shu sababli oddiy mavzu keyin o'sib borishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha sozlang.
- **Aether bilan.** Tarkibga kiritilgan Aether ilovasi ranglar bilan o'ynash va fonlarni qidirish uchun yoqimli GUI yordamida yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimani mavzulashtiradi

Siz sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) hamda Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova belgilari, kiritish usuli va ekranni ulashishni tanlash vositasi
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning eng tepasiga `mode = "light"` deb yozing. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan juftlanadi. (Mavzuingizning ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini mavzuingizning `background` fonida uning `accent` rangida chizadi, parol maydoni esa uning `foreground` rangida, noto'g'ri parol esa `red` rangida bo'ladi. Ular uchun qo'shimcha hech narsa jo'natish shart emas, lekin mavzu quyidagilarni qila oladi: `splash/unlock.png` logotipning o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranining belgisining o'rnini oladi. Ularni eng ko'pi bilan 320 ga 200 piksel va 16 rangli piksel-art qilib chizing. Kattaroqlari shu o'lchamgacha kichraytiriladi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac kompyuterlarida disk paroli ekrani mavzudan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish ovozi

Mavzu tizimga kirganingizda sizni ovoz bilan kutib olishi mumkin. Mavzuingizning ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish ovozlari _Tashqi ko'rinish > Ovozlar > Ishga tushish_ ostida ularni yoqmaguningizcha o'chirilgan bo'ladi; u yerda joriy mavzuning ovozi ham yangraydi, shunda uni eshitib ko'rishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Belgilar, kursorlar, ekran saqlagichi va shriftlar

Mavzu ranglardan tashqariga chiqib, ularning har biridan o'zinikini olib kelishi mumkin. Ular mavzuingiz yoqilgan paytda ko'rinadi, odamlarning o'zlari tanlagan narsalar esa keyingi mavzu bilan qaytadi:

- `icons/` ilova belgilarini saqlaydi, [belgilar to'plami](39-themes.md) kabi joylashtirilgan.
- `cursors/` sichqoncha kursorlarini saqlaydi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` takrorlanib turadigan `screensaver.mp4` ni yoki grafika kartasi chizishi uchun `screensaver.frag` shaderini saqlaydi.
- `fonts/` panel, menyular va bildirishnomalar uchun shriftlarni saqlaydi. `family` — shrift nomi va `file` — uning papkadagi fayli bittasini tanlaydi: `colors.toml` li mavzu uchun `shell.toml` dagi `[font]` ostida yoki butun mavzuni saqlaydigan va `colors.toml` ning o'rnini oladigan `theme.toml` li mavzu uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi, agar `theme.toml` da `[terminal]` ostida `font` bo'lmasa.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni mavzulashtirishni o'zingiz o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomi bilan atalgan va `.tpl` kengaytmasiga ega fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar mavzuni almashtirganingizda, fayl o'sha mavzuning ranglari bilan qayta yaratiladi.

Usha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda siz ishlatishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB ko'rinishida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari keltirilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shu sababli bundan o'rnatilgan ilovaning qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzuingizni tarqatish

Mavzuingizni ulashish uchun uni GitHub kabi ochiq git serveriga joylang. Shunda odamlar uni Omarchy menyusidagi (`Super + Space`) _Tashqi ko'rinish > Mavzu > O'rnatish_ orqali o'sha URL bilan o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida shunchaki `[themename]` ko'rinishida to'g'ri ko'rinadi. O'sha `[themename]` mavzuning papka nomiga aylanadi, shu sababli uning qoidalari bor:

- U harf, raqam yoki pastki chiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish paytida rad etiladi.

Shu sababli `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

Mavzuingiz [qo'shimcha mavzular sahifasi](https://omarchy.org/themes/) ga qo'shilishi uchun [omarchy-site repozitoriyasi](https://github.com/omacom-io/omarchy-site) ga pull request yuborishingiz mumkin.

### O'rnatilgan mavzu nimani o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, u nimani ishga tushirishini hech qachon emas. Shu sababli Omarchy ikki turdagi mavzuga boshqacha munosabatda bo'ladi:

- `~/.config/omarchy/themes` da **o'zingiz yozgan mavzu** siz xohlagan hamma narsani o'z ichiga olishi mumkin. Bu sizning kompyuteringiz va sizning faylingiz, Omarchy esa uning hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o'rnatilgan mavzu** rang bo'lgan hamma narsani saqlab qoladi va kompyuteringizda kod ishga tushiradigan bir nechta faylni yo'qotadi.

O'rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayl | Mavzuning `hyprland.lua` si — kompozitoringiz tizimga kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Agar mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar hamda barcha belgilar, kursorlar, ekran saqlagichi va shriftlar saqlanib qoladi. Faqat tashlab yuborilgan narsalar kompyuteringizda `colors.toml` dan qayta yaratiladi. Shu sababli, agar mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. Xuddi shu ko'rinishlarni uning o'rniga `theme.toml` ga joylang, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki turni mavzuning ichida o'zining git repozitoriyasi bor-yo'qligi bilan ajratadi; `omarchy theme install` klonlaganida aynan shuni ortda qoldiradi.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani saqlashi mumkin: ranglar, terminallar qanchalik shaffofligi, oynalarning joylashuvi, bo'shliqlar, burchaklar, soyalar, animatsiyalar, sarlavha panellari va rasm ramkalari, panel, menyu va panellar, sichqoncha kursorlari hamda Haqida bo'limidagi logotip. Shunda uning yonida faqat rasmlar qoladi, eski fayllar esa e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham saqlashi mumkin:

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
