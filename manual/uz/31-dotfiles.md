# Dotfayllar

Omarchy asosan `~/.config` ichida joylashgan, dotfayllar deb ataladigan fayllar orqali sozlanadi. Ular sizning o‘zgarishlaringiz uchun sizning fayllaringiz hisoblanadi. `/usr/share/omarchy` ichida joylashgan fayllar Omarchy’ning o‘ziga tegishli, va siz ular bilan aralashmasligingiz kerak. Agar `/usr/share/omarchy` ichidagi biror narsani o‘zgartirishingiz kerak bo‘lsa, buning o‘rniga qiymatni `~/.config` ichida qayta yozishingiz kerak.

Asosiy konfiguratsiyalarni to‘g‘ridan-to‘g‘ri Omarchy menyusidan (`Super + Space`) tahrirlash mumkin, masalan _Sozlash > Klaviatura > Tugma birikmalari_, _Sozlash > Kiritish_ va _Sozlash > Konfiguratsiya > [file]_. Bu usulda qilganingizda, konfiguratsiya tahrirlaridan keyin qayta ishga tushirilishi kerak bo‘lgan har qanday jarayon muharrirni yopganingizdan keyin avtomatik ravishda qayta ishga tushiriladi (yangi o‘rnatishlarda Plain, 4.6 dan oldin o‘rnatilgan mashinalarda Neovim; uni _Sozlash > Standartlar > Muharrir_ orqali o‘zgartiring).

Mana `~/.config` ichidagi asosiy fayllar va ular nimalarni boshqarishi ro‘yxati:

| Fayl | Maqsadi |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Asosiy Hyprland konfiguratsiyasi. Omarchy standartlarini hamda quyidagi qayta yozish fayllaringizni yuklaydi. [Hyprland konfiguratsiyalari haqida ko‘proq bilib oling](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Sizning o‘z tugma birikmalaringiz va standartlarning qayta yozilishlari. |
| `~/.config/hypr/monitors.lua` | Monitor paneli qamrab olmaydigan monitor sozlamalari, masalan burish, qo‘shimcha rejimlar yoki monitorni o‘chiq saqlash. |
| `~/.config/hypr/input.lua` | Klaviatura tartibi, sichqoncha va trekpad sozlamalaringizni boshqaradi. |
| `~/.config/hypr/looknfeel.lua` | Bo‘shliqlar, chegaralar, animatsiyalar va tashqi ko‘rinishning qolgan qismini boshqaradi. |
| `~/.config/hypr/autostart.lua` | Sessiya bilan boshlanadigan qo‘shimcha jarayonlarni boshqaradi. |
| `~/.config/omarchy/shell.json` | Omarchy shell’ini boshqaradi: panel o‘rni, tartibi va vidjetlari, shuningdek ekran saqlovchisi, qulf va bo‘sh turish vaqt cheklovlari. |
| `~/.config/foot/foot.ini` | Terminalingizni boshqaradi (foot standart hisoblanadi). |
| `~/.XCompose` | Tez kirish emoji’laringizni va ism/email avtomatik to‘ldirishingizni belgilaydi. O‘zgarishlar kiritgandan keyin `omarchy-restart-xcompose` buyrug‘ini ishga tushirishni unutmang. |

Agar o‘z sozlamangizni moslashtirish uchun ko‘p o‘zgarishlar kiritsangiz, ushbu barcha dotfayllarning zaxira nusxasini saqlab qo‘yish yaxshi fikr. [Stow — buni qilishning ajoyib usuli](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### O‘z ilovalaringizni sessiya bilan birga ishga tushirish

Agar har safar tizimga kirganingizda biror narsa ishlashini xohlasangiz — sinxronlash demoni, chat ilovasi, o‘z skriptingiz — uni `~/.config/hypr/autostart.lua` ichiga qo‘ying:

```lua
o.launch_on_start("my-service")
```

Bu buyruqni sessiyaning bir qismi sifatida ishga tushiradi, shuning uchun yana tizimdan chiqqaningizda u to‘g‘ri tozalanadi.

### Tizim hodisalarida skriptlarni ishga tushirish

Omarchy bir qator paytlarda hook’larni ishga tushiradi, va siz ularga o‘z skriptlaringizni ulashingiz mumkin. Ular `~/.config/omarchy/hooks/<event>.d/` ichida joylashgan, har bir hodisa uchun bitta katalog, va hodisa sodir bo‘lganda u yerdagi `.sample` bilan tugamaydigan har bir fayl bash bilan ishga tushadi:

| Hodisa | Qachon ishga tushadi |
| ----- | ------------ |
| `post-boot` | Ish stoli ishga tushgandan so‘ng darhol |
| `post-update` | `omarchy update` oxiriga yaqin, paketlar, migratsiyalar va xizmatlar qayta ishga tushirilgandan keyin, mise vositalari yangilanishidan oldin |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket konfiguratsiyasini qayta sinxronlashtirgandan keyin, paketlarni yangilashidan oldin; kanal almashinuvi uni o‘sha yangilash bosqichining o‘zida ishga tushiradi |
| `theme-set` | Mavzu o‘zgargandan keyin (mavzu nomi `$1` da) |
| `font-set` | Shrift o‘zgargandan keyin (shrift nomi `$1` da) |
| `battery-low` | Batareya quvvati kam qolganda (foiz `$1` da) |

`pre-refresh-pacman` hook’i maxsus repozitoriylar yoki `IgnorePkg` qatorlari tegishli bo‘lgan joydir, chunki u paket tranzaksiyasidan oldin ishga tushadi. Ikkalasi ham sizning foydalanuvchingiz sifatida ishga tushadi. `post-update` `omarchy update`’ning sudo ruxsati hali yangi bo‘lgan paytda ishga tushadi, shuning uchun `sudo` ishlatadigan hook parolingizni yana so‘ramaydi; `pre-refresh-pacman` `omarchy refresh pacman` o‘zi sudo’dan foydalanganidan so‘ng darhol ishga tushadi.

Ushbu kataloglarning har birida allaqachon hook shaklini ko‘rsatadigan `.sample` fayli bor — uni ishga solish uchun nomidan `.sample` qismini olib tashlang. Boshqa joyda yozgan skriptingizni o‘rnatish uchun `omarchy hook install post-boot ~/my-hook` buyrug‘idan foydalaning, u uni nusxalab kiritadi va bajariladigan qiladi.

### Menyuga o‘z yozuvlaringizni qo‘shish

Omarchy menyusini (`Super + Space`) `~/.config/omarchy/extensions/omarchy-menu.jsonc` faylini tahrirlash orqali o‘z qatorlaringiz bilan kengaytirish mumkin. Yozuvlar nuqtali id bo‘yicha kalitlanadi, va aynan id ularni daraxtda joylashtiradi, shuning uchun `personal` ildiz menyuda ko‘rinadi va `personal.notes` uning ichida ko‘rinadi:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mavjud id’ni qayta ishlatsangiz, yangi qator qo‘shish o‘rniga o‘sha qatorni qayta yozasiz. Fayl barcha mavjud maydonlar izohlar sifatida hujjatlashtirilgan holda yetkaziladi.

### O‘z shell eksportlaringiz, funksiyalaringiz va aliaslaringizni qo‘shish

Omarchy bir qator ergonomik aliaslar va foydali funksiyalar bilan yetkaziladi, lekin o‘zingiznikini qo‘shishni xohlashingiz juda keng tarqalgan. Aliaslar, funksiyalar va eksportlarni `~/.bashrc` ichiga qo‘shishingiz kerak. Bu fayl yangilanishlarda qayta yozilmaydi. Agar Omarchy standartlaridan birortasini o‘zgartirmoqchi bo‘lsangiz, ularni ham bu yerga xavfsiz qo‘shishingiz mumkin.

### Ish stoli uchun muhit o‘zgaruvchilarini o‘rnatish

Ish stoli sessiyasi eksportlari `~/.config/uwsm/env.d/` ichiga tegishli. Bu fayllar ish stolingiz ishga tushishidan oldin ishlaydi, shuning uchun shell xatosi sizni kirish ekraniga qaytarib yuborishi mumkin. Ularni tahrirlash paytida ishlaydigan terminalni ochiq saqlang. Qayta yozishni o‘chirish uchun uni `env.d` dan tashqariga ko‘chiring. Agar o‘zgarish kirishga to‘sqinlik qilsa, [kirishni tiklash](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) bo‘limiga qarang.

### Omarchy ichki fayllarini o‘zgartirish

Qarang, bu sizning kompyuteringiz. U bilan xohlagan narsangizni qilishingiz mumkin, lekin `/usr/share/omarchy` ichidagi fayllarni to‘g‘ridan-to‘g‘ri o‘zgartirishingizni maslahat bermayman. Ular Omarchy pacman paketiga tegishli, shuning uchun o‘zgarishlaringiz keyingi yangilanishda shunchaki qayta yoziladi. Buning o‘rniga yoqtirmagan standart qiymatlaringizni `~/.config/*` papkasi ichida qayta yozganingiz ma’qul.

Bu usulda deyarli hamma narsani, masalan standart tugma birikmalarini, o‘zgartirishingiz mumkin. Shunchaki `~/.config/hypr/bindings.lua` faylini tahrirlab, masalan [Obsidian](https://obsidian.md/) ni [Joplin](https://joplinapp.org/) bilan almashtiring (`omarchy-pkg-add joplin-bin` bilan o‘rnating):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` mavjud birikmani o‘zining o‘rnini bosuvchisini qo‘shishdan oldin olib tashlaydi. U `o.bind` bilan bir xil argumentlarni oladi, jumladan ishga tushirish yordamchilari va birikma parametrlarini. Birikma qo‘shish uchun `o.bind` dan, uni almashtirmasdan olib tashlash uchun esa `hl.unbind` dan foydalaning.

Agar Omarchy ichki fayllarini buzib o‘ynashda qat’iy bo‘lsangiz, _Yangilash > Kanal > Dev_ orqali dev kanaliga o‘ting. Bu Omarchy’ni `~/omarchy` ichidagi manba kodining git nusxasiga bog‘laydi, uni ko‘nglingiz to‘lguncha o‘zgartirishingiz mumkin. Bu yerda sizga nima qilishni aytadigan hech kim yo‘q!

### Har qanday o‘zgarishlarni tiklash

Agar konfiguratsiyalarni chalkashtirib yuborsangiz, ularni har doim Omarchy menyusidagi _Yangilash > Konfiguratsiya_ orqali standartlarga qaytarishingiz mumkin. Yoki hammasini tiklash uchun `omarchy reinstall configs` buyrug‘ini ishga tushiring.
