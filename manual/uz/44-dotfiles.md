# Konfiguratsiya fayllari (Dotfiles)

Omarchy haqidagi deyarli hamma narsa oddiy matn fayllarida belgilanadi, va sozlamangizni o‘zgartirish ulardan birini tahrirlash deganidir. Linuxda ular dotfiles deb ataladi, chunki ular nomi nuqta bilan boshlanadigan yashirin papkalarda joylashgan. Bilishingiz kerak bo‘lgan ikkita joy bor:

- `~/.config` sizning fayllaringizni, o‘zgartirishlaringiz uchun saqlaydi. Yangilanishlar ularga tegmaydi, faqat kamdan-kam hollarda yangilanish konfiguratsiyani asl holatiga qaytarishga majbur bo‘lganda bundan mustasno, va o‘shanda sizning versiyangiz uning yonida `.bak.<timestamp>` fayli sifatida saqlanadi.
- `/usr/share/omarchy` Omarchy’ning o‘z standartlarini saqlaydi. Bularni tahrirlamang: ular Omarchy paketiga tegishli, shuning uchun o‘zgartirishlaringiz keyingi yangilanishda shunchaki ustidan yozib yuboriladi. Standartni o‘zgartirish uchun o‘rniga uning qiymatini `~/.config` da bekor qiling.

Eng oson kirish yo‘li — Omarchy menyusi (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ va _Setup > Config > [file]_ asosiy konfiguratsiyalarni muharriringizda ochadi (yangi o‘rnatishlarda Plain, 4.6 dan oldin o‘rnatilgan mashinalarda Neovim; uni _Setup > Defaults > Editor_ ostida o‘zgartiring). Faylni shu tarzda tahrirlaganingizda, qayta ishga tushirish kerak bo‘lgan hamma narsa muharrirni yopganingizda siz uchun qayta ishga tushiriladi.

### Asosiy fayllar

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Asosiy Hyprland konfiguratsiyasi. Omarchy standartlarini hamda quyidagi bekor qilish fayllaringizni yuklaydi. [Hyprland konfiguratsiyalari haqida ko‘proq bilib oling](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | O‘zingizning tezkor tugmalaringiz va standartlarni bekor qilishlaringiz. |
| `~/.config/hypr/monitors.lua` | Monitor paneli qamrab olmaydigan monitor sozlamalari, masalan, aylantirish, qo‘shimcha rejimlar yoki monitorni o‘chiq saqlash. |
| `~/.config/hypr/input.lua` | Klaviatura tartibingiz, sichqonchangiz va trekpad sozlamalaringizni boshqaradi. |
| `~/.config/hypr/looknfeel.lua` | Bo‘shliqlar, chegaralar, animatsiyalar va tashqi ko‘rinishning qolgan qismini boshqaradi. |
| `~/.config/hypr/autostart.lua` | Sessiya bilan birga ishga tushiriladigan qo‘shimcha jarayonlarni boshqaradi. |
| `~/.config/omarchy/shell.json` | Omarchy shellini boshqaradi: panel o‘rni, tartibi va vidjetlari, shuningdek, ekran saqlagichi, qulflash va bo‘sh turish vaqtlarini. |
| `~/.config/foot/foot.ini` | Terminalingizni boshqaradi (foot standart hisoblanadi). |
| `~/.XCompose` | Tez kirish emoji’laringizni va ism/elektron pochta avtomatik to‘ldirishingizni belgilaydi. O‘zgartirishlar kiritgandan keyin `omarchy restart xcompose` ni ishga tushirishni unutmang. |

Agar o‘z sozlamangizni moslashtirish uchun ko‘p o‘zgartirishlar kiritsangiz, barcha shu dotfiles’ning zaxira nusxasini saqlab qo‘yganingiz yaxshi fikr. [Stow — buning uchun ajoyib usul](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Standartlarga qaytarish

Agar konfiguratsiyangizni buzib qo‘ysangiz, yumshoqdan keskingacha uch darajadagi bekor qilish bor:

| What | How | What it does |
| --- | --- | --- |
| Bitta konfiguratsiya | Omarchy menyusida _Update > Config_ | Tanlagan konfiguratsiyangizni Omarchy standartiga qaytaradi |
| Barcha konfiguratsiyalar | `omarchy reinstall configs` | Har bir konfiguratsiyani standartga qaytaradi |
| Konfiguratsiyalar va paketlar | `omarchy reinstall` | Barcha standart Omarchy paketlarini qayta o‘rnatadi, sizni barqaror kanalga o‘tkazadi (Apple Siliconda edge), juda yangi bo‘lgan paketlarni pasaytiradi va barcha konfiguratsiya fayllarini qayta tiklaydi |

Uchchovisi ham o‘zlari qayta tiklaydigan konfiguratsiyalarga kiritgan o‘zgartirishlaringiz ustidan yozib yuboradi, shuning uchun saqlab qolmoqchi bo‘lgan narsangizni avval nusxalab oling.

Agar muammo o‘z tahrirlaringizdan emas, yangilanishdan kelib chiqqan bo‘lsa, o‘rniga [snapshotga qayting](48-system-snapshots.md).

### Tezkor tugmani o‘zgartirish

`~/.config` dan deyarli har bir standartni, masalan, standart tezkor tugmalarni o‘zgartirishingiz mumkin. Masalan, [Obsidian](https://obsidian.md/) ni [Joplin](https://joplinapp.org/) bilan almashtirish uchun `~/.config/hypr/bindings.lua` ni tahrirlang (uni `omarchy pkg add joplin-bin` bilan o‘rnating):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` almashtirishini qo‘shishdan oldin mavjud bog‘lanishni olib tashlaydi. U `o.bind` bilan bir xil argumentlarni, jumladan, ishga tushirish yordamchilari va bog‘lanish parametrlarini qabul qiladi. Bog‘lanish qo‘shish uchun `o.bind` dan, almashtirmasdan olib tashlash uchun `hl.unbind` dan foydalaning.

### O‘z ilovalaringizni sessiya bilan birga ishga tushirish

Agar har safar tizimga kirganingizda biror narsa ishlashini istasangiz, masalan, sinxronlash daemon’i, chat ilovasi yoki o‘z skriptingiz, uni `~/.config/hypr/autostart.lua` ga qo‘ying:

```lua
o.launch_on_start("my-service")
```

Bu buyruqni sessiyaning bir qismi sifatida ishga tushiradi, shuning uchun yana tizimdan chiqqaningizda u to‘g‘ri tozalanadi.

### O‘z shell eksportlaringiz, funksiyalaringiz va aliaslaringizni qo‘shish

Omarchy bir talay ergonomik aliaslar va foydali funksiyalar bilan keladi, lekin o‘zingiznikini qo‘shishni istashingiz juda keng tarqalgan. Aliaslar, funksiyalar va eksportlarni `~/.bashrc` ga qo‘shing. Bu fayl yangilanishlarda ustidan yozib yuborilmaydi. Agar Omarchy standartlaridan biror birini o‘zgartirmoqchi bo‘lsangiz, buni ham shu yerda xavfsiz qilishingiz mumkin.

### Ish stoli uchun muhit o‘zgaruvchilarini belgilash

Butun ish stoli, jumladan, grafik ilovalar ko‘rishi kerak bo‘lgan o‘zgaruvchilar `~/.config/uwsm/env.d/` ostidagi fayllarga tegishli. Omarchy sessiya yordamchisi Hyprlandni ishga tushirishdan oldin ushbu Bash fayllarini o‘qiydi. Ularni tahrirlashda ishlaydigan terminalni ochiq saqlang. Bekor qilishni o‘chirish uchun uni `env.d` dan tashqariga ko‘chiring. Agar o‘zgartirish tizimga kirishga to‘sqinlik qilsa, [kirishni tiklash](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ga qarang.

### O‘z menyu yozuvlaringizni qo‘shish

Omarchy menyusini (`Super + Space`) `~/.config/omarchy/extensions/omarchy-menu.jsonc` ni tahrirlash orqali o‘z qatorlaringiz bilan kengaytirish mumkin. Yozuvlar nuqtali id bilan belgilanadi, va aynan id ularni daraxtda joylashtiradi, shuning uchun `personal` ildiz menyuda va `personal.notes` uning ichida ko‘rinadi:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mavjud id’dan qayta foydalaning va yangi qator qo‘shish o‘rniga o‘sha qatorni bekor qilasiz. Fayl barcha mavjud maydonlar izohlar sifatida hujjatlashtirilgan holda keladi.

### Tizim hodisalarida skriptlarni ishga tushirish

Omarchy bir nechta lahzalarda hook’larni ishga tushiradi, va ularga o‘z skriptlaringizni osib qo‘yishingiz mumkin. Ular `~/.config/omarchy/hooks/<event>.d/` da, har bir hodisa uchun bitta katalogda joylashgan, va hodisa sodir bo‘lganda u yerda `.sample` bilan tugamaydigan har bir fayl bash bilan, sizning foydalanuvchingiz sifatida ishlaydi:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Ish stoli ishga tushgandan so‘ng darhol |
| `post-update` | `omarchy update` oxiriga yaqin, paketlar, migratsiyalar va xizmatlar qayta ishga tushirilgandan keyin, mise vositalari yangilanishidan oldin |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket konfiguratsiyasini qayta sinxronlagandan keyin, paketlarni yangilashidan oldin; kanal almashishi uni o‘sha yangilash bosqichida ishga tushiradi |
| `theme-set` | Mavzu o‘zgargandan keyin (mavzu nomi `$1` da) |
| `font-set` | Shrift o‘zgargandan keyin (shrift nomi `$1` da) |
| `battery-low` | Batareya kamayganda (foiz `$1` da) |

Ushbu kataloglarning har biri allaqachon hook shaklini ko‘rsatadigan `.sample` faylini saqlaydi. Uni ishga tushirish uchun nomidan `.sample` ni olib tashlang. Boshqa joyda yozgan skriptingizni o‘rnatish uchun `omarchy hook install post-boot ~/my-hook` dan foydalaning, u uni nusxalab kiritadi va bajariladigan qiladi.

Paket hook’lari uchun ikkita eslatma:

- `pre-refresh-pacman` — bu yerda maxsus repozitoriylar yoki `IgnorePkg` qatorlari tegishli, chunki u paket tranzaksiyasidan oldin ishlaydi.
- `sudo` dan foydalanadigan hook parolingizni yana so‘ramaydi: `post-update` `omarchy update`’ning sudo ruxsati hali yangi bo‘lganida ishlaydi, va `pre-refresh-pacman` `omarchy refresh pacman` sudo’dan o‘zi foydalangandan so‘ng darhol ishlaydi.

### Omarchy’ning o‘zini o‘zgartirish

Qarang, bu sizning kompyuteringiz. U bilan xohlagan ishingizni qilishingiz mumkin. Lekin ichki Omarchy fayllarini o‘zgartirishni turib olsangiz, `/usr/share/omarchy` ni tahrirlamang. O‘rniga _Update > Channel > Dev_ orqali dev kanaliga o‘ting. Bu Omarchy’ni `~/omarchy` dagi manba kodining git checkout’iga bog‘laydi, va uni ko‘nglingiz tusaganchalik o‘zgartirishingiz mumkin. Bu yerda sizga nima qilishni aytadigan hech kim yo‘q!
