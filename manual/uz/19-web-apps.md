# Veb-ilovalar

Veb-ilova — bu o'zining ramkasiz oynasiga, Omarchy menyusi va ilovalar panjarasida o'z yozuviga hamda, istasangiz, o'z tezkor tugmasiga ega veb-sayt. U ilovadek tuyuladi, lekin uning ostida brauzeringiz turadi. Omarchy ularning bir to'plami bilan keladi va siz istalgan saytni qo'shishingiz mumkin.

## O'zingiznikini qo'shish

Omarchy menyusidagi (`Super + Space`) _O'rnatish > Veb-ilova_ orqali veb-ilova qo'shing. U sizdan ilova nomini, ilova URL manzilini va, agar saytning o'zidan belgini ololmasa, belgi URL manzilini so'raydi. Ko'plab mashhur veb-ilovalar uchun ajoyib PNG belgilarni [Dashboard Icons](https://dashboardicons.com) saytidan olishingiz mumkin.

Keyin unga Omarchy menyusi (`Super + Space`) orqali kirish mumkin bo'ladi. Unga tezkor tugma berish yoki mavjudlaridan birini o'zgartirish uchun _Sozlash > Klaviatura > Tugmalar birikmalari_ bo'limiga o'ting.

Agar veb-ilovani olib tashlamoqchi bo'lsangiz, shunchaki Omarchy menyusidagi _Olib tashlash > Veb-ilova_ bo'limiga o'ting.

Bilish kerak bo'lgan ikkita narsa:

- Veb-ilovalardan foydalanishdan oldin barcha hisoblaringizga oddiy brauzer orqali kirib olganingiz ma'qul. Ramkasiz oyna 1Password bilan yaxshi ishlamaydi, shuning uchun oldindan kirib olgan bo'lsangiz osonroq bo'ladi.
- Veb-ilovada bo'lganingizda, `Alt + Shift + L` yordamida joriy URL manzilni almashish buferiga nusxalashingiz mumkin.

## O'rnatilgan holda keladigan veb-ilovalar

| Veb-ilova | Tezkor tugma | Bu nima |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Elektron pochta | `Super + Shift + E` (yangi elektron pochta uchun `Super + Shift + Alt + E`) | Gmail, Outlook yoki Apple Mail'dan charchagan odamlar uchun ajoyib muqobil bo'lgan elektron pochta xizmati. U Omarchy paydo bo'lgan [37signals](https://37signals.com/) tomonidan yaratilgan |
| HEY Calendar | `Super + Shift + C` | HEY bilan birga keladigan kalendar |
| [Basecamp](https://basecamp.com/) | Omarchy menyusi | Kichik jamoalarga tezroq harakat qilishga yordam beradigan loyiha boshqaruvi xizmati; Trello, Slack, Asana, Notion yoki boshqa nimaningdir aralashmasi o'rniga hammasi bitta joyda. Shuningdek, 37signals tomonidan yaratilgan |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Dunyodagi eng mashhur AI chat-bot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI chat-boti |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Dunyodagi eng mashhur xabar almashish xizmatlaridan biri. U Omarchy'ning WhatsApp Slim kengaytmasi bilan ochiladi, bu uni mavzuingizga moslashtiradi va oyna tor bo'lganda chatlar ro'yxatini yig'ib qo'yadi |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menyusi | |
| X | `Super + Shift + X` (yangi post uchun `Super + Shift + Alt + X`) | Yangiliklar paydo bo'ladigan joy |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Dunyodagi eng mashhur video platforma |
| [Netflix](https://www.netflix.com/) | Omarchy menyusi | Yangi o'rnatishlarga kiritilgan |
| [Zoom](https://zoom.us/) | Omarchy menyusi | AQShda ishlatiladigan eng mashhur videochat tizimi. Omarchy Zoom veb-mijozini o'rab oladi va Zoom yig'ilish havolalari to'g'ridan-to'g'ri unda ochiladi. Pulli hisob bo'lmasdan 40 daqiqalik yig'ilishlar o'tkazish mumkin |
| [Discord](https://discord.com/) | Omarchy menyusi | Ko'pchilik o'yin va ochiq kodli hamjamiyatlar, jumladan [Omarchy'ning o'ziniki](https://discord.gg/tXFUdasqhY) ham to'planadigan joy |

[Spotify](22-commercial-apps-services.md#spotify) ham veb-ilova, `Super + Shift + M` da. Xitoy nashri materik Xitoyda ishlamaydigan xizmatlarni mahalliylari bilan almashtiradi; qarang: [ilovalarni ishga tushirish](10-hotkeys.md#launching-apps).

## Microsoft ilovalari

Outlook, Word, Excel, PowerPoint, Teams va OneDrive'ni veb-ilovalar sifatida qo'shish uchun _O'rnatish > Xizmat > Microsoft_ ni tanlang. Har bir ilovaning o'z ishga tushirgichi bor va u tijorat Microsoft 365 URL manzillaridan hamda mavjud brauzer profilingizdan foydalangan holda to'g'ridan-to'g'ri ochiladi. Ular Omarchy'ning boshqa veb-ilovalari kabi ramkasiz oynalarda ochiladi; ular alohida Teams for Linux mijozini o'rnatmaydi.

To'plamni _Olib tashlash > Xizmatlar > Microsoft_ bilan olib tashlang yoki alohida ilovalarni _Olib tashlash > Veb-ilova_ bilan olib tashlang. Faqat o'zingiz xohlagan ilovalarni ham _O'rnatish > Veb-ilova_ orqali o'rnatishingiz mumkin.

### Boshqa Microsoft bulutlari va ish profillari

Hukumat yoki suveren bulut uchun, tashkilotingiz taqdim etgan URL manzildan foydalangan holda, `~/.local/share/applications/` ostidagi tegishli ishga tushirgichda, masalan `Microsoft Teams.desktop` da, `Exec=` qatoridagi URL manzilni tahrirlang. O'sha qatordagi har qanday literal `%` ni `%%` deb yozing. O'zgarishlar keyingi ishga tushirishda qo'llaniladi. To'plam o'rnatuvchisini qayta ishga tushirish uning ishga tushirgichlarini standart URL manzillar bilan almashtiradi.

Ishga kirishlarni alohida saqlash uchun har bir ishga tushirgichning `Exec=` qatoriga brauzer ma'lumotlari katalogini qo'shing:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Misol katalogni o'zingiz tanlagan mutlaq yo'l bilan almashtiring va ishga kirishlarni ular o'rtasida ulashish uchun barcha oltita ishga tushirgichda ham xuddi shu yo'ldan foydalaning. Veb-ilovalar Omarchy tanlagan qo'llab-quvvatlanadigan brauzerdan foydalanadi, standart brauzer qo'llab-quvvatlanmasa, Chrome'ga, keyin Chromium'ga qaytadi.
