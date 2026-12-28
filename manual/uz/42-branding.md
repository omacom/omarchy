# Brending

Ekran saqlovchisi ham, Haqida ekrani ham matn belgilari bilan chizilgan Omarchy logotipini ko'rsatadi. Uni kompaniyangiz logotipi, o'zingizning rasmingiz yoki bir necha so'z bilan almashtirishingiz mumkin. Ikkalasi ham Omarchy menyusidagi (`Super + Space`) _Tashqi ko'rinish > Brending_ bo'limi ostida o'zgartiriladi.

### Ekran saqlovchisi

Ekran saqlovchisining logotipini _Tashqi ko'rinish > Brending > Ekran saqlovchisi_ bo'limi ostida o'zgartiring. Bu ASCII logotip, shuning uchun matnni to'g'ridan-to'g'ri tahrirlashingiz mumkin, lekin unga png yoki svg rasm ham berishingiz mumkin va Omarchy uni ASCII shakliga aylantiradi. Juda zo'r ko'rinadi.

![Ekran saqlovchisi Omarchy logotipini matn belgilari bilan jonlantirayotgani](images/branding-screensaver.webp)

O'sha menyuda uchta yozuv bor:

- **Matnni tahrirlash** tahrirlovchingizda `~/.config/omarchy/branding/screensaver.txt` faylini ochadi. Xohlagan narsangizni yozing yoki joylashtiring: ASCII san'ati, ismingiz, bezar so'z. Saqlang va chiqing, ekran saqlovchisi uni ko'rishingiz uchun darhol ishga tushadi.
- **Rasmdan o'rnatish** png yoki svg uchun fayl tanlagichni ochadi, uni ASCII shakliga aylantiradi va natijani ko'rsatadi. Aniq siluetli logotiplar rasmlardan ancha yaxshi ishlaydi.
- **Standart holatni tiklash** Omarchy logotipini qaytaradi.

### Haqida ekrani

Xuddi shu uchta variant Omarchy menyusidan oladigan _Haqida_ ekrani uchun _Tashqi ko'rinish > Brending > Haqida_ bo'limi ostida joylashgan va ular xuddi shunday ishlaydi. Fayl `~/.config/omarchy/branding/about.txt` bo'lib, Haqida oynasi har bir o'zgarishdan keyin ochiladi. Haqida rasmi ekran saqlovchisinikidan kichikroq hajmga aylantiriladi, chunki u displeyingizni to'ldirish o'rniga oynaga sig'ishi kerak.

Oyna ochiq turgan paytda, har bir necha soniyada rasm bo'ylab yorqin oq yorug'lik chizig'i o'tadi. Sizning o'z rasmingiz ham uni oladi, agar undagi har bir belgi bir ustun kengligida bo'lsa, _Rasmdan o'rnatish_ yaratadigan har qanday narsa shunday. Emoji yoki ikki kenglikdagi belgilardan qurilgan rasm harakatsiz qoladi, o'zingizning fastfetch konfiguratsiyangizni saqlasangiz, ekran ham shunday qoladi. Bu ataylab qilingan, xato emas.

![Yonida apparat va dasturiy ta'minot tafsilotlari bilan Omarchy logotipi tushirilgan Haqida ekrani](images/branding-about.webp)

### Rasmlarni o'zingiz aylantirish

_Rasmdan o'rnatish_ variantlarining ikkalasi ham shunchaki `omarchy transcode ascii` ni chaqiradi, agar aylantirish ustidan nazoratni istasangiz, uni to'g'ridan-to'g'ri ishga tushirishingiz mumkin:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

U terminal ustunlari va satrlarida `--width` va `--height` ni, `braille` (standart va ancha nozikroq) yoki `block` dan iborat `--mode` ni, qaysi piksellar logotipning bir qismi deb hisoblanishini hal qilish uchun `--threshold` foizini va logotipingiz qorong'i fonda yorqin bo'lganda `--invert` ni oladi. Agar aylantirish dog' bo'lib chiqsa, threshold odatda burash kerak bo'lgan tugmadir.

### Logotip o'rniga so'zlar

`omarchy ascii` matnni Omarchy yozuvining o'zi chizilgan FIGlet shrifti bo'lgan Delta Corps Priest 1 da chizadi, shuning uchun ekran saqlovchisi rasm ko'rsatish o'rniga biror narsa deyishi mumkin:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

U matnni argumentlar sifatida oladi yoki hech biri berilmasa, uni quvurdan o'qiydi. Shriftda faqat harflar va bo'shliqlar bor, raqamlar yoki tinish belgilari yo'q, shuning uchun boshqa har qanday narsa tashlab ketiladi va buyruq qaysi belgilarni tashlab ketganini aytadi.
