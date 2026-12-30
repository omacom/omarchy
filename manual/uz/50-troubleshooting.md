# Muammolarni bartaraf etish

Bu bob biror narsa buzilganda kerak bo'ladi. Alomatingizni pastdan toping. «Qanday qilib...» degan savollar uchun [tez-tez beriladigan savollar](51-faq.md) ga qarang.

Muammoingiz bu yerda bo'lmasa, terminalda `omarchy debug` ni ishga tushiring. _Upload log_ ni tanlang va havolani [Discord](https://omarchy.org/discord) dagi #omarchy-help da ulashing. Agar oflayn bo'lsangiz, _Save in current directory_ ni tanlang va yana onlayn bo'lganingizda logni ulashing.

## O'rnatish va ishga tushirish

### USB fleshka yuklanmayapti

Fleshkani yuklashdan oldin UEFI sozlamalarida (BIOS deb ham ataladigan proshivka sozlamalari ekrani) **Secure Boot** ni o'chiring, lekin **TPM 2.0** ni yoqilgan holda qoldiring. Secure Boot yoqilgan bo'lsa, o'rnatuvchi ishga tusha olmaydi. Omarchy o'rnatilgach, [Secure Boot ni qayta sozlaysiz](49-security.md#secure-boot). [Omarchy ni o'rnatish](02-getting-started.md) ga qarang.

### Ishga tushishda disk parolini tera olmayman

Katta ehtimol bilan siz Bluetooth klaviaturasidan foydalanayapsiz. Ishga tushishda disk parolini undan kiritib bo'lmaydi, xuddi PC da BIOS ga kirish uchun Bluetooth klaviaturasidan foydalana olmaganingizdek. Kabelli yoki 2.4GHz donglli klaviaturadan foydalaning. [Omarchy ni o'rnatish](02-getting-started.md) ga qarang.

### Windows yuklanish menyusidan yo'qoldi

Qaysi yuklovchingiz borligini ko'rish uchun `omarchy boot backend` ni ishga tushiring. `systemd-boot` bo'lsa, menyuni ko'rsatish uchun kompyuter ishga tushayotganda `Space` ni bosib turing va agar Windows ro'yxatda bo'lmasa, uning o'rniga kompyuteringizning o'z yuklanish menyusidan Windows Boot Manager ni tanlang. `limine` bo'lsa, Windows ni qo'shish uchun `limine-scan` ni ishga tushiring. [Qo'sh yuklanish](04-dual-boot-install.md#choosing-your-os-at-boot) ga qarang.

### Windows BitLocker tiklash kalitini so'rayapti

Bu BitLocker li Windows Omarchy yuklanish menyusidan ishga tushirilganda sodir bo'ladi. Uning o'rniga uni kompyuteringizning o'z yuklanish menyusidan ishga tushiring. [Qo'sh yuklanish](04-dual-boot-install.md#turning-bitlocker-back-on) ga qarang.

### Secure Boot sozlash muvaffaqiyatsiz tugaydi yoki xato beradi

[Secure Boot muammolarini bartaraf etish jadvali](49-security.md#troubleshooting) ga qarang.

## Yangilanishlar

### Yangilanish tizimimni buzdi

Yangilanishdan sal oldin olingan suratga qayting: [tizim suratlari](48-system-snapshots.md) ga qarang. Agar bu yordam bermasa, `omarchy debug` ni ishga tushiring, _Upload log_ ni tanlang va havolani [Discord](https://omarchy.org/discord) dagi #omarchy-help da ulashing. Oxirgi chora sifatida `omarchy reinstall` barcha standart paketlar va konfiguratsiyani qayta o'rnatadi va o'zingizning konfiguratsiya o'zgarishlaringizni ustidan yozadi. [Standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults) ga qarang.

## Tizimga kirish

### Parolim tizimga kirishda yoki sudo da rad etilmoqda

Katta ehtimol bilan siz uni o'n marta noto'g'ri tergansiz va bloklanib qolgansiz. Bloklash ikki daqiqadan keyin o'z-o'zidan bekor bo'ladi.

Agar sizda boshqa administrator hisobi bo'lsa, matn konsolida unga kirish uchun `Ctrl + Alt + F2` ni bosing va `sudo faillock --reset --user <your-username>` ni ishga tushiring. Aks holda, qayta urinishdan oldin bloklash bekor bo'lishini kuting.

### Parolim qabul qilinadi, lekin men login ekraniga qaytaman

Buzilgan sessiya muhiti fayli parolingiz to'g'ri bo'lsa ham ish stoli ishga tushishiga to'sqinlik qilishi mumkin. Bu ayniqsa `~/.config/uwsm/env.d/` ni tahrirlagandan keyin tekshirishga arziydi.

`Ctrl + Alt + F2` ni bosing, odatdagi foydalanuvchi nomingiz va parolingiz bilan kiring va joriy yuklanishning foydalanuvchi jurnalini ko'ring:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Muhit fayllaringizdan birini nomlaydigan xatoni qidiring va qayta kirishga urinishdan oldin o'sha faylni `env.d` dan boshqa joyga ko'chiring. Masalan, agar xato `99-custom` ni nomlasa:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Qayta belgilash ishlayotganda halokatli xato ish stoli ishga tushishiga to'sqinlik qilishi mumkin. Tizim surati bilan qaytarish bu fayllarni `/home` da qanday bo'lsa, shundayligicha qoldiradi.

Kira olganingizdan keyin saqlangan nusxani orqaga ko'chirishdan oldin uni tuzating. `bash -n` faylni ishga tushirmasdan sintaksis xatolarini topadi. O'zgarishlarni sinayotganda ishlaydigan terminalni ochiq qoldiring.

### Ish stoli ishga tushmayapti yoki mashinada u uchun xotira yetarli emas

Tiny — bu oyna boshqaruvchisidan boshqa hamma narsasi olib tashlangan Omarchy. Sizda tezkor tugmalaringiz va haqiqiy oynalaringiz bilan Hyprland, ish maydonlari, soat va batareya bilan kichik holat paneli, hamda `Super + Space` da ilovalarni ochadigan va qayta yuklaydigan yoki o'chiradigan kichik ishga tushirgich bo'ladi. Yuqori panel, panellar, bildirishnomalar va animatsiyalar o'chirilgan holda qoladi.

Sizga u ikki holatda kerak bo'ladi: to'liq ish stoli ishga tushmaganda qayta kirish yo'li sifatida, yoki xotirasi juda kam mashinani (2 GB li noutbuk, Raspberry Pi) ishga tushirish uchun, yoxud barcha xotirasini bitta ishga, masalan, mahalliy modelga berishi kerak bo'lgan mashina uchun.

Ish stoli buzilganda bitta yuklanish uchun kirish uchun:

1. Kompyuter ishga tushayotganda yuklanish menyusini chiqaring. systemd-boot da `Space` ni bosib turing. Limine da u paydo bo'lishi bilanoq istalgan tugmani bosing. (`omarchy boot backend` hamma narsa ishlayotgan paytda sizda qaysi biri borligini aytgan edi; agar bilmasangiz, ikkalasini ham sinab ko'ring.)
2. systemd-boot da _Tiny Omarchy_ ni tanlang. Limine da Omarchy yozuvida `e` ni bosing va yadro buyruq qatorining oxiriga `omarchy.tiny` ni qo'shing.
3. Kiring, terminal oching va buzilgan narsani tuzating. Keyingi yuklanish yana to'liq ish stoli bo'ladi.

Aksincha aytmaguningizcha Tiny da qolish uchun:

1. System menyusini oching (`Super + Escape`), `Ctrl` ni bosib turing, shunda _Reboot_ _Reboot into Tiny_ ga aylanadi. Yoki `omarchy system tiny on` ni ishga tushiring.
2. Orqaga qaytish uchun `omarchy system tiny off` ni ishga tushiring, u to'liq ish stoliga qayta yuklanadi.

`omarchy system tiny status` sizga hozir qaysi birida ekaningizni va keyingi yuklanish qaysi biri bo'lishini aytadi.

Tiny da bir nechta narsa boshqacha ishlaydi, chunki ularni odatda bajaradigan qismlar ishlamayotgan bo'ladi:

- `Super + Ctrl + L` bilan qulflash, qopqoqni yopish yoki to'xtatib turish sizni login ekraniga chiqaradi. Mashina bekor turganda hech narsa qulflanmaydi, lekin noutbukda yozmasdan yoki ko'rsatgichni harakatlantirmasdan o'n daqiqa o'tgach ekran o'chadi (faqat aylantirish, bosish yoki teginish hisobga olinmaydi) va istalgan tugma uni qayta yoqadi. Videolar va o'yinlar uni yoqilgan holda ushlab turadi.
- Bildirishnomalar yo'q.
- Wi-Fi va Bluetooth terminaldan sozlanadi: Wi-Fi uchun `nmtui`, va `omarchy bluetooth` ni ishlatishdan oldin Bluetooth ni yoqish uchun `omarchy bluetooth start`.
- Parol so'rovi chiqishi kerak bo'lgan har qanday narsa o'rniga terminalda `sudo` ni talab qiladi.
- Mavzular `omarchy theme set` bilan o'zgartiriladi.

## Klaviatura va displey

### Barcha Super tezkor tugmalarim ishlamay qoldi

Ba'zi ASUS ROG va TUF noutbuklarida `Fn + Super` — bu proshivkadagi Windows tugmasi qulfini yoqib-o'chiradigan, osongina ko'zdan qochiriladigan akkord (o'yin uchun mo'ljallangan, toki siz tasodifan o'yindan chiqib ketmaysiz). Ekranda hech narsa bu sodir bo'lganini sizga aytmaydi. Qulf yoqilgan paytda Super umuman hech narsa chiqarmaydi, shuning uchun Super dan foydalanadigan har bir Omarchy tezkor tugmasi shunchaki to'xtaydi va Hyprland buzilgandek ko'rinadi.

`~/.config/hypr/` ni kovlashdan oldin `Fn + Super` ni bir marta bosing va agar bu Super ni qaytarmasa, qulfni yoqilgan holda qoldirmaslik uchun uni yana bosing. Bu Fn-lock emas, u faqat F tugmalar qatori nima qilishini o'zgartiradi.

### Ba'zi ilovalar displeyimda juda katta yoki juda kichik

GTK va X11 ilovalari barcha displeylarda bitta masshtabni baham ko'radi. Bir nechta ekran ulangan bo'lsa, ilovalar zichroq bo'lganida kichik ko'rinishi mumkin. Agar ilovalar haddan tashqari katta bo'lsa, `~/.config/hypr/monitors.lua` da `GDK_SCALE` qayta belgilanishini tekshiring. Displey panelida (`Super + Ctrl + D`) displeyingiz uchun masshtab tanlang va ta'sirlangan ilovalarni qayta ishga tushiring. [Monitorlar](34-monitors.md#when-some-apps-come-out-oversized) ga qarang.

Spotify uchun interfeysni kichraytirish uchun `Ctrl + Minus` dan foydalanishingiz mumkin (va uni kattalashtirish uchun `Ctrl + Plus` dan).

## Qurilmalar

### Barcha qurilmalarim ishlayaptimi?

Terminalda `omarchy rollcall` ni ishga tushiring. U yangi yoki g'ayrioddiy qurilmalarda yo'qolib qolishga moyil bo'lgan narsalarni tekshiradi va har biri uchun sababi bilan birga o'tdi, muvaffaqiyatsiz yoki o'tkazib yuborildi deydi:

| Tekshiruv | Qachon muvaffaqiyatli o'tadi |
| --- | --- |
| `wifi` | Wi-Fi adapterida drayver bor va NetworkManager undan foydalana oladi |
| `bluetooth` | Bluetooth kontrollerida drayver bor va u yoqilgan |
| `audio-output` | Karnaylar yoki quloqchinlar ovoz tizimiga yetib boradi |
| `audio-input` | O'rnatilgan mikrofon ham shunday qiladi (noutbuklar) |
| `panel` | O'rnatilgan ekran ulangan (noutbuklar) |
| `backlight` | O'rnatilgan ekran yorqinligini sozlash mumkin (noutbuklar) |
| `touchpad` | O'rnatilgan touchpad aniqlandi (noutbuklar) |
| `graphics` | Ish stolini CPU emas, GPU chizadi |
| `battery` | Batareya zaryadi va holatini o'qish mumkin |
| `services` | Hech bir tizim xizmati muvaffaqiyatsiz tugamagan |

Mashinangizda bo'lmagan qurilma o'tkazib yuboriladi, o'zingiz o'chirgan radio ham shunday. Ishlaydigan drayveri bo'lmagan, lekin mavjud qurilma muvaffaqiyatsizlikdir.

Faqat ba'zilarini ishga tushirish uchun tekshiruvlarni nomlang, masalan, `omarchy rollcall wifi bluetooth`. U hech narsani o'zgartirmaydi va parol talab qilmaydi.

Hisobot tarmoq nomlari, seriya raqamlari va foydalanuvchi nomingiz kabi shaxsiy narsalarni qoldirib ketadi, shuning uchun siz uni to'g'ridan-to'g'ri [GitHub muammo yozuvi](https://github.com/omacom/omarchy/issues) ga yoki Discord dagi #omarchy-help ga joylashingiz mumkin.

### Wi-Fi, Bluetooth, audio yoki trackpad birdan ishlamay qoldi

Qayta yuklashdan oldin aybdor qismni o'zini qayta ishga tushirib ko'ring. Omarchy menyusidagi (`Super + Space`) _Update > Hardware_ da Wi-Fi, Bluetooth, Audio va Trackpad bor va ulardan birini qayta yuklash «besh daqiqa oldin ishlayotgandi» holatlarining aksariyatini bartaraf etadi: qayta ulanmaydigan Bluetooth garniturasi, to'xtatib turishdan keyin o'lib qolgan trackpad, monitorni uzganingizda yo'qolgan ovoz.

### Tashqi karnaylarim ovoz chiqarmayapti

Katta ehtimol bilan ular asosiy chiqish sifatida o'rnatilmagan. Yuqori panelning o'ng tomonidagi karnay belgisini bosing, shunda chiqish qurilmasini tanlashingiz mumkin bo'lgan ovoz paneli ochiladi (va har bir ilova uchun ovozlarni aralashtirishingiz ham mumkin).

### Noutbuk karnaylarim g'alati eshitilmoqda

Ba'zi noutbuklarda Omarchy o'rnatilgan karnaylarning chastota javobini to'g'rilaydigan karnay sozlashini avtomatik qo'llaydi. `omarchy audio tuning status` sizga mashinangizda ulardan biri faol ekanini aytadi va agar karnaylarni xom holida eshitishni afzal ko'rsangiz, `omarchy audio tuning off` uni o'chiradi.

### To'xtatib turish yoki gibernatsiya ishonchli ishlamaydi

Barcha qurilmalar ham yaxshi uxlamaydi. `omarchy toggle suspend` bilan to'xtatib turishni yashirishingiz va `omarchy hibernation remove` bilan gibernatsiyani olib tashlashingiz mumkin. [Quvvat, uyqu va gibernatsiya](37-system-sleep.md) ga qarang.

### Intel Mac imdagi kamera ko'rinmayapti

Uning proshivkasi Mac onlayn bo'lgach yuklab olinadi. [FaceTime HD kamerasi](05-mac-support.md#the-facetime-hd-camera) ga qarang.

## Ilovalar

### SSH agenti yoki CLI uchun 1Password avtorizatsiya so'rovlari paydo bo'lmayapti

Buning ikkita mumkin bo'lgan sababi bor:

1. Apparat tezlashtiruvi o'chirilgan. Boy tasdiqlash so'rovi paydo bo'lishi uchun 1Password da _Settings > Advanced > Use Hardware Acceleration_ yoqilgan bo'lishi kerak. Bu ishlay boshlashi uchun qayta yuklash talab qilinadi.
2. Siz yuklanganingizdan beri 1Password ni ishga tushirmagansiz. Uni ishga tushiring, shunda so'rovlar paydo bo'ladi.

![Use Hardware Acceleration belgilangan 1Password Advanced sozlamalari](images/troubleshooting-1password.webp)
