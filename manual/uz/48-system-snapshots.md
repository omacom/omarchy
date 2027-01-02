# Tizim suratlari

Surat — bu biror narsa buzilganda qayta yuklab kirishingiz mumkin bo'lgan, tizimingizning saqlangan nusxasi. Omarchy har bir yangilanishdan oldin avtomatik ravishda bitta surat oladi, shuning uchun yomon yangilanishni bekor qilish hech qachon qayta ishga tushirishdan ortiq masofada bo'lmaydi. `omarchy snapshot create` bilan istalgan vaqtda o'zingiz ham surat olishingiz mumkin.

Surat o'z fayllaringizni emas, tizimni qamrab oladi. U ildiz fayl tizimini qaytaradi — operatsion tizim va uning paketlari joylashgan joyni — lekin `/home` ni emas. Shuning uchun u buzilgan tizim yangilanishi uchun davo, yo'qolgan shaxsiy fayllarni tiklash usuli emas. Ular uchun o'z zaxirangiz kerak: qarang: [suratlar zaxira nusxalar emas](#snapshots-are-not-backups).

## Sizda qaysi bootloader bor?

Bootloader — bu mashina yoqilganda Omarchy ni ishga tushiradigan kichik dastur, suratlar yuklanish paytida ro'yxatga olinadigan joy ham o'sha. Omarchy ikkitasidan birini ishlatadi va qadamlar farq qiladi. Qaysi biri sizda ekanini ko'rish uchun `omarchy boot backend` ni ishga tushiring:

| Chop etadi | Sizda bor | Qayerda uchraydi |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Yangi UEFI o'rnatmalarida |
| `limine` | Limine | Eski o'rnatmalarda, BIOS mashinalarida va Intel Mac larda |

## systemd-boot bilan

1. **Suratni yuklang.** Omarchy menyusida (`Super + Space`) _Tizim > Suratlar_ ni tanlang va yuklab kirmoqchi bo'lgan suratni tanlang. Mashina bir marta o'shanga qayta ishga tushadi. Agar tizim bunga yetarlicha ishga tushmasa, mashina ishga tushayotganda yuklanish menyusini ko'rish uchun `Space` ni bosib turing, u yerda har bir surat eng yangisidan boshlab Omarchy versiyasi va sanasi bilan ro'yxatlanadi.
2. **Sinab ko'ring.** Surat ustida vaqtinchalik qatlam bilan yuklanadi, shuning uchun undan odatdagidek foydalanishingiz mumkin, lekin qilgan har qanday o'zgarishingiz keyingi qayta yuklanishda yo'qoladi.
3. **Uni tizimingiz qiling.** Tizimga kirganingizda paydo bo'ladigan bildirishnomani bosing, _Tizim > Suratlar > Ushbu suratni tiklash_ ni tanlang yoki `omarchy snapshot restore` ni ishga tushiring. Tiklash mashina qayta ishga tushayotganda sodir bo'ladi.

Tiklashdan oldingi holatdagi tizim yuklanish menyusida _Tiklashdan oldingi_ sifatida qoladi, va `omarchy snapshot restore backup` uni qaytaradi.

Terminaldan:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy snapshot list` | Yuklashingiz mumkin bo'lgan suratlarni ro'yxatlaydi |
| `omarchy snapshot boot 12` | 12-suratga bir marta qayta ishga tushadi |
| `omarchy snapshot restore 12` | Keyingi qayta ishga tushirishda 12-suratni tizim qiladi |
| `omarchy snapshot restore --cancel` | O'sha qayta ishga tushirishdan oldin fikringizni o'zgartiradi |

## Limine bilan

1. **Yuklanish menyusini oching.** U sukut bo'yicha yashirin turadi, shuning uchun uni chiqarish uchun Limine ishga tushishi bilanoq istalgan tugmani bosing.
2. **Suratni yuklang.** Sana va versiyaga qarab yuklab kirmoqchi bo'lgan suratni tanlang. Surat olingan paytdagi Omarchy versiyasi pastki chap burchakda ko'rsatiladi.

   ![Limine yuklanish menyusi, Omarchy ostida sanalangan suratlar ro'yxati bilan](images/snapshots-bootloader.webp)

3. **Uni tizimingiz qiling.** Tizimga kirganingizdan so'ng, yuklanadigan suratda ekaningizni aytadigan bildirishnoma chiqadi. Tiklashni boshlash uchun uni bosing yoki `omarchy snapshot restore` ni ishga tushiring.

   ![Suratda ekaningiz va qayta yuklashdan oldin uni tiklashingiz kerakligini aytadigan bildirishnoma](images/snapshots-restore.webp)

Limine o'rnatmasi _Sozlash > Xavfsizlik > Secure Boot_ ni ishga tushirganingizda systemd-boot ga ko'chadi (qarang: [Secure Boot](49-security.md#secure-boot)). Bu ko'chishni bekor qilib bo'lmaydi va u oldin olingan suratlarni o'chiradi, shuning uchun avval ulardan hech biri kerak emasligiga ishonch hosil qiling.

## Tiklash nimalarga tegmaydi

`/home` orqaga qaytarilmagani uchun, tiklashdan keyin ikki narsa sizni ajablantirishi mumkin:

- **`~/.config` katalogingiz o'z holicha qoladi.** Agar konfiguratsiya fayllarini yangiroq formatda saqlaydigan kutubxona yoki ilovaning oldingi versiyasiga qaytayotgan bo'lsangiz, buni qo'lda to'g'rilashingizga to'g'ri keladi.
- **Qaysi migratsiyalar bajarilgani haqidagi Omarchy yozuvi ham saqlanib qoladi.** U uy katalogingizda yashaydi, shuning uchun surat olingandan keyin bajarilgan migratsiyalar, ildiz fayl tizimiga qilgan o'zgarishlari orqaga qaytarilgan bo'lsa ham, bajarilgan deb belgilanganicha qoladi va keyingi `omarchy update` ularni yana bajarmaydi. Shuning uchun tiklashdan keyin yana yangilasangiz va oldingi yangilanish sozlagan narsa hali ham yo'q bo'lsa, sababi katta ehtimol bilan shu.

## Suratlar zaxira nusxalar emas

Suratlar ishlaringizni emas, tizimni himoya qiladi. Ular uy katalogingizni o'z ichiga olmaydi va hamma narsa bilan bitta diskda yashaydi, shuning uchun ular o'chirgan faylingizni qaytara olmaydi va disk ishdan chiqsa yoki noutbuk o'g'irlansa, ular ham yo'qoladi. Omarchy fayllaringizni siz uchun zaxiralamaydi. Usulni tanlab, uni o'zingiz sozlashingiz kerak.

Saqlab qolishga arziydigan narsalarning hammasi uy katalogingizda: hujjatlaringiz, rasmlaringiz va loyihalaringiz, `~/.config` dagi sozlamalaringiz va `~/.ssh` dagi kalitlaringiz. Ikkinchi nusxani saqlashning uchta oson usuli:

- **Bulutga sinxronlang.** _O'rnatish > Xizmat > Dropbox_ bilan Dropbox ni o'rnating va hujjatlaringizni uning papkasida saqlang. Qarang: [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md).
- **Tashqi diskka nusxalang.** Uni ulang va Files da qayerda paydo bo'lishini tekshiring. Agar u `/run/media/$USER/Backup` ga ulansa, `rsync -a ~/ "/run/media/$USER/Backup/home/"` ni ishga tushiring. Keyingi ishga tushirishlar o'zgargan fayllarni nusxalaydi va noutbukdan o'chirgan fayllaringizni saqlab qoladi. SSH kalitlari kabi maxfiy fayllarni nusxalayotgan bo'lsangiz, shifrlangan diskdan foydalaning.
- **Boshqa mashinaga nusxalang.** Xuddi shu `rsync` SSH orqali ham ishlaydi: `rsync -a ~/Work/ nas:Work/`. Ishlayotganingizda doimiy aks ettirilishini xohlagan papka uchun [qobiq funksiyalari](28-shell-functions.md) dagi `rsw` ga qarang.

Kod git remote ga yuborilganda eng xavfsiz. Qaysi sozlamalar fayllari siz saqlashingiz kerak bo'lgan fayllar ekani uchun [dotfiles](44-dotfiles.md) ga qarang.

Qaysini tanlasangiz ham, noutbuk bilan bitta sumkada turgan zaxira yuz berishi mumkin bo'lgan holatlarning faqat yarmini qamrab oladi.
