# Quvvat, uyqu va hibernatsiya

Bu bob mashinangiz quvvatni qanday tejashi haqida: u ishlaydigan quvvat profili, uyqu (seansingiz xotirada saqlanadigan uyqu rejimi) va hibernatsiya (seansingiz diskka saqlanadi va mashina oʻchiriladi). Uyqu sukut boʻyicha yoqilgan. Hibernatsiyani sozlash uchun bitta buyruq kifoya. Agar ulardan biri qurilmangizda notoʻgʻri ishlasa, uni oʻchirib qoʻyishingiz mumkin.

### Quvvat profillari

Quvvat profili unumdorlikni batareya ishlash muddatiga almashadi. Noutbukda Omarchy profilingizni tarmoqqa ulangan holat va batareyada ishlayotgan holat uchun alohida eslab qoladi hamda siz ulaganingiz va uzganingiz sari ikkisi oʻrtasida almashib turadi. Dastlabki holatda bu AC quvvatida unumdorlik va batareyada muvozanatli deganidir.

Uni oʻzgartirishning eng tezkor yoʻli — yuqori paneldagi quvvat paneli (`Super + Ctrl + P`) boʻlib, u mashinangiz taklif qiladigan profillarni roʻyxatlaydi. Qoʻllab-quvvatlanadigan noutbuklarda u zaryad chegarasini ham belgilaydi, safarga chiqqan paytingiz uchun 100% gacha toʻldirish imkoniyati bilan.

![Batareya zaryadi, holati, bir kunlik batareya tarixi va uchta quvvat profili koʻrsatilgan quvvat paneli](images/power-panel.webp)

Terminaldan:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy powerprofiles list` | Mashinangiz taklif qiladigan profillarni koʻrsatadi |
| `omarchy powerprofiles set autodetect power-saver` | Hozir turgan holatingiz uchun profilni belgilaydi |
| `omarchy powerprofiles set battery power-saver` | Hech narsani uzmasdan, holat uchun profilni nomi boʻyicha belgilaydi |

Nimani tanlasangiz, keyingi safar oʻsha holatda boʻlganingizda aynan shuni olasiz.

Xotirasi juda kam boʻlgan yoki bor kuchini bitta vazifaga berishi kerak boʻlgan mashinada Omarchy ni yuqori panel, panellar va animatsiyalarsiz umuman ishga tushirishingiz mumkin. Qarang: [Kichik](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Uyquni yoqish/oʻchirish

Uyqu tizim menyusida, Omarchy menyusidagi _System_ ostida yoki `Super + Esc` da joylashgan. Batareyada ishlayotganda noutbuk qopqogʻini yopish ham uyquga oʻtkazadi (tarmoqqa ulanganingizda qopqoq nima qilishi haqida [monitorlar](34-monitors.md#extending-and-mirroring-laptop-displays) boʻlimiga qarang).

Agar uyqu mashinangizda barqaror ishlamasa, terminalda `omarchy toggle suspend` buyrugʻini ishga tushirib, bu parametrni tizim menyusidan yashiring. Xuddi shu buyruq uni qaytaradi.

### Hibernatsiyani yoqish/oʻchirish

Hibernatsiya siz soʻramaguningizcha sozlanmaydi:

1. Diskda joy yetarli ekaniga ishonch hosil qiling. Hibernatsiya yuklash diskingizda RAM hajmiga teng `/swap` jildini yaratadi, shuning uchun 32GB mashinada buning uchun har doim 32GB+ boʻsh joy kerak boʻladi.
2. Terminalda `omarchy hibernation setup` buyrugʻini ishga tushiring.
3. Tizim menyusida (_System_ yoki `Super + Esc`) hibernatsiya parametrini qidiring va u tizimingizda barqaror ishlashini tekshirib koʻring.

Agar ishlamasa, uni `omarchy hibernation remove` bilan yana olib tashlang.

Hibernatsiya ikkala yuklagich (systemd-boot yoki Limine) bilan ham ishlaydi, lekin [Secure Boot](49-security.md#secure-boot) yoqilgan paytda ishlamaydi va Apple Silicon Mac qurilmalarida mavjud emas.

### NVIDIA DGX Spark va boshqa GB10 mashinalari

DGX Spark va ASUS Ascent GX10 kabi NVIDIA GB10 mashinalarida uyqu va hibernatsiya oʻchirilgan, NVIDIA ning DGX OS tizimidagi kabi, chunki uyqu hali bu qurilmada ishlashi isbotlanmagan. Uyquni yoqish/oʻchirish va hibernatsiyani sozlash u yerda qoʻllanilmaydi.

Uyquni baribir qayta yoqish uchun `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` faylini `sudo rm` bilan olib tashlang. Shunda uyqu menyuga qaytadi va hibernatsiyani boshqa mashinalardagi kabi sozlash mumkin boʻladi. `sudo omarchy apply hardware --install-user "$USER"` buyrugʻini ishga tushirish faylni joyiga qaytaradi.
