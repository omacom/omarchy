# Shell funksiyalari

Omarchy bir qator shell funksiyalari bilan birga keladi: terminalda teradigan qisqa buyruqlar bo'lib, ular umumiy vazifalarni soddalashtiradi va chalkash parametrli chaqiruvlarni o'rab beradi.

## Siqish

- `compress [file/dir]`: Fayl/katalogdan tar.gz arxiv yaratish.
- `decompress [file.tar.gz]`: tar.gz faylni ochish.

## Disklar

- `iso2sd [image.iso]`: Ko'rsatilgan iso fayl yordamida va diskni interaktiv tanlab, SD kartada yuklanadigan disk yaratish.
- `format-drive [device] [name]`: Butun diskni bitta exFAT bo'limi bilan formatlash (bu Windows va macOS da ham ishlaydi). Mavjud disklarni ko'rish uchun uni argumentsiz ishga tushiring. Ehtiyot bo'ling!

## Ishlab chiqish joylashuvlari

Tmux uchun bir zumda ko'p panelli ishlab chiqish joylashuvlari. Har biri qanday ko'rinishini [Tmux joylashuv funksiyalari](25-terminal.md#tmux-layout-functions) bo'limida ko'ring.

- `tdl [ai]`: Muharriringiz, AI agenti va terminal bilan Tmux Dev Layout yaratish. Agent taxalluslaridan foydalaning, masalan opencode uchun `tdl c` yoki Claude Code uchun `tdl cx`, yoki ikkalasini ham ishga tushirish uchun ikkinchi agentni bering, masalan `tdl c cx`. Uni chap panelda olish uchun _Setup > Defaults > Editor_ ostida Neovim kabi terminal muharririni o'rnating; Plain o'z oynasida ochiladi.
- `tds`: Neovim, diff kuzatuvi (`hunk diff --watch` orqali), terminal va opencode bilan Tmux Dev Square yaratish. Avval Hunk ni _Install > CLI_ dan va OpenCode ni _Install > AI > CLI_ dan o'rnating.
- `tdlm [ai]`: Joriy katalogdagi har bir ichki katalog uchun `tdl` oynasi yaratish.
- `tsl [count] [command]`: Panellar to'dasini panjara shaklida joylashtirib yaratish, ularning barchasi bitta buyruqni ishga tushiradi (AI agentlar uchun ajoyib).

Xuddi shu joylashuvlar [Herdr](29-tuis.md#herdr) uchun `hdl`, `hds`, `hdlm` va `hsl` sifatida mavjud.

## Git worktree'lar

Worktree — bu xuddi shu repozitoriyning o'z katalogidagi ikkinchi checkout'i, shuning uchun bir vaqtning o'zida ikkita branch da ishlashingiz mumkin.

- `ga [branch]`: Joriy repozitoriy yonida yangi worktree va branch yaratish va unga o'tish.
- `gd`: Joriy worktree va uning branch'ini o'chirish (avval tasdiqlashni so'raydi).

## Rsync kuzatuvchilari

- `rsw [source] [destination]`: Biror narsa o'zgarganda manbani manzilga rsync qiladigan fon kuzatuvchisini ishga tushirish. Manzil masofaviy host bo'lishi mumkin, masalan `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Barcha faol kuzatuvchilarni ro'yxatlash.
- `dsw`: Barcha faol kuzatuvchilarni to'xtatish.

## SSH port yo'naltirish

Masofaviy mashinaga qarshi localhost xavfsiz kontekst imtiyozlari bilan veb-ishlab chiqish qilish uchun ideal.

- `fip`: Bir yoki bir nechta portni masofaviy hostdan SSH orqali localhost ga yo'naltirish.
- `dip`: Bir yoki bir nechta yo'naltirilgan portni uzish.
- `lip`: Barcha faol SSH port yo'naltirishlarini ro'yxatlash.

Aytaylik, `nyc-dev` sifatida kirish mumkin bo'lgan mashinada `3000` portida dev server ishga tushirasiz, keyin o'sha portni yo'naltirish uchun `fip nyc-dev 3000` ni ishga tushirishingiz mumkin, shunda `localhost:3000` aslida `nyc-dev:3000` ga yetib boradi, lekin veb-soketlar yoki shunga o'xshash narsalarni test qilish uchun kerakli xavfsiz kontekstni o'rnatish uchun SSL sertifikatlariga ehtiyoj sezilmaydi.

## SSH qayta ulanishi

`ssh` ning o'zi funksiyaga o'ralgan bo'lib, agar masofaviy Tmux, Herdr yoki muharrir terminalni egallab turgan paytda ulanish uzilsa, terminalni tozalaydi, keyin interaktiv sessiya uzilganda avtomatik qayta ulanadi (`Ctrl + C` qayta urinish siklini to'xtatadi).
