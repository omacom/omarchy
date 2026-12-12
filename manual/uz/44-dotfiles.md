# Konfiguratsiya fayllari (Dotfiles)

Omarchy haqidagi deyarli hamma narsa oddiy matn fayllarida sozlangan, va sozlamangizni o'zgartirish ulardan birini tahrirlash degani. Linuxda bular dotfiles deb ataladi, chunki ular nomi nuqta bilan boshlanadigan yashirin papkalarda joylashgan. Bilish kerak bo'lgan ikkita joy bor:

- `~/.config` sizning fayllaringizni, sizning o'zgartirishlaringiz uchun saqlaydi. Yangilanishlar ularga tegmaydi, yangilanish konfiguratsiyani asl holatiga qaytarishi shart bo'lgan kamdan-kam holatlar bundan mustasno, va unda sizning versiyangiz uning yonida `.bak.<timestamp>` fayli sifatida saqlanib qoladi.
- `/usr/share/omarchy` Omarchy'ning o'z standartlarini saqlaydi. Bularni tahrirlamang: ular Omarchy paketiga tegishli, shuning uchun o'zgartirishlaringiz keyingi yangilanishda shunchaki ustidan yozib yuboriladi. Standart qiymatni o'zgartirish uchun, o'rniga uning qiymatini `~/.config` da qayta belgilang.

Eng oson kirish yo'li Omarchy menyusi (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ va _Setup > Config > [file]_ asosiy konfiguratsiyalarni muharriringizda ochadi (yangi o'rnatishlarda Plain, 4.6 dan oldin o'rnatilgan mashinalarda Neovim; uni _Setup > Defaults > Editor_ ostida o'zgartiring). Faylni shu usulda tahrirlaganingizda, qayta ishga tushirish kerak bo'lgan har qanday narsa muharrirni yopganingizda siz uchun qayta ishga tushiriladi.

### Asosiy fayllar

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Asosiy Hyprland konfiguratsiyasi. Omarchy standartlarini va quyidagi qayta belgilash fayllaringizni yuklaydi. [Hyprland konfiguratsiyalari haqida ko'proq bilib oling](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | O'z tezkor tugmalaringiz va standart qiymatlarni qayta belgilashlaringiz. |
| `~/.config/hypr/monitors.lua` | Monitor paneli qamrab olmaydigan monitor sozlamalari, masalan, aylantirish, qo'shimcha rejimlar yoki monitorni o'chirilgan holda saqlash. |
| `~/.config/hypr/input.lua` | Klaviatura tartibi, sichqoncha va trekpad sozlamalaringizni boshqaradi. |
| `~/.config/hypr/looknfeel.lua` | Bo'shliqlar, hoshiyalar, animatsiyalar va qolgan ko'rinishni boshqaradi. |
| `~/.config/hypr/autostart.lua` | Seans bilan ishga tushiriladigan qo'shimcha jarayonlarni boshqaradi. |
| `~/.config/omarchy/shell.json` | Omarchy qobig'ini boshqaradi: panel joylashuvi, tartibi va vidjetlari, shuningdek ekran saqlovchisi, qulf va bekor turish vaqtlarini. |
| `~/.config/foot/foot.ini` | Terminalingizni boshqaradi (standart sifatida foot). |
| `~/.XCompose` | Tezkor emoji va ism/email avtoto'ldirishni belgilaydi. O'zgartirishlar kiritgandan keyin `omarchy restart xcompose` ni ishga tushirishni unutmang. |

Agar o'z sozlamangizni nozik sozlash uchun ko'p o'zgartirishlar kiritib qo'ysangiz, barcha ushbu dotfiles larni zaxiralab qo'yish yaxshi fikr. [Stow buning ajoyib usuli](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Standartlarga qaytarish

Agar konfiguratsiyangizni chalkashtirib yuborsangiz, yengildan keskingacha uch darajadagi bekor qilish bor:

| What | How | What it does |
| --- | --- | --- |
| Bitta konfiguratsiya | Omarchy menyusida _Update > Config_ | Tanlagan konfiguratsiyangizni Omarchy standarti holatiga qaytaradi |
| Barcha konfiguratsiyalar | `omarchy reinstall configs` | Har bir konfiguratsiyani standart holatga qaytaradi |
| Konfiguratsiyalar va paketlar | `omarchy reinstall` | Barcha standart Omarchy paketlarini qayta o'rnatadi, sizni barqaror kanalga o'tkazadi (Apple Silicon da edge), juda yangi bo'lgan har qanday paketlarni eski versiyaga tushiradi va barcha konfiguratsiya fayllarini qayta tiklaydi |

Uchalasi ham qayta tiklaydigan konfiguratsiyalarga kiritgan o'zgartirishlaringiz ustidan yozadi, shuning uchun saqlab qolmoqchi bo'lgan narsangizni avval nusxalab oling.

Agar muammo o'z tahrirlaringizdan emas, yangilanishdan kelib chiqqan bo'lsa, o'rniga [oniy nusxaga qayting](48-system-snapshots.md).

### Tezkor tugmani o'zgartirish

`~/.config` dan deyarli har bir standartni, masalan, standart tezkor tugmalarni o'zgartirishingiz mumkin. Masalan, [Obsidian](https://obsidian.md/) ni [Joplin](https://joplinapp.org/) ga almashtirish uchun `~/.config/hypr/bindings.lua` ni tahrirlang (`omarchy pkg add joplin-bin` bilan o'rnating):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` mavjud bog'lanishni olib tashlab, keyin uning o'rnini bosuvchisini qo'shadi. U `o.bind` bilan bir xil argumentlarni oladi, jumladan ishga tushirish yordamchilari va bog'lanish parametrlarini. Bog'lanish qo'shish uchun `o.bind` dan, almashtirmasdan olib tashlash uchun `hl.unbind` dan foydalaning.

### O'z ilovalaringizni seans bilan ishga tushirish

Har safar tizimga kirganingizda biror narsa ishlashini istasangiz, masalan, sinxronlash demoni, chat ilovasi yoki o'z skriptingiz, uni `~/.config/hypr/autostart.lua` ga qo'ying:

```lua
o.launch_on_start("my-service")
```

Bu buyruqni seansning bir qismi sifatida ishga tushiradi, shuning uchun yana tizimdan chiqqaningizda u to'g'ri tozalanadi.

### O'z qobiq eksportlaringiz, funksiyalaringiz va aliaslaringizni qo'shish

Omarchy bir talay ergonomik aliaslar va foydali funksiyalar bilan keladi, lekin o'zingiznikini qo'shishni istash juda odatiy hol. Aliaslar, funksiyalar va eksportlarni `~/.bashrc` ga qo'shing. Bu fayl yangilanishlarda ustidan yozilmaydi. Omarchy standartlaridan biror birini o'zgartirmoqchi bo'lsangiz, buni shu yerda ham xavfsiz qilishingiz mumkin.

### Ish stoli uchun muhit o'zgaruvchilarini sozlash

Butun ish stoli ko'rishi kerak bo'lgan o'zgaruvchilar, faqat terminalingiz emas, `~/.config/uwsm/env.d/` ostidagi fayllarga tegishli (UWSM — ish stolini ishga tushiradigan seans menejeri). Bu fayllar ish stolingiz ishga tushishidan oldin ishlaydi, shuning uchun ulardan biridagi qobiq xatosi sizni kirish ekraniga qaytarib yuborishi mumkin. Ularni tahrirlayotganda ishlaydigan terminalni ochiq saqlang. Qayta belgilashni o'chirish uchun uni `env.d` dan tashqariga ko'chiring. Agar o'zgartirish kirishga to'sqinlik qilsa, [kirishni tiklash](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ga qarang.

### O'z menyu elementlaringizni qo'shish

Omarchy menyusini (`Super + Space`) `~/.config/omarchy/extensions/omarchy-menu.jsonc` ni tahrirlash orqali o'z qatorlaringiz bilan kengaytirish mumkin. Elementlar nuqtali id bilan belgilanadi va aynan shu id ularni daraxtda joylashtiradi, shuning uchun `personal` ildiz menyuda ko'rinadi va `personal.notes` uning ichida ko'rinadi:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mavjud id ni qayta ishlating va yangi qator qo'shish o'rniga o'sha qatorni qayta belgilaysiz. Fayl barcha mavjud maydonlar izohlar sifatida hujjatlashtirilgan holda keladi.

### Tizim hodisalarida skriptlarni ishga tushirish

Omarchy bir nechta paytlarda hook larni ishga tushiradi va siz ularga o'z skriptlaringizni ulashingiz mumkin. Ular `~/.config/omarchy/hooks/<event>.d/` da joylashgan, har bir hodisa uchun bitta katalog, va hodisa sodir bo'lganda u yerdagi `.sample` bilan tugamaydigan har bir fayl bash bilan, sizning foydalanuvchingiz sifatida ishlaydi:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Ish stoli ishga tushgandan so'ng darhol |
| `post-update` | `omarchy update` oxiriga yaqin, paketlar, migratsiyalar va xizmatlarni qayta ishga tushirishdan keyin, mise vositalari yangilanishidan oldin |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket konfiguratsiyasini qayta sinxronlagandan keyin, paketlarni yangilashdan oldin; kanal almashinuvi uni o'sha yangilash bosqichida ishga tushiradi |
| `theme-set` | Mavzu o'zgargandan keyin (mavzu nomi `$1` da) |
| `font-set` | Shrift o'zgargandan keyin (shrift nomi `$1` da) |
| `battery-low` | Batareya kam qolganda (foiz `$1` da) |

Ushbu kataloglarning har birida allaqachon hook shaklini ko'rsatadigan `.sample` fayli bor. Uni ishga tushirish uchun nomdan `.sample` ni olib tashlang. Boshqa joyda yozgan skriptingizni o'rnatish uchun `omarchy hook install post-boot ~/my-hook` dan foydalaning, u uni nusxalaydi va bajariladigan qiladi.

Paket hook lari uchun ikkita eslatma:

- `pre-refresh-pacman` — maxsus repozitoriylar yoki `IgnorePkg` qatorlari tegishli bo'lgan joy, chunki u paket tranzaksiyasidan oldin ishlaydi.
- `sudo` dan foydalanadigan hook parolingizni yana so'ramaydi: `post-update` `omarchy update` ning sudo avtorizatsiyasi hali yangi bo'lganda ishlaydi, va `pre-refresh-pacman` `omarchy refresh pacman` sudo dan foydalanib bo'lgandan so'ng darhol ishlaydi.

### Omarchy'ning o'zini o'zgartirib chiqish

Qarang, bu sizning kompyuteringiz. U bilan xohlaganingizni qilishingiz mumkin. Lekin ichki Omarchy fayllarini o'zgartirishni talab qilib turib olsangiz, `/usr/share/omarchy` ni tahrirlamang. O'rniga _Update > Channel > Dev_ orqali dev kanaliga o'ting. Bu Omarchy'ni `~/omarchy` dagi manba kodining git nusxasiga bog'laydi, uni ko'nglingiz tusaganchalik o'zgartirishga erkinsiz. Bu yerda sizga nima qilishni aytadigan hech kim yo'q!
