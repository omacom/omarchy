# Bildirishnomalar va xabarnomalar

Ilovalardan va Omarchy'ning o'zidan keladigan bildirishnomalar fokusdagi displeyning yuqori o'ng burchagida paydo bo'ladi, agar mavzuingiz ularni boshqa joyga qo'ymasa. Xabarnomalar — bular siz tezkor tugma bilan so'raydigan bildirishnomalar: sana va vaqt, batareya holati va joriy ob-havo.

## Bildirishnomalar

Bitta ilova yoki saytdan keladigan bildirishnomalar bitta to'plamga yig'iladi, shuning uchun sergap Slack kanali build xatosi haqidagi xabaringizni ekrandan surib yubormaydi. To'plamni yoyish uchun kursorni uning ustiga olib boring; siz o'qiyotganingizda ko'rsatkichingiz ostiga hech qanday yangisi sirg'anib kirmaydi. Karta qayerdan kelgan bo'lsa, o'sha yerga o'tish uchun uni bosing. Uni yopish uchun o'ng tugmani bosing, o'rta tugmani bosing yoki ✕ belgisini bosing.

Kartalar o'zi olib kelgan narsani taklif qiladi: tasdiqlash kodlari uchun _Kodni nusxalash_ ([almashinuv buferi tarixi](11-unified-clipboard-history.md)da saqlanmaydi va bir daqiqadan keyin tozalanadi), shuningdek ilova taqdim etadigan istalgan tugmalar. Bildirishnoma matnidagi havolalar bosilganda ochiladi.

### Bildirishnoma tezkor tugmalari

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + ,` | Eng yangi bildirishnomani yoping, yoki u shuni taklif qilsa, u ko'rsatayotgan narsani oching |
| `Super + Alt + ,` | Faqat oxirgisini yoping |
| `Super + Shift + ,` | Ularning hammasini yoping |
| `Super + Shift + Alt + ,` | Tarixni oching |
| `Super + Ctrl + ,` | Bildirishnomalarni klaviatura bilan boshqaring |
| `Super + Ctrl + Alt + ,` | Bildirishnomalarni jim qiling, yoki jim qilishni to'xtating |

`Super + Ctrl + ,` bildirishnomalardan sichqonchasiz foydalanish imkonini beradi. Eng yangi bildirishnoma tanlanadi va uning tugmalari raqamlanadi: biridan foydalanish uchun raqamni bosing, bildirishnomani bosish uchun `Return`ni bosing, bildirishnomalar orasida harakatlanish uchun `↑` va `↓`ni bosing, birini yopish uchun `Delete`ni bosing va klaviaturani qaytarish uchun `Esc`ni bosing. U bir necha soniya harakatsizlikdan keyin o'zi ham qo'yib yuboradi.

### Bildirishnomalarni jim qilish

`Super + Ctrl + Alt + ,` bildirishnomalarni jim qiladi (bezovta qilmang). U yoqilgan paytda hech narsa qalqib chiqmaydi va ustiga chiziq tortilgan qo'ng'iroq indikatori ish stoli nima uchun jim bo'lib qolganini eslatib turish uchun yuqori panelda turadi. U Omarchy menyusida _Trigger > Toggle_ ostida ham bor, boshqa [almashtirgichlar](16-toggles-idle-screensaver.md) bilan birga.

Uch turdagi xabar baribir o'tib ketadi: siz hozirgina qilgan ishingiz uchun Omarchy'ning o'z tasdiqlari ("Theme changed", "Screenshot saved"), buyruq qatoridan yuborilgan muhim ogohlantirishlar va tasdiqlash kodlari. Hamma narsani sizning oldingizga majburlab chiqish uchun muhim deb belgilaydigan chat ilovalari bunga kirmaydi.

Oyna o'sha displeyda to'liq ekran rejimida bo'lganida bildirishnomalar xuddi shu tarzda ushlab turiladi, shuning uchun o'yin yoki video to'xtatilmaydi.

Biroq hech narsa yo'qolmaydi. Oxirgi bir nechtasini, ushlab turilgan bo'ladimi yoki yo'qmi, `Super + Shift + Alt + ,` bilan ekranga qaytaring. Tarix bir kun saqlanadi.

## Tezkor tugma xabarnomalari

### Sana va vaqt

`Super + Ctrl + Alt + T`

![Kun, vaqt, sana va hafta raqamini ko'rsatuvchi xabarnoma](images/notice-datetime.webp)

### Ob-havo

`Super + Ctrl + Alt + W`

![Joriy harorat, shamol, namlik va uch kunlik prognozni ko'rsatuvchi ob-havo xabarnomasi](images/notice-weather.webp)

Joylashuv IP manzilingizdan aniqlanadi, bu odatda yetarlicha yaqin bo'ladi, lekin har doim ham emas. Uni `omarchy weather location --set Malibu` bilan aniq belgilashingiz mumkin, yoki koordinatalarni qo'shib aniq ko'rsatishingiz mumkin: `omarchy weather location --set Malibu 34.0259,-118.7798`. Qayerda deb hisoblayotganini ko'rish uchun `omarchy weather location`ni o'zini ishga tushiring va avtomatik aniqlashga qaytish uchun `--clear`dan foydalaning.

Birliklar (°C yoki °F) saqlangan joy mavjud bo'lganda belgilangan joyning mamlakatiga mos keladi va qidiruv taklifini tanlash uning mamlakatini siz uchun saqlaydi. Terminaldan ikki harfli mamlakat kodini uzating: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` tizimingiz tili US English bo'lsa ham Melbourne'ni °Cda saqlaydi. Saqlangan mamlakat bo'lmasa, birliklar avval ob-havo xizmati xabar qiladigan mamlakatga, keyin tizimingiz tili va formatlariga mos keladi.

### Batareya

`Super + Ctrl + Alt + B`

![Batareya foizi, to'liq zaryadlanishgacha qolgan vaqt va quvvat sarfini ko'rsatuvchi xabarnoma](images/notice-battery.webp)
