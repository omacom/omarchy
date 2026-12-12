# Neovim

[Neovim](https://neovim.io/) — terminalda ishlaydigan, klaviatura bilan boshqariladigan matn tahrirlovchisi. U yangi oʻrnatishlarda standart tahrirlovchi emas (u [Plain](20-guis.md#plain)), lekin u tayyor holatda nimalar qilish mumkinligini eng yaxshi tarzda koʻrsatish uchun mehr bilan sozlangan toʻliq sozlamaga ega `omarchy-nvim` paketi bilan birga oʻrnatilgan holda keladi. Siz bir qator ham konfiguratsiya yozishingiz shart emas! U Neovim plaginlari va konfiguratsiyalari toʻplami boʻlgan [LazyVim](https://www.lazyvim.org/) asosida qurilgan. U ajoyib.

Neovim — Bill Joy tomonidan 1976-yildayoq yaratilgan [vi tahrirlovchisi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>)ning zamonaviy tatbiqi. Bu kiritish rejimi va buyruq rejimi bir-biridan ajratilgan modal tahrirlovchi boʻlib, nihoyatda chuqur klaviatura buyruqlari toʻplamining hatto kichik bir qismini oʻrganib olsangiz ham, u biroz superkuchga aylanadi. Lekin uni oʻrganish egri chizigʻi ham ancha tik!

## Neovim-ni ishga tushirish

Neovim-ni odatda terminal orqali, ishlamoqchi boʻlgan katalogingizga oʻtib, `n` deb yozish orqali boshqarish eng oson yoʻldir. `n` — sukut boʻyicha joriy katalogni ochadigan `nvim` uchun taxallus. Bitta faylni `n myfile.txt` bilan ochishingiz mumkin.

`Super + Shift + N` standart tahrirlovchingizni ishga tushiradi, bu yangi oʻrnatishlarda Plain hisoblanadi. Uning oʻrniga Neovim ishga tushishi uchun _Setup > Defaults > Editor_ ostida Neovim-ni tanlang.

## vim-ni oʻrganish

Agar siz vim uslubidagi tahrirlashda mutlaqo yangi boʻlsangiz, YouTube-dagi [ThePrimeagen-ning Vim As Your Editor turkumi](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R)ni koʻrib chiqishingizni tavsiya qilaman. U sizga asoslarni oʻrgatadi. Shuni bilingki, koʻproq tanish boʻlgan asosiy tahrirlovchilardan farqli oʻlaroq, vim-da asosiy mahoratga ega boʻlishingiz koʻproq vaqt oladi. Lekin bunga erishganingizdan keyin samara ham kattaroq boʻladi.

Agar siz asosiy vim tilini oʻzlashtirmoqchi boʻlsangiz, men [uch qismli sintaksis](https://world.hey.com/dhh/wonderful-vi-a1d034d3) va oʻsha ajoyib kombinatsiyali harakatlarni qanday bajarish haqida yozganman!

Neovim asosan cheksiz darajada sozlanishi mumkin. Agar chindan ham aqldan ozishni istasangiz, oʻz Neovim konfiguratsiyangizni noldan yaratishingiz mumkin. [Typecraft-dan Neovim-ni noldan sozlash](https://www.youtube.com/watch?v=zHTeCSVAFNY) boʻyicha ajoyib kurs bor. [ThePrimeagen-da ham bittasi bor](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVim asoslari

Men bu qisqa kirishda sizga vim-ni oʻrgatmoqchi emasman, lekin LazyVim-ning bir nechta asoslarini va unda qanday harakatlanishni koʻrsata olaman.

Birinchidan, Neovim-da yetakchi tugma tushunchasi bor. Bu asosan barcha buyruqlarga olib boradigan darvoza. LazyVim uni `Space` qilib belgilagan. Shunchaki uni bosing, bir soniya kuting va siz bir qator variantlar ichki tarzda tushuntirilganini koʻrasiz.

Mana men doim ishlatadigan baʼzi asosiy buyruqlar:

- `Space Space` - Joriy katalogdagi istalgan faylni fuzzy-qidiruv bilan topish.
- `Space S G` - grep yordamida barcha fayllarni oldindan koʻrish bilan qidirish.
- `Space E` - Fayl daraxtini yoqish/oʻchirish.
- `Ctrl + W W` - Fayl daraxtidan tahrirlovchiga va orqaga sakrash.
- `Shift + H` - Ochiq yorliqlar (vim ularni buferlar deb ataydi) orasida chapga oʻtish.
- `Shift + L` - Ochiq yorliqlar orasida oʻngga oʻtish.
- `Space B D` - Yorliqni yopish.
- `Space B O` - Joriydan tashqari barcha boshqa yorliqlarni yopish.
- `Space G G` - Joriy katalogdan suzuvchi panelda LazyGit-ni ishga tushirish.
- `Space U W` - Yumshoq oʻrashni yoqish/oʻchirish.

Fayl daraxtida boʻlganingizda (ochish uchun `Space E`, u yerga oʻtish uchun `Ctrl + W W`), `a` bilan yangi fayl yoki `A` bilan yangi katalog qoʻshishingiz mumkin. Barcha buyruqlarni koʻrish uchun daraxtda boʻlganingizda `?` ni bosing.

Barcha mumkin boʻlgan buyruqlarni [LazyVim Keymaps sahifasi](https://www.lazyvim.org/keymaps)da koʻrishingiz mumkin, yuqoridagilar [hotkeys](10-hotkeys.md#neovim-w-lazyvim) maʼlumotnomasida ham bor.

## Neovim-dan sudo tahrirlari uchun foydalanish

Agar faqat administrator (root) sifatida oʻzgartirishingiz mumkin boʻlgan fayllarni tahrirlashingiz kerak boʻlsa, `sudoedit /etc/sudoers.d/00-sudo-only-file` ni ishga tushiring. U standart tahrirlovchingizni ochadi, shuning uchun uni u yerda barcha plaginlaringiz bilan istasangiz, _Setup > Defaults > Editor_ ostida Neovim-ni belgilang.
