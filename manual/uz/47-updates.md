# Yangilanishlar

Bitta menyu bandi hammasini yangilab turadi: Omarchy menyusidagi _Yangilash > Omarchy_ (`Super + Space`) yoki terminaldagi `omarchy update`. U Omarchy ning o‘zini va tizimdagi har bir paketni yangilaydi hamda avval [snapshot](48-system-snapshots.md) oladi, shuning uchun yomon yangilanishni bekor qilish hech qachon bitta qayta ishga tushirishdan ortiq masofada emas.

Yangi reliz chiqqanida, soatingizning o‘ng tomonida doiraviy strelka belgisi paydo bo‘ladi. Uni bosing va yangilash jarayoni boshlanadi.

![Yuqori paneldagi soat yonidagi yangilash belgisi](images/update-available.webp)

### Yangilash nima qiladi

Omarchy ning o‘zi [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) dan oddiy pacman paketlari sifatida o‘rnatiladi (pacman — Arch ning paket menejeri). Yangilash:

1. Tizimning hozirgi holatidan snapshot oladi.
2. [Omarchy ning eng so‘nggi relizini](https://github.com/omacom/omarchy/releases) o‘rnatadi va [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) dan barcha tizim paketlarini yangilaydi.
3. Kutilayotgan migratsiyalarni, mavjud sozlamangizni yangi relizga moslaydigan kichik skriptlarni ishga tushiradi.
4. Agar o‘rnatgan bo‘lsangiz, [AUR](https://aur.archlinux.org/) dagi paketlarni yangilaydi.

### pacman yoki yay orqali to‘g‘ridan-to‘g‘ri yangilamang

Agar Arch bilan allaqachon tanish bo‘lsangiz, `pacman -Syu` yoki `yay -Syu` ni o‘zingiz ishga tushirishga vasvasaga tushishingiz mumkin. Lekin unda Omarchy yangi paketlar bilan birga ishga tushiradigan snapshot, migratsiyalar va konfiguratsiya yangilanishlarini o‘tkazib yuborasiz. Shuning uchun Omarchy to‘g‘ridan-to‘g‘ri tizim yangilanishini to‘xtatadi va uning o‘rniga sizni `omarchy update` ga yo‘naltiradi. (Agar haqiqatan ham nima qilayotganingizni bilsangiz, himoya bitta tranzaksiya uchun uni qanday chetlab o‘tishni aytadi.)

### Yomon yangilanishlarni orqaga qaytarish

Agar yangilashdan keyin muammoga duch kelsangiz, tizimni undan oldin olingan snapshotga qaytaring. Omarchy menyusida _Tizim > Snapshotlar_ ni tanlang yoki mashina ishga tushayotganda `Space` ni bosib turing va yangilashdan oldingi snapshotni tanlang. Limine bilan yuklanadigan eski o‘rnatishlarda Limine ishga tushayotganda istalgan tugmani bosing va snapshotni o‘sha yerdan tanlang. To‘liq tartib, jumladan mashina umuman ishga tushmay qolganda nima qilish kerakligi uchun [tizim snapshotlari](48-system-snapshots.md) ga qarang.

Agar yangilanish emas, konfiguratsiya fayllaringiz buzilgan bo‘lsa, [standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults) ga qarang.

### Mikrodastur yangilanishlari

Eskiradigan narsa faqat paketlaringiz emas. Ko‘plab noutbuklar va periferiya qurilmalari BIOS, SSD va dok mikrodasturini Linux Vendor Firmware Service orqali yetkazib beradi va Omarchy menyusidagi _Yangilash > Mikrodastur_ qurilmangiz uchun kutilayotgan barcha yangilanishlarni olib kelib o‘rnatadi. U birinchi marta ishga tushirganingizda `fwupd` ni o‘rnatadi. Ko‘plab mikrodasturlarni faqat qayta ishga tushirish paytida yozish mumkin, shuning uchun sizdan qayta ishga tushirish so‘ralsa, hayron bo‘lmang.

BIOS ning o‘zida biror sozlamani o‘zgartirish kerak bo‘lganda, tizim menyusida (`Super + Escape`) `Alt` ni bosib turing, shunda _Qayta ishga tushirish_ _BIOS ga qayta ishga tushirish_ ga aylanadi; bu yuklanish paytida kerakli tugmani tutib olishga urinmasdan to‘g‘ridan-to‘g‘ri mikrodastur sozlamalariga qayta ishga tushiradi. Terminaldan bu — `omarchy system firmware`.

### To‘rtta kanal

Kanal yangilanishlaringiz qanchalik yangi bo‘lishini belgilaydi. Ko‘pchilik stable da qolishi kerak.

| Kanal | Nimalar olasiz | Kimlar uchun |
| --- | --- | --- |
| stable | [Rasmiy relizlar](https://github.com/omacom/omarchy/releases/), shuningdek [barqaror Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror); u eng so‘nggi Arch paketlaridan bir oy orqada qoladi, toki yangi nomuvofiqliklar sizga muammo tug‘dirishidan oldin aniqlansin | Hamma uchun. Yangi o‘rnatishlar shu yerdan boshlanadi (Apple Silicon da edge, u yerda _Yangilash > Kanal_ ostida stable ni tanlashingiz mumkin). |
| RC | Keyingi asosiy relizning reliz nomzodi, yakuniy tekshiruv uchun | Yakuniy sayqallashda yordam berishni istagan har kim uchun. Discord dagi #omarchy-release-candidates ga kelib qo‘shiling. |
| edge | Omarchy ning eng so‘nggi ishlab chiqish buildlari va eng so‘nggi Arch paketlari mavjud bo‘lishi bilanoq | Linux bo‘yicha tajribali, muammoga uchragan tizimni tiklashni biladigan va muammolarni erta aniqlashga yordam bermoqchi bo‘lgan odamlar uchun. |
| dev | Omarchy `~/omarchy` dagi manba kodining git nusxasiga to‘g‘ridan-to‘g‘ri ulangan, edge paketlari bilan birgalikda | Omarchy ustida to‘g‘ridan-to‘g‘ri ishlaydigan va buzilishlarga chidashga tayyor tajribali Linux foydalanuvchilari uchun. |

Kanallar o‘rtasida Omarchy menyusidagi _Yangilash > Kanal_ orqali yoki terminalda `omarchy channel set <stable|rc|edge|dev>` bilan almashing, qayerda ekaningizni ko‘rish uchun `omarchy channel current` dan foydalaning.

### Yadrolarni almashtirish

Yadro — Linux ning yadrosi, qurilmangiz bilan gaplashadigan qismi. Omarchy o‘zining `linux-omarchy` yadrosini yuklaydi, lekin boshqalarini ham uning yonida o‘rnatib qo‘yishingiz mumkin, masalan standart Arch `linux` yadrosi yoki siz sinab ko‘rayotgan eksperimental build.

Bir nechta yadro bo‘lganda, Omarchy menyusidagi _Yangilash > Yadro_ ularni standart bo‘lib yuklanadiganining yonidagi belgi bilan ro‘yxatlaydi. Boshqasini tanlang, parolingizni bir marta kiriting va u keyingi qayta ishga tushirishdan keyin yuklanadi. Boshqa yadrolar yuklash menyusida qoladi, shuning uchun yangi standart yadro muammo tug‘dirsa, bittasini qo‘lda tanlashingiz mumkin.

Terminalda:

- `omarchy kernel` joriy standartni ko‘rsatadi.
- `omarchy kernel list` o‘rnatilganlarini ko‘rsatadi.
- `omarchy kernel set <kernel>` almashtiradi.
