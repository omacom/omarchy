# Tizim snapshotlari

Biz har bir Omarchy yangilanishida snapshotlarni avtomatik yaratamiz, lekin o‘zingiznikini yaratmoqchi bo‘lsangiz, `omarchy-snapshot create` buyrug‘idan foydalanishingiz mumkin.

Snapshotni qanday yuklashingiz va tiklashingiz mashinangiz qaysi yuklovchi bilan ishga tushishiga bog‘liq. Yangi UEFI o‘rnatmalari systemd-boot dan foydalanadi; eski o‘rnatmalar, BIOS mashinalari va Intel Mac kompyuterlari Limine dan foydalanadi. `omarchy-boot-backend` sizda qaysi biri borligini aytib beradi. Eski o‘rnatma _Sozlash > Xavfsizlik > Xavfsiz yuklash_ ni ishga tushirganingizda systemd-boot ga o‘tadi (qarang [Xavfsiz yuklash](48-security.md#secure-boot)). Bu o‘tishni ortga qaytarib bo‘lmaydi va u undan oldin olingan snapshotlarni o‘chirib yuboradi, shuning uchun avval ulardan hech biri sizga kerak emasligiga ishonch hosil qiling.

## systemd-boot bilan

Omarchy menyusida _Tizim > Snapshotlar_ ni tanlang va yuklamoqchi bo‘lgan snapshotni tanlang. Mashina bir marta uning ichiga qayta ishga tushadi. Yoki mashina ishga tushayotganda Space tugmasini bosib turing, shunda yuklash menyusini ko‘rasiz, unda har bir snapshot eng yangisidan boshlab, Omarchy versiyasi va sanasi bilan ro‘yxatlanadi.

Snapshot ustida vaqtinchalik qatlam bilan yuklanadi, shuning uchun undan odatdagidek foydalanishingiz mumkin, lekin kiritgan har qanday o‘zgarishingiz keyingi qayta yuklashda yo‘qoladi. Uni saqlab qolish uchun uni tizimingizga aylantiring: tizimga kirganingizda paydo bo‘ladigan bildirishnomani bosing, _Tizim > Snapshotlar > Ushbu snapshotni tiklash_ ni tanlang yoki `omarchy-snapshot restore` buyrug‘ini ishga tushiring. Tiklash mashina qayta ishga tushayotganda amalga oshadi. Avvalgi tizim yuklash menyusida _Tiklashdan oldingi_ sifatida qoladi va `omarchy-snapshot restore backup` uni qaytaradi.

Terminaldan:

- `omarchy-snapshot list` yuklashingiz mumkin bo‘lgan snapshotlarni ro‘yxatlaydi;
- `omarchy-snapshot boot 12` 12-snapshot ichiga bir marta qayta ishga tushadi;
- `omarchy-snapshot restore 12` keyingi qayta ishga tushishda 12-snapshotni tizimga aylantiradi, `omarchy-snapshot restore --cancel` esa o‘sha qayta ishga tushishdan oldin fikringizni o‘zgartiradi.

## Limine bilan

Snapshotni yuklash va tiklash uchun uni Limine yuklovchisidan tanlaysiz. Yuklash menyusi sukut bo‘yicha yashirin qoladi, shuning uchun uni chiqarish uchun Limine ishga tushishi bilanoq istalgan tugmani bosing.

Ushbu ekrandan sana va versiyaga qarab yuklamoqchi bo‘lgan snapshotni tanlang. Snapshot olingan vaqtdagi Omarchy versiyasini pastki chap burchakda ko‘rish mumkin.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Ichkariga kirganingizda, yuklanadigan snapshotda ekanligingizni bildiradigan bildirishnoma paydo bo‘ladi va uni bossangiz, tiklash jarayoni boshlanadi. Shu bilan bir qatorda, `omarchy-snapshot restore` buyrug‘idan foydalanishingiz mumkin.

 ![snapshots-restore](images/snapshots-restore.webp)

## Tiklash nimalarni qamrab oladi

Tiklash ildiz fayl tizimingizni qaytaradi, lekin `/home` ni emas. Shuning uchun u buzilgan tizim yangilanishini ortga qaytarish uchun ishlaydi, lekin yo‘qolgan shaxsiy fayllarni tiklash uchun emas.

Bu shuningdek `~/.config` katalogingiz o‘z holicha qolishini anglatadi. Shuning uchun konfiguratsiya fayllarini yangi formatda saqlaydigan kutubxona yoki ilovaning oldingi versiyasiga qaytayotgan bo‘lsangiz, buni qo‘lda hal qilishingiz kerak bo‘ladi.

Xuddi shu narsa Omarchy ning qaysi migratsiyalar allaqachon bajarilganligi haqidagi o‘z yozuviga ham tegishli: u uy katalogingizda joylashgan, shuning uchun tiklashdan keyin ham saqlanib qoladi. Snapshot olingandan keyin bajarilgan migratsiyalar bajarilgan deb belgilangan holda qoladi, garchi ular ildiz fayl tizimiga kiritgan o‘zgarishlar ortga qaytarilgan bo‘lsa ham, va keyingi `omarchy update` ularni qayta ishga tushirmaydi. Shuning uchun tiklashdan keyin yana yangilasangiz va oldingi yangilanish o‘rnatgan narsa hali ham bo‘lmasa, sababi katta ehtimol bilan shu.
