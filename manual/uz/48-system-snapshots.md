# Tizim snapshotlari

Snapshot — bu nimadir buzilganda qayta yuklab kirishingiz mumkin bo'lgan, saqlangan tizim nusxasi. Omarchy har bir yangilanishdan oldin avtomatik ravishda bittasini oladi, shuning uchun yomon yangilanishni bekor qilish har doim bitta qayta ishga tushirish bilan hal bo'ladi. `omarchy snapshot create` bilan istalgan vaqtda o'zingiz ham olishingiz mumkin.

Snapshot shaxsiy fayllaringizni emas, tizimni qamrab oladi. U operatsion tizim va uning paketlari joylashgan ildiz fayl tizimini qaytaradi, lekin `/home` ni qaytarmaydi. Demak, bu buzilgan tizim yangilanishini tuzatish uchun, yo'qolgan shaxsiy fayllarni tiklash uchun emas. Ular uchun o'zingizning zaxira nusxangiz kerak: qarang [snapshotlar zaxira nusxalar emas](#snapshots-are-not-backups).

## Sizda qaysi bootloader bor?

Bootloader — bu mashina yoqilganda Omarchy ni ishga tushiradigan kichik dastur, snapshotlar yuklanish vaqtida ro'yxatlanadigan joy ham aynan shu. Omarchy ikkitasidan birini ishlatadi va qadamlar farq qiladi. Qaysi biri sizda ekanini bilish uchun `omarchy boot backend` ni ishga tushiring:

| U chop etadi | Sizda bor | Quyidagilarda uchraydi |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Yangi UEFI o'rnatishlar |
| `limine` | Limine | Eski o'rnatishlar, BIOS mashinalar va Intel Mac'lar |

## systemd-boot bilan

1. **Snapshotni yuklang.** Omarchy menyusida (`Super + Space`) _System > Snapshots_ ni tanlang va yuklab kirmoqchi bo'lgan snapshottingizni tanlang. Mashina bir marta unga qayta yuklanadi. Agar tizim buning uchun yetarlicha ishga tushmasa, mashina ishga tushayotganda yuklanish menyusini ko'rish uchun `Space` ni bosib turing, u yerda har bir snapshot eng yangisi birinchi bo'lib, Omarchy versiyasi va sanasi bilan ro'yxatlanadi.
2. **Sinab ko'ring.** Snapshot ustida vaqtinchalik qatlam bilan yuklanadi, shuning uchun undan odatdagidek foydalanishingiz mumkin, lekin qilgan har qanday o'zgarishingiz keyingi qayta yuklanishda yo'qoladi.
3. **Uni tizimingizga aylantiring.** Kirganingizda paydo bo'ladigan bildirishnomani bosing, _System > Snapshots > Restore This Snapshot_ ni tanlang yoki `omarchy snapshot restore` ni ishga tushiring. Tiklash mashina qayta ishga tushayotganda amalga oshadi.

Tiklashdan oldingi tizim yuklanish menyusida _Before restore_ sifatida qoladi va `omarchy snapshot restore backup` uni qaytaradi.

Terminaldan:

| Buyruq | U nima qiladi |
| --- | --- |
| `omarchy snapshot list` | Yuklab kirishingiz mumkin bo'lgan snapshotlarni ro'yxatlaydi |
| `omarchy snapshot boot 12` | Bir marta 12-snapshotga qayta yuklanadi |
| `omarchy snapshot restore 12` | Keyingi qayta yuklanishda 12-snapshotni tizimga aylantiradi |
| `omarchy snapshot restore --cancel` | O'sha qayta yuklanishdan oldin fikringizni o'zgartiradi |

## Limine bilan

1. **Yuklanish menyusini oching.** U sukut bo'yicha yashirin qoladi, shuning uchun Limine ishga tushishi bilanoq uni chiqarish uchun istalgan tugmani bosing.
2. **Snapshotni yuklang.** Sana va versiya asosida yuklab kirmoqchi bo'lgan snapshottingizni tanlang. Snapshot vaqtidagi Omarchy versiyasi pastki chap burchakda ko'rsatiladi.

![Limine yuklanish menyusi, Omarchy ostida sanali snapshotlar ro'yxati bilan](images/snapshots-bootloader.webp)

3. **Uni tizimingizga aylantiring.** Kirganingizdan so'ng, yuklab kiriladigan snapshotda ekaningizni aytadigan bildirishnoma paydo bo'ladi. Tiklashni boshlash uchun uni bosing yoki `omarchy snapshot restore` ni ishga tushiring.

![Snapshotda ekaningizni va qayta yuklashdan oldin uni tiklashingiz kerakligini aytadigan bildirishnoma](images/snapshots-restore.webp)

Limine o'rnatilishi _Setup > Security > Secure Boot_ ni ishga tushirganingizda systemd-boot ga o'tadi (qarang [Secure Boot](49-security.md#secure-boot)). Bu o'tishni bekor qilib bo'lmaydi va u ungacha olingan snapshotlarni o'chiradi, shuning uchun avval ularning hech biri sizga kerak emasligiga ishonch hosil qiling.

## Tiklash tegmaydigan narsalar

`/home` orqaga qaytarilmagani uchun, tiklashdan keyin ikkita narsa sizni hayron qoldirishi mumkin:

- **`~/.config` katalogingiz o'z holicha qoladi.** Agar konfiguratsiya fayllarini yangiroq formatda saqlaydigan kutubxona yoki ilovaning eskiroq versiyasiga qaytsangiz, buni qo'lda hal qilishingizga to'g'ri keladi.
- **Qaysi migratsiyalar bajarilgani haqidagi Omarchy yozuvi ham saqlanib qoladi.** U sizning home katalogingizda yashaydi, shuning uchun snapshot olingandan keyin bajarilgan migratsiyalar, ularning ildiz fayl tizimiga qilgan o'zgarishlari orqaga qaytarilganiga qaramay, bajarilgan deb belgilanganicha qoladi va keyingi `omarchy update` ularni yana bajarmaydi. Demak, tiklashdan keyin yana yangilasangiz va avvalgi yangilanish o'rnatgan nimadir hali ham yetishmayotgan bo'lsa, ehtimoliy sabab aynan shu.

## Snapshotlar zaxira nusxalar emas

Snapshotlar ishlaringizni emas, tizimni himoya qiladi. Ular home katalogingizni o'z ichiga olmaydi va hamma narsa bilan bitta diskda yashaydi, shuning uchun ular o'chirilgan faylni qaytara olmaydi va disk o'lsa yoki noutbuk o'g'irlansa, ular yo'q bo'ladi. Omarchy fayllaringizni siz uchun zaxiralamaydi. Bitta usulni tanlab, uni sozlashingiz kerak.

Saqlashga arziydigan narsalarning hammasi home katalogingizda: hujjatlaringiz, rasmlaringiz va loyihalaringiz, `~/.config` dagi sozlamalaringiz va `~/.ssh` dagi kalitlaringiz. Ikkinchi nusxani saqlashning uchta oson usuli:

- **Bulutga sinxronlang.** _Install > Service > Dropbox_ bilan Dropbox ni o'rnating va hujjatlaringizni uning papkasida saqlang. Qarang [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md).
- **Tashqi diskka nusxalang.** Uni ulang va Files da qayerda paydo bo'lishini tekshiring. Agar u `/run/media/$USER/Backup` ga ulansa, `rsync -a ~/ "/run/media/$USER/Backup/home/"` ni ishga tushiring. Keyingi ishga tushirishlar o'zgargan fayllarni nusxalaydi va noutbukdan o'chirgan fayllaringizni saqlab qoladi. SSH kalitlari kabi nozik fayllarni nusxalayotgan bo'lsangiz, shifrlangan diskdan foydalaning.
- **Boshqa mashinaga nusxalang.** Xuddi shu `rsync` SSH orqali ishlaydi: `rsync -a ~/Work/ nas:Work/`. Ishlayotganingizda doimiy ravishda ko'zgu kabi sinxronlanib turishini istagan papka uchun, qarang `rsw` [shell funksiyalari](28-shell-functions.md) da.

Kod git remote ga yuborilganda eng xavfsiz bo'ladi. Qaysi sozlamalar fayllari saqlab qolish uchun sizniki ekani haqida, qarang [dotfiles](44-dotfiles.md).

Qaysi birini tanlasangiz ham, noutbuk bilan bitta sumkada o'tiradigan zaxira nusxa yuz berishi mumkin bo'lgan muammolarning faqat yarmini qoplaydi.
