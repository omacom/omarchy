# Shell funksiyalari

Omarchy umumiy vazifalarni soddalashtirish va murakkab parametrli chaqiriqlarni qamrab olish uchun bir qator shell funksiyalari bilan birga keladi.

## Siqish

- `compress [file/dir]`: Fayl/direktoriyadan tar.gz arxivini yaratish.
- `decompress [file.tar.gz]`: tar.gz faylini ochish.

## Disklar

- `iso2sd [image.iso]`: Ko‘rsatilgan iso faylidan foydalanib va diskni interaktiv tarzda tanlab, SD kartada yuklanadigan disk yaratish.
- `format-drive [device] [name]`: Butun diskni bitta exFAT bo‘limi bilan formatlash (bu Windows va macOS’da ham ishlaydi). Mavjud disklarni ko‘rish uchun uni argumentsiz ishga tushiring. Ehtiyot bo‘ling!

## Ishlab chiqish maketlari

tmux uchun tezkor ko‘p panelli ishlab chiqish maketlari:

- `tdl [ai]`: Muharriringiz, AI agenti va terminal bilan Tmux Dev Layout yaratish. Agent taxalluslaridan foydalaning, masalan, opencode uchun `tdl c` yoki Claude Code uchun `tdl cx`, yoki ikkalasini ham ishga tushirish uchun ikkinchi agentni uzating, masalan, `tdl c cx`. Uni chap panelda olish uchun _Setup > Defaults > Editor_ ostida Neovim kabi terminal muharririni o‘rnating; Plain o‘zining alohida oynasida ochiladi.
- `tds`: Neovim, diff kuzatuvi (`hunk diff --watch` orqali), terminal va opencode bilan Tmux Dev Square yaratish. Avval Hunk’ni _Install > CLI_ dan va OpenCode’ni _Install > AI > CLI_ dan o‘rnating.
- `tdlm [ai]`: Joriy direktoriyadagi har bir quyi direktoriya uchun `tdl` oynasini yaratish.
- `tsl [count] [command]`: Panellar to‘rini yaratib, ularning barchasida bir xil buyruqni ishga tushirish (AI agentlari uchun ajoyib).

Xuddi shu maketlar Herdr uchun `hdl`, `hds`, `hdlm` va `hsl` sifatida mavjud.

## Git worktree’lari

- `ga [branch]`: Joriy repozitoriy yonida yangi worktree va branch yaratish va unga o‘tish.
- `gd`: Joriy worktree va uning branch’ini olib tashlash (avval tasdiqlashni so‘raydi).

## Rsync kuzatuvchilari

- `rsw [source] [destination]`: Biror narsa o‘zgarganda manbani manzilga rsync qiladigan fon kuzatuvchisini ishga tushirish. Manzil masofadagi host bo‘lishi mumkin, masalan, `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Barcha faol kuzatuvchilarni ro‘yxatlash.
- `dsw`: Barcha faol kuzatuvchilarni to‘xtatish.

## SSH portlarini yo‘naltirish

Masofadagi mashinaga qarshi localhost xavfsiz-kontekst imtiyozlari bilan veb-ishlab chiqish uchun ideal.

- `fip`: SSH orqali masofadagi hostdan localhost’ga bir yoki bir nechta portni yo‘naltirish.
- `dip`: Yo‘naltirilgan bir yoki bir nechta portni uzish.
- `lip`: Barcha faol SSH port yo‘naltirishlarini ro‘yxatlash.

Masalan, siz `nyc-dev` sifatida kirish mumkin bo‘lgan mashinada `3000` portida dev serverni ishga tushirsangiz, keyin o‘sha portni yo‘naltirish uchun `fip nyc-dev 3000` ni ishga tushirishingiz mumkin, shunda `localhost:3000` aslida `nyc-dev:3000` ga yetib boradi, lekin veb-soketlar yoki shunga o‘xshash narsalarni sinash uchun zarur bo‘lgan xavfsiz kontekstni o‘rnatish uchun SSL sertifikatlariga ehtiyoj sezilmaydi.

## SSH qayta ulanishi

`ssh` ning o‘zi, agar masofadagi tmux, Herdr yoki muharrir terminalni egallab turgan paytda ulanish uzilib qolsa, terminalni tozalaydigan va keyin interaktiv sessiya uzilganda avtomatik ravishda qayta ulanadigan funksiyaga o‘ralgan (Ctrl-C qayta urinish siklini to‘xtatadi).
