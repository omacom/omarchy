# Bildirishnomalar va xabarnomalar

Ilovalardan va Omarchy’ning o‘zidan keladigan bildirishnomalar fokusdagi displeyning yuqori o‘ng burchagida paydo bo‘ladi. Xabarnomalar — tezkor tugma bilan o‘zingiz chaqiradigan bildirishnomalar: sana va vaqt, batareya holati va joriy ob-havo.

## Bildirishnomalar

Bitta ilova yoki saytdan kelgan bildirishnomalar bitta to‘plamga yig‘iladi, shu sababli tinmay yozadigan Slack kanali build xatosi haqidagi xabarni ekrandan surib yubormaydi. To‘plamni yoyish uchun kursorni uning ustiga olib boring; siz o‘qib turganingizda kursoringiz ostiga yangi hech narsa sirpanib kirmaydi. Kelgan joyiga o‘tish uchun kartochkani bosing. Uni yopish uchun o‘ng tugmani, o‘rta tugmani bosing yoki ✕ belgisini tanlang.

Kartochkalar o‘zi bilan olib kelgan imkoniyatlarni taklif qiladi: tasdiqlash kodlari uchun _Kodni nusxalash_ (ular [almashuv buferi tarixi](11-unified-clipboard-history.md)ga saqlanmaydi va bir daqiqadan keyin tozalanadi), shuningdek ilova taqdim etgan boshqa tugmalar. Bildirishnoma matnidagi havolalar bosilganda ochiladi.

### Bildirishnoma tezkor tugmalari

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + ,` | Eng yangi bildirishnomani yopadi yoki u shuni taklif qilsa, u ko‘rsatgan narsani ochadi |
| `Super + Alt + ,` | Faqat oxirgisini yopadi |
| `Super + Shift + ,` | Hammasini yopadi |
| `Super + Shift + Alt + ,` | Tarixni ochadi |
| `Super + Ctrl + ,` | Bildirishnomalarni klaviatura bilan boshqaradi |
| `Super + Ctrl + Alt + ,` | Bildirishnomalarni ovozini o‘chiradi yoki o‘chirishni bekor qiladi |

`Super + Ctrl + ,` bildirishnomalardan sichqonchasiz foydalanish imkonini beradi. Eng yangi bildirishnoma tanlanadi va uning tugmalari raqamlanadi: birini ishlatish uchun raqamni bosing, bildirishnomani bosish uchun `Return`, bildirishnomalar orasida harakatlanish uchun `↑` va `↓`, birini yopish uchun `Delete`, klaviaturani qaytarib berish uchun esa `Esc` tugmasini bosing. Bir necha soniya harakatsizlikdan keyin u o‘zi ham qo‘yib yuboradi.

### Bildirishnomalarni jim qilish

`Super + Ctrl + Alt + ,` bildirishnomalarni jim qiladi (bezovta qilinmasin rejimi). U yoqiq ekan, hech narsa qalqib chiqmaydi va ish stoli nima uchun jim bo‘lib qolganini eslatib turish uchun yuqori panelda ustiga chiziq tortilgan qo‘ng‘iroq belgisi turadi. U Omarchy menyusidagi _Trigger > Toggle_ ostida, boshqa [almashuvlar](16-toggles-idle-screensaver.md) bilan birga ham bor.

Uch turdagi xabar baribir o‘tib keladi: siz hozirgina qilgan ishingiz uchun Omarchy’ning o‘z tasdiqlari ("Mavzu o‘zgartirildi", "Skrinshot saqlandi"), buyruq satridan yuborilgan o‘ta muhim ogohlantirishlar va tasdiqlash kodlari. O‘zini sizning oldingizga majburan olib chiqish uchun hamma narsani o‘ta muhim deb belgilaydigan chat ilovalari bunga kirmaydi.

O‘sha displeyda biror oyna to‘liq ekranda bo‘lganida ham bildirishnomalar xuddi shunday ushlab turiladi, shu sababli o‘yin yoki video uzilmaydi.

Lekin hech narsa yo‘qolmaydi. Ushlab turilganmi yoki yo‘qmi, oxirgi bir nechtasini `Super + Shift + Alt + ,` bilan ekranga qaytaring. Tarix bir kun saqlanadi.

## Tezkor tugma xabarnomalari

### Sana va vaqt

`Super + Ctrl + Alt + T`

![Kun, vaqt, sana va hafta raqamini ko‘rsatadigan xabarnoma](images/notice-datetime.webp)

### Ob-havo

`Super + Ctrl + Alt + W`

![Joriy harorat, shamol, namlik va uch kunlik prognozni ko‘rsatadigan ob-havo xabarnomasi](images/notice-weather.webp)

Joylashuv IP manzilingizdan aniqlanadi, bu odatda yetarli darajada aniq bo‘ladi, lekin har doim ham emas. Uni `omarchy weather location --set Malibu` bilan aniq belgilab qo‘yishingiz yoki koordinatalarni qo‘shib, butunlay aniq ko‘rsatishingiz mumkin: `omarchy weather location --set Malibu 34.0259,-118.7798`. Qayerda deb hisoblayotganini ko‘rish uchun `omarchy weather location` ni o‘zini ishga tushiring, avtomatik aniqlashga qaytish uchun esa `--clear` dan foydalaning.

Birliklar (°C yoki °F) saqlangan joy bo‘lsa, belgilangan joyning mamlakatiga qarab tanlanadi va qidiruv taklifini tanlash uning mamlakatini siz uchun saqlab qo‘yadi. Terminaldan ikki harfli mamlakat kodini bering: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` tizim tilingiz US English bo‘lsa ham Melbourne’ni °C da saqlaydi. Saqlangan mamlakat bo‘lmasa, birliklar ob-havo xizmati xabar qilgan mamlakatga, undan keyin esa tizimingiz tili va formatlariga qarab tanlanadi.

### Batareya

`Super + Ctrl + Alt + B`

![Batareya foizi, to‘liq quvvatlanishgacha qolgan vaqt va quvvat sarfini ko‘rsatadigan xabarnoma](images/notice-battery.webp)
