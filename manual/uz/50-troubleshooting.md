# Muammolarni bartaraf etish

Bu bob biror narsa buzilgan holatlar uchun. Alomatingizni quyidan toping. “Qanday qilib...” degan savollar uchun [FAQ](51-faq.md) ga qarang.

Agar muammoingiz bu yerda bo‘lmasa, terminalda `omarchy debug` ni ishga tushiring. _Upload log_ ni tanlang va havolani [Discord](https://omarchy.org/discord) dagi #omarchy-help da ulashing. Agar oflayn bo‘lsangiz, _Save in current directory_ ni tanlang va yana onlayn bo‘lganingizda logni ulashing.

## O‘rnatish va ishga tushirish

### USB fleshka yuklanmayapti

Fleshkani yuklashdan oldin UEFI sozlamalaringizda (BIOS deb ham ataladigan mikrodastur sozlamalari ekranida) **Secure Boot** ni o‘chiring, lekin **TPM 2.0** ni yoqilgan holda qoldiring. Secure Boot yoqilgan bo‘lsa, o‘rnatuvchi ishga tusha olmaydi. Omarchy o‘rnatilgandan keyin Secure Boot ni yana [sozlaysiz](49-security.md#secure-boot). [Omarchy ni o‘rnatish](02-getting-started.md) ga qarang.

### Ishga tushishda disk parolini tera olmayapman

Ehtimol, siz Bluetooth klaviaturasidan foydalanyapsiz. Disk parolini ishga tushishda undan kiritib bo‘lmaydi, xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturasidan foydalanib bo‘lmaganidek. Kabeli bor yoki 2.4GHz dongle li klaviaturadan foydalaning. [Omarchy ni o‘rnatish](02-getting-started.md) ga qarang.

### Windows yuklanish menyusidan yo‘qolib qoldi

Qaysi bootloader borligini ko‘rish uchun `omarchy boot backend` ni ishga tushiring. `systemd-boot` bilan menyuni ko‘rsatish uchun kompyuter ishga tushayotganda `Space` ni bosib turing, agar Windows ro‘yxatda bo‘lmasa, uning o‘rniga kompyuteringizning o‘z yuklanish menyusidan Windows Boot Manager ni tanlang. `limine` bilan Windows ni qo‘shish uchun `limine-scan` ni ishga tushiring. [ikkita tizimni yonma-yon yuklash](04-dual-boot-install.md#choosing-your-os-at-boot) ga qarang.

### Windows BitLocker tiklash kalitini so‘rayapti

Bu BitLocker li Windows Omarchy yuklanish menyusidan ishga tushirilganda yuz beradi. Uning o‘rniga uni kompyuteringizning o‘z yuklanish menyusidan ishga tushiring. [ikkita tizimni yonma-yon yuklash](04-dual-boot-install.md#turning-bitlocker-back-on) ga qarang.

### Secure Boot ni sozlash muvaffaqiyatsiz tugayapti yoki xato chiqaryapti

[Secure Boot muammolarini bartaraf etish jadvali](49-security.md#troubleshooting) ga qarang.

## Yangilanishlar

### Yangilanish tizimimni buzib qo‘ydi

Yangilanishdan sal avval olingan snapshot ga qayting: [tizim snapshotlari](48-system-snapshots.md) ga qarang. Agar bu yordam bermasa, `omarchy debug` ni ishga tushiring, _Upload log_ ni tanlang va havolani [Discord](https://omarchy.org/discord) dagi #omarchy-help da ulashing. Oxirgi chora sifatida `omarchy reinstall` barcha standart paket va konfiguratsiyalarni qaytaradi hamda o‘zingizning konfiguratsiya o‘zgarishlaringiz ustidan yozib yuboradi. [standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults) ga qarang.

## Tizimga kirish

### Parolim tizimga kirishda yoki sudo da rad etilyapti

Ehtimol, uni o‘n marta noto‘g‘ri tergansiz va bloklanib qolgansiz. Bloklash ikki daqiqadan keyin o‘zi bekor bo‘ladi.

Agar boshqa administrator hisobingiz bo‘lsa, matn konsolida unga kirish uchun `Ctrl + Alt + F2` ni bosing va `sudo faillock --reset --user <your-username>` ni ishga tushiring. Aks holda, qayta urinishdan oldin bloklash bekor bo‘lishini kuting.

### Parolim qabul qilinyapti, lekin kirish ekraniga qaytib qolyapman

Buzilgan sessiya muhiti fayli parolingiz to‘g‘ri bo‘lsa ham ish stolining ishga tushishiga to‘sqinlik qilishi mumkin. Buni ayniqsa `~/.config/uwsm/env.d/` ni tahrirlagandan keyin tekshirishga arziydi.

`Ctrl + Alt + F2` ni bosing, odatdagi foydalanuvchi nomingiz va parolingiz bilan kiring hamda joriy yuklanishning foydalanuvchi jurnalini tekshiring:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Muhit fayllaringizdan birini ko‘rsatadigan, masalan, `bad substitution` kabi xatoni, env output belgisi topilmagani haqidagi xabardan sal avval qidiring. Qayta kirishga urinishdan oldin o‘sha faylni `env.d` dan boshqa joyga ko‘chiring. Masalan, xato `99-custom` ni ko‘rsatsa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Ish stolini ishga tushiradigan sessiya menejeri UWSM sintaksis xatosi bor faylni o‘tkazib yuboradi, lekin faqat fayl ishlayotganda chiqadigan halokatli xato, masalan, `bad substitution`, baribir ish stolining ishga tushishiga to‘sqinlik qilishi mumkin. Tizim snapshot ini qaytarish bu fayllarni tuzatmaydi, chunki `/home` qaytarilmaydi.

Tizimga kira olganingizdan keyin saqlangan nusxani joyiga qaytarishdan oldin tuzating. `sh -n` faylni ishga tushirmasdan sintaksis xatolarini ushlaydi, lekin u yuklanganda yuz beradigan har bir xatoni ushlay olmaydi. O‘zgarishlarni sinayotganda ishlaydigan terminalni ochiq qoldiring.

### Ish stoli ishga tushmayapti yoki mashinada unga xotira yetarli emas

Tiny — bu oyna menejeridan boshqa hamma narsasi olib tashlangan Omarchy. Sizda tezkor tugmalaringiz va haqiqiy oynalaringiz bilan Hyprland, ish maydonlari, soat va batareya bor kichik holat paneli hamda `Super + Space` da ilovalarni ochadigan va qayta yuklaydigan yoki o‘chiradigan kichik launcher bo‘ladi. Yuqori panel, panellar, bildirishnomalar va animatsiyalar o‘chiq qoladi.

U sizga ikki holatda kerak bo‘ladi: to‘liq ish stoli ishga tushmaganda ichkariga qaytish yo‘li sifatida, yoki xotirasi juda kam mashinani (2 GB li noutbuk, Raspberry Pi) ishlatish uchun, yoxud barcha xotirasini bitta ishga, masalan, lokal modelga berishi kerak bo‘lgan mashina uchun.

Ish stoli buzilganda bitta yuklanish uchun kirish uchun:

1. Kompyuter ishga tushayotganda yuklanish menyusini chiqaring. systemd-boot da `Space` ni bosib turing. Limine da u paydo bo‘lishi bilanoq istalgan tugmani bosing. (Hammasi ishlayotgan paytda `omarchy boot backend` sizda qaysi biri borligini aytgan edi; bilmasangiz, ikkalasini ham sinab ko‘ring.)
2. systemd-boot da _Tiny Omarchy_ ni tanlang. Limine da Omarchy yozuvida `e` ni bosing va yadro buyruq qatorining oxiriga `omarchy.tiny` ni qo‘shing.
3. Tizimga kiring, terminal oching va buzilgan narsani tuzating. Keyingi yuklanish yana to‘liq ish stoli bo‘ladi.

Aksini aytmaguningizcha Tiny da qolish uchun:

1. System menyusini (`Super + Escape`) oching, `Ctrl` ni bosib turing, shunda _Reboot_ _Reboot into Tiny_ ga aylanadi. Yoki `omarchy system tiny on` ni ishga tushiring.
2. Qaytish uchun `omarchy system tiny off` ni ishga tushiring, u to‘liq ish stoliga qayta yuklanadi.

`omarchy system tiny status` hozir qaysi birida ekaningizni va keyingi yuklanish qaysi biri bo‘lishini aytadi.

Tiny da bir nechta narsa boshqacha ishlaydi, chunki ularni odatda bajaradigan qismlar ishlamayapti:

- `Super + Ctrl + L` bilan qulflash, qopqoqni yopish yoki uyquga ketkazish sizni tizimdan chiqarib, kirish ekraniga olib boradi. Mashina bo‘sh turganda hech narsa qulflanmaydi.
- Bildirishnomalar yo‘q.
- Wi-Fi va Bluetooth terminaldan sozlanadi: Wi-Fi uchun `nmtui`, Bluetooth dan foydalanishdan oldin uni yoqish uchun `omarchy bluetooth start`, keyin `omarchy bluetooth`.
- Parol so‘rovi chiqaradigan har qanday narsa o‘rniga terminalda `sudo` kerak bo‘ladi.
- Mavzular `omarchy theme set` bilan o‘zgartiriladi.

## Klaviatura va displey

### Barcha Super tezkor tugmalarim ishlamay qoldi

Ayrim ASUS ROG va TUF noutbuklarida `Fn + Super` — mikrodasturdagi Windows tugmasi qulfini yoqib-o‘chiradigan, osongina ko‘zdan qochadigan kombinatsiya (o‘yin paytida tasodifan chiqib ketmaslik uchun o‘ylangan). Bu sodir bo‘lganini ekranda hech narsa bildirmaydi. Qulf yoqilgan paytda Super umuman hech narsa yubormaydi, shuning uchun Super dan foydalanadigan har bir Omarchy tezkor tugmasi shunchaki to‘xtaydi va Hyprland buzilgandek ko‘rinadi.

`~/.config/hypr/` ni kovlashdan oldin `Fn + Super` ni bir marta bosing, agar bu Super ni qaytarmasa, qulfni yoqilgan holda qoldirmaslik uchun uni yana bosing. Bu Fn-lock emas, u faqat F-tugmalar qatori nima qilishini o‘zgartiradi.

### Ayrim ilovalar displeyimda juda katta

GTK va X11 ilovalari dastlab 2x displey uchun chizilgan holda ishga tushadi. Agar 1x displeyda bo‘lsangiz, displey panelida (`Super + Ctrl + D`) u uchun 1x ni tanlang, keyin kattalashib ketgan har qanday ilovani qayta ishga tushiring. [monitorlar](34-monitors.md#when-some-apps-come-out-oversized) ga qarang.

Spotify uchun interfeysni kichraytirish uchun `Ctrl + Minus` dan foydalanishingiz mumkin (kattalashtirish uchun `Ctrl + Plus`).

## Qurilmalar

### Barcha qurilmalarim ishlayaptimi?

Terminalda `omarchy rollcall` ni ishga tushiring. U yangi yoki noodatiy qurilmalarda yo‘qolib qolishga moyil narsalarni tekshiradi va har biri uchun sababi bilan pass, fail yoki skip deydi:

| Tekshiruv | Qachon o‘tadi |
| --- | --- |
| `wifi` | Wi-Fi adapterida drayver bor va NetworkManager undan foydalana oladi |
| `bluetooth` | Bluetooth kontrollerida drayver bor va u yoqilgan |
| `audio-output` | Karnaylar yoki naushniklar ovoz tizimiga yetib boradi |
| `audio-input` | Ichki mikrofon ham shunday (noutbuklar) |
| `panel` | Ichki ekran ulangan (noutbuklar) |
| `backlight` | Ichki ekranning yorqinligini sozlash mumkin (noutbuklar) |
| `touchpad` | Ichki touchpad aniqlangan (noutbuklar) |
| `graphics` | Ish stoli CPU emas, GPU tomonidan chiziladi |
| `battery` | Batareya zaryadi va holatini o‘qish mumkin |
| `services` | Hech bir tizim xizmati muvaffaqiyatsiz tugamagan |

Mashinangizda yo‘q qurilmalar o‘tkazib yuboriladi, o‘zingiz o‘chirib qo‘ygan radio ham shunday. Bor bo‘lib, ishlaydigan drayveri yo‘q qurilma muvaffaqiyatsizlik hisoblanadi.

Faqat ayrimlarini ishga tushirish uchun tekshiruvlar nomini ayting, masalan, `omarchy rollcall wifi bluetooth`. U hech narsani o‘zgartirmaydi va parol talab qilmaydi.

Hisobot tarmoq nomlari, seriya raqamlari va foydalanuvchi nomingiz kabi shaxsiy narsalarni qoldirib ketadi, shuning uchun uni to‘g‘ridan-to‘g‘ri [GitHub issue](https://github.com/omacom/omarchy/issues) ga yoki Discord dagi #omarchy-help ga joylashtirishingiz mumkin.

### Wi-Fi, Bluetooth, audio yoki trackpad shunchaki ishlamay qoldi

Qayta yuklashdan oldin muammo chiqarayotgan qismning o‘zini qayta ishga tushirib ko‘ring. Omarchy menyusidagi (`Super + Space`) _Update > Hardware_ da Wi-Fi, Bluetooth, Audio va Trackpad bor, ulardan birini qayta yuklash "besh daqiqa oldin ishlayotgan edi" holatlarining ko‘pchiligini tuzatadi: qayta ulanmayotgan Bluetooth garniturasi, uyqudan keyin o‘lib qolgan trackpad, monitorni uzganingizda yo‘qolib qolgan ovoz.

### Tashqi karnaylarim ovoz chiqarmayapti

Ehtimol, ular asosiy chiqish sifatida o‘rnatilmagan. Yuqori panelning o‘ng tomonidagi karnay belgisini bosing, u ovoz panelini ochadi, u yerda chiqish qurilmasini tanlashingiz mumkin (har bir ilova kesimida ovoz balandligini ham sozlashingiz mumkin).

### Noutbuk karnaylarim g‘alati eshitilyapti

Ayrim noutbuklarda Omarchy ichki karnaylarning chastota javobini tuzatadigan karnay sozlamasini avtomatik qo‘llaydi. `omarchy audio tuning status` mashinangizda shunday sozlama faolmi yoki yo‘qligini aytadi, `omarchy audio tuning off` esa karnaylarni xom holida eshitishni afzal ko‘rsangiz, uni o‘chiradi.

### Suspend yoki hibernation ishonchli ishlamayapti

Hamma qurilmalar ham yaxshi uxlamaydi. `omarchy toggle suspend` bilan suspend ni yashirishingiz va `omarchy hibernation remove` bilan hibernation ni olib tashlashingiz mumkin. [quvvat, uyqu va hibernation](37-system-sleep.md) ga qarang.

### Intel Mac imdagi kamera ko‘rinmayapti

Uning mikrodasturi Mac onlayn bo‘lgandan keyin yuklab olinadi. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera) ga qarang.

## Ilovalar

### 1Password ning SSH agent yoki CLI uchun avtorizatsiya so‘rovlari chiqmayapti

Buning ikkita ehtimoliy sababi bor:

1. Hardware acceleration o‘chiq. To‘liq tasdiqlash so‘rovi chiqishi uchun 1Password da _Settings > Advanced > Use Hardware Acceleration_ yoqilgan bo‘lishi kerak. Bu ishlay boshlashi uchun qayta yuklash talab qilinadi.
2. Yuklangandan beri 1Password ni ishga tushirmagansiz. Uni ishga tushiring, so‘rovlar chiqadi.

![Use Hardware Acceleration belgilangan 1Password ning Advanced sozlamalari](images/troubleshooting-1password.webp)
