# Xabarnomalar

Bildirishnomalar fokusdagi displeyning yuqori o'ng burchagida paydo bo'ladi. Tezkor tugmalar xabarnomalari yordamida sana va vaqtga, batareya holatiga va joriy ob-havoga ham tezda kirishingiz mumkin.

## Bildirishnomalar

Bitta ilova yoki saytdan kelgan bildirishnomalar bitta to'plamga yig'iladi, shuning uchun gapdon Slack kanali build xatosi haqidagi xabaringizni ekrandan siqib chiqarmaydi. To'plamni yoyish uchun kursorni uning ustiga olib boring; o'qib turganingizda kursoringiz ostiga hech qanday yangisi sirg'anib kirmaydi. Karta qayerdan kelgan bo'lsa, o'sha joyga o'tish uchun uni bosing, yopish uchun esa o'ng tugmani bosing, o'rta tugmani bosing yoki ✕ belgisini bosing.

Kartalar o'zi olib kelgan narsani taklif qiladi: tasdiqlash kodlari uchun _Kodni ko'chirish_ ([almashuv buferi tarixi](08-unified-clipboard-history.md)ga saqlanmaydi va bir daqiqadan keyin tozalanadi), shuningdek ilova taqdim etgan istalgan tugmalar. Bildirishnoma matnidagi havolalar bosilganda ochiladi.

`Super + ,` eng yangi bildirishnomani yopadi, yoki agar shunday imkoniyat bo'lsa, u ishora qilayotgan narsani ochadi, `Super + Alt + ,` faqat oxirgisini yopadi, `Super + Shift + ,` hammasini yopadi va `Super + Shift + Alt + ,` tarixni ochadi. Ularni sichqonchasiz ishlatish uchun `Super + Ctrl + ,`ni bosing. Eng yangi bildirishnoma tanlanadi va uning tugmalari raqamlanadi: birini ishlatish uchun raqamni bosing, bildirishnomani bosish uchun `Enter`ni, bildirishnomalar orasida harakatlanish uchun `↑` va `↓`ni, bittasini yopish uchun `Delete`ni va klaviaturani qaytarib berish uchun `Esc`ni bosing. U bir necha soniya harakatsizlikdan keyin o'zi ham qo'yib yuboradi.

Bildirishnomalarni jim qilish ularni ushlab turadi, bundan Omarchy'ning o'z tasdiqlari, favqulodda ogohlantirishlar va siz bir lahza oldin so'ragan tasdiqlash kodlari mustasno. Oyna o'sha displeyda to'liq ekran rejimida bo'lganda ham bildirishnomalar xuddi shunday ushlab turiladi, shuning uchun o'yin yoki video uzilmaydi. Oxirgi bir nechtasini, ushlab turilgan bo'ladimi yoki yo'qmi, `Super + Shift + Alt + ,` bilan ekranga qaytaring. Tarix bir kun saqlanadi.

## Tezkor tugmalar xabarnomalari

### Sana va vaqt

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Ob-havo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Joylashuv IP manzilingizdan aniqlanadi, bu odatda yetarlicha yaqin bo'ladi, lekin har doim ham emas. Uni `omarchy weather location --set Malibu` bilan aniq belgilashingiz yoki koordinatalarni qo'shib aniq ko'rsatishingiz mumkin: `omarchy weather location --set Malibu 34.0259,-118.7798`. Sizni qayerda deb o'ylayotganini ko'rish uchun `omarchy weather location`ni o'zini ishga tushiring va avtomatik aniqlashga qaytish uchun `--clear`dan foydalaning.

Birliklar saqlangan joy mavjud bo'lganda belgilangan joyning mamlakatiga mos keladi va qidiruv taklifini tanlash uning mamlakatini siz uchun saqlaydi. CLI dan ikki harfli kodni uzating: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` wttr.in mavjud bo'lmaganda ham `en_US` sessiyasida Melbourne'ni °C da saqlaydi. Saqlangan mamlakat bo'lmasa, birliklar avval wttr.in xabar qilgan mamlakatga, keyin sessiya lokaliga mos keladi.

### Batareya

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
