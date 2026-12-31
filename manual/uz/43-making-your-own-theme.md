# O'zingizning temangizni yaratish

Tema — bu `~/.config/omarchy/themes` ichidagi papka. Uning yuragi — ranglar aks etgan bitta fayl, `colors.toml` bo'lib, Omarchy uni o'zi temalaydigan har bir ilovaga mos konfiguratsiyalarga aylantiradi. Temangiz shu papka ichida ekan, u temani tanlash menyusiga kiritiladi.

Uni yaratishning uchta yo'li bor:

- **Agent yordamida.** Agentlar panelida _Vibe Studios > Tema_ ni tanlang, ilovalarni ishga tushirgichdan Theme Studio ni oching yoki `omarchy studio theme` ni ishga tushiring va ko'rinishni, kayfiyatni yoki biror joyni tasvirlab bering. Agentingiz tema ustida ishlayotganida Theme Studio temani ish stoli ko'rinishida chizib beradi. Menyuni va panellarni ko'rish uchun ish stolini bosing, faqat fon rasmini ko'rish uchun yana bosing, istalgan rangni yoki fon rasmini o'zingiz o'zgartiring va sizga yoqqanida _Temani qo'llash_ tugmasini bosing. Temada bo'lishi mumkin bo'lgan hamma narsaga ega tema olish uchun _To'liq tema_ ni belgilang: yorug' va qorong'i rejimlar, oyna burchaklari, bo'shliqlar va chegaralar, animatsiyalar, shaffof terminallar, menyular, kursorlar va logotiplar. _Ushbu temada_ tema nimalarga ega ekanini ko'rsatadi va yetishmayotgan narsalarni qo'shadi, shuning uchun oddiy tema keyinroq o'sishi mumkin.
- **Qo'lda.** Mavjud temalardan birini asos qilib nusxalang (`/usr/share/omarchy/themes` ga qarang), keyin ko'nglingiz tusaguncha o'zgartiring.
- **Aether yordamida.** Kiritilgan Aether ilovasi ranglar bilan o'ynash va fonlar qidirish uchun yoqimli GUI dan foydalanib yangi tema yaratishingizga imkon beradi. Uni `Super + Alt + Space` dagi ilovalar panjarasidan ishga tushiring.

### colors.toml nimalarni temalaydi

O'zgartirishingiz kerak bo'lgan asosiy fayl `colors.toml` dir. U quyidagilar uchun konfiguratsiyalar yaratishda ishlatiladigan ranglar to'plamini belgilaydi:

- Butun Omarchy qobig'i (yuqori panel, menyu, bildirishnomalar, OSD va qulflash ekrani) va Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) va btop
- Chrome va boshqa Chromium brauzerlari
- Neovim, Helix, VSCode va Obsidian
- Qt ilovalari, ilova piktogrammalari, kiritish usuli va ekranni ulashishni tanlagich
- Klaviatura yoritgichi
- Bir nechta AI vositalari (Claude, Pi, Hermes, T3 Code, Herdr)

### Yorug' rejim

Agar yorug' rejimli tema yaratayotgan bo'lsangiz, `colors.toml` faylingizning yuqori qismida `mode = "light"` ni o'rnating. Shunda u barcha ilovalar uchun avtomatik ravishda yorug' rejim bilan bog'lanadi. (Temangizning ildiziga `light.mode` deb nomlangan bo'sh fayl tashlash ham ishlaydi.)

### Yuklanish va tizimga kirish ekranlari

Yuklanishda disk parolini so'raydigan ekran va tizimga kirish ekrani Omarchy logotipini temaningizning `background` fonida uning `accent` rangi bilan chizadi, parol maydoni uning `foreground` rangida, noto'g'ri parol esa `red` rangida bo'ladi. Ular uchun qo'shimcha hech narsa yetkazib berish shart emas, lekin tema quyidagilarni qila oladi: `splash/unlock.png` logotip o'rnini oladi, `splash/shutdown.png` esa o'chirish ekranining piktogrammasi o'rnini oladi. 320 ga 200 pikselgacha bo'lgan kichik tasvirlar pixel art sifatida qabul qilinadi va butun qadamlarda kattalashtiriladi; kattaroq tasvirlar to'liq o'lchamda silliq chiziladi (qulfni ochish uchun 1920 ga 1200 gacha va o'chirish uchun 960 ga 540 gacha). Birini harakatlantirish uchun uning keyingi kadrlarini yoniga `unlock-2.png`, `unlock-3.png` va hokazo (yoki `shutdown-2.png`) sifatida qo'shing, bir xil o'lchamdagi 16 tagacha: disk qulfi ochilayotganida qulfni ochish rasmi o'ynaydi, mashina o'chguncha esa o'chirish rasmi o'ynaydi. `colors.toml` yonidagi `unlock.png` yoki `preview-unlock.png` ishlatilmaydi. Apple Silicon Mac'larda disk paroli ekrani tema qanday bo'lishidan qat'i nazar Omarchy ning standart ko'rinishini saqlab qoladi.

### Ishga tushish ovozi

Tema tizimga kirganingizda sizni ovoz bilan kutib olishi mumkin. Temangizning ildiziga taxminan ikki soniyalik `startup.mp3`, `startup.ogg` yoki `startup.wav` qo'shing; ikki yarim soniyadan oshgan qismi kesib tashlanadi. Ishga tushish ovozlari _Tashqi ko'rinish > Ovozlar > Ishga tushish_ ostida ularni yoqmaguningizcha o'chirilgan bo'ladi, u yerda joriy temaning ovozi ham uni eshitishingiz uchun ijro etiladi. Uni yana eshitish uchun `omarchy theme startup sound play` ni ishga tushiring.

### Piktogrammalar, kursorlar, ekran saqlagichi va shriftlar

Tema ranglardan tashqariga chiqib, ularning har biridan o'zinikini olib kelishi mumkin. Ular temangiz yoqilgan vaqtda ko'rsatiladi, odamlarning o'zlari tanlagan narsalari esa keyingi tema bilan qaytib keladi:

- `icons/` da ilova piktogrammalari saqlanadi, [piktogrammalar to'plami](39-themes.md) kabi joylashtirilgan. Omarchy da allaqachon mavjud bo'lgan to'plamdan foydalanish uchun uning o'rniga uni `theme.toml` da nomlang: `[icons]` ostida `name = "Cutout"`. Ikkalasi ham bo'lsa, piktogrammalaringiz o'sha to'plam ustiga qo'yiladi.
- `cursors/` da sichqoncha kursorlari saqlanadi, kursorlar to'plami kabi joylashtirilgan.
- `screensaver/` da takrorlanib turadigan `screensaver.mp4` yoki grafik karta chizishi uchun `screensaver.frag` shaderi saqlanadi.
- `fonts/` da panel, menyular va bildirishnomalar uchun shriftlar saqlanadi. `family`, shriftning nomi va `file`, uning papkadagi fayli bittasini tanlaydi: `colors.toml` ga ega tema uchun `shell.toml` dagi `[font]` ostida, yoki butun temani o'z ichiga oladigan va `colors.toml` o'rnini bosadigan `theme.toml` ga ega tema uchun `[shell.font]` ostida. Terminal odamlar tanlagan shriftni saqlab qoladi, agar `theme.toml` da `[terminal]` ostida `font` bo'lmasa.

### Omarchy qamrab olmaydigan ilovalarni temalash

Agar yuqoridagi ro'yxatda bo'lmagan ilovadan foydalansangiz, shablon yordamida Omarchy ga uni o'zingiz temalashni o'rgatishingiz mumkin. `~/.config/omarchy/themed/` ichiga u yaratadigan konfiguratsiya nomi bilan atalgan va `.tpl` kengaytmasi qo'shilgan fayl tashlang va konfiguratsiyani `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` dan `{{ color15 }}` gacha va palitraning qolgan qismini o'rinbosarlar sifatida yozing. Har safar temalarni almashtirganingizda fayl o'sha temaning ranglari bilan qayta yaratiladi.

O'sha papkada nusxa olish uchun to'liq izohlangan `alacritty.toml.tpl.sample` bor. Unda foydalanishingiz mumkin bo'lgan har bir o'zgaruvchi, shuningdek ranglarini `#` siz yoki o'nlik RGB sifatida xohlaydigan ilovalar uchun `_strip` va `_rgb` modifikatorlari sanab o'tilgan. Shablonlaringiz Omarchy nikidan ustun turadi, shuning uchun bundan ichki ilovaning qanday temalanishini bekor qilish uchun ham foydalanishingiz mumkin.

### Temangizni tarqatish

Temangizni ulashish uchun uni GitHub kabi ochiq git serveriga joylashtiring. Keyin odamlar uni o'sha URL bilan Omarchy menyusida (`Super + Space`) _Tashqi ko'rinish > Tema > O'rnatish_ yordamida o'rnatishlari mumkin.

Repozitoriyani `omarchy-[themename]-theme` deb nomlang, shunda tema o'rnatilgandan keyin temani tanlash menyusida to'g'ri, shunchaki `[themename]` sifatida ko'rsatiladi. O'sha `[themename]` temaning katalog nomiga aylanadi, shuning uchun uning qoidalari bor:

- U harf, raqam yoki tagchiziq bilan boshlanishi kerak.
- Qolgan qismi harflar, raqamlar, `.`, `_`, `+` va `-` ni o'z ichiga olishi mumkin.
- Katta harflar siz uchun kichik harflarga aylantiriladi.
- Bo'sh joy, qo'shtirnoq yoki inglizcha bo'lmagan belgi kabi boshqa har qanday narsa o'rnatish vaqtida rad etiladi.

Shunday qilib, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` va `omarchy-c++-theme` larning hammasi muammosiz o'rnatiladi.

[omarchy-site repozitoriyasiga](https://github.com/omacom-io/omarchy-site) pull request yuborish orqali temangizni [qo'shimcha temalar sahifasiga](https://omarchy.org/themes/) qo'shtirishingiz mumkin.

### O'rnatilgan tema nimalarni o'z ichiga olishi mumkin

Birovning temasini o'rnatish ish stolingiz qanday ko'rinishini o'zgartirishi kerak, hech qachon u nima ishga tushirishini emas. Shuning uchun Omarchy ikki xil temaga turlicha munosabatda bo'ladi:

- `~/.config/omarchy/themes` da **o'zingiz yozgan tema** xohlagan narsangizni o'z ichiga olishi mumkin. Bu sizning mashinangiz va sizning faylingiz, Omarchy esa hammasini qo'llaydi.
- `omarchy theme install` bilan **birovning repozitoriyasidan o'rnatilgan tema** rang bo'lgan hamma narsani saqlab qoladi va mashinangizda kod ishga tushiradigan bir hovuch fayllarni yo'qotadi.

O'rnatilgan temadan nimalar tashlab yuboriladi va nima uchun:

| Fayl | Nima uchun tashlab yuboriladi |
| --- | --- |
| Har qanday `.lua` fayli | Temaning `hyprland.lua` fayli — kompozitoringiz tizimga kirishda ishga tushiradigan Lua |
| Terminal konfiguratsiyalari (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal konfiguratsiyasi terminalingiz ishga tushiradigan dasturni nomlaydi |
| `vscode.json` | U o'rnatiladigan VSCode kengaytmasini nomlaydi |

Agarda temada `theme.toml` bo'lmasa, qolgan hamma narsa tema muallifi yozganidek aynan ishlayveradi: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonlar, oldindan ko'rishlar va har qanday piktogrammalar, kursorlar, ekran saqlagichi va shriftlar saqlab qolinadi. Faqat tashlab yuborilgan narsalar mashinangizda `colors.toml` dan qayta yaratiladi. Shuning uchun, agar tema tarqatayotgan bo'lsangiz, uni o'sha fayllar atrofida qurmang. Buning o'rniga xuddi o'sha ko'rinishlarni `theme.toml` ga joylashtiring, shunda ular uni o'rnatgan har bir kishi uchun ishlaydi.

Omarchy ikki xil temani tema ichida o'zining git repozitoriyasi bor-yo'qligi bilan ajratadi, bu `omarchy theme install` klonlaganida ortda qoldiradigan narsadir.

## Butun tema uchun bitta fayl

`theme.toml` hamma narsani o'z ichiga olishi mumkin: ranglar, terminallar qanchalik shaffofligi, oynalar joylashuvi, bo'shliqlar, burchaklar, soyalar, animatsiyalar, sarlavha paneli va rasm ramkalari, panel, menyu va panellar, sichqoncha kursorlari va Haqida bo'limidagi logotip. U shuningdek panelni, dokni va ish stolidagi piktogrammalarni joylashtirishi mumkin, boshqa temaga o'tganingizda esa siznikilar qaytib keladi. Keyin uning yonida faqat rasmlar turadi, eski fayllar esa e'tiborga olinmaydi. U temaning yorug' va qorong'i versiyasini ham o'z ichiga olishi mumkin:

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
