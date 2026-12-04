# Tizim uyqusi

Omarchy sukut bo'yicha to'xtatib turishni, sozlangandan keyin esa hibernatsiyani yoqadi, lekin mashinangizda ulardan biri bilan muammolar bo'lsa, ularni o'chirib qo'yishingiz mumkin.

NVIDIA GB10 mashinalarida, masalan DGX Spark va ASUS Ascent GX10 da, NVIDIA'ning DGX OS'idagi kabi to'xtatib turish va hibernatsiya o'chirilgan, chunki uyqu hali bu apparat ta'minotida ishlashi ko'rsatilmagan. To'xtatib turishni yoqish/o'chirish va hibernatsiyani sozlash u yerda qo'llanilmaydi. Uyquni qayta yoqish uchun `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` ni `sudo rm` bilan olib tashlang; shundan keyin Suspend menyuga qaytadi va hibernatsiyani boshqa mashinalardagi kabi sozlash mumkin. `sudo omarchy apply hardware --install-user "$USER"` ni ishga tushirish faylni joyiga qaytaradi.

### Quvvat profillari

Noutbukda Omarchy quvvat profilingizni tarmoqqa ulangan holat va batareyada ishlash holati uchun alohida eslab qoladi va siz ulaganda hamda uzganda ular o'rtasida almashadi. Sukut bo'yicha bu AC da unumdorlik va batareyada muvozanatli deganidir.

Uni o'zgartirishning eng tez usuli — yuqori paneldagi quvvat paneli (`Super + Ctrl + P`), u mashinangiz taklif qiladigan profillarni ro'yxatlaydi. Qo'llab-quvvatlanadigan noutbuklarda u zaryad chegarasini ham o'rnatadi, sayohat qilganingizda 100% gacha to'ldirish imkoniyati bilan.

Mashinangiz nimani taklif qilishini `omarchy powerprofiles list` bilan ko'rishingiz, hozir bo'lgan holatingiz uchun keraklisini esa `omarchy powerprofiles set autodetect power-saver` bilan o'rnatishingiz mumkin. Hech narsani uzmasdan boshqa holatni o'rnatish uchun uni to'g'ridan-to'g'ri nomlang: `omarchy powerprofiles set battery power-saver`. Nimani tanlasangiz, keyingi safar shu holatda bo'lganingizda aynan o'shani olasiz.

### To'xtatib turishni yoqish/o'chirish

To'xtatib turishni terminaldan `omarchy toggle suspend` ni ishga tushirib yoqasiz/o'chirasiz. Bu shunchaki _System_ (yoki `Super + Esc`) ostidagi variantni ko'rsatadi/yashiradi, keyin uning tizimingizda barqaror ishlashini tekshirib ko'rishingiz mumkin. Agar ishlamasa, xuddi shu buyruq bilan uni yana yashirib qo'yishingiz mumkin.

### Hibernatsiyani yoqish/o'chirish

Hibernatsiyani terminaldan `omarchy hibernation setup` ni ishga tushirib sozlaysiz (u Apple Silicon Mac'larda mavjud emas). Hibernatsiya yuklanish diskingizda jismoniy RAM ajratmangiz o'lchamidagi /swap subvolume yaratadi, shuning uchun yetarlicha bo'sh joyingiz borligiga ishonch hosil qiling. 32GB mashinada bu volume uchun sizga har doim 32GB+ bo'sh joy kerak bo'ladi. Hibernatsiya systemd-boot bilan ham, Limine bilan ham ishlaydi, lekin [Secure Boot](48-security.md#secure-boot) yoqilgan paytda ishlamaydi.

Sozlangandan keyin _System_ (yoki `Super + Esc`) ostida hibernate variantini ko'rasiz, keyin uning tizimingizda barqaror ishlashini tekshirib ko'rishingiz mumkin. Agar ishlamasa, `omarchy hibernation remove` ni ishga tushirib uni yana olib tashlashingiz mumkin.
