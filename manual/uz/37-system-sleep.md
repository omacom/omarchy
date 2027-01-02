# Quvvat, Uyqu va Gibernatsiya

Bu bob mashinangiz quvvatni qanday tejashini tushuntiradi: u ishlaydigan quvvat profili, suspend (sessiyangiz xotirada saqlanib qoladigan uyqu) va gibernatsiya (sessiyangiz diskka saqlanadi va mashina o'chiriladi). Suspend sukut bo'yicha yoqilgan. Gibernatsiyani sozlash uchun bitta buyruq kifoya. Agar ulardan biri qurilmangizda noto'g'ri ishlasa, uni o'chirib qo'yishingiz mumkin.

### Quvvat profillari

Quvvat profili samaradorlik va batareya ishlash muddati o'rtasida tanlov qiladi. Noutbukda Omarchy profilingizni elektr tarmog'iga ulangan holat va batareyada ishlayotgan holat uchun alohida eslab qoladi va siz ulab, uzganingizda ikkalasi o'rtasida almashinadi. Dastlabki holatda bu AC rejimida samaradorlik, batareyada esa muvozanatli rejim deganidir.

Uni o'zgartirishning eng tezkor yo'li — yuqori paneldagi quvvat paneli (`Super + Ctrl + P`), u mashinangiz taklif qiladigan profillarni sanab o'tadi. Agar noutbukingizda samaradorlik tugmasi bo'lsa, u profillarni navbat bilan almashtiradi. Qo'llab-quvvatlanadigan noutbuklarda u zaryad chegarasini ham belgilaydi, safarga chiqqaningizda 100% gacha to'ldirish imkoniyati bilan birga.

![Batareya zaryadi, holati, bir kunlik batareya tarixi va uchta quvvat profilini ko'rsatadigan quvvat paneli](images/power-panel.webp)

Terminaldan:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy powerprofiles list` | Mashinangiz taklif qiladigan profillarni ko'rsatadi |
| `omarchy powerprofiles set autodetect power-saver` | Hozir siz bo'lgan holat uchun profilni belgilaydi |
| `omarchy powerprofiles set battery power-saver` | Hech narsani uzmasdan, holatni nomi bo'yicha ko'rsatib, u uchun profilni belgilaydi |

Siz qaysini tanlasangiz, keyingi safar o'sha holatda bo'lganingizda aynan o'shani olasiz.

Xotirasi juda kam bo'lgan mashinada yoki bor kuchini bitta ishga berishi kerak bo'lgan mashinada Omarchy ni yuqori panel, panellar va animatsiyalarsiz umuman ishlatishingiz mumkin. Qarang: [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Suspend ni yoqib-o'chirish

Suspend tizim menyusida, Omarchy menyusidagi _System_ ostida yoki `Super + Esc` da joylashgan. Batareyada ishlayotganda noutbuk qopqog'ini yopish ham suspend qiladi (elektr tarmog'iga ulanganingizda qopqoq nima qilishini bilish uchun [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) ga qarang).

Agar suspend mashinangizda barqaror ishlamasa, bu imkoniyatni tizim menyusidan yashirish uchun terminalda `omarchy toggle suspend` buyrug'ini ishga tushiring. Xuddi shu buyruq uni qaytaradi.

### Gibernatsiyani yoqib-o'chirish

Gibernatsiya siz so'ramaguningizcha sozlanmaydi:

1. Diskda yetarlicha joy borligiga ishonch hosil qiling. Gibernatsiya yuklash diskingizda RAM hajmiga teng `/swap` jildini yaratadi, shuning uchun 32GB li mashinada buning uchun har doim 32GB+ bo'sh joy kerak bo'ladi.
2. Terminalda `omarchy hibernation setup` buyrug'ini ishga tushiring.
3. Tizim menyusida (_System_ yoki `Super + Esc`) gibernatsiya imkoniyatini toping va u tizimingizda barqaror ishlashini tekshirib ko'ring.

Agar ishlamasa, uni `omarchy hibernation remove` bilan yana olib tashlang.

Gibernatsiya ikkala yuklagich (systemd-boot yoki Limine) bilan ham ishlaydi, lekin [Secure Boot](49-security.md#secure-boot) yoqilgan vaqtda ishlamaydi va u Apple Silicon Mac larida mavjud emas.

### NVIDIA DGX Spark va boshqa GB10 mashinalari

NVIDIA GB10 mashinalarida, masalan DGX Spark va ASUS Ascent GX10 da, suspend va gibernatsiya o'chirilgan, NVIDIA ning DGX OS dagi kabi, chunki uyqu rejimi hali bu qurilmada ishlashi isbotlanmagan. Suspend ni yoqib-o'chirish va gibernatsiyani sozlash u yerda qo'llanilmaydi.

Uyqu rejimini baribir qayta yoqish uchun `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` ni `sudo rm` bilan olib tashlang. Shunda suspend menyuga qaytadi va gibernatsiyani boshqa mashinalardagi kabi sozlash mumkin bo'ladi. `sudo omarchy apply hardware --install-user "$USER"` buyrug'ini ishga tushirish faylni qayta joyiga qo'yadi.
