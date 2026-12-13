# Brauzerlar

Omarchy standart brauzer sifatida [Google Chrome](https://www.google.com/chrome/) bilan birga keladi. `Super + Shift + Return` (yoki `Super + Shift + B`) uni ochadi, `Super + Shift + Alt + B` esa shaxsiy oynani ochadi. U tizimingizning qolgan qismi bilan uyg‘un ko‘rinadigan qilib mavzulashtirilgan va har bir [veb-ilova](19-web-apps.md) uning ichida ishlaydi.

![Omarchy mavzusidagi Google Chrome omarchy.org saytini ko‘rsatmoqda](images/browsers-chrome.webp)

Chrome to‘g‘ridan-to‘g‘ri brauzer oynasiga ochiladi: hech qanday xush kelibsiz ekrani yoki tizimga kirish so‘rovi yo‘q, foydalanish statistikasi va nosozlik hisobotlari Google’ga yuborilmaydi, reklamaning maxfiyligiga oid so‘rovlar esa o‘chirib qo‘yilgan. Sinxronlashni istaganingizda istalgan vaqtda profil tugmasi orqali Google hisobingizga kirishingiz mumkin.

Agar Chrome didingizga mos kelmasa, undan foydalanishga mahkum emassiz. Omarchy menyusidagi _Install > Browser_ bo‘limida [Chromium](https://www.chromium.org/) (Chrome yaratilgan oddiy ochiq kodli versiya), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) va [Ladybird](https://ladybird.org/) brauzerlarini topasiz (Edge faqat x86 mashinalarida). Bittasini tanlang, Omarchy uni o‘rnatadi, maqbul standart sozlamalar bilan sozlaydi va joriy mavzuingizni unga qo‘llaydi.

## Bittasini standart qilib belgilash

Brauzerni o‘rnatish uni standart brauzerga aylantirmaydi. Uni almashtirish uchun _Setup > Defaults > Browser_ bo‘limiga o‘ting va bittasini tanlang. Joriy standart brauzer tasdiq belgisi bilan belgilanadi, hali sizda yo‘q brauzerni tanlasangiz, u avval o‘rnatiladi.

Terminaldan bu quyidagicha amalga oshiriladi:

```bash
omarchy default browser firefox
```

Uni hech qanday argumentsiz ishga tushirsangiz, joriy standart brauzerni ko‘rsatadi. Bu standart qiymatni butun tizim uchun belgilaydi, shuning uchun faqat Omarchy tezkor tugmalari unga amal qilib qolmaydi. Havolani ochadigan har qanday narsa, suhbat ilovasidan tortib terminal buyrug‘igacha, siz tanlagan brauzerga o‘tadi.

## URL nusxalash va videoni yuklab olish

Chromium oilasiga mansub brauzerlar (Chromium’ning o‘zi, Chrome, Edge, Brave va Brave Origin) uchta Omarchy kengaytmasi bilan birga keladi: ulardan ikkitasi brauzerdan tashqariga chiqib, tizimingizning qolgan qismiga ulanadi, bittasi esa WhatsApp’ni tartibga soladi.

**Copy URL** joriy varaq manzilini `Alt + Shift + L` yordamida almashish buferingizga joylashtiradi. Bu manzil satriga bosib nusxa olishdan tezroq, u brauzerning emas, tizim almashish buferi orqali o‘tgani uchun sizga Omarchy bildirishnomasi orqali tasdiq keladi va URL darhol [almashish buferi tarixi](11-unified-clipboard-history.md) hamda boshqa har bir ilovada mavjud bo‘ladi. Agar bosishni afzal ko‘rsangiz, asboblar paneli tugmasi ham bor.

**Download Video** ko‘rib turgan sahifangizda ijro etilayotgan videoni `Alt + Shift + D` yordamida oladi. U URL’ni [yt-dlp](https://github.com/yt-dlp/yt-dlp) ga topshiradi, shuning uchun u faqat YouTube’da emas, undan ancha ko‘proq saytlarda ishlaydi, yuklab olingan fayl esa `~/Videos` papkasiga tushadi. Jarayon ovoz balandligi va yorqinlik ishlatadigan o‘sha ekrandagi displeyda ko‘rsatiladi, bildirishnomalarni ustma-ust to‘plamasdan joyida yangilanadi. Agar fayllar boshqa joyga tushishini istasangiz, `OMARCHY_YTDLP_DIR` ni belgilang. Muhit o‘zgaruvchilarini qayerga joylashtirish kerakligini [FAQ](51-faq.md) bo‘limidan ko‘ring.

Ikkala kengaytma ham Omarchy bilan brauzer bilan birga siz uchun o‘rnatiladigan kichik yordamchi orqali muloqot qiladi. Aynan shu qism veb-sahifadagi videoning asosiy katalogingizga tushishiga va URL’ning almashish buferi tarixingizga tushishiga imkon beradi, oddiy kengaytma esa buni o‘zi bajara olmaydi.

**WhatsApp Slim** WhatsApp Web’ni tizim mavzuingizga moslashtiradi va oyna tor bo‘lganda uning suhbatlar ro‘yxatini yig‘ib qo‘yadi.

Bular faqat Chromium oilasi uchun. Firefox va Zen ularni olmaydi.

## Firefox va Zen

Firefox va Zen boshqa oilaga mansub, shuning uchun ularga boshqacha munosabatda bo‘linadi: Omarchy ularni maqbul standart sozlamalar bilan sozlaydi va ularni mahalliy Wayland rejimiga o‘tkazadi (Wayland — Omarchy ishlaydigan displey tizimi), bu sizga kasrli masshtablash va trekpedda silliq aylantirish uchun kerak bo‘ladi.

Ular yuqoridagi Chromium kengaytmalarini olmaydi va Omarchy tomonidan mavzulashtirilmaydi, shuning uchun tajribaning o‘sha qismlarini o‘zingiz sozlashingiz kerak bo‘ladi.

## Ladybird

Ladybird — noldan yozilgan, Chromium yoki Firefox dvijogidan emas, o‘zining dvijogidan foydalanadigan brauzer. U hali alfa bosqichida, shuning uchun hozircha ishlamaydigan saytlar bo‘lishini kuting, Omarchy uni boricha o‘rnatadi: kengaytmalarsiz, mavzusiz, siyosatlarsiz. Unda shaxsiy oyna ham yo‘q, shuning uchun `Super + Shift + Alt + B` uni yopganingizda o‘chirib tashlanadigan vaqtinchalik profil bilan ochadi. [Veb-ilovalar](19-web-apps.md) Chrome yoki Chromium’da ishlashda davom etadi.

## Uni yana olib tashlash

Bu brauzerlarning har qandayini, Chrome ham shu jumladan, _Remove > Browser_ bo‘limida yana olib tashlash mumkin. Agar ikkinchisi hali o‘rnatilgan bo‘lsa, havolalar keyin Chrome yoki Chromium’ga o‘tadi.
