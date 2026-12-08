# Uskuna orqali autentifikatsiya

Har safar parolingizni kiritishingiz shart emas. Omarchy sizni noutbukingizning barmoq izi sensori yoki FIDO2 xavfsizlik kaliti yordamida autentifikatsiya qilishi mumkin. Ikkalasi ham Omarchy menyusidan (`Super + Space`) sozlanadi.

| | Barmoq izi | FIDO2 kaliti |
| --- | --- | --- |
| Qulflangan ekrandan qulfni ochish | Ha | Yo'q |
| Terminaldagi `sudo` | Ha | Ha |
| Tizim avtorizatsiya so'rovlari | Ha | Ha |

### Barmoq izi orqali autentifikatsiya

Omarchy menyusida _Setup > Security > Fingerprint_ ni ishga tushiring. Bu butun ekranni egallagan barmoq izini ochadi, u sensorga tegishingiz bilan to'lib boradi. Orqa fonda Omarchy barmoq izi paketini o'rnatadi, izingizni oladi va uni tekshiradi.

Shundan keyin barmoq izingizdan qulflangan ekrandan qulfni ochish (uni `Super + Ctrl + L` bilan chaqirishingiz mumkin), sudo rejimiga kirish va tizim so'rovlarini avtorizatsiya qilish uchun foydalanishingiz mumkin.

Bilishingiz kerak bo'lgan bir nechta narsa:

- Qulflangan ekran displeyni o'chirib qo'ygandan keyin, sensor quvvatni tejash uchun dam oladi, shuning uchun unga tegishdan oldin istalgan tugma yoki touchpad bilan ekranni uyg'oting.
- Noutbukingiz qopqog'i yopiq bo'lganda, barmoq izi so'rovi avtomatik ravishda o'tkazib yuboriladi, shuning uchun yetib bora olmaydigan sensorni kutib o'tirmasdan, to'g'ridan-to'g'ri parol so'roviga o'tasiz.
- Agar sensori bo'lmagan tashqi klaviaturada ishlashingiz kerak bo'lsa, `sudo` barmoq izingizni so'raganda `Ctrl + C` ni bosing.

Barmoq izi orqali autentifikatsiyani _Remove > Security > Fingerprint_ bilan olib tashlang.

### FIDO2 orqali autentifikatsiya

Agar FIDO2 qurilmasidan foydalanayotgan bo'lsangiz, uni _Setup > Security > Security Key_ bilan sozlang. U `sudo` va tizim avtorizatsiya so'rovlarini qamrab oladi, lekin kompyuteringiz qulfini ochishni emas.

Uni _Remove > Security > Security Key_ bilan olib tashlang.
