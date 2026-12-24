# Konfiguratsiya fayllari (Dotfiles)

Omarchy haqidagi deyarli hamma narsa oddiy matn fayllarida sozlangan, va sozlamalaringizni o‘zgartirish ulardan birini tahrirlash deganidir. Linuxda ular dotfiles deb ataladi, chunki ular nomi nuqta bilan boshlanadigan yashirin papkalarda joylashgan. Bilish kerak bo‘lgan ikkita joy bor:

- `~/.config` sizning fayllaringizni, sizning o‘zgartirishlaringiz uchun saqlaydi. Yangilanishlar ularga tegmaydi, faqat kamdan-kam hollarda yangilanish konfiguratsiyani asl holatiga qaytarishi kerak bo‘lganda bundan mustasno, va unda sizning versiyangiz uning yonida `.bak.<timestamp>` fayli sifatida saqlanadi.
- `/usr/share/omarchy` Omarchy’ning o‘z standartlarini saqlaydi. Bularni tahrirlamang: ular Omarchy paketiga tegishli, shuning uchun o‘zgartirishlaringiz keyingi yangilanishda shunchaki ustidan yozib yuboriladi. Standartni o‘zgartirish uchun o‘rniga uning qiymatini `~/.config` da bekor qiling.

Eng oson kirish yo‘li Omarchy menyusi (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ va _Setup > Config > [file]_ asosiy konfiguratsiyalarni muharriringizda ochadi (yangi o‘rnatishlarda Plain, 4.6 dan oldin o‘rnatilgan mashinalarda Neovim; uni _Setup > Defaults > Editor_ ostida o‘zgartiring). Faylni shu tarzda tahrirlaganingizda, qayta ishga tushirish kerak bo‘lgan har qanday narsa muharrirni yopganingizda siz uchun qayta ishga tushiriladi.

### Asosiy fayllar

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Asosiy Hyprland konfiguratsiyasi. Omarchy standartlarini va quyidagi bekor qilish fayllaringizni yuklaydi. [Hyprland konfiguratsiyalari haqida ko‘proq bilib oling](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | O‘zingizning tezkor tugmalaringiz va standartlarni bekor qilishlaringiz. |
| `~/.config/hypr/monitors.lua` | Monitor paneli qamrab olmaydigan monitor sozlamalari, masalan aylantirish, qo‘shimcha rejimlar yoki monitorni o‘chiq saqlash. |
| `~/.config/hypr/input.lua` | Klaviatura tartibingiz, sichqoncha va trekpad sozlamalaringizni boshqaradi. |
| `~/.config/hypr/looknfeel.lua` | Bo‘shliqlar, chegaralar, animatsiyalar va qolgan ko‘rinishni boshqaradi. |
| `~/.config/hypr/autostart.lua` | Sessiya bilan boshlanadigan qo‘shimcha jarayonlarni boshqaradi. |
| `~/.config/omarchy/shell.json` | Omarchy qobig‘ini boshqaradi: panel o‘rni, tartibi va vidjetlari, shuningdek ekran saqlovchisi, qulf va bo‘sh turish vaqt cheklovlari. |
| `~/.config/foot/foot.ini` | Terminalingizni boshqaradi (foot standart hisoblanadi). |
| `~/.XCompose` | Tez kirish emoji’laringiz va ism/email avtoto‘ldirishingizni belgilaydi. O‘zgartirishlar kiritgandan keyin `omarchy restart xcompose` ni ishga tushirishni unutmang. |

Agar o‘z sozlamalaringizni moslash uchun ko‘p o‘zgartirishlar kiritib qo‘ysangiz, barcha ushbu dotfiles’larni zaxiralash yaxshi fikr. [Stow bu uchun ajoyib usul](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Standartlarga qaytarish

Agar konfiguratsiyangizni buzib qo‘ysangiz, yumshoqdan keskingacha uch darajadagi bekor qilish bor:

| Nima | Qanday | Nima qiladi |
| --- | --- | --- |
| Bitta konfiguratsiya | Omarchy menyusida _Update > Config_ | Tanlagan konfiguratsiyangizni Omarchy standartiga qaytaradi |
| Barcha konfiguratsiyalar | `omarchy reinstall configs` | Har bir konfiguratsiyani standartga qaytaradi |
| Konfiguratsiyalar va paketlar | `omarchy reinstall` | Barcha standart Omarchy paketlarini qayta o‘rnatadi, sizni barqaror kanalga o‘tkazadi (Apple Silicon’da edge), juda yangi bo‘lgan har qanday paketlarni pasaytiradi va barcha konfiguratsiya fayllarini qayta o‘rnatadi |

Uchchalasi ham ular qayta o‘rnatadigan konfiguratsiyalarga o‘zingiz kiritgan o‘zgartirishlarni ustidan yozib yuboradi, shuning uchun saqlamoqchi bo‘lgan har qanday narsani oldin nusxalang.

Agar muammo o‘z tahrirlaringizdan emas, yangilanishdan kelib chiqqan bo‘lsa, o‘rniga [snapshot’ga qayting](48-system-snapshots.md).

### Tezkor tugmani o‘zgartirish

Deyarli har bir standartni `~/.config` dan o‘zgartirishingiz mumkin, masalan standart tezkor tugmalarni. `~/.config/hypr/bindings.lua` ni tahrirlang, masalan [Obsidian](https://obsidian.md/) ni [Joplin](https://joplinapp.org/) bilan almashtirish uchun (`omarchy pkg add joplin-bin` bilan o‘rnating):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` almashtirishini qo‘shishdan oldin mavjud bog‘lanishni olib tashlaydi. U `o.bind` bilan bir xil argumentlarni oladi, jumladan ishga tushirish yordamchilari va bog‘lanish opsiyalari. Bog‘lanish qo‘shish uchun `o.bind` dan, yoki uni almashtirmasdan olib tashlash uchun `hl.unbind` dan foydalaning.

### O‘z ilovalaringizni sessiya bilan boshlash

Agar har safar tizimga kirganingizda biror narsa ishlashini istasangiz, masalan sinxronlash demoni, chat ilovasi yoki o‘z skriptingiz, uni `~/.config/hypr/autostart.lua` ga qo‘ying:

```lua
o.launch_on_start("my-service")
```

Bu buyruqni sessiyaning bir qismi sifatida boshlaydi, shuning uchun siz yana tizimdan chiqqaningizda u to‘g‘ri tozalanadi.

### O‘z qobiq eksportlaringiz, funksiyalaringiz va alias’laringizni qo‘shish

Omarchy ko‘plab ergonomik alias’lar va foydali funksiyalar bilan keladi, lekin o‘zingiznikini qo‘shishni xohlash juda keng tarqalgan. Alias’lar, funksiyalar va eksportlarni `~/.bashrc` ga qo‘shing. Bu fayl yangilanishlarda ustidan yozib yuborilmaydi. Agar Omarchy standartlaridan birortasini o‘zgartirmoqchi bo‘lsangiz, buni ham bu yerda xavfsiz qilishingiz mumkin.

### Ish stoli uchun muhit o‘zgaruvchilarini o‘rnatish

Butun ish stoli, jumladan grafik ilovalar ko‘rishi kerak bo‘lgan o‘zgaruvchilar `~/.config/uwsm/env.d/` ostidagi fayllarga tegishli. Omarchy sessiya yordamchisi Hyprland’ni boshlashdan oldin ushbu Bash fayllarini o‘qiydi. Ularni tahrirlashda ishlaydigan terminalni ochiq saqlang. Bekor qilishni o‘chirish uchun uni `env.d` dan tashqariga ko‘chiring. Agar o‘zgartirish tizimga kirishga to‘sqinlik qilsa, [tizimga kirishni tiklash](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ga qarang.

### O‘z menyu yozuvlaringizni qo‘shish

Omarchy menyusi (`Super + Space`) `~/.config/omarchy/extensions/omarchy-menu.jsonc` ni tahrirlash orqali o‘z qatorlaringiz bilan kengaytirilishi mumkin. Yozuvlar nuqtali id bilan belgilanadi, va id ularni daraxtda joylashtiradi, shuning uchun `personal` asosiy menyuda ko‘rinadi va `personal.notes` uning ichida ko‘rinadi:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mavjud id’ni qayta ishlating va siz yangi qator qo‘shish o‘rniga o‘sha qatorni bekor qilasiz. Fayl barcha mavjud maydonlar izohlar sifatida hujjatlashtirilgan holda keladi.

### Tizim hodisalarida skriptlarni ishga tushirish

Omarchy bir nechta lahzalarda hook’larni ishga tushiradi, va siz ularga o‘z skriptlaringizni ulashingiz mumkin. Ular `~/.config/omarchy/hooks/<event>.d/` da joylashgan, har bir hodisa uchun bitta katalog, va hodisa sodir bo‘lganda `.sample` bilan tugamaydigan u yerdagi har bir fayl bash bilan, sizning foydalanuvchingiz sifatida ishlaydi:

| Hodisa | Qachon ishlaydi |
| ----- | ------------ |
| `post-boot` | Ish stoli boshlangandan keyin darhol |
| `post-update` | `omarchy update` oxiriga yaqin, paketlar, migratsiyalar va xizmatlarni qayta ishga tushirishlardan keyin, mise vositalari yangilanishidan oldin |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket konfiguratsiyasini qayta sinxronlagandan keyin, paketlarni yangilashdan oldin; kanal almashinuvi uni o‘sha refresh bosqichi davomida ishga tushiradi |
| `theme-set` | Mavzu o‘zgargandan keyin (mavzu nomi `$1` da) |
| `font-set` | Shrift o‘zgargandan keyin (shrift nomi `$1` da) |
| `battery-low` | Batareya kam qolganda (foiz `$1` da) |

Ushbu kataloglarning har biri allaqachon hook shaklini ko‘rsatadigan `.sample` faylini saqlaydi. Uni ishga tushirish uchun nomidan `.sample` ni olib tashlang. Boshqa joyda yozgan skriptingizni o‘rnatish uchun `omarchy hook install post-boot ~/my-hook` dan foydalaning, u uni nusxalaydi va bajariladigan qiladi.

Paket hook’lari uchun ikkita eslatma:

- `pre-refresh-pacman` bu yerda maxsus repozitoriylar yoki `IgnorePkg` qatorlari tegishli, chunki u paket tranzaksiyasidan oldin ishlaydi.
- `sudo` dan foydalanadigan hook parolingizni qayta so‘ramaydi: `post-update` `omarchy update` ning sudo avtorizatsiyasi hali yangi bo‘lgan paytda ishlaydi, va `pre-refresh-pacman` `omarchy refresh pacman` sudo’dan o‘zi foydalangandan keyin darhol ishlaydi.

### Omarchy’ning o‘zini o‘zgartirish

Qarang, bu sizning kompyuteringiz. U bilan xohlagan narsangizni qilishingiz mumkin. Lekin agar ichki Omarchy fayllarini o‘zgartirishni talab qilsangiz, `/usr/share/omarchy` ni tahrirlamang. O‘rniga _Update > Channel > Dev_ orqali dev kanaliga o‘ting. Bu Omarchy’ni `~/omarchy` dagi manba kodining git checkout’iga bog‘laydi, uni ko‘nglingiz tusaganchalik o‘zgartirishingiz mumkin. Bu yerda sizga nima qilishni aytadigan hech kim yo‘q!
