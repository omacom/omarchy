# Bildirishnomalar

Bildirishnomalar fokusdagi displeyning yuqori o‘ng burchagida paydo bo‘ladi. Tezkor tugmalar bildirishnomalari yordamida sana va vaqt, batareya holati va joriy ob-havoga ham tezda kirishingiz mumkin.

## Bildirishnomalar

Bitta ilova yoki saytdan kelgan bildirishnomalar bitta to‘plamga yig‘iladi, shuning uchun sergap Slack kanali build xatosi haqidagi xabarni ekrandan surib yubormaydi. To‘plamni yoyish uchun kursorni uning ustiga olib boring; o‘qiyotganingizda ko‘rsatkichingiz ostiga hech qanday yangisi sirg‘alib kirmaydi. Manbasiga o‘tish uchun kartochkani bosing, uni yopish uchun o‘ng tugmani bosing, o‘rta tugmani bosing yoki ✕ belgisini bosing.

Kartochkalar o‘zida bor narsani taklif qiladi: tasdiqlash kodlari uchun _Copy code_ ([clipboard history](08-unified-clipboard-history.md) ga saqlanmaydi va bir daqiqadan keyin tozalanadi), shuningdek ilova taqdim etadigan istalgan tugmalar. Bildirishnoma matnidagi havolalar bosilganda ochiladi.

`Super + ,` eng so‘nggi bildirishnomani yopadi yoki u shuni taklif qilsa, u ko‘rsatgan narsani ochadi, `Super + Alt + ,` faqat oxirgisini yopadi, `Super + Shift + ,` ularning hammasini yopadi va `Super + Shift + Alt + ,` tarixni ochadi. Ulardan sichqonchasiz foydalanish uchun `Super + Ctrl + ,` tugmalarini bosing. Eng so‘nggi bildirishnoma tanlanadi va uning tugmalari raqamlanadi: birini ishlatish uchun raqamni bosing, bildirishnomani bosish uchun `Enter` ni, bildirishnomalar orasida harakatlanish uchun `↑` va `↓` ni, birini yopish uchun `Delete` ni va klaviaturani qaytarish uchun `Esc` ni bosing. U bir necha soniya harakatsizlikdan keyin o‘zi ham qo‘yib yuboradi.

Bildirishnomalarni ovozsizlantirish ularni ushlab qoladi, faqat siz biroz oldin so‘ragan Omarchy ning o‘z tasdiqlashlari, favqulodda ogohlantirishlar va tasdiqlash kodlari bundan mustasno. Ushlab qolinganmi yoki yo‘qmi, oxirgi bir nechtasini `Super + Shift + Alt + ,` bilan ekranga qaytaring. Tarix bir kun saqlanadi.

## Tezkor tugmalar bildirishnomalari

### Sana va vaqt

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Ob-havo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Joylashuv IP manzilingizdan aniqlanadi, bu odatda yetarlicha yaqin, lekin har doim ham emas. Uni `omarchy weather location --set Malibu` bilan aniq belgilashingiz yoki koordinatalarni qo‘shib aniq ko‘rsatishingiz mumkin: `omarchy weather location --set Malibu 34.0259,-118.7798`. U sizni qayerda deb hisoblayotganini ko‘rish uchun `omarchy weather location` ni alohida ishga tushiring va avtomatik aniqlashga qaytish uchun `--clear` dan foydalaning.

Birliklar saqlangan joy bo‘lganda mahkamlangan joyning mamlakatiga qarab belgilanadi va qidiruv taklifini tanlash uning mamlakatini siz uchun saqlaydi. CLI dan ikki harfli kodni o‘tkazing: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` wttr.in mavjud bo‘lmaganda ham `en_US` sessiyasida Melbourne ni °C da saqlaydi. Saqlangan mamlakat bo‘lmasa, birliklar wttr.in xabar qilgan mamlakatga, keyin sessiya lokaliga qarab belgilanadi.

### Batareya

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
