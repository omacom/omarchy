# Muammolarni bartaraf etish

Bu bob biror narsa buzilganda kerak bo'ladi. Alomatingizni pastdan toping. "Qanday qilib..." savollari uchun [FAQ](51-faq.md) ga qarang.

Agar muammoingiz bu yerda bo'lmasa, terminalda `omarchy debug` ni ishga tushiring. _Upload log_ ni tanlang va havolani [Discord](https://omarchy.org/discord) dagi #omarchy-help da ulashing. Agar oflayn bo'lsangiz, _Save in current directory_ ni tanlang va yana onlayn bo'lganingizda logni ulashing.

## O'rnatish va ishga tushirish

### USB fleshka yuklanmayapti

Fleshkani yuklashdan oldin UEFI sozlamalaringizda (proshivka sozlamalari ekrani, BIOS deb ham ataladi) **Secure Boot** ni o'chiring, lekin **TPM 2.0** ni yoqilgan holda qoldiring. Secure Boot yoqilgan bo'lsa, o'rnatuvchi ishga tusha olmaydi. Omarchy o'rnatilgandan keyin [Secure Boot ni yana sozlaysiz](49-security.md#secure-boot). [Omarchy ni o'rnatish](02-getting-started.md) ga qarang.

### Ishga tushganda disk parolini kirita olmayapman

Siz ehtimol Bluetooth klaviaturadan foydalanayapsiz. Disk parolini ishga tushganda undan kiritib bo'lmaydi, xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturadan foydalana olmaganingizdek. Kabelli klaviatura yoki 2.4GHz dongle li klaviaturadan foydalaning. [Omarchy ni o'rnatish](02-getting-started.md) ga qarang.

### Windows yuklash menyusidan yo'qoldi

Qaysi bootloader borligini bilish uchun `omarchy boot backend` ni ishga tushiring. `systemd-boot` bilan menyuni ko'rsatish uchun kompyuter ishga tushayotganda `Space` ni bosib turing, va agar Windows ro'yxatda bo'lmasa, uning o'rniga kompyuteringizning o'z yuklash menyusidan Windows Boot Manager ni tanlang. `limine` bilan Windows ni qo'shish uchun `limine-scan` ni ishga tushiring. [ikkilamchi yuklash](04-dual-boot-install.md#choosing-your-os-at-boot) ga qarang.

### Windows BitLocker tiklash kalitini so'rayapti

Bu BitLocker li Windows Omarchy ning yuklash menyusidan ishga tushirilganda sodir bo'ladi. Uni uning o'rniga kompyuteringizning o'z yuklash menyusidan ishga tushiring. [ikkilamchi yuklash](04-dual-boot-install.md#turning-bitlocker-back-on) ga qarang.

### Secure Boot ni sozlash muvaffaqiyatsiz tugaydi yoki xato beradi

[Secure Boot muammolarini bartaraf etish jadvali](49-security.md#troubleshooting) ga qarang.

## Yangilanishlar

### Yangilanish tizimimni buzdi

Yangilanishdan oldin olingan snapshot ga qayting: [tizim snapshotlari](48-system-snapshots.md) ga qarang. Agar bu yordam bermasa, `omarchy debug` ni ishga tushiring, _Upload log_ ni tanlang va havolani [Discord](https://omarchy.org/discord) dagi #omarchy-help da ulashing. Oxirgi chora sifatida `omarchy reinstall` har bir standart paket va konfiguratsiyani qaytaradi va o'zingizning konfiguratsiya o'zgarishlaringizning ustidan yozadi. [standart holatga qaytarish](44-dotfiles.md#resetting-to-the-defaults) ga qarang.

## Kirish

### Parolim kirishda yoki sudo da rad etilyapti

Siz uni ehtimol o'n marta noto'g'ri kiritdingiz va bloklanib qoldingiz. Bloklash ikki daqiqadan keyin o'z-o'zidan tugaydi.

Agar boshqa administrator hisobi bo'lsa, matn konsolida unga kirish uchun `Ctrl + Alt + F2` ni bosing va `sudo faillock --reset --user <your-username>` ni ishga tushiring. Aks holda, qayta urinishdan oldin bloklash tugashini kuting.

### Parolim qabul qilinadi, lekin kirish ekraniga qaytaman

Buzilgan sessiya muhiti fayli, parolingiz to'g'ri bo'lsa ham, ish stoli ishga tushishiga to'sqinlik qilishi mumkin. Bu, ayniqsa, `~/.config/uwsm/env.d/` ni tahrirlagandan keyin tekshirishga arziydi.

`Ctrl + Alt + F2` ni bosing, odatdagi foydalanuvchi nomingiz va parolingiz bilan kiring va joriy yuklashning foydalanuvchi jurnalini tekshiring:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Muhit fayllaringizdan birini nomlaydigan xatoni qidiring, masalan, env output mark topilmagani haqidagi xabardan oldin keladigan `bad substitution`. Qayta kirishga urinishdan oldin o'sha faylni `env.d` dan tashqariga ko'chiring. Masalan, agar xato `99-custom` ni nomlasa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, ish stolini ishga tushiradigan sessiya menejeri, sintaksis xatosi bo'lgan faylni o'tkazib yuboradi, lekin fayl ishlayotgandagina namoyon bo'ladigan halokatli xato, masalan `bad substitution`, baribir ish stoli ishga tushishiga to'sqinlik qilishi mumkin. Tizim snapshotini qaytarish bu fayllarni tuzatmaydi, chunki `/home` qaytarilmaydi.

Kira olganingizdan keyin saqlangan nusxani qaytarishdan oldin tuzating. `sh -n` faylni ishga tushirmasdan sintaksis xatolarini ushlaydi, lekin u source qilinganda sodir bo'ladigan har bir xatoni ushlay olmaydi. O'zgarishlarni sinayotib, ishlaydigan terminalni ochiq qoldiring.

### Ish stoli ishga tushmaydi yoki mashinada u uchun xotira juda kam

Tiny — bu oyna menejeridan tashqari hamma narsa olib tashlangan Omarchy. Sizga hotkeylaringiz va haqiqiy oynalar bilan Hyprland, ish maydonlari, soat va batareya bilan kichik holat paneli, hamda ilovalarni ochadigan va qayta yuklaydigan yoki o'chiradigan `Super + Space` dagi kichik launcher beriladi. Yuqori panel, panellar, bildirishnomalar va animatsiyalar o'chirilgan holda qoladi.

Sizga u ikki holatda kerak bo'ladi: to'liq ish stoli ko'tarilmaganda qayta kirish yo'li sifatida, yoki xotirasi juda kam mashinani (2 GB li noutbuk, Raspberry Pi) yoki barcha xotirasini bitta ishga, masalan, lokal modelga berishi kerak bo'lgan mashinani ishlatish uchun.

Ish stoli buzilganda, bitta yuklash uchun kirish uchun:

1. Kompyuter ishga tushayotganda yuklash menyusini chiqaring. systemd-boot da `Space` ni bosib turing. Limine da u paydo bo'lishi bilan istalgan tugmani bosing. (`omarchy boot backend` hammasi ishlayotganda qaysi biri sizda ekanini aytgan edi; agar bilmasangiz, ikkalasini ham sinab ko'ring.)
2. systemd-boot da _Tiny Omarchy_ ni tanlang. Limine da Omarchy yozuvida `e` ni bosing va yadro buyruq qatorining oxiriga `omarchy.tiny` ni qo'shing.
3. Kiring, terminal oching va buzilgan narsani tuzating. Keyingi yuklash yana to'liq ish stoli bo'ladi.

Aksini aytmaguningizcha Tiny da qolish uchun:

1. System menyusini (`Super + Escape`) oching, `Ctrl` ni bosib turing, shunda _Reboot_ _Reboot into Tiny_ ga aylanadi. Yoki `omarchy system tiny on` ni ishga tushiring.
2. Qaytish uchun `omarchy system tiny off` ni ishga tushiring, u to'liq ish stoliga qayta yuklanadi.

`omarchy system tiny status` sizga qaysi birida ekaningizni va keyingi yuklash qaysi biri bo'lishini aytadi.

Bir nechta narsa Tiny da boshqacha ishlaydi, chunki ularni odatda bajaradigan qismlar ishlayotgani yo'q:

- `Super + Ctrl + L` bilan qulflash, qopqoqni yopish yoki suspend qilish sizni kirish ekraniga chiqaradi. Mashina bo'sh turganda hech narsa qulflanmaydi, lekin noutbukda ekran yozmasdan yoki ko'rsatkichni harakatlantirmasdan o'n daqiqa o'tgach o'chadi (faqat scroll qilish, bosish yoki tegish hisobga olinmaydi) va istalgan tugma uni qayta yoqadi. Videolar va o'yinlar uni yoniq holda ushlab turadi.
- Bildirishnomalar yo'q.
- Wi-Fi va Bluetooth terminaldan sozlanadi: Wi-Fi uchun `nmtui`, va `omarchy bluetooth` ni ishlatishdan oldin Bluetooth ni yoqish uchun `omarchy bluetooth start`.
- Parol so'rovini chiqaradigan har qanday narsa o'rniga terminalda `sudo` kerak bo'ladi.
- Mavzular `omarchy theme set` bilan o'zgartiriladi.

## Klaviatura va displey

### Barcha Super hotkeylarim ishlamay qoldi

Ba'zi ASUS ROG va TUF noutbuklarida `Fn + Super` — bu osonlikcha sezilmaydigan kombinatsiya bo'lib, u proshivka Windows tugmasi qulfini almashtiradi (o'yin uchun mo'ljallangan, tasodifan o'yindan chiqib ketmasligingiz uchun). Ekranda hech narsa bu sodir bo'lganini aytmaydi. Qulf yoqilgan bo'lsa, Super umuman hech narsa chiqarmaydi, shuning uchun Super dan foydalanadigan har bir Omarchy hotkeyi shunchaki to'xtaydi va bu Hyprland buzilgandek ko'rinadi.

`~/.config/hypr/` ni kovlashdan oldin `Fn + Super` ni bir marta bosing, va agar bu Super ni qaytarmasa, qulfni yoniq qoldirmaslik uchun uni yana bosing. Bu Fn-lock emas, u faqat F tugmalar qatori nima qilishini o'zgartiradi.

### Ba'zi ilovalar displeyimda juda katta

GTK va X11 ilovalari dastlab 2x displey uchun chizilgan holda boshlanadi. Agar siz 1x displeyda bo'lsangiz, displey panelida (`Super + Ctrl + D`) u uchun 1x ni tanlang, keyin kattalashgan har qanday ilovani qayta ishga tushiring. [monitorlar](34-monitors.md#when-some-apps-come-out-oversized) ga qarang.

Spotify uchun UI ni kichraytirish uchun `Ctrl + Minus` dan foydalanishingiz mumkin (va uni kattalashtirish uchun `Ctrl + Plus`).

## Uskuna

### Barcha uskunam ishlayaptimi?

Terminalda `omarchy rollcall` ni ishga tushiring. U yangi yoki noodatiy uskunada yo'qolishga moyil bo'lgan narsalarni tekshiradi va har biri uchun sababi bilan pass, fail yoki skip deydi:

| Tekshiruv | Qachon o'tadi |
| --- | --- |
| `wifi` | Wi-Fi adapterida driver bor va NetworkManager undan foydalana oladi |
| `bluetooth` | Bluetooth kontrollerida driver bor va u yoqilgan |
| `audio-output` | Dinamiklar yoki naushniklar ovoz tizimiga yetib boradi |
| `audio-input` | O'rnatilgan mikrofon ham yetib boradi (noutbuklar) |
| `panel` | O'rnatilgan ekran ulangan (noutbuklar) |
| `backlight` | O'rnatilgan ekranning yorqinligini o'rnatish mumkin (noutbuklar) |
| `touchpad` | O'rnatilgan touchpad aniqlangan (noutbuklar) |
| `graphics` | Ish stoli CPU emas, GPU tomonidan chiziladi |
| `battery` | Batareya zaryadi va holatini o'qish mumkin |
| `services` | Hech bir tizim xizmati muvaffaqiyatsiz tugamagan |

Mashinangizda bo'lmagan uskuna o'tkazib yuboriladi, o'zingiz o'chirgan radio ham shunday. Ishlaydigan driveri bo'lmagan mavjud uskuna — bu muvaffaqiyatsizlik.

Faqat ba'zilarini ishga tushirish uchun tekshiruvlarni nomlang, masalan `omarchy rollcall wifi bluetooth`. U hech narsani o'zgartirmaydi va parol talab qilmaydi.

Hisobot tarmoq nomlari, seriya raqamlari va foydalanuvchi nomingiz kabi shaxsiy narsalarni qoldirib ketadi, shuning uchun uni to'g'ridan-to'g'ri [GitHub issue](https://github.com/omacom/omarchy/issues) ga yoki Discord dagi #omarchy-help ga qo'yishingiz mumkin.

### Wi-Fi, Bluetooth, audio yoki trackpad shunchaki ishlamay qoldi

Qayta yuklashdan oldin muammoli qismni o'zini qayta ishga tushirib ko'ring. Omarchy menyusida (`Super + Space`) _Update > Hardware_ da Wi-Fi, Bluetooth, Audio va Trackpad bor, va ulardan birini qayta yuklash "besh daqiqa oldin ishlayotgandi" holatlarining ko'pchiligini tuzatadi: qayta ulanmaydigan Bluetooth garnitura, suspend dan keyin o'chib qolgan trackpad, monitorni uzganingizda yo'qolgan ovoz.

### Tashqi dinamiklarim ovoz chiqarmayapti

Ehtimol, ular asosiy chiqish sifatida o'rnatilmagani uchun. Yuqori panelning o'ng tomonidagi dinamik belgisini bosing, shunda ovoz paneli ochiladi, u yerda chiqish qurilmasini tanlashingiz mumkin (va har bir ilova ovozini aralashtirishingiz ham mumkin).

### Noutbuk dinamiklarim noto'g'ri eshitilyapti

Ba'zi noutbuklarda Omarchy o'rnatilgan dinamiklarning chastota javobini tuzatadigan dinamik sozlamasini avtomatik qo'llaydi. `omarchy audio tuning status` sizga mashinangizda bittasi faol ekanini aytadi, va agar dinamiklarni xom holatda eshitishni afzal ko'rsangiz, `omarchy audio tuning off` uni o'chiradi.

### Suspend yoki hibernation ishonchli ishlamaydi

Hamma uskuna ham yaxshi uxlamaydi. Suspend ni `omarchy toggle suspend` bilan yashirishingiz va hibernation ni `omarchy hibernation remove` bilan olib tashlashingiz mumkin. [quvvat, uyqu va hibernation](37-system-sleep.md) ga qarang.

### Intel Mac imdagi kamera ko'rinmayapti

Uning proshivkasi Mac onlayn bo'lgandan keyin yuklab olinadi. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera) ga qarang.

## Ilovalar

### SSH agent yoki CLI uchun 1Password ning avtorizatsiya so'rovlari paydo bo'lmayapti

Ikkita mumkin bo'lgan sabab bor:

1. Hardware acceleration o'chirilgan. Boy tasdiqlash so'rovi paydo bo'lishi uchun 1Password da _Settings > Advanced > Use Hardware Acceleration_ yoqilgan bo'lishi kerak. Bu ishlay boshlashi uchun qayta yuklash talab qilinadi.
2. Siz yuklagandan beri 1Password ni ishga tushirmagansiz. Uni ishga tushiring, shunda so'rovlar paydo bo'ladi.

![Use Hardware Acceleration belgilangan 1Password ning Advanced sozlamalari](images/troubleshooting-1password.webp)
