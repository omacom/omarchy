# Nosozliklarni bartaraf etish

Bu bob biror narsa buzilgan holatlar uchun. Quyidan alomatingizni toping. «Qanday qilib...» savollari uchun [tez-tez so'raladigan savollar](51-faq.md)ni ko'ring.

Agar muammoingiz bu yerda bo'lmasa, terminalda `omarchy debug` buyrug'ini ishga tushiring. _Jurnalni yuklash_ni tanlang va havolani [Discord](https://omarchy.org/discord)dagi #omarchy-help kanalida ulashing. Agar oflayn bo'lsangiz, _Joriy katalogda saqlash_ni tanlang va yana onlayn bo'lganingizda jurnalni ulashing.

## O'rnatish va ishga tushirish

### USB fleshka yuklanmaydi

Fleshkani yuklashdan oldin UEFI sozlamalarida (BIOS deb ham ataladigan proshivka sozlamalari ekranida) **Secure Boot**ni o'chiring, lekin **TPM 2.0**ni yoqilgan holda qoldiring. Secure Boot yoqilgan bo'lsa, o'rnatuvchi ishga tusha olmaydi. Omarchy o'rnatilgandan keyin Secure Bootni yana [sozlaysiz](49-security.md#secure-boot). [Omarchy ni o'rnatish](02-getting-started.md)ni ko'ring.

### Ishga tushishda disk parolini tera olmayman

Sizda Bluetooth klaviatura bo'lishi ehtimoli katta. Ishga tushishda disk parolini undan kiritib bo'lmaydi, xuddi PCda BIOSga kirish uchun Bluetooth klaviaturadan foydalanib bo'lmagani kabi. Kabelli klaviatura yoki 2.4GHz donglli klaviaturadan foydalaning. [Omarchy ni o'rnatish](02-getting-started.md)ni ko'ring.

### Windows yuklanish menyusidan yo'qoldi

Qaysi yuklovchingiz borligini ko'rish uchun `omarchy boot backend` buyrug'ini ishga tushiring. `systemd-boot` bilan kompyuter ishga tushayotganda menyuni ko'rsatish uchun `Space`ni ushlab turing va agar Windows ro'yxatda bo'lmasa, uning o'rniga kompyuteringizning o'z yuklanish menyusidan Windows Boot Managerni tanlang. `limine` bilan Windowsni qo'shish uchun `limine-scan` buyrug'ini ishga tushiring. [Ikkilamchi yuklanish](04-dual-boot-install.md#choosing-your-os-at-boot)ni ko'ring.

### Windows BitLocker tiklash kalitini so'rayapti

Bu BitLockerli Windows Omarchy yuklanish menyusidan ishga tushirilganda sodir bo'ladi. Uning o'rniga uni kompyuteringizning o'z yuklanish menyusidan ishga tushiring. [Ikkilamchi yuklanish](04-dual-boot-install.md#turning-bitlocker-back-on)ni ko'ring.

### Secure Boot sozlash muvaffaqiyatsiz tugaydi yoki xato beradi

[Secure Boot nosozliklarini bartaraf etish jadvali](49-security.md#troubleshooting)ni ko'ring.

## Yangilanishlar

### Yangilanish tizimimni buzdi

Yangilanishdan oldin olingan suratga qayting: [tizim suratlari](48-system-snapshots.md)ni ko'ring. Agar bu yordam bermasa, `omarchy debug` buyrug'ini ishga tushiring, _Jurnalni yuklash_ni tanlang va havolani [Discord](https://omarchy.org/discord)dagi #omarchy-help kanalida ulashing. Oxirgi chora sifatida `omarchy reinstall` barcha standart paket va konfiguratsiyalarni qayta qo'yadi va o'zingizning konfiguratsiya o'zgarishlaringizni ustidan yozadi. [Standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults)ni ko'ring.

## Tizimga kirish

### Parolim tizimga kirishda yoki sudo da rad etiladi

Ehtimol, uni o'n marta noto'g'ri tergansiz va bloklanib qolgansiz. Bloklash ikki daqiqadan keyin o'z-o'zidan tugaydi.

Agar boshqa administrator hisobingiz bo'lsa, matn konsolida unga kirish uchun `Ctrl + Alt + F2`ni bosing va `sudo faillock --reset --user <your-username>` buyrug'ini ishga tushiring. Aks holda, qayta urinishdan oldin bloklash tugashini kuting.

### Parolim qabul qilinadi, lekin men yana kirish ekraniga qaytaman

Buzilgan seans muhiti fayli parolingiz to'g'ri bo'lsa ham ish stoli ishga tushishiga to'sqinlik qilishi mumkin. Bu, ayniqsa, `~/.config/uwsm/env.d/`ni tahrirlagandan keyin tekshirishga arziydi.

`Ctrl + Alt + F2`ni bosing, oddiy foydalanuvchi nomingiz va parolingiz bilan kiring va joriy yuklanishning foydalanuvchi jurnalini tekshiring:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Muhit fayllaringizdan birini nomlaydigan xatoni qidiring va yana kirishga urinishdan oldin o'sha faylni `env.d`dan tashqariga ko'chiring. Masalan, xato `99-custom`ni nomlasa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Qayta belgilash ishlayotganda halokatli xato ish stoli ishga tushishiga to'sqinlik qilishi mumkin. Tizim suratiga qaytarish bu fayllarni `/home`da qanday bo'lsa, shunday qoldiradi.

Kira olganingizdan keyin saqlangan nusxani qayta ko'chirishdan oldin tuzating. `bash -n` faylni ishga tushirmasdan sintaksis xatolarini ushlaydi. O'zgarishlarni sinayotganda ishlaydigan terminalni ochiq qoldiring.

### Ish stoli ishga tushmaydi yoki mashinada u uchun xotira juda kam

Tiny — bu oyna boshqaruvchisidan boshqa hamma narsasi olib tashlangan Omarchy. Siz tezkor tugmalaringiz va haqiqiy oynalaringiz bilan Hyprlandni, ish joylari, soat va batareya bilan kichik holat panelini va `Super + Space`da ilovalarni ochadigan va qayta yuklaydigan yoki o'chiradigan kichik ishga tushirgichni olasiz. Yuqori panel, panellar, bildirishnomalar va animatsiyalar o'chirilgan holda qoladi.

Sizga u ikki holatda kerak bo'ladi: to'liq ish stoli ishga tushmaganda qayta kirish yo'li sifatida yoki juda kam xotirali mashinani (2 GB noutbuk, Raspberry Pi) yoki barcha xotirasini bitta ishga, masalan, lokal modelga berishi kerak bo'lgan mashinani ishlatish uchun.

Ish stoli buzilganda bitta yuklanish uchun kirish uchun:

1. Kompyuter ishga tushayotganda yuklanish menyusini chiqaring. systemd-bootda `Space`ni ushlab turing. Limineda u chiqishi bilanoq istalgan tugmani bosing. (`omarchy boot backend` hammasi ishlayotganda qaysi biri sizda borligini aytgan edi; agar bilmasangiz, ikkalasini ham sinab ko'ring.)
2. systemd-bootda _Tiny Omarchy_ni tanlang. Limineda Omarchy yozuvida `e`ni bosing va yadro buyruq qatorining oxiriga `omarchy.tiny`ni qo'shing.
3. Kiring, terminal oching va buzilgan narsani tuzating. Keyingi yuklanish yana to'liq ish stoli bo'ladi.

Aksincha aytmaguningizcha Tinyda qolish uchun:

1. Tizim menyusini oching (`Super + Escape`), `Ctrl`ni ushlab turing va _Qayta yuklash_ _Tinyga qayta yuklash_ga aylanadi. Yoki `omarchy system tiny on` buyrug'ini ishga tushiring.
2. Qaytish uchun to'liq ish stoliga qayta yuklanadigan `omarchy system tiny off` buyrug'ini ishga tushiring.

`omarchy system tiny status` qaysi birida ekaningizni va keyingi yuklanish qaysi biri bo'lishini aytadi.

Bir nechta narsa Tinyda boshqacha ishlaydi, chunki ularni odatda bajaradigan qismlar ishlamayapti:

- `Super + Ctrl + L` bilan qulflash, qopqoqni yopish yoki kutish rejimi sizni kirish ekraniga chiqaradi. Mashina bo'sh turganda hech narsa qulflanmaydi, lekin noutbukda ekran terishsiz yoki ko'rsatgichni harakatlantirishsiz o'n daqiqadan keyin o'chadi (faqat aylantirish, bosish yoki tegish hisobga olinmaydi) va istalgan tugma uni yana yoqadi. Videolar va o'yinlar uni yoqilgan holda saqlaydi.
- Bildirishnomalar yo'q.
- Wi-Fi va Bluetooth terminaldan sozlanadi: Wi-Fi uchun `nmtui` va `omarchy bluetooth`dan foydalanishdan oldin Bluetoothni yoqish uchun `omarchy bluetooth start`.
- Parol so'rovi chiqishi kerak bo'lgan har qanday narsa uning o'rniga terminalda `sudo`ni talab qiladi.
- Mavzular `omarchy theme set` bilan o'zgartiriladi.

## Klaviatura va displey

### Barcha Super tezkor tugmalarim ishlamay qoldi

Ba'zi ASUS ROG va TUF noutbuklarida `Fn + Super` proshivkadagi Windows tugmasi qulfini almashtiradigan, osongina ko'zdan qochiriladigan kombinatsiyadir (o'yin uchun mo'ljallangan, shunda siz tasodifan o'yindan chiqib ketmaysiz). Ekranda hech narsa bu sodir bo'lganini aytmaydi. Qulf yoqilgan bo'lsa, Super umuman hech narsa chiqarmaydi, shuning uchun Superni ishlatadigan har bir Omarchy tezkor tugmasi shunchaki to'xtaydi va Hyprland buzilgandek ko'rinadi.

`~/.config/hypr/`ni kovlashdan oldin `Fn + Super`ni bir marta bosing va agar bu Superni qaytarmasa, qulfni yoqilgan holda qoldirmaslik uchun uni yana bosing. Bu faqat F-tugmalar qatori nima qilishini o'zgartiradigan Fn-lock emas.

### Ba'zi ilovalar displeyimda juda katta ko'rinadi

GTK va X11 ilovalari dastlab 2x displey uchun chizilgan holda ishga tushadi. Agar 1x displeyda bo'lsangiz, displey panelida (`Super + Ctrl + D`) u uchun 1xni tanlang, keyin kattalashgan har qanday ilovani qayta ishga tushiring. [Monitorlar](34-monitors.md#when-some-apps-come-out-oversized)ni ko'ring.

Spotify uchun interfeysni kichraytirish uchun `Ctrl + Minus`dan (va kattalashtirish uchun `Ctrl + Plus`dan) foydalanishingiz mumkin.

## Uskuna

### Barcha uskunam ishlayaptimi?

Terminalda `omarchy rollcall` buyrug'ini ishga tushiring. U yangi yoki g'ayrioddiy uskunada yo'qolib qolishga moyil narsalarni tekshiradi va har biri uchun sababi bilan o'tdi, muvaffaqiyatsiz yoki o'tkazib yuborildi deb aytadi:

| Tekshiruv | Qachon o'tadi |
| --- | --- |
| `wifi` | Wi-Fi adapterida drayver bor va NetworkManager undan foydalana oladi |
| `bluetooth` | Bluetooth kontrollerida drayver bor va u yoqilgan |
| `audio-output` | Karnaylar yoki naushniklar ovoz tizimiga yetib boradi |
| `audio-input` | Ichki mikrofon ham yetib boradi (noutbuklar) |
| `panel` | Ichki ekran ulangan (noutbuklar) |
| `backlight` | Ichki ekranning yorqinligini sozlash mumkin (noutbuklar) |
| `touchpad` | Ichki tachpad aniqlangan (noutbuklar) |
| `graphics` | Ish stoli CPU emas, GPU tomonidan chiziladi |
| `battery` | Batareya zaryadi va holatini o'qish mumkin |
| `services` | Hech bir tizim xizmati muvaffaqiyatsiz tugamagan |

Mashinangizda bo'lmagan uskuna o'tkazib yuboriladi, o'zingiz o'chirgan radio ham. Ishlaydigan drayversiz mavjud uskuna muvaffaqiyatsizlikdir.

Faqat ba'zilarini ishga tushirish uchun tekshiruvlarni nomlang, masalan, `omarchy rollcall wifi bluetooth`. U hech narsani o'zgartirmaydi va parol talab qilmaydi.

Hisobot tarmoq nomlari, seriya raqamlari va foydalanuvchi nomingiz kabi shaxsiy narsalarni qoldirib ketadi, shuning uchun uni to'g'ridan-to'g'ri [GitHubdagi muammo](https://github.com/omacom/omarchy/issues)ga yoki Discorddagi #omarchy-help kanaliga joylashingiz mumkin.

### Wi-Fi, Bluetooth, audio yoki trekpad shunchaki ishlamay qoldi

Qayta yuklashdan oldin aybdor qismni o'zini qayta ishga tushirib ko'ring. Omarchy menyusidagi (`Super + Space`) _Yangilanish > Uskuna_da Wi-Fi, Bluetooth, Audio va Trackpad bor va ulardan birini qayta yuklash «besh daqiqa oldin ishlayotgan edi» holatlarining ko'pchiligini tuzatadi: qayta ulanmaydigan Bluetooth naushnik, kutishdan keyin o'lib qolgan trekpad, monitorni uzganingizda yo'qolgan ovoz.

### Tashqi karnaylarim ovoz chiqarmayapti

Ehtimol, ular asosiy chiqish sifatida o'rnatilmagan. Yuqori panelning o'ng tomonidagi karnay belgisini bosing va u chiqish qurilmasini tanlashingiz mumkin bo'lgan ovoz panelini ochadi (va ilova bo'yicha ovozlarni ham aralashtirishingiz mumkin).

### Noutbuk karnaylarim ovozi g'alati chiqyapti

Ba'zi noutbuklarda Omarchy ichki karnaylarning chastota javobini tuzatadigan karnay sozlamasini avtomatik qo'llaydi. `omarchy audio tuning status` mashinangizda bittasi faol ekanini aytadi va agar karnaylarni xom holda eshitishni afzal ko'rsangiz, `omarchy audio tuning off` uni o'chiradi.

### Kutish yoki gibernatsiya ishonchli ishlamaydi

Hamma uskuna ham yaxshi uxlamaydi. Kutishni `omarchy toggle suspend` bilan yashirishingiz va gibernatsiyani `omarchy hibernation remove` bilan olib tashlashingiz mumkin. [Quvvat, uyqu va gibernatsiya](37-system-sleep.md)ni ko'ring.

### Intel Mac imdagi kamera ko'rinmayapti

Uning proshivkasi Mac onlayn bo'lgandan keyin yuklab olinadi. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera)ni ko'ring.

## Ilovalar

### 1Passwordning SSH agent yoki CLI uchun avtorizatsiya so'rovlari chiqmayapti

Ikkita mumkin bo'lgan sabab bor:

1. Uskuna tezlashtirish o'chirilgan. Boy tasdiqlash so'rovi chiqishi uchun 1Passwordda _Settings > Advanced > Use Hardware Acceleration_ yoqilgan bo'lishi kerak. Bu ishlay boshlashi uchun qayta yuklash talab qilinadi.
2. Yuklangandan beri 1Passwordni ishga tushirmagansiz. Uni ishga tushiring va so'rovlar chiqadi.

![Use Hardware Acceleration belgilangan 1Passwordning Advanced sozlamalari](images/troubleshooting-1password.webp)
