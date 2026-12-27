# O'z mavzungizni yaratish

Mavzu — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi bitta ranglar fayli, `colors.toml` bo'lib, Omarchy undan o'zi mavzulashtiradigan har bir ilova uchun mos konfiguratsiyalar yaratadi. Mavzungiz shu papkaning ichida ekan, u mavzu tanlash menyusiga kiritiladi.

Uni yaratishning uchta yo'li bor:

- **Agent yordamida.** Agentlar panelida _Vibe Studios > Theme_ ni tanlang, ilovalarni ishga tushirish panelidan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinishni, kayfiyatni yoki biror joyni tasvirlab bering. Agentingiz uning ustida ishlayotgan paytda Theme Studio mavzuni ish stoli ko'rinishida chizib beradi. Menyu va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rang yoki fon rasmini o'zingiz o'zgartiring va yoqqan paytda _Apply theme_ ni bosing. Mavzu o'z ichiga olishi mumkin bo'lgan hamma narsaga: yorug' va qorong'i rejimga, oyna burchaklariga, bo'shliqlar va hoshiyalarga, animatsiyalarga, shaffof terminallarga, menyularga, kursorlarga va logotiplarga ega bo'lish uchun _A full theme_ ni belgilang. _In this theme_ mavzuda nimalar borligini ko'rsatadi va yetishmayotganlarini qo'shadi, shunda oddiy mavzu ham keyin o'sib borishi mumkin.
- **Qo'lda.** Mavjud mavzulardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha sozlang.
- **Aether bilan.** Biriktirilgan Aether ilovasi yoqimli GUI yordamida ranglar bilan o'ynab va fon rasmlari qidirib, yangi mavzu yaratish imkonini beradi. Uni `Super + Alt + Space` bosib, ilovalar panjarasidan ishga tushiring.

### colors.toml nimani mavzulashtiradi

Sozlashingiz kerak bo'lgan asosiy fayl — `colors.toml`. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashishni tanlash oynasi
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli mavzu yaratayotgan bo'lsangiz, `colors.toml` faylingizning eng yuqori qismida `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan moslashtiriladi. (Mavzungizning ildiziga `light.mode` deb nomlangan bo'sh fayl tashlab qo'yish ham ishlaydi.)

### Yuklanish va kirish ekranlari

Yuklanish paytida disk parolini so'raydigan ekran va kirish ekrani Omarchy logotipini mavzungizning `background` fonida uning `accent` rangida chizadi, parol maydoni uning `foreground` rangida, noto'g'ri parol uchun esa `red` rangida bo'ladi. Ular uchun qo'shimcha hech narsa jo'natish kerak emas va mavzuning `unlock.png` yoki `preview-unlock.png` fayli ishlatilmaydi. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish ovozi

Mavzu tizimga kirganingizda ovoz bilan sizni kutib olishi mumkin. Mavzungizning ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish ovozlari _Appearance > Sounds > Startup_ ostida yoqmaguningizcha o'chiq turadi, u yerda joriy mavzuning ovozi ham chalib beriladi, shunda uni eshitib ko'rishingiz mumkin. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Omarchy qamrab olmaydigan ilovalarni mavzulashtirish

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni o'zingiz mavzulashtirishni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomi va `.tpl` kengaytmasi bilan atalgan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Mavzuni har safar almashtirganingizda, fayl shu mavzuning ranglari bilan qayta yaratiladi.

Undan nusxa olish uchun o'sha papkada to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB ko'rinishida istaydigan ilovalar uchun `_strip` va `_rgb` o'zgartirgichlari sanab o'tilgan. Sizning shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan o'rnatilgan ilovaning qanday mavzulashtirilishini bekor qilish uchun ham foydalanishingiz mumkin.

### Mavzungizni tarqatish

Mavzungizni ulashish uchun uni GitHub kabi ommaviy git serveriga joylang. Shunda odamlar uni shu URL bilan Omarchy menyusida (`Super + Space`) _Appearance > Theme > Install_ orqali o'rnatishlari mumkin.

Repoga `omarchy-[themename]-theme` deb nom bering, shunda mavzu o'rnatilgandan keyin mavzu tanlash menyusida to'g'ri, shunchaki `[themename]` ko'rinishida chiqadi. O'sha `[themename]` mavzuning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismida harflar, raqamlar, `.`, `_`, `+` va `-` bo'lishi mumkin.
- Bosh harflar siz uchun kichik harflarga aylantiriladi.
- Bundan boshqa har qanday narsa, masalan bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi, o'rnatish paytida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` — barchasi yaxshi o'rnatiladi.

Mavzungizni [qo'shimcha mavzular sahifasiga](https://omarchy.org/themes/) qo'shish uchun [omarchy-site reposiga](https://github.com/omacom-io/omarchy-site) pull request yuborishingiz mumkin.

### O'rnatilgan mavzu nimani o'z ichiga olishi mumkin

Birovning mavzusini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, nima ishga tushishini emas. Shuning uchun Omarchy ikki xil mavzuga turlicha munosabatda bo'ladi:

- **O'zingiz yozgan mavzu** `~/.config/omarchy/themes` ichida xohlaganingizcha bo'lishi mumkin. Bu sizning mashinangiz va sizning faylingiz, va Omarchy hammasini qo'llaydi.
- **Birovning reposidan o'rnatilgan mavzu** `omarchy theme install` bilan rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan mavzudan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nega tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayli | Mavzuning `hyprland.lua` fayli sizning kompozitoringiz tizimga kirish paytida ishga tushiradigan Lua dir |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Mavzuda `theme.toml` bo'lmasa, qolgan hamma narsa mavzu muallifi yozganidek aniq ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fon rasmlari va oldindan ko'rishlar — barchasi saqlanib qoladi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun mavzu tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. Xuddi shu ko'rinishlarni buning o'rniga `theme.toml` ichiga joylang, shunda ular uni o'rnatgan hammaning mashinasida ishlaydi.

Omarchy ikki xilni mavzuning ichida o'zining git reposi bor-yo'qligiga qarab ajratadi, bu `omarchy theme install` klonlaganda ortda qoldiradigan narsadir.

## Butun mavzu uchun bitta fayl

`theme.toml` hamma narsani sig'dira oladi: ranglar, terminallar qanchalik shaffof ekanligi, oynalarning joylashuvi, bo'shliqlar, burchaklar, soyalar va animatsiyalar, panel, menyu va panellar, sichqoncha kursorlari va About dagi logotip. Shunda uning yonida faqat rasmlar turadi va eski fayllar e'tiborga olinmaydi. U mavzuning yorug' va qorong'i versiyasini ham sig'dira oladi:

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
