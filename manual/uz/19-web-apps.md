# Veb-ilovalar

Veb-ilova — bu o'zining ramkasiz oynasidagi veb-sayt bo'lib, Omarchy menyusi va ilovalar panjarasida o'z yozuviga va, xohlasangiz, o'z tezkor tugmasiga ega. U ilovadek tuyuladi, lekin ostida brauzeringiz turadi. Omarchy ularning bir to'plami bilan birga keladi va siz istalgan saytni qo'shishingiz mumkin.

## O'zingiznikini qo'shish

Omarchy menyusidagi (`Super + Space`) _Install > Web App_ orqali veb-ilova qo'shing. U sizdan ilova nomini, ilova URL manzilini va, agar belgini saytning o'zidan ola olmasa, belgi URL manzilini so'raydi. Ko'plab mashhur veb-ilovalar uchun ajoyib PNG belgilarni [Dashboard Icons](https://dashboardicons.com) da olishingiz mumkin.

Keyin unga Omarchy menyusi (`Super + Space`) orqali kirish mumkin bo'ladi. Unga tezkor tugma berish yoki mavjudlaridan birini o'zgartirish uchun _Setup > Keyboard > Keybindings_ ga o'ting.

Agar veb-ilovani olib tashlamoqchi bo'lsangiz, Omarchy menyusida _Remove > Web App_ ga o'ting, kifoya.

Bilish kerak bo'lgan ikki narsa:

- Veb-ilovalardan foydalanishdan oldin barcha akkauntlaringizga oddiy brauzer orqali kirganingiz ma'qul. Ramkasiz oyna 1Password bilan yaxshi ishlamaydi, shuning uchun oldindan kirib qo'yish osonroq.
- Veb-ilovada bo'lganingizda, `Alt + Shift + L` yordamida joriy URL manzilini buferga nusxalashingiz mumkin.

## O'rnatilgan holda keladigan veb-ilovalar

| Veb-ilova | Tezkor tugma | Bu nima |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Elektron pochta | `Super + Shift + E` (`Super + Shift + Alt + E` yangi elektron xat uchun) | Gmail, Outlook yoki Apple Mail dan charchaganlar uchun ajoyib muqobil bo'lgan elektron pochta xizmati. U Omarchy paydo bo'lgan [37signals](https://37signals.com/) tomonidan yaratilgan |
| HEY Calendar | `Super + Shift + C` | HEY bilan birga keladigan kalendar |
| [Basecamp](https://basecamp.com/) | Omarchy menyusi | Kichik jamoalarga tezroq harakat qilishga yordam beradigan loyihalarni boshqarish xizmati, unda Trello, Slack, Asana, Notion yoki boshqa nimaningdir aralashmasi o'rniga hammasi bir joyda. Shuningdek 37signals tomonidan yaratilgan |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Dunyodagi eng mashhur AI chat-bot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI chat-boti |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Dunyodagi eng mashhur xabar almashish xizmatlaridan biri. U Omarchy'ning WhatsApp Slim kengaytmasi bilan ochiladi, bu uni mavzuingizga moslashtiradi va oyna tor bo'lganda chatlar ro'yxatini yig'ib qo'yadi |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menyusi | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` yangi post uchun) | Yangiliklar birinchi chiqadigan joy |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Dunyodagi eng mashhur video platforma |
| [Netflix](https://www.netflix.com/) | Omarchy menyusi | Yangi o'rnatishlarga kiritilgan |
| [Zoom](https://zoom.us/) | Omarchy menyusi | AQShda ishlatiladigan eng mashhur videochat tizimi. Omarchy Zoom'ning veb-mijozini o'rab oladi va Zoom uchrashuv havolalari to'g'ridan-to'g'ri unda ochiladi. Pullik akkauntsiz 40 daqiqalik uchrashuvlar o'tkazish mumkin |
| [Discord](https://discord.com/) | Omarchy menyusi | Aksariyat o'yin va ochiq kodli hamjamiyatlar to'planadigan joy, jumladan [Omarchy'ning o'zi](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) ham veb-ilova, `Super + Shift + M` da. Xitoy nashri materik Xitoyda ishlamaydigan xizmatlarni mahalliylari bilan almashtiradi; [ilovalarni ishga tushirish](10-hotkeys.md#launching-apps) ga qarang.

## Microsoft ilovalari

Outlook, Word, Excel, PowerPoint, Teams va OneDrive ni veb-ilovalar sifatida qo'shish uchun _Install > Service > Microsoft_ ni tanlang. Har bir ilovaning o'z ishga tushirgichi bor va u tijorat Microsoft 365 URL manzillari hamda mavjud brauzer profilingizdan foydalanib to'g'ridan-to'g'ri ochiladi. Ular Omarchy'ning boshqa veb-ilovalari kabi o'sha ramkasiz oynalarda ochiladi; ular alohida Teams for Linux mijozini o'rnatmaydi.

To'plamni _Remove > Service > Microsoft_ bilan olib tashlang yoki alohida ilovalarni _Remove > Web App_ bilan olib tashlang. Shuningdek, _Install > Web App_ orqali faqat o'zingiz xohlagan ilovalarni o'rnatishingiz mumkin.

### Boshqa Microsoft bulutlari va ish profillari

Davlat yoki suveren bulut uchun tashkilotingiz bergan URL manzilidan foydalanib, `~/.local/share/applications/` ostidagi tegishli ishga tushirgichda, masalan `Microsoft Teams.desktop` da, `Exec=` qatoridagi URL manzilini tahrirlang. O'sha qatordagi har qanday literal `%` ni `%%` deb yozing. O'zgarishlar keyingi ishga tushirishda qo'llaniladi. To'plam o'rnatuvchisini qayta ishga tushirish uning ishga tushirgichlarini standart URL manzillari bilan almashtiradi.

Ishga kirishlarni alohida saqlash uchun har bir ishga tushirgichning `Exec=` qatoriga brauzer ma'lumotlari katalogini qo'shing:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Misoldagi katalogni o'zingiz tanlagan mutlaq yo'l bilan almashtiring va ishga kirishlarni ular o'rtasida ulashish uchun barcha oltita ishga tushirgichda o'sha yo'ldan foydalaning. Veb-ilovalar Omarchy tanlagan qo'llab-quvvatlanadigan brauzerdan foydalanadi, standart brauzer qo'llab-quvvatlanmasa, Chrome ga, keyin Chromium ga qaytadi.
