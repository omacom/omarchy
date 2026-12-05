# Yangilanishlar

Omarchy va paketlaringiz Omarchy menyusidagi _Yangilash > Omarchy_ (`Super + Space`) orqali yangilab turiladi.

Omarchy’ning o‘zi [Omarchy paketlar ombori](https://github.com/omacom-io/omarchy-pkgs)dan oddiy pacman paketlari ko‘rinishida o‘rnatiladi, shuning uchun yangilash [eng so‘nggi Omarchy relizini](https://github.com/omacom/omarchy/releases) o‘rnatadi, tizimingizni eng so‘nggisi bilan sinxron holatga keltirish uchun kutilayotgan barcha migratsiyalarni ishga tushiradi va [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) hamda [AUR](https://aur.archlinux.org/)dan (agar AUR paketlaridan birortasini o‘rnatgan bo‘lsangiz) barcha tizim paketlarini yangilaydi.

Yangi relizlar chiqqanda, soatingizning o‘ng tomonida doira o‘qli belgi paydo bo‘ladi. Uni bosing, shunda yangilash jarayoni boshlanadi.

![update-available](images/update-available.webp)

### To‘rtta kanal

Omarchy to‘rtta kanal bo‘ylab yangilanadi: stable, RC, edge va dev. Yangi o‘rnatishlar stable kanalidan boshlanadi (Apple Silicon’da edge, u yerda _Yangilash > Kanal_ ostida stable’ni tanlashingiz mumkin), u [rasmiy relizlarni](https://github.com/omacom/omarchy/releases/), shuningdek eng so‘nggisidan bir oy orqada yuradigan [barqaror Omarchy Arch mirror’ini](https://github.com/omacom-io/omarchy-mirror) kuzatib boradi, shu tariqa konfiguratsiya o‘zgarishlarini talab qiladigan har qanday yangi nomuvofiqliklarni odamlar uchun muammo tug‘dirishidan oldin tutib olishimiz mumkin.

Ammo agar o‘sha ehtimoliy muammolarni aniqlashga yordam berishni istasangiz, edge kanalida ishlashingiz mumkin. Bu Omarchy paketlaringizni eng so‘nggi ishlab chiqish build’larini kuzatishda ushlab turadi va eng so‘nggi Arch paketlari mavjud bo‘lishi bilanoq ularni yangilash imkonini beradi. Buni faqat Linux’da tajribangiz bo‘lsagina va muammoga uchragan tizimni qanday tiklashni bilsangizgina qilishingiz kerak.

Har qanday yangi yirik relizdan oldin RC kanali yordamida yakuniy tekshiruvni o‘tkazamiz. Agar yakuniy sayqal berishda yordam berishga qiziqsangiz, Discord’dagi #omarchy-release-candidates’ga kelib qo‘shiling.

Nihoyat, dev kanali bor, u Omarchy’ni `~/omarchy`dagi manba kodining git checkout’iga, edge paketlari bilan birgalikda, to‘g‘ridan-to‘g‘ri bog‘laydi. Bu kanaldan faqat tajribali Linux foydalanuvchisi bo‘lsangiz, to‘g‘ridan-to‘g‘ri Omarchy ustida ishlasangiz va buzilishlarga chidashga tayyor bo‘lsangizgina foydalanishingiz kerak.

Omarchy menyusidagi _Yangilash > Kanal_ (yoki terminalda `omarchy channel set <stable|rc|edge|dev>`, qayerda ekaningizni ko‘rish uchun `omarchy channel current` bilan) yordamida kanallar o‘rtasida almashishingiz mumkin.

### Yadrolarni almashtirish

Omarchy o‘zining `linux-omarchy` yadrosini yuklaydi, lekin uning yonida boshqalarini, masalan Arch’ning standart `linux` yadrosini yoki siz sinayotgan eksperimental build’ni ham o‘rnatilgan holda saqlashingiz mumkin. Bir nechta yadro bo‘lganda, Omarchy menyusidagi _Yangilash > Yadro_ ularni ro‘yxatlaydi, sukut bo‘yicha yuklanadiganining yonida belgi turadi. Boshqasini tanlang, parolingizni bir marta kiriting, shunda u keyingi qayta ishga tushirishdan keyin yuklanadi. Boshqa yadrolar yuklash menyusida qoladi, shuning uchun yangi sukut bo‘yicha tanlangan yadro muammo tug‘dirsa, baribir qo‘lda bittasini tanlashingiz mumkin. Terminalda joriy sukut bo‘yicha tanlanganni ko‘rish uchun `omarchy kernel`, o‘rnatilganlarini ko‘rish uchun `omarchy kernel list` va almashtirish uchun `omarchy kernel set <kernel>` ishlatiladi.

### Firmware yangilanishlari

Eskirib qoladigan narsa faqat paketlaringiz emas. Ko‘plab noutbuklar va periferiya qurilmalari BIOS, SSD va dok firmware’ini Linux Vendor Firmware Service orqali yetkazadi va Omarchy menyusidagi _Yangilash > Firmware_ uskunangizda kutib turgan narsalarning hammasini olib kelib o‘rnatadi. U birinchi marta ishga tushirganingizda `fwupd`ni o‘rnatadi. Ko‘plab firmware’larni faqat qayta yuklash vaqtida yozish mumkin, shuning uchun sizdan qayta yuklash so‘ralsa, ajablanmang.

BIOS’ning o‘zida biror sozlamani o‘zgartirishingiz kerak bo‘lganda, tizim menyusida (`Super + Escape`) `Alt`ni bosib turing, shunda _Qayta yuklash_ _BIOS’ga qayta yuklash_ga aylanadi, u yuklash vaqtida to‘g‘ri tugmani tutib olishga urinmasdan to‘g‘ridan-to‘g‘ri firmware sozlash ekraniga qayta ishga tushadi. Terminaldan bu `omarchy system firmware`dir.

### To‘g‘ridan-to‘g‘ri pacman/yay yangilanishlari haqida ogohlantirish

Agar Arch bilan allaqachon tanish bo‘lsangiz, o‘zingiz shunchaki `pacman -Syu` yoki `yay -Syu`ni ishga tushirishga vasvasaga tushishingiz mumkin, lekin buni qilsangiz, Omarchy yangi paketlar bilan birga ishga tushiradigan snapshot, migratsiyalar va konfiguratsiya yangilanishlarini o‘tkazib yuborasiz. Shuning uchun Omarchy aslida to‘g‘ridan-to‘g‘ri tizim yangilanishini to‘xtatadi va o‘rniga sizni `omarchy update`ga yo‘naltiradi. (Agar haqiqatan ham nima qilayotganingizni bilsangiz, himoya bitta tranzaksiya uchun uni qanday chetlab o‘tishni aytib beradi.)

### Muvaffaqiyatsiz yangilanishlarni orqaga qaytarish

Agar yangilashdan keyin biror muammoga duch kelsangiz, tizimingizni yangilashdan oldin olingan snapshot’ga orqaga qaytarishingiz mumkin. Yangi o‘rnatishlarda Omarchy menyusida _Tizim > Snapshotlar_ni tanlang, yoki mashina ishga tushayotganda `Space`ni bosib turing va yangilashdan oldingi snapshot’ni tanlang. Limine bilan yuklanadigan eski o‘rnatishlarda Limine ishga tushayotganda istalgan tugmani bosing va snapshot’ni o‘sha yerdan tanlang. Snapshot’ni yana tizimingizga aylantirish uchun [tizim snapshotlari](47-system-snapshots.md)ga qarang.

![bootloader](images/bootloader.webp)

Agar qandaydir tarzda konfiguratsiya fayllaringiz buzilgan bo‘lsa, terminalda `omarchy reinstall` yordamida Omarchy’ni qayta o‘rnatishni ham bajarishingiz mumkin. Bu barcha standart Omarchy paketlarini qayta o‘rnatadi, sizni stable’ga (Apple Silicon’da edge’ga) o‘tkazadi va juda yangi bo‘lgan har qanday paketlarni pasaytiradi, hamda barcha konfiguratsiya fayllarini tiklaydi. Shuni yodda tutingki, buni qilish bilan Omarchy sukut sozlamalariga kiritgan barcha foydalanuvchi konfiguratsiya o‘zgarishlaringiz ustidan yozib yuboriladi!
