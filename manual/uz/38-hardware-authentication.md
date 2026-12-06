# Apparat autentifikatsiyasi

Har safar parolingizni terishingiz shart emas. Omarchy noutbukingizning barmoq izi sensori yoki FIDO2 xavfsizlik kaliti bilan sizni autentifikatsiya qila oladi. Ikkalasi ham Omarchy menyusidan (`Super + Space`) sozlanadi.

| | Barmoq izi | FIDO2 kaliti |
| --- | --- | --- |
| Bloklash ekranidan blokdan chiqarish | Ha | Yo‘q |
| Terminaldagi `sudo` | Ha | Ha |
| Tizim avtorizatsiya so‘rovlari | Ha | Ha |

### Barmoq izi bilan autentifikatsiya

Omarchy menyusida _Setup > Security > Fingerprint_ ni ishga tushiring. Bu sensorga tegganingiz sari to‘lib boradigan to‘liq ekranli barmoq izi tasvirini ochadi. Orqa planda Omarchy barmoq izi paketini o‘rnatadi, izingizni to‘playdi va uni tekshiradi.

Shundan so‘ng barmoq izingizdan bloklash ekranidan blokdan chiqarish (uni `Super + Ctrl + L` bilan ishga tushirishingiz mumkin), sudo rejimiga kirish va tizim so‘rovlarini avtorizatsiya qilish uchun foydalanishingiz mumkin.

Bilish kerak bo‘lgan bir nechta narsa:

- Bloklash ekrani displeyni o‘chirganidan so‘ng, sensor quvvatni tejash uchun dam oladi, shuning uchun unga tegishdan oldin istalgan tugma yoki tachpad bilan ekranni uyg‘oting.
- Noutbuk qopqog‘i yopiq bo‘lganda, barmoq izi so‘rovi avtomatik ravishda o‘tkazib yuboriladi, shuning uchun yeta olmaydigan sensorni kutish o‘rniga to‘g‘ridan-to‘g‘ri parol so‘roviga o‘tasiz.
- Agar aks holda sensori yo‘q tashqi klaviaturada ishlashingiz kerak bo‘lsa, `sudo` barmoq izingizni so‘raganda `Ctrl + C` ni bosing.

Barmoq izi autentifikatsiyasini _Remove > Security > Fingerprint_ bilan olib tashlang.

### FIDO2 autentifikatsiyasi

Agar FIDO2 qurilmasidan foydalanayotgan bo‘lsangiz, uni _Setup > Security > Fido2_ bilan sozlang. U `sudo` va tizim avtorizatsiya so‘rovlarini qamrab oladi, lekin kompyuteringizni blokdan chiqarishni emas.

Uni _Remove > Security > Fido2_ bilan olib tashlang.
