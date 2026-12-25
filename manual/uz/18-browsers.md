# Brauzerlar

Omarchy standart brauzer sifatida [Google Chrome](https://www.google.com/chrome/) bilan birga keladi. `Super + Shift + Return` (yoki `Super + Shift + B`) uni ochadi, `Super + Shift + Alt + B` esa shaxsiy oynani ochadi. U tizimingizning qolgan qismiga mos bo‘lishi uchun mavzulashtirilgan va har bir [veb-ilova](19-web-apps.md) uning ichida ishlaydi.

![Omarchy mavzusidagi Google Chrome omarchy.org saytini ko‘rsatmoqda](images/browsers-chrome.webp)

Chrome to‘g‘ridan-to‘g‘ri brauzer oynasida ochiladi: hech qanday xush kelibsiz ekrani yoki hisobga kirish so‘rovi yo‘q, foydalanish statistikasi va nosozlik hisobotlari Google ga yuborilmaydi, reklama maxfiyligi so‘rovlari esa o‘chirilgan. Sinxronlashni xohlasangiz, profil tugmasi orqali istalgan vaqtda Google hisobingizga kirishingiz mumkin.

Agar Chrome didingizga mos kelmasa, unga bog‘lanib qolgansiz degani emas. Omarchy menyusidagi _Install > Browser_ ostida [Chromium](https://www.chromium.org/) (Chrome yaratilgan oddiy ochiq manbali versiya), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) va [Ladybird](https://ladybird.org/) ni topasiz (Edge faqat x86 mashinalarida). Bittasini tanlang, Omarchy uni o‘rnatadi, maqbul standart sozlamalar bilan sozlaydi va unga joriy mavzuingizni qo‘llaydi.

## Bittasini standart qilish

Brauzerni o‘rnatish uni standartga aylantirmaydi. Almashtirish uchun _Setup > Defaults > Browser_ ga o‘ting va bittasini tanlang. Joriy standart belgi bilan belgilangan, sizda hali yo‘q brauzerni tanlasangiz, avval u o‘rnatiladi.

Terminaldan bu quyidagicha:

```bash
omarchy default browser firefox
```

Uni argumentsiz ishga tushiring va u joriy standartni aytadi. Bu standartni butun tizim uchun o‘rnatadi, shuning uchun faqat Omarchy tezkor tugmalari unga ergashmaydi. Havolani ochadigan har qanday narsa, chat ilovasidan tortib terminal buyrug‘igacha, siz tanlagan brauzerga o‘tadi.

## URL ni nusxalash va videoni yuklab olish

Chromium oilasidagi brauzerlar (Chromium ning o‘zi, Chrome, Edge, Brave va Brave Origin) uchta Omarchy kengaytmasi bilan birga keladi: ikkitasi brauzerdan tashqariga, tizimingizning qolgan qismiga chiqadi, bittasi esa WhatsApp ni tartibga soladi.

**Copy URL** joriy yorliq manzilini `Alt + Shift + L` bilan almashish buferingizga joylashtiradi. Bu manzil satrini bosib nusxalashdan tezroq va u brauzernikidan emas, tizim almashish buferi orqali o‘tgani uchun, siz uni tasdiqlovchi Omarchy bildirishnomasini olasiz va URL darhol [almashish buferi tarixi](11-unified-clipboard-history.md) da hamda boshqa har bir ilovada mavjud bo‘ladi. Agar bosishni afzal ko‘rsangiz, asboblar paneli tugmasi ham bor.

**Download Video** `Alt + Shift + D` bilan siz ko‘rayotgan sahifada ijro etilayotgan videoni oladi. U URL ni [yt-dlp](https://github.com/yt-dlp/yt-dlp) ga topshiradi, shuning uchun u YouTube dagidan ancha ko‘proq saytlarda ishlaydi va yuklab olingan fayl `~/Videos` ga tushadi. Bildirishnoma yuklab olishni uning nomi va hajmi bilan kuzatib boradi va oxirida uni bossangiz, videoni ijro etadi. Agar yuklab olish muvaffaqiyatsiz bo‘lsa, u sababini aytadi va qayta urinishni taklif qiladi. Agar fayllar boshqa joyga borishini istasangiz, `OMARCHY_YTDLP_DIR` ni o‘rnating. Muhit o‘zgaruvchilarini qayerga qo‘yish kerakligini [FAQ](51-faq.md) dan ko‘ring.

Ikkala kengaytma ham Omarchy bilan brauzer bilan birga siz uchun o‘rnatiladigan kichik yordamchi orqali gaplashadi. Aynan shu qism veb-sahifadagi videoning uy katalogingizga tushishiga va URL ning almashish buferi tarixingizga tushishiga imkon beradi, oddiy kengaytma esa buni o‘zi qila olmaydi.

**WhatsApp Slim** WhatsApp Web ni tizim mavzuingizga ergashadigan qiladi va oyna tor bo‘lganda uning chatlar ro‘yxatini yig‘adi.

Bular faqat Chromium oilasi uchun. Firefox va Zen ularni olmaydi.

## Firefox va Zen

Firefox va Zen boshqa oila, shuning uchun ularga boshqacha munosabatda bo‘linadi: Omarchy ularni maqbul standart sozlamalar bilan sozlaydi va ularni mahalliy Wayland rejimiga o‘tkazadi (Wayland — Omarchy ishlaydigan displey tizimi), bu sizga kasrli masshtablash va trekpedda silliq aylantirish uchun kerak bo‘ladi.

Ular yuqoridagi Chromium kengaytmalarini olmaydi va Omarchy tomonidan mavzulashtirilmaydi, shuning uchun tajribaning o‘sha qismlarini sozlash o‘zingizga havola.

## Ladybird

Ladybird — noldan yozilgan, Chromium yoki Firefox nikidan emas, o‘z dvigateliga ega brauzer. U hali alfa bosqichida, shuning uchun hali ishlamaydigan saytlar bo‘lishini kuting va Omarchy uni qanday bo‘lsa shundayligicha o‘rnatadi: kengaytmalarsiz, mavzusiz, siyosatlarsiz. Unda shaxsiy oyna ham yo‘q, shuning uchun `Super + Shift + Alt + B` uni yopganingizda o‘chiriladigan vaqtinchalik profil bilan ochadi. [Veb-ilovalar](19-web-apps.md) Chrome yoki Chromium da ishlashda davom etadi.

## Bittasini yana olib tashlash

Ushbu brauzerlarning har biri, Chrome ham shu jumladan, _Remove > Browser_ ostida yana olib tashlanishi mumkin. Agar boshqasi hali o‘rnatilgan bo‘lsa, havolalar shundan keyin Chrome yoki Chromium ga o‘tadi.
